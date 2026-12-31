/-!
A small language with lanes and threads, a checker that follows `src/compiler/races.slarp`, and a proof that a
program that passes it has no data race.

It stands next to `Slarp/Model.lean`, which has one thread and is about freed memory. This one has no `dealloc`, and is
about nothing but who uses which cell when. In the order of this file:

* the language: arrays, references to a part of an array, functions, closures, globals, `Lanes.each`, `Lanes.split!`,
  `Thread.spawn` and `Thread.join`
* the checker, `check`
* the machine. All threads that are there can take the next step, in any order. Each step says who did what to which cell
* `Race`: two steps of different threads touch the same cell, one of them writes, and neither happens before the other
* `no_data_race` and `same_answer`
* programs of `tests/errors.md`, and one that is refused and has a race

The checker is never asked by the machine. What the check refuses runs too, and then it can race: `it_races`.
-/
namespace Slarp.Lanes

/-! ## The language -/

inductive Expr
  | num (n : Int)
  | var (x : String)                          -- a number, a fn or a reference. For an array it is &x
  | move (x : String)                         -- the array or the thread x itself. x is gone after that
  | arr (xs : List Int)                       -- [1 2 3]
  | copy (r : Expr)                           -- @r, of a whole array
  | len (r : Expr)                            -- (Array.length r)
  | get (r i : Expr)                          -- @(Array.nth r i)
  | set (r i e : Expr)                        -- (Array.aset! r i e)
  | part (r i n : Expr)                       -- (Array.part r i n)
  | add (a b : Expr) | lt (a b : Expr)
  | getGlobal (g : String)
  | setGlobal (g : String) (e : Expr)
  | letE (x : String) (a b : Expr)
  | seq (a b : Expr)                          -- (do a b)
  | ite (c a b : Expr)
  | loop (c b : Expr)                         -- (while c b)
  | lam (ps : List String) (b : Expr)         -- (fn [ps] b), which captures what b uses
  | app (f : String) (xs : List String)       -- (f xs), where f is a local that holds a fn
  | call (f : String) (xs : List String)      -- (f xs), where f is a defn
  | lanes (n : Expr) (i : String) (b : Expr)  -- (Lanes.each n (fn [i] b))
  | split (r size : Expr) (p i : String) (b : Expr)  -- (Lanes.split! r size (fn [p i] b))
  | spawn (xs : List String) (b : Expr)       -- (Thread.spawn (fn [] b)), where the fn takes xs along
  | join (t : Expr)                           -- (Thread.join t)
  deriving DecidableEq, Repr

/-- A `defn`. `lends` is that it gives a reference, to something that it got. Otherwise it gives a value of its own. -/
structure Fun where
  name : String
  params : List String
  lends : Bool
  body : Expr

structure Program where
  funs : List Fun
  main : Expr

def Program.find (P : Program) (f : String) : Option Fun := P.funs.find? (·.name = f)

/-- The names in an expression. More than it captures, as those that it makes itself are among them. -/
def Expr.names : Expr → List String
  | num _ | arr _ | getGlobal _ => []
  | var x | move x => [x]
  | copy a | len a | setGlobal _ a | join a => a.names
  | get a b | add a b | lt a b | seq a b | loop a b | letE _ a b | lanes a _ b => a.names ++ b.names
  | set a b c | part a b c | ite a b c => a.names ++ b.names ++ c.names
  | split a b _ _ c => a.names ++ b.names ++ c.names
  | lam _ b => b.names
  | app f xs => f :: xs
  | call _ xs => xs
  | spawn xs b => xs ++ b.names

/-- The globals that an expression sets. -/
def Expr.sets : Expr → List String
  | num _ | arr _ | getGlobal _ | var _ | move _ | app _ _ | call _ _ => []
  | setGlobal g a => g :: a.sets
  | copy a | len a | join a | lam _ a | spawn _ a => a.sets
  | get a b | add a b | lt a b | seq a b | loop a b | letE _ a b | lanes a _ b => a.sets ++ b.sets
  | set a b c | part a b c | ite a b c | split a b _ _ c => a.sets ++ b.sets ++ c.sets

def Program.sets (P : Program) : List String := P.main.sets ++ P.funs.flatMap (·.body.sets)

/-! ## The checker

What a value can reach is a set of regions, which are numbers. Region 0 is the memory of the whole program: every global
that is set somewhere. The others are what a function got, and what it made. Two regions have no cell in common. -/

/-- What the thread at hand can do with a region. -/
inductive Status
  | own                                       -- it is ours, and can be given away
  | lent                                      -- we can write there, but have to leave it where it is
  | shared                                    -- others can read this too, so nobody writes
  | gone                                      -- given to another thread, or split
  deriving DecidableEq, Repr

mutual
/-- What is known of a value: the regions that it can reach, or which fn it is. `owner` is that it is the array itself, or
the thread, and no reference to it. A number has no regions. -/
inductive Known
  | data (owner : Bool) (regions : List Nat)
  | fn (params : List String) (body : Expr) (captured : Scope)
inductive Scope
  | nil
  | cons (x : String) (a : Known) (rest : Scope)
end

mutual
def Known.beq : Known → Known → Bool
  | .data o r, .data o' r' => o == o' && r == r'
  | .fn ps b Δ, .fn ps' b' Δ' => ps == ps' && b == b' && Δ.beq Δ'
  | _, _ => false
def Scope.beq : Scope → Scope → Bool
  | .nil, .nil => true
  | .cons x a Γ, .cons x' a' Γ' => x == x' && a.beq a' && Γ.beq Γ'
  | _, _ => false
end

mutual
def Known.regions : Known → List Nat
  | .data _ rs => rs
  | .fn _ _ Δ => Δ.regions
def Scope.regions : Scope → List Nat
  | .nil => []
  | .cons _ a Γ => a.regions ++ Γ.regions
end

mutual
/-- Does it hold no reference, but only what is its own? -/
def Known.owned : Known → Bool
  | .data o _ => o
  | .fn _ _ Δ => Δ.owned
def Scope.owned : Scope → Bool
  | .nil => true
  | .cons _ a Γ => a.owned && Γ.owned
end

mutual
def Known.rename (m : Nat → Nat) : Known → Known
  | .data o rs => .data o (rs.map m)
  | .fn ps b Δ => .fn ps b (Δ.rename m)
def Scope.rename (m : Nat → Nat) : Scope → Scope
  | .nil => .nil
  | .cons x a Γ => .cons x (a.rename m) (Γ.rename m)
end

abbrev Known.int : Known := .data true []
/-- The value of a name: an array stands for a reference to it. -/
def Known.lend : Known → Known
  | .data o rs => .data (o && rs.isEmpty) rs
  | a => a

def Scope.get (x : String) : Scope → Option Known
  | .nil => none
  | .cons y a Γ => if y = x then some a else Γ.get x
def Scope.keep (p : String → Known → Bool) : Scope → Scope
  | .nil => .nil
  | .cons y a Γ => if p y a then .cons y a (Γ.keep p) else Γ.keep p
def Scope.put (x : String) (a : Known) (Γ : Scope) : Scope := .cons x a (Γ.keep fun y _ => y ≠ x)

abbrev Regions := List Status
def Regions.at (st : Regions) (r : Nat) : Status := st.getD r .gone
/-- Others can come in, but only to read. -/
def Regions.share (st : Regions) : Regions := st.map fun s => if s = .gone then .gone else .shared
/-- A call can use all of this, but gives it back. -/
def Regions.lend (st : Regions) : Regions := st.map fun s => if s = .own then .lent else s
def Regions.lose (st : Regions) (rs : List Nat) : Regions := st.mapIdx fun r s => if r ∈ rs then .gone else s
def Regions.only (st : Regions) (rs : List Nat) : Regions := st.mapIdx fun r s => if r ∈ rs then s else .gone
/-- After an `if`, only what both branches kept is still there. -/
def Regions.both (n : Nat) (a b : Regions) : Regions :=
  (List.range n).map fun r => if a.at r = b.at r then a.at r else .gone
def Regions.all (st : Regions) (rs : List Nat) (p : Status → Bool) : Bool := List.all rs fun r => p (st.at r)
def Status.usable (s : Status) : Bool := s ≠ .gone
def Status.writable (s : Status) : Bool := s = .own || s = .lent
def Status.mine (s : Status) : Bool := s = .own

/-- A call of a function, less who calls it: its name, what goes in, and what it can do with that. As in the compiler, a
function is checked once for each of those that is different, so also if it calls itself. -/
structure Visit where
  name : String
  scope : Scope
  regions : Regions

def Visit.same (v w : Visit) : Bool := v.name == w.name && v.scope.beq w.scope && v.regions == w.regions

inductive Problem
  | visit (v : Visit)                         -- not wrong, but this function has to be checked for this call too
  | error (message : String)

abbrev M := Except Problem
def fail (message : String) : M α := .error (.error message)
def require (c : Bool) (message : String) : M Unit := if c then .ok () else fail message
def Known.data! : Known → M (Bool × List Nat)
  | .data o rs => .ok (o, rs)
  | .fn _ _ _ => fail "expected a value, got a fn"

/-- The names `xs` go into the parameters `ps`, next to what the function captured. -/
def pass (Γ : Scope) (st : Regions) : List String → List String → Scope → M Scope
  | [], [], Δ => .ok Δ
  | p :: ps, x :: xs, Δ => do
    let some a := Γ.get x | fail s!"unbound symbol: {x}"
    require (st.all a.regions Status.usable) s!"{x} is gone: it was moved, or it is split here"
    pass Γ st ps xs (Δ.put p a.lend)
  | _, _, _ => fail "wrong number of arguments"

/-- A scope ends that began with `n` regions. What was made in there and comes out is one new region: number n. -/
def leave (n : Nat) (a : Known) (st : Regions) : M Known := do
  require (a.regions.all fun r => r < n || st.at r = .own) "this gives something that is gone"
  return a.rename fun r => if r < n then r else n

/-- One of the two, whichever branch it was. -/
def either : Known → Known → M Known
  | .data o rs, .data o' rs' => .ok (.data (o && o') (rs ++ rs'))
  | a, b => if a.beq b then .ok a else fail "nobody knows which fn this is"

/-- Each only once. -/
def once : List Nat → List Nat
  | [] => []
  | r :: rs => if r ∈ once rs then once rs else r :: once rs

/-- What is known of the value of `e`, and what can be done with the regions after it. `sets` are the globals that the
program sets, and `V` the visits that are checked elsewhere. -/
def look (P : Program) (sets : List String) (V : List Visit) : Nat → Expr → Scope → Regions → M (Known × Regions)
  | 0, _, _, _ => fail "too deep"
  | fuel + 1, e, Γ, st =>
    let look := look P sets V fuel
    match e with
    | .num _ => .ok (.int, st)
    | .var x => do
      let some a := Γ.get x | fail s!"unbound symbol: {x}"
      require (st.all a.regions Status.usable) s!"{x} is gone: it was moved, or it is split here"
      return (a.lend, st)
    | .move x => do
      let some a := Γ.get x | fail s!"unbound symbol: {x}"
      let (o, rs) ← a.data!
      require (o && st.all rs Status.mine) s!"cannot move: {x}"
      return (.data true [st.length], st.lose rs ++ [.own])
    | .arr _ => .ok (.data true [st.length], st ++ [.own])
    | .copy r => do
      let (a, st) ← look r Γ st
      let (_, rs) ← a.data!
      require (st.all rs Status.usable) "used after move"
      return (.data true [st.length], st ++ [.own])
    | .len r => do
      let (_, st) ← look r Γ st
      return (.int, st)
    | .get r i => do
      let (a, st) ← look r Γ st
      let (_, rs) ← a.data!
      let (_, st) ← look i Γ st
      require (st.all rs Status.usable) "used after move"
      return (.int, st)
    | .set r i e => do
      let (a, st) ← look r Γ st
      let (_, rs) ← a.data!
      let (_, st) ← look i Γ st
      let (_, st) ← look e Γ st
      require (st.all rs Status.writable) "data race: this is shared, and written here"
      return (.int, st)
    | .part r i n => do
      let (a, st) ← look r Γ st
      let (_, rs) ← a.data!
      let (_, st) ← look i Γ st
      let (_, st) ← look n Γ st
      return (.data false rs, st)
    | .add a b | .lt a b => do
      let (_, st) ← look a Γ st
      let (_, st) ← look b Γ st
      return (.int, st)
    | .getGlobal g => do
      require (g ∉ sets || (st.at 0).usable) s!"data race: {g} is shared by the whole program, and read here"
      return (.int, st)
    | .setGlobal g e => do
      let (_, st) ← look e Γ st
      require (g ∈ sets && (st.at 0).writable) s!"data race: {g} is shared by the whole program, and written here"
      return (.int, st)
    | .letE x a b => do
      let (a, st) ← look a Γ st
      look b (Γ.put x a) st
    | .seq a b => do
      let (_, st) ← look a Γ st
      look b Γ st
    | .ite c a b => do
      let (_, st) ← look c Γ st
      let (a, s) ← look a Γ st
      let (b, s') ← look b Γ st
      let a ← leave st.length a s
      let b ← leave st.length b s'
      let a ← either a b
      return (a, Regions.both st.length s s' ++ [.own])
    | .loop c b => do
      let (_, s) ← look c Γ st
      require (s.take st.length == st) "moved in a loop"
      let (_, s) ← look b Γ s
      require (s.take st.length == st) "moved in a loop"
      return (.int, st)
    | .lam ps b => .ok (.fn ps b (Γ.keep fun x _ => x ∈ b.names), st)
    | .app f xs => do                          -- it is known which fn, so look into it with what goes in here
      let some a := Γ.get f | fail s!"unbound symbol: {f}"
      match a with
      | .data _ _ => fail s!"not a function: {f}"
      | .fn ps b Δ =>
        require (st.all Δ.regions Status.usable) s!"{f} is gone: it was moved, or it uses what is split here"
        let Δ ← pass Γ st ps xs Δ
        let (a, s) ← look b Δ st.lend
        let a ← leave st.length a s
        return (a, st ++ [.own])
    | .call f xs => do
      let some F := P.find f | fail s!"unbound symbol: {f}"
      let Δ ← pass Γ st F.params xs .nil
      let rs := (once Δ.regions).filter (· ≠ 0)
      -- The regions of the caller get the numbers that they have in there: 0, and then those that go in.
      let v : Visit := ⟨f, Δ.rename (0 :: rs).idxOf, (0 :: rs).map st.lend.at⟩
      if V.any v.same then
        if F.lends then return (.data false rs, st) else return (.data true [st.length], st ++ [.own])
      else .error (.visit v)
    | .lanes n i b => do
      let (_, st) ← look n Γ st
      let _ ← look b (Γ.put i .int) st.share
      return (.int, st)
    | .split r size p i b => do
      let (a, st) ← look r Γ st
      let (_, rs) ← a.data!
      let (_, st) ← look size Γ st
      require (st.all rs Status.writable) "data race: this is shared, and split here"
      let _ ← look b ((Γ.put p (.data false [st.length])).put i .int) ((st.lose rs).share ++ [.lent])
      return (.int, st)
    | .spawn xs b => do
      let Δ := Γ.keep fun x a => x ∈ xs || a.regions.isEmpty
      require Δ.owned "cannot go to another thread: a reference"
      require (st.all Δ.regions Status.mine) "cannot go to another thread: what was only lent, or is gone"
      let (a, s) ← look b Δ (st.only Δ.regions)
      let (o, rs) ← a.data!
      require (o && s.all rs Status.mine) "cannot come back from another thread: a reference"
      return (.data true [st.length], st.lose Δ.regions ++ [.own])
    | .join t => do
      let (a, st) ← look t Γ st
      let (o, rs) ← a.data!
      require (o && st.all rs Status.mine) "cannot join: this thread is not ours"
      return (.data true [st.length], st.lose rs ++ [.own])

/-- How deep an expression can be, together with the fns that it calls. -/
abbrev deep := 100

/-- Is this function fine, when it is called like this? -/
def lookInside (P : Program) (V : List Visit) (v : Visit) : M Unit := do
  let some F := P.find v.name | fail s!"unbound symbol: {v.name}"
  let (a, st) ← look P P.sets V deep F.body v.scope v.regions
  let (o, rs) ← a.data!
  if F.lends then require (rs.all fun r => 0 < r && r < v.regions.length) "this gives a reference to what it made itself"
  else require (o && rs.all fun r => v.regions.length ≤ r && st.at r = .own) "this gives a reference, or what is gone"

/-- `main` and all visits are fine, if those visits are all that there are. -/
def lookAll (P : Program) (V : List Visit) : M Unit := do
  let _ ← look P P.sets V deep P.main .nil [.lent]
  V.forM (lookInside P V)

/-- Begin with `main`, and add each visit that turns out to be needed. -/
def checkFrom (P : Program) : Nat → List Visit → Except String Unit
  | 0, _ => .error "too many different calls"
  | fuel + 1, V =>
    match lookAll P V with
    | .ok () => .ok ()
    | .error (.error message) => .error message
    | .error (.visit v) => checkFrom P fuel (v :: V)

def check (P : Program) : Except String Unit := checkFrom P 100 []

/-! ## The machine

First a program becomes a tree of steps, `Proc`, that says what a thread does to memory and to other threads. Then all
threads take their steps, in any order. -/

/-- The name of a thread: which child it is, then which child its parent is, and so on. The first is []. -/
abbrev Tid := List Nat

/-- An array: a global, or the k-th thing that thread t made. So an array has the same name in whatever order the threads
run. Nothing in the language can look at a name. -/
inductive Addr | global (g : String) | at (t : Tid) (k : Nat)
  deriving DecidableEq, Repr

mutual
inductive Val
  | int (n : Int)
  | ref (a : Addr) (lo len : Nat)             -- the array a, or a part of it
  | thread (t : Tid)
  | fn (ps : List String) (b : Expr) (ρ : Env)
inductive Env
  | nil
  | cons (x : String) (v : Val) (ρ : Env)
end

def Env.get (x : String) : Env → Option Val
  | .nil => none
  | .cons y v ρ => if y = x then some v else ρ.get x

inductive Proc
  | halt                                      -- never goes on: an index outside an array, or out of fuel
  | done (v : Val)
  | read (a : Addr) (j : Nat) (k : Int → Proc)
  | write (a : Addr) (j : Nat) (n : Int) (k : Proc)
  | alloc (xs : List Int) (k : Addr → Proc)
  | spawn (p : Proc) (k : Tid → Proc)
  | join (t : Tid) (k : Val → Proc)
  | par (n : Nat) (ps : Nat → Proc) (k : Proc)  -- start n threads, and go on when all of them are done

def Proc.bind : Proc → (Val → Proc) → Proc
  | halt, _ => halt
  | done v, f => f v
  | read a j k, f => read a j fun n => (k n).bind f
  | write a j n k, f => write a j n (k.bind f)
  | alloc xs k, f => alloc xs fun a => (k a).bind f
  | spawn p k, f => spawn p fun t => (k t).bind f
  | join t k, f => join t fun v => (k v).bind f
  | par n ps k, f => par n ps (k.bind f)

def Val.int? : Val → Option Int | .int n => some n | _ => none
/-- The cell with element i of an array or a part. -/
def Val.cell? : Val → Val → Option (Addr × Nat)
  | .ref a lo len, .int i => if 0 ≤ i ∧ i.toNat < len then some (a, lo + i.toNat) else none
  | _, _ => none
def Val.part? : Val → Val → Val → Option Val
  | .ref a lo len, .int i, .int n =>
    if 0 ≤ i ∧ 0 ≤ n ∧ i.toNat + n.toNat ≤ len then some (.ref a (lo + i.toNat) n.toNat) else none
  | _, _, _ => none
/-- `Proc.halt` if there is nothing. -/
def orHalt : Option α → (α → Proc) → Proc
  | some a, k => k a
  | none, _ => .halt

def readAll (a : Addr) (lo : Nat) (k : List Int → Proc) : Nat → List Int → Proc
  | 0, xs => k xs
  | n + 1, xs => .read a lo fun x => readAll a (lo + 1) k n (xs ++ [x])

def bindAll (ρ : Env) : List String → List String → Env → Option Env
  | [], [], σ => some σ
  | p :: ps, x :: xs, σ => (ρ.get x).bind fun v => bindAll ρ ps xs (.cons p v σ)
  | _, _, _ => none

def bit (b : Bool) : Val := .int (if b then 1 else 0)

/-- What `e` does. Note that a thread gets all of the names, whatever the checker says that it takes along. -/
def run (P : Program) : Nat → Expr → Env → Proc
  | 0, _, _ => .halt
  | fuel + 1, e, ρ =>
    let run := run P fuel
    match e with
    | .num n => .done (.int n)
    | .var x | .move x => orHalt (ρ.get x) .done
    | .arr xs => .alloc xs fun a => .done (.ref a 0 xs.length)
    | .copy r => (run r ρ).bind fun
      | .ref a lo len => readAll a lo (fun xs => .alloc xs fun b => .done (.ref b 0 len)) len []
      | _ => .halt
    | .len r => (run r ρ).bind fun
      | .ref _ _ len => .done (.int len)
      | _ => .halt
    | .get r i => (run r ρ).bind fun r => (run i ρ).bind fun i =>
      orHalt (r.cell? i) fun c => .read c.1 c.2 fun n => .done (.int n)
    | .set r i e => (run r ρ).bind fun r => (run i ρ).bind fun i => (run e ρ).bind fun v =>
      orHalt (r.cell? i) fun c => orHalt v.int? fun n => .write c.1 c.2 n (.done (.int 0))
    | .part r i n => (run r ρ).bind fun r => (run i ρ).bind fun i => (run n ρ).bind fun n => orHalt (r.part? i n) .done
    | .add a b => (run a ρ).bind fun a => (run b ρ).bind fun b =>
      orHalt a.int? fun a => orHalt b.int? fun b => .done (.int (a + b))
    | .lt a b => (run a ρ).bind fun a => (run b ρ).bind fun b =>
      orHalt a.int? fun a => orHalt b.int? fun b => .done (bit (a < b))
    | .getGlobal g => .read (.global g) 0 fun n => .done (.int n)
    | .setGlobal g e => (run e ρ).bind fun v => orHalt v.int? fun n => .write (.global g) 0 n (.done (.int 0))
    | .letE x a b => (run a ρ).bind fun v => run b (.cons x v ρ)
    | .seq a b => (run a ρ).bind fun _ => run b ρ
    | .ite c a b => (run c ρ).bind fun v => orHalt v.int? fun n => run (if n = 0 then b else a) ρ
    | .loop c b => (run c ρ).bind fun v => orHalt v.int? fun n =>
      if n = 0 then .done (.int 0) else (run b ρ).bind fun _ => run (.loop c b) ρ
    | .lam ps b => .done (.fn ps b ρ)
    | .app f xs =>
      match ρ.get f with
      | some (.fn ps b σ) => orHalt (bindAll ρ ps xs σ) (run b)
      | _ => .halt
    | .call f xs => orHalt (P.find f) fun F => orHalt (bindAll ρ F.params xs .nil) (run F.body)
    | .lanes n i b => (run n ρ).bind fun v => orHalt v.int? fun n =>
      .par n.toNat (fun lane => (run b (.cons i (.int lane) ρ)).bind fun _ => .done (.int 0)) (.done (.int 0))
    | .split r size p i b => (run r ρ).bind fun r => (run size ρ).bind fun size =>
      match r, size with
      | .ref a lo len, .int size =>
        if size.toNat = 0 then .halt
        else .par ((len + (size.toNat - 1)) / size.toNat) (fun lane =>
          (run b (.cons i (.int lane) (.cons p (.ref a (lo + lane * size.toNat) (min size.toNat (len - lane * size.toNat))) ρ))).bind
            fun _ => .done (.int 0)) (.done (.int 0))
      | _, _ => .halt
    | .spawn _ b => .spawn (run b ρ) fun t => .done (.thread t)
    | .join t => (run t ρ).bind fun
      | .thread t => .join t .done
      | _ => .halt

/-- A thread that is there. `next` is the number for the next thing that it makes: an array, or another thread. -/
inductive Thread
  | running (next : Nat) (p : Proc)
  | waiting (next first n : Nat) (k : Proc)   -- for its children first, first + 1, ... : n of them

structure State where
  heap : Addr → List Int
  threads : Tid → Option Thread

inductive Event
  | read (t : Tid) (a : Addr) (j : Nat)
  | write (t : Tid) (a : Addr) (j : Nat)
  | alloc (t : Tid) (a : Addr)                -- this writes all of the new array
  | start (t : Tid) (first n : Nat)           -- of its children first, first + 1, ...
  | join (t u : Tid)                          -- u is done, and t knows
  | joinAll (t : Tid) (first n : Nat)

/-- What a step does to the heap. -/
inductive Effect
  | nothing | write (a : Addr) (j : Nat) (n : Int) | alloc (a : Addr) (xs : List Int)

structure Step where
  event : Event
  self : Thread
  effect : Effect := .nothing
  first : Nat := 0
  n : Nat := 0
  children : Nat → Proc := fun _ => .halt

def isDone : Option Thread → Bool
  | some (.running _ (.done _)) => true
  | _ => false

/-- The step that thread t can take now, if there is one. -/
def State.step (c : State) (t : Tid) : Option Step :=
  match c.threads t with
  | some (.running m (.read a j k)) => (c.heap a)[j]?.map fun n => { event := .read t a j, self := .running m (k n) }
  | some (.running m (.write a j n k)) =>
    if j < (c.heap a).length then some { event := .write t a j, self := .running m k, effect := .write a j n } else none
  | some (.running m (.alloc xs k)) =>
    some { event := .alloc t (.at t m), self := .running (m + 1) (k (.at t m)), effect := .alloc (.at t m) xs }
  | some (.running m (.spawn p k)) =>
    some { event := .start t m 1, self := .running (m + 1) (k (m :: t)), first := m, n := 1, children := fun _ => p }
  | some (.running m (.join u k)) =>
    match c.threads u with
    | some (.running _ (.done v)) => some { event := .join t u, self := .running m (k v) }
    | _ => none
  | some (.running m (.par n ps k)) =>
    some { event := .start t m n, self := .waiting (m + n) m n k, first := m, n := n, children := ps }
  | some (.waiting m f n k) =>
    if (List.range n).all fun i => isDone (c.threads ((f + i) :: t))
    then some { event := .joinAll t f n, self := .running m k } else none
  | _ => none

def Effect.on (h : Addr → List Int) : Effect → Addr → List Int
  | .nothing, b => h b
  | .write a j n, b => if b = a then (h b).set j n else h b
  | .alloc a xs, b => if b = a then xs else h b

/-- `f i` for child m + i of t, for each i below n, and `other` for everyone else. -/
def forChildren (t : Tid) (m n : Nat) (f : Nat → α) (other : Tid → α) : Tid → α
  | [] => other []
  | j :: s => if s = t ∧ m ≤ j ∧ j < m + n then f (j - m) else other (j :: s)

def State.after (c : State) (t : Tid) (s : Step) : State where
  heap := s.effect.on c.heap
  threads := fun u => if u = t then some s.self
    else forChildren t s.first s.n (fun i => some (.running 0 (s.children i))) c.threads u

/-- All globals are 0, and there is one thread, that runs `main`. -/
def start (P : Program) (fuel : Nat) : State where
  heap | .global _ => [0] | .at _ _ => []
  threads | [] => some (.running 0 (run P fuel P.main .nil)) | _ => none

/-- From state c the threads can take steps to state d, in this order. `tr` says what happened. -/
inductive Runs (c : State) : List Event → State → Prop
  | nil : Runs c [] c
  | step : Runs c tr d → d.step t = some s → Runs c (tr ++ [s.event]) (d.after t s)

/-! ## Data races -/

def Event.by : Event → Tid
  | read t _ _ | write t _ _ | alloc t _ | start t _ _ | join t _ | joinAll t _ _ => t
def Event.writes : Event → Addr → Nat → Prop
  | write _ a j, b, i => a = b ∧ j = i
  | alloc _ a, b, _ => a = b
  | _, _, _ => False
def Event.touches : Event → Addr → Nat → Prop
  | read _ a j, b, i => a = b ∧ j = i
  | e, b, i => e.writes b i
def Event.starts : Event → Tid → Prop
  | start t f n, u => ∃ i, i < n ∧ u = (f + i) :: t
  | _, _ => False
def Event.joins : Event → Tid → Prop
  | join _ u', u => u' = u
  | joinAll t f n, u => ∃ i, i < n ∧ u = (f + i) :: t
  | _, _ => False

/-- e is a step of thread u, or starts it. -/
def Event.begins (e : Event) (u : Tid) : Prop := e.by = u ∨ e.starts u
/-- e is a step of thread u, or waited for its end. -/
def Event.ends (e : Event) (u : Tid) : Prop := e.by = u ∨ e.joins u

/-- What happened at place i of this order had to happen before what is at place j, in whatever order the threads run:
the steps of one thread come after what started it, in their own order, and before what waited for it. -/
inductive Before (tr : List Event) : Nat → Nat → Prop
  | thread : i < j → tr[i]? = some e → tr[j]? = some f → e.begins u → f.ends u → Before tr i j
  | trans : Before tr i j → Before tr j k → Before tr i k

/-- Two threads touch the same cell, one of them writes there, and nothing says which is first. -/
def Race (tr : List Event) : Prop :=
  ∃ i j e f a k, tr[i]? = some e ∧ tr[j]? = some f ∧ e.by ≠ f.by ∧
    ((e.writes a k ∧ f.touches a k) ∨ (e.touches a k ∧ f.writes a k)) ∧ ¬ Before tr i j ∧ ¬ Before tr j i

/-! ## The proof: what a thread may touch

`Safe p` is about a tree of steps alone, and says that it stays within what it may use:

* `w` is what the thread owns: cells and threads that it can join. That changes on the way.
* `l` it can write to as long as it lives, but it cannot give it away.
* `r` it can only read, as can others.

A cell of a global that nobody ever sets can be read by everyone. -/

/-- What can belong to a thread. -/
inductive Thing | cell (a : Addr) (j : Nat) | handle (t : Tid)
abbrev Things := Thing → Prop

def Val.things : Val → Things
  | .ref a lo len, .cell b j => a = b ∧ lo ≤ j ∧ j < lo + len
  | .thread t, .handle u => t = u
  | _, _ => False
def Val.isData : Val → Prop | .fn _ _ _ => False | _ => True

def fixed (sets : List String) : Things
  | .cell (.global g) _ => g ∉ sets
  | _ => False
def block (a : Addr) : Things | .cell b _ => b = a | _ => False
def none' : Things := fun _ => False

/-- What every thread that can be joined leaves behind: a value, and all that it leads to. -/
def leaves : Val → Things → Prop := fun v w => v.isData ∧ ∀ x, v.things x → w x

def Safe (sets : List String) : Proc → (Val → Things → Prop) → Things → Things → Things → Prop
  | .halt, _, _, _, _ => True
  | .done v, Q, w, _, _ => Q v w
  | .read a j k, Q, w, l, r =>
    (w (.cell a j) ∨ l (.cell a j) ∨ r (.cell a j) ∨ fixed sets (.cell a j)) ∧ ∀ n, Safe sets (k n) Q w l r
  | .write a j _ k, Q, w, l, r => (w (.cell a j) ∨ l (.cell a j)) ∧ Safe sets k Q w l r
  | .alloc _ k, Q, w, l, r =>
    ∀ t m, (∀ j, ¬ w (.cell (.at t m) j) ∧ ¬ l (.cell (.at t m) j) ∧ ¬ r (.cell (.at t m) j)) →
      Safe sets (k (.at t m)) Q (fun x => w x ∨ block (.at t m) x) l r
  | .spawn p k, Q, w, l, r =>
    ∃ v : Things, (∀ x, v x → w x) ∧ Safe sets p leaves v none' none' ∧
      ∀ t, ¬ w (.handle t) → ¬ l (.handle t) → ¬ r (.handle t) →
        Safe sets (k t) Q (fun x => (w x ∧ ¬ v x) ∨ x = .handle t) l r
  | .join t k, Q, w, l, r =>
    w (.handle t) ∧ ∀ v, v.isData → (∀ x, v.things x → ¬ w x ∧ ¬ l x ∧ ¬ r x) →
      Safe sets (k v) Q (fun x => (w x ∧ x ≠ .handle t) ∨ v.things x) l r
  | .par n ps k, Q, w, l, r =>
    ∃ ls rs : Nat → Things,
      (∀ i x, i < n → ls i x → w x ∨ l x) ∧
      (∀ i x, i < n → rs i x → w x ∨ l x ∨ r x) ∧
      (∀ i j x, i < n → j < n → i ≠ j → ls i x → ¬ ls j x ∧ ¬ rs j x) ∧
      (∀ i, i < n → Safe sets (ps i) leaves none' (ls i) (rs i)) ∧ Safe sets k Q w l r

theorem Safe.bind {sets p Q Q' f w l r} (h : Safe sets p Q w l r)
    (hf : ∀ v w, Q v w → Safe sets (f v) Q' w l r) : Safe sets (p.bind f) Q' w l r := by
  induction p generalizing w with
  | halt => trivial
  | done v => exact hf v w h
  | read a j k ih => exact ⟨h.1, fun n => ih n (h.2 n)⟩
  | write a j n k ih => exact ⟨h.1, ih h.2⟩
  | alloc xs k ih => exact fun t m hf' => ih _ (h t m hf')
  | spawn p k _ ih =>
    obtain ⟨v, h1, h2, h3⟩ := h
    exact ⟨v, h1, h2, fun t a b c => ih t (h3 t a b c)⟩
  | join t k ih => exact ⟨h.1, fun v a b => ih v (h.2 v a b)⟩
  | par n ps k _ ih =>
    obtain ⟨ls, rs, h1, h2, h3, h4, h5⟩ := h
    exact ⟨ls, rs, h1, h2, h3, h4, ih h5⟩

theorem Safe.mono {sets p Q Q' w l r} (h : Safe sets p Q w l r)
    (hq : ∀ v w, Q v w → Q' v w) : Safe sets p Q' w l r := by
  induction p generalizing w with
  | halt => trivial
  | done v => exact hq v w h
  | read a j k ih => exact ⟨h.1, fun n => ih n (h.2 n)⟩
  | write a j n k ih => exact ⟨h.1, ih h.2⟩
  | alloc xs k ih => exact fun t m hf' => ih _ (h t m hf')
  | spawn p k _ ih =>
    obtain ⟨v, h1, h2, h3⟩ := h
    exact ⟨v, h1, h2, fun t a b c => ih t (h3 t a b c)⟩
  | join t k ih => exact ⟨h.1, fun v a b => ih v (h.2 v a b)⟩
  | par n ps k _ ih =>
    obtain ⟨ls, rs, h1, h2, h3, h4, h5⟩ := h
    exact ⟨ls, rs, h1, h2, h3, h4, ih h5⟩

theorem Safe.orHalt {sets Q w l r} {o : Option α} {k : α → Proc}
    (h : ∀ a, o = some a → Safe sets (k a) Q w l r) : Safe sets (orHalt o k) Q w l r := by
  cases o with
  | none => trivial
  | some a => exact h a rfl

/-! ### What the checker knows, and what is -/

/-- `I` says which cells and threads each region has. -/
abbrev Regions.Is := Nat → Things

mutual
def Rel (I : Regions.Is) : Known → Val → Prop
  | .data _ rs, v => v.isData ∧ ∀ x, v.things x → ∃ r, r ∈ rs ∧ I r x
  | .fn ps b Δ, v => ∃ ρ, v = .fn ps b ρ ∧ RelAll I Δ ρ
def RelAll (I : Regions.Is) : Scope → Env → Prop
  | .nil, _ => True
  | .cons x a Δ, ρ => (∃ v, ρ.get x = some v ∧ Rel I a v) ∧ RelAll I Δ ρ
end

mutual
theorem Rel.rename {I I' m} : ∀ {a v}, (∀ r, r ∈ Known.regions a → ∀ x, I r x → I' (m r) x) → Rel I a v → Rel I' (a.rename m) v
  | .data _ rs, v, h, hr => by
    refine ⟨hr.1, fun x hx => ?_⟩
    obtain ⟨r, h1, h2⟩ := hr.2 x hx
    exact ⟨m r, List.mem_map_of_mem h1, h r h1 x h2⟩
  | .fn ps b Δ, v, h, hr => by
    obtain ⟨ρ, h1, h2⟩ := hr
    exact ⟨ρ, h1, RelAll.rename h h2⟩
theorem RelAll.rename {I I' m} : ∀ {Δ ρ}, (∀ r, r ∈ Scope.regions Δ → ∀ x, I r x → I' (m r) x) → RelAll I Δ ρ → RelAll I' (Δ.rename m) ρ
  | .nil, _, _, _ => trivial
  | .cons x a Δ, ρ, h, hr => by
    obtain ⟨⟨v, h1, h2⟩, h3⟩ := hr
    exact ⟨⟨v, h1, Rel.rename (fun r hr => h r (List.mem_append_left _ hr)) h2⟩, RelAll.rename (fun r hr => h r (List.mem_append_right _ hr)) h3⟩
end

mutual
theorem Rel.mono {I I'} : ∀ {a v}, (∀ r, r ∈ Known.regions a → ∀ x, I r x → I' r x) → Rel I a v → Rel I' a v
  | .data _ rs, v, h, hr => by
    refine ⟨hr.1, fun x hx => ?_⟩
    obtain ⟨r, h1, h2⟩ := hr.2 x hx
    exact ⟨r, h1, h r h1 x h2⟩
  | .fn ps b Δ, v, h, hr => by
    obtain ⟨ρ, h1, h2⟩ := hr
    exact ⟨ρ, h1, RelAll.mono h h2⟩
theorem RelAll.mono {I I'} : ∀ {Δ ρ}, (∀ r, r ∈ Scope.regions Δ → ∀ x, I r x → I' r x) → RelAll I Δ ρ → RelAll I' Δ ρ
  | .nil, _, _, _ => trivial
  | .cons x a Δ, ρ, h, hr => by
    obtain ⟨⟨v, h1, h2⟩, h3⟩ := hr
    exact ⟨⟨v, h1, Rel.mono (fun r hr => h r (List.mem_append_left _ hr)) h2⟩, RelAll.mono (fun r hr => h r (List.mem_append_right _ hr)) h3⟩
end

mutual
theorem Known.regions_rename {m} : ∀ a : Known, (a.rename m).regions = a.regions.map m
  | .data _ _ => rfl
  | .fn _ _ Δ => Scope.regions_rename Δ
theorem Scope.regions_rename {m} : ∀ Δ : Scope, (Δ.rename m).regions = Δ.regions.map m
  | .nil => rfl
  | .cons x a Δ => by simp [Scope.rename, Scope.regions, Known.regions_rename a, Scope.regions_rename Δ]
end

mutual
theorem Known.beq_eq : ∀ {a b : Known}, a.beq b = true → a = b
  | .data _ _, .data _ _, h => by simp [Known.beq] at h; simp [h]
  | .fn _ _ Δ, .fn _ _ Δ', h => by
    simp [Known.beq] at h; have := Scope.beq_eq h.2; simp [h, this]
  | .data _ _, .fn _ _ _, h => by simp [Known.beq] at h
  | .fn _ _ _, .data _ _, h => by simp [Known.beq] at h
theorem Scope.beq_eq : ∀ {a b : Scope}, a.beq b = true → a = b
  | .nil, .nil, _ => rfl
  | .cons _ a Γ, .cons _ b Γ', h => by
    simp [Scope.beq] at h; have := Scope.beq_eq h.2; have := Known.beq_eq h.1.2; simp [*]
  | .nil, .cons _ _ _, h => by simp [Scope.beq] at h
  | .cons _ _ _, .nil, h => by simp [Scope.beq] at h
end

theorem Known.regions_lend : ∀ a : Known, a.lend.regions = a.regions
  | .data _ _ => rfl
  | .fn _ _ _ => rfl
theorem Rel.lend {I v} : ∀ {a : Known}, Rel I a v → Rel I a.lend v
  | .data _ _, h => h
  | .fn _ _ _, h => h

theorem RelAll.get {I ρ x a} : ∀ {Γ : Scope}, RelAll I Γ ρ → Γ.get x = some a → ∃ v, ρ.get x = some v ∧ Rel I a v
  | .nil, _, h => by simp [Scope.get] at h
  | .cons y b Γ, hr, h => by
    simp only [Scope.get] at h
    split at h
    · next e => subst e; cases h; exact hr.1
    · exact RelAll.get hr.2 h
theorem Scope.get_regions {x a} : ∀ {Γ : Scope}, Γ.get x = some a → ∀ r, r ∈ a.regions → r ∈ Γ.regions
  | .nil, h => by simp [Scope.get] at h
  | .cons y b Γ, h => by
    simp only [Scope.get] at h
    intro r hr
    split at h
    · cases h; exact List.mem_append_left _ hr
    · exact List.mem_append_right _ (Scope.get_regions h r hr)

theorem RelAll.keep {I ρ p} : ∀ {Γ : Scope}, RelAll I Γ ρ → RelAll I (Γ.keep p) ρ
  | .nil, _ => trivial
  | .cons y b Γ, h => by
    simp only [Scope.keep]; split
    · exact ⟨h.1, RelAll.keep h.2⟩
    · exact RelAll.keep h.2
theorem Scope.keep_regions {p r} : ∀ {Γ : Scope}, r ∈ (Γ.keep p).regions → r ∈ Γ.regions
  | .nil, h => h
  | .cons y b Γ, h => by
    simp only [Scope.keep] at h
    split at h
    · rcases List.mem_append.1 h with h | h
      · exact List.mem_append_left _ h
      · exact List.mem_append_right _ (Scope.keep_regions h)
    · exact List.mem_append_right _ (Scope.keep_regions h)

theorem RelAll.other {I x v ρ} : ∀ {Γ : Scope}, RelAll I Γ ρ → RelAll I (Γ.keep fun y _ => y ≠ x) (.cons x v ρ)
  | .nil, _ => trivial
  | .cons y b Γ, h => by
    simp only [Scope.keep]; split
    · next hy =>
      refine ⟨?_, RelAll.other h.2⟩
      obtain ⟨v', h1, h2⟩ := h.1
      refine ⟨v', ?_, h2⟩
      have : x ≠ y := fun e => by simp [e] at hy
      simp [Env.get, this, h1]
    · exact RelAll.other h.2
theorem RelAll.put {I x a v ρ} {Γ : Scope} (h : RelAll I Γ ρ) (hv : Rel I a v) : RelAll I (Γ.put x a) (.cons x v ρ) :=
  ⟨⟨v, by simp [Env.get], hv⟩, RelAll.other h⟩
theorem Scope.put_regions {x a r} {Γ : Scope} (h : r ∈ (Γ.put x a).regions) : r ∈ a.regions ∨ r ∈ Γ.regions := by
  rcases List.mem_append.1 h with h | h
  · exact .inl h
  · exact .inr (Scope.keep_regions h)

/-! ### Regions -/

theorem at_append (st : Regions) (s : Status) (r : Nat) :
    Regions.at (st ++ [s]) r = if r = st.length then s else st.at r := by
  simp only [Regions.at, List.getD_eq_getElem?_getD]
  split
  · next h => subst h; simp
  · next h =>
    by_cases h' : r < st.length
    · rw [List.getElem?_append_left h']
    · rw [List.getElem?_eq_none (by simp; omega), List.getElem?_eq_none (by omega)]
theorem at_big {st : Regions} {r : Nat} (h : st.length ≤ r) : st.at r = .gone := by
  simp [Regions.at, List.getElem?_eq_none h]
theorem at_small {st : Regions} {r : Nat} (h : st.at r ≠ .gone) : r < st.length := by
  apply Classical.byContradiction; intro h'; exact h (at_big (by omega))
theorem at_share (st : Regions) (r : Nat) : st.share.at r = if st.at r = .gone then .gone else .shared := by
  simp only [Regions.at, Regions.share, List.getD_eq_getElem?_getD, List.getElem?_map]
  cases st[r]? <;> simp
theorem at_lend (st : Regions) (r : Nat) : st.lend.at r = if st.at r = .own then .lent else st.at r := by
  simp only [Regions.at, Regions.lend, List.getD_eq_getElem?_getD, List.getElem?_map]
  cases st[r]? <;> simp
theorem at_lose (st : Regions) (rs) (r : Nat) : (st.lose rs).at r = if r ∈ rs then .gone else st.at r := by
  simp only [Regions.at, Regions.lose, List.getD_eq_getElem?_getD, List.getElem?_mapIdx]
  cases st[r]? <;> simp
theorem at_only (st : Regions) (rs) (r : Nat) : (st.only rs).at r = if r ∈ rs then st.at r else .gone := by
  simp only [Regions.at, Regions.only, List.getD_eq_getElem?_getD, List.getElem?_mapIdx]
  cases st[r]? <;> simp
theorem at_both (a b : Regions) (n r : Nat) :
    (Regions.both n a b).at r = if r < n ∧ a.at r = b.at r then a.at r else .gone := by
  by_cases h : r < n
  · simp [Regions.both, Regions.at, h]
  · simp [Regions.both, Regions.at, h]
theorem at_take {a st : Regions} (h : a.take st.length = st) {r : Nat} (hr : r < st.length) : a.at r = st.at r := by
  have : (a.take st.length)[r]? = a[r]? := by simp [hr]
  simp only [Regions.at, List.getD_eq_getElem?_getD]
  rw [← this, h]
@[simp] theorem len_share (st : Regions) : st.share.length = st.length := by simp [Regions.share]
@[simp] theorem len_lend (st : Regions) : st.lend.length = st.length := by simp [Regions.lend]
@[simp] theorem len_lose (st : Regions) (rs) : (st.lose rs).length = st.length := by simp [Regions.lose]
@[simp] theorem len_only (st : Regions) (rs) : (st.only rs).length = st.length := by simp [Regions.only]
@[simp] theorem len_both (a b n) : (Regions.both n a b).length = n := by simp [Regions.both]

theorem all_iff {st : Regions} {rs p} : st.all rs p = true ↔ ∀ r, r ∈ rs → p (st.at r) = true := by
  simp [Regions.all]
theorem mine_iff {s : Status} : s.mine = true ↔ s = .own := by simp [Status.mine]
theorem usable_iff {s : Status} : s.usable = true ↔ s ≠ .gone := by simp [Status.usable]
theorem writable_iff {s : Status} : s.writable = true ↔ s = .own ∨ s = .lent := by simp [Status.writable]

/-- What the checker holds for true. `F` is what whoever called this keeps: owned by the thread, and not to be given away. -/
structure Holds (sets : List String) (I : Regions.Is) (st : Regions) (F w l r : Things) : Prop where
  own : ∀ {s x}, st.at s = .own → I s x → w x ∧ ¬ F x ∧ ¬ l x ∧ ¬ r x
  lent : ∀ {s x}, st.at s = .lent → I s x → F x ∨ l x
  shared : ∀ {s x}, st.at s = .shared → I s x → F x ∨ l x ∨ r x
  kept : ∀ {x}, F x → w x
  apart : ∀ {s s' x}, s ≠ s' → st.at s ≠ .gone → st.at s' ≠ .gone → I s x → ¬ I s' x
  globals : ∀ {g}, g ∈ sets → I 0 (.cell (.global g) 0)
  first : 0 < st.length

theorem Holds.reads {sets I st F w l r} (h : Holds sets I st F w l r) {s x} (hs : st.at s ≠ .gone) (hx : I s x) :
    w x ∨ l x ∨ r x := by
  cases e : st.at s with
  | own => exact .inl (h.own e hx).1
  | lent => rcases h.lent e hx with h' | h'; exact .inl (h.kept h'); exact .inr (.inl h')
  | shared => rcases h.shared e hx with h' | h' | h'; exact .inl (h.kept h'); exact .inr (.inl h'); exact .inr (.inr h')
  | gone => exact absurd e hs
theorem Holds.writes {sets I st F w l r} (h : Holds sets I st F w l r) {s x} (hs : st.at s = .own ∨ st.at s = .lent) (hx : I s x) :
    w x ∨ l x := by
  rcases hs with e | e
  · exact .inl (h.own e hx).1
  · rcases h.lent e hx with h' | h'; exact .inl (h.kept h'); exact .inr h'

def Below (n : Nat) (rs : List Nat) : Prop := ∀ r, r ∈ rs → r < n

/-- After an expression: its value and the regions are what the checker says, and the regions from before are the same. -/
def After (sets : List String) (I : Regions.Is) (st st' : Regions) (a : Known) (F l r : Things) (v : Val) (w : Things) : Prop :=
  ∃ I', (∀ s, s < st.length → I' s = I s) ∧ st.length ≤ st'.length ∧ Below st'.length a.regions ∧
    Holds sets I' st' F w l r ∧ Rel I' a v

theorem After.next {sets I I' st st₁ st₂ a F l r v w} (h : After sets I' st₁ st₂ a F l r v w)
    (hI : ∀ s, s < st.length → I' s = I s) (hn : st.length ≤ st₁.length) : After sets I st st₂ a F l r v w := by
  obtain ⟨J, h1, h2, h3⟩ := h
  exact ⟨J, fun s hs => (h1 s (by omega)).trans (hI s hs), by omega, h3⟩

theorem RelAll.old {I I' Γ ρ} {n} (h : RelAll I Γ ρ) (hb : Below n (Scope.regions Γ)) (hI : ∀ s, s < n → I' s = I s) :
    RelAll I' Γ ρ := RelAll.mono (fun r hr x hx => by rw [hI r (hb r hr)]; exact hx) h
theorem Rel.old {I I' a v} {n} (h : Rel I a v) (hb : Below n (Known.regions a)) (hI : ∀ s, s < n → I' s = I s) :
    Rel I' a v := Rel.mono (fun r hr x hx => by rw [hI r (hb r hr)]; exact hx) h

/-- The regions with one more. -/
def plus (I : Regions.Is) (n : Nat) (X : Things) : Regions.Is := fun s => if s = n then X else I s
theorem plus_new (I n X) : plus I n X n = X := by simp [plus]
theorem plus_old {I n X s} (h : s < n) : plus I n X s = I s := by simp [plus]; intro; omega

/-- All that the thread owned when it called something. That call can use it, and leaves it there. -/
def lentOut (I : Regions.Is) (st : Regions) (F : Things) : Things := fun x => F x ∨ ∃ s, st.at s = .own ∧ I s x

section
variable {sets : List String} {I : Regions.Is} {st : Regions} {F w l r : Things}

theorem Holds.out (h : Holds sets I st F w l r) {x} (hx : lentOut I st F x) : w x := by
  rcases hx with hx | ⟨s, h1, h2⟩
  · exact h.kept hx
  · exact (h.own h1 h2).1

theorem Holds.toLend (h : Holds sets I st F w l r) : Holds sets I st.lend (lentOut I st F) w l r where
  own hs _ := by rw [at_lend] at hs; split at hs <;> simp_all
  lent {s x} hs hx := by
    rw [at_lend] at hs; split at hs
    · next e => exact .inl (.inr ⟨s, e, hx⟩)
    · rcases h.lent hs hx with h' | h'; exact .inl (.inl h'); exact .inr h'
  shared {s x} hs hx := by
    rw [at_lend] at hs; split at hs
    · simp at hs
    · exact (h.shared hs hx).imp_left .inl
  kept := h.out
  apart hn h1 h2 := h.apart hn (by rw [at_lend] at h1; split at h1 <;> simp_all) (by rw [at_lend] at h2; split at h2 <;> simp_all)
  globals := h.globals
  first := by simpa using h.first

/-- A call is done, and gave nothing new. -/
theorem Holds.back (h : Holds sets I st F w l r) {w' : Things} (hw : ∀ x, lentOut I st F x → w' x) :
    Holds sets I st F w' l r where
  own {s x} hs hx := ⟨hw x (.inr ⟨s, hs, hx⟩), (h.own hs hx).2⟩
  lent := h.lent
  shared := h.shared
  kept hx := hw _ (.inl hx)
  apart := h.apart
  globals := h.globals
  first := h.first

/-- One more region, of things that nobody had. `M` are regions that we lose for it. -/
theorem Holds.swap (h : Holds sets I st F w l r) {w' X : Things} (M : List Nat) (hM : ∀ s, s ∈ M → st.at s = .own)
    (hw : ∀ x, w x → (∀ s, s ∈ M → ¬ I s x) → w' x)
    (hX : ∀ x, X x → w' x ∧ ¬ F x ∧ ¬ l x ∧ ¬ r x)
    (hd : ∀ x s, X x → s ∉ M → st.at s ≠ .gone → ¬ I s x) :
    Holds sets (plus I st.length X) (st.lose M ++ [.own]) F w' l r := by
  have key : ∀ {s}, (Regions.at (st.lose M ++ [.own]) s ≠ .gone) → (s = st.length ∨ (s < st.length ∧ s ∉ M ∧ st.at s ≠ .gone ∧
      Regions.at (st.lose M ++ [.own]) s = st.at s)) := by
    intro s hs
    by_cases e : s = st.length
    · exact .inl e
    · by_cases m : s ∈ M
      · simp [at_append, at_lose, e, m] at hs
      · have e' : Regions.at (st.lose M ++ [.own]) s = st.at s := by simp [at_append, at_lose, e, m]
        rw [e'] at hs; exact .inr ⟨at_small hs, m, hs, e'⟩
  have out : ∀ {s x}, s ∉ M → st.at s ≠ .gone → I s x → ∀ t, t ∈ M → ¬ I t x := fun hm hg hx t ht =>
    h.apart (s' := t) (fun e => hm (by rw [e]; exact ht)) hg (by rw [hM t ht]; simp) hx
  constructor
  · intro s x hs hx
    rcases key (s := s) (by rw [hs]; simp) with e | ⟨e, m, g, e'⟩
    · subst e; rw [plus_new] at hx; exact hX x hx
    · rw [plus_old e] at hx; rw [e'] at hs
      exact ⟨hw x (h.own hs hx).1 (out m g hx), (h.own hs hx).2⟩
  · intro s x hs hx
    rcases key (s := s) (by rw [hs]; simp) with e | ⟨e, m, g, e'⟩
    · subst e; rw [at_append] at hs; simp at hs
    · rw [plus_old e] at hx; rw [e'] at hs; exact h.lent hs hx
  · intro s x hs hx
    rcases key (s := s) (by rw [hs]; simp) with e | ⟨e, m, g, e'⟩
    · subst e; rw [at_append] at hs; simp at hs
    · rw [plus_old e] at hx; rw [e'] at hs; exact h.shared hs hx
  · intro x hx
    refine hw x (h.kept hx) fun s hs hi => (h.own (hM s hs) hi).2.1 hx
  · intro s s' x hn h1 h2 hx hx'
    rcases key h1 with e | ⟨e, m, g, -⟩ <;> rcases key h2 with e' | ⟨e', m', g', -⟩
    · omega
    · subst e; rw [plus_new] at hx; rw [plus_old e'] at hx'; exact hd x _ hx m' g' hx'
    · subst e'; rw [plus_new] at hx'; rw [plus_old e] at hx; exact hd x _ hx' m g hx
    · rw [plus_old e] at hx; rw [plus_old e'] at hx'; exact h.apart hn g g' hx hx'
  · intro g hg; rw [plus_old h.first]; exact h.globals hg
  · simp

theorem lose_nil (st : Regions) : st.lose [] = st := by
  apply List.ext_getElem? ; intro i; simp [Regions.lose]

/-- A call is done, and gave something of its own. -/
theorem Holds.give (h : Holds sets I st F w l r) {w' X : Things} (hw : ∀ x, lentOut I st F x → w' x)
    (hX : ∀ x, X x → w' x ∧ ¬ lentOut I st F x ∧ ¬ l x ∧ ¬ r x) :
    Holds sets (plus I st.length X) (st ++ [.own]) F w' l r := by
  have h' := h.back hw
  have := h'.swap (w' := w') (X := X) [] (by simp) (fun _ hx _ => hx)
    (fun x hx => ⟨(hX x hx).1, fun hf => (hX x hx).2.1 (.inl hf), (hX x hx).2.2⟩)
    (fun x s hx _ hs hi => by
      obtain ⟨-, h1, h2, h3⟩ := hX x hx
      cases e : st.at s with
      | own => exact h1 (.inr ⟨s, e, hi⟩)
      | lent => rcases h.lent e hi with h' | h'; exact h1 (.inl h'); exact h2 h'
      | shared => rcases h.shared e hi with h' | h' | h'; exact h1 (.inl h'); exact h2 h'; exact h3 h'
      | gone => exact hs e)
  rwa [lose_nil] at this

/-- One more region, of a new array. -/
theorem Holds.new (h : Holds sets I st F w l r) {X : Things} (hX : ∀ x, X x → ¬ w x ∧ ¬ l x ∧ ¬ r x) :
    Holds sets (plus I st.length X) (st ++ [.own]) F (fun x => w x ∨ X x) l r :=
  h.give (fun _ hx => .inl (h.out hx)) fun x hx => ⟨.inr hx, fun h' => (hX x hx).1 (h.out h'), (hX x hx).2⟩

/-- What was made in a scope, and is still ours. -/
def made (J : Regions.Is) (s : Regions) (n : Nat) : Things := fun x => ∃ t, n ≤ t ∧ s.at t = .own ∧ J t x

/-- After an `if`, less is there than after the branch. -/
theorem Holds.shrink {J s} (h : Holds sets J s F w l r) {m : Regions} (h0 : 0 < m.length)
    (hm : ∀ t, m.at t ≠ .gone → m.at t = s.at t) :
    Holds sets (plus J m.length (made J s m.length)) (m ++ [.own]) F w l r := by
  have key : ∀ {t}, (Regions.at (m ++ [.own]) t ≠ .gone) → (t = m.length ∨ (t < m.length ∧ s.at t ≠ .gone ∧
      Regions.at (m ++ [.own]) t = s.at t)) := by
    intro t ht
    rw [at_append] at ht ⊢
    by_cases e : t = m.length
    · exact .inl e
    · simp only [e, ite_false] at ht ⊢; exact .inr ⟨at_small ht, by rw [← hm t ht]; exact ht, hm t ht⟩
  have up : ∀ {t x}, t < m.length → s.at t ≠ .gone → J t x → ¬ made J s m.length x := fun e g hx ⟨t', h1, h2, h3⟩ =>
    h.apart (by omega) g (by rw [h2]; simp) hx h3
  constructor
  · intro t x hs hx
    rcases key (t := t) (by rw [hs]; simp) with e | ⟨e, g, e'⟩
    · subst e; rw [plus_new] at hx; obtain ⟨t', -, h2, h3⟩ := hx; exact h.own h2 h3
    · rw [plus_old e] at hx; rw [e'] at hs; exact h.own hs hx
  · intro t x hs hx
    rcases key (t := t) (by rw [hs]; simp) with e | ⟨e, g, e'⟩
    · subst e; rw [at_append] at hs; simp at hs
    · rw [plus_old e] at hx; rw [e'] at hs; exact h.lent hs hx
  · intro t x hs hx
    rcases key (t := t) (by rw [hs]; simp) with e | ⟨e, g, e'⟩
    · subst e; rw [at_append] at hs; simp at hs
    · rw [plus_old e] at hx; rw [e'] at hs; exact h.shared hs hx
  · exact h.kept
  · intro t t' x hn h1 h2 hx hx'
    rcases key h1 with e | ⟨e, g, -⟩ <;> rcases key h2 with e' | ⟨e', g', -⟩
    · omega
    · subst e; rw [plus_new] at hx; rw [plus_old e'] at hx'; exact up e' g' hx' hx
    · subst e'; rw [plus_new] at hx'; rw [plus_old e] at hx; exact up e g hx hx'
    · rw [plus_old e] at hx; rw [plus_old e'] at hx'; exact h.apart hn g g' hx hx'
  · intro g hg; rw [plus_old h0]; exact h.globals hg
  · simp

/-- What was made in the round of a loop is forgotten. -/
theorem Holds.take {J s} (h : Holds sets J s F w l r) (h0 : 0 < st.length) (hs : s.take st.length = st) : Holds sets J st F w l r := by
  have key : ∀ {t}, st.at t ≠ .gone → s.at t = st.at t := fun ht => at_take hs (at_small ht)
  constructor
  · intro t x ht hx; exact h.own (by rw [key (by simp [ht]), ht]) hx
  · intro t x ht hx; exact h.lent (by rw [key (by simp [ht]), ht]) hx
  · intro t x ht hx; exact h.shared (by rw [key (by simp [ht]), ht]) hx
  · exact h.kept
  · intro t t' x hn h1 h2; exact h.apart hn (by rwa [key h1]) (by rwa [key h2])
  · exact h.globals
  · exact h0

/-- A lane has nothing of its own, and can read all that the thread which started it could use. -/
theorem Holds.lane (h : Holds sets I st F w l r) :
    Holds sets I st.share none' none' none' (fun x => w x ∨ l x ∨ r x) := by
  have key : ∀ {s}, st.share.at s ≠ .gone → st.at s ≠ .gone ∧ st.share.at s = .shared := by
    intro s hs; rw [at_share] at hs ⊢; split at hs <;> simp_all
  constructor
  · intro s x hs _; have := (key (s := s) (by simp [hs])).2; simp [hs] at this
  · intro s x hs _; have := (key (s := s) (by simp [hs])).2; simp [hs] at this
  · intro s x hs hx; exact .inr (.inr (h.reads (key (s := s) (by simp [hs])).1 hx))
  · intro x hx; exact hx.elim
  · intro s s' x hn h1 h2; exact h.apart hn (key h1).1 (key h2).1
  · exact h.globals
  · simpa using h.first

/-- A lane of a split can write to its part X, and read all but what is split. -/
theorem Holds.laneOfSplit (h : Holds sets I st F w l r) {X Y : Things} {M : List Nat}
    (hY : ∀ x, Y x → ∃ s, s ∈ M ∧ st.at s ≠ .gone ∧ I s x) (hX : ∀ x, X x → Y x) :
    Holds sets (plus I st.length X) ((st.lose M).share ++ [.lent]) none' none' X (fun x => (w x ∨ l x ∨ r x) ∧ ¬ Y x) := by
  have key : ∀ {s}, (Regions.at ((st.lose M).share ++ [.lent]) s ≠ .gone) → (s = st.length ∨ (s < st.length ∧ s ∉ M ∧
      st.at s ≠ .gone ∧ Regions.at ((st.lose M).share ++ [.lent]) s = .shared)) := by
    intro s hs
    by_cases e : s = st.length
    · exact .inl e
    · by_cases m : s ∈ M
      · simp [at_append, at_share, at_lose, e, m] at hs
      · by_cases g : st.at s = .gone
        · simp [at_append, at_share, at_lose, e, m, g] at hs
        · exact .inr ⟨at_small g, m, g, by simp [at_append, at_share, at_lose, e, m, g]⟩
  have out : ∀ {s x}, s ∉ M → st.at s ≠ .gone → I s x → ¬ Y x := fun hm hg hx hy => by
    obtain ⟨t, h1, h2, h3⟩ := hY _ hy
    exact h.apart (s' := t) (fun e => hm (by rw [e]; exact h1)) hg h2 hx h3
  constructor
  · intro s x hs hx
    rcases key (s := s) (by rw [hs]; simp) with e | ⟨e, m, g, e'⟩
    · subst e; rw [at_append] at hs; simp at hs
    · rw [hs] at e'; simp at e'
  · intro s x hs hx
    rcases key (s := s) (by rw [hs]; simp) with e | ⟨e, m, g, e'⟩
    · subst e; rw [plus_new] at hx; exact .inr hx
    · rw [hs] at e'; simp at e'
  · intro s x hs hx
    rcases key (s := s) (by rw [hs]; simp) with e | ⟨e, m, g, e'⟩
    · subst e; rw [at_append] at hs; simp at hs
    · rw [plus_old e] at hx; exact .inr (.inr ⟨h.reads g hx, out m g hx⟩)
  · intro x hx; exact hx.elim
  · intro s s' x hn h1 h2 hx hx'
    rcases key h1 with e | ⟨e, m, g, -⟩ <;> rcases key h2 with e' | ⟨e', m', g', -⟩
    · omega
    · subst e; rw [plus_new] at hx; rw [plus_old e'] at hx'; exact out m' g' hx' (hX x hx)
    · subst e'; rw [plus_new] at hx'; rw [plus_old e] at hx; exact out m g hx (hX x hx')
    · rw [plus_old e] at hx; rw [plus_old e'] at hx'; exact h.apart hn g g' hx hx'
  · intro g hg; rw [plus_old h.first]; exact h.globals hg
  · simp

/-- A new thread has what was moved to it. -/
theorem Holds.thread (h : Holds sets I st F w l r) {M : List Nat} (hM : ∀ s, s ∈ M → st.at s = .own) :
    Holds sets I (st.only M) none' (fun x => ∃ s, s ∈ M ∧ I s x) none' none' := by
  have key : ∀ {s}, (st.only M).at s ≠ .gone → s ∈ M ∧ (st.only M).at s = .own := by
    intro s hs; rw [at_only] at hs ⊢
    by_cases m : s ∈ M
    · simp [m, hM s m]
    · simp [m] at hs
  constructor
  · intro s x hs hx; exact ⟨⟨s, (key (s := s) (by simp [hs])).1, hx⟩, id, id, id⟩
  · intro s x hs _; have := (key (s := s) (by simp [hs])).2; simp [hs] at this
  · intro s x hs _; have := (key (s := s) (by simp [hs])).2; simp [hs] at this
  · intro x hx; exact hx.elim
  · intro s s' x hn h1 h2; exact h.apart hn (by rw [hM s (key h1).1]; simp) (by rw [hM s' (key h2).1]; simp)
  · exact h.globals
  · simpa using h.first

/-- The regions of a function that is called: `names` says which of the caller they are. -/
def renamed (I : Regions.Is) (names : List Nat) : Regions.Is := fun j x => ∃ s, names[j]? = some s ∧ I s x

theorem at_map (names : List Nat) (f : Nat → Status) (j : Nat) :
    Regions.at (names.map f) j = match names[j]? with | some s => f s | none => .gone := by
  simp only [Regions.at, List.getD_eq_getElem?_getD, List.getElem?_map]
  cases names[j]? <;> rfl

theorem Holds.visit (h : Holds sets I st F w l r) {names : List Nat} (hn : names.Nodup) (h0 : names[0]? = some 0) :
    Holds sets (renamed I names) (names.map st.at) F w l r := by
  have key : ∀ {j s : Nat}, names[j]? = some s → Regions.at (names.map st.at) j = st.at s := by
    intro j s hj; rw [at_map, hj]
  constructor
  · rintro j x hs ⟨s, h1, h2⟩; rw [key h1] at hs; exact h.own hs h2
  · rintro j x hs ⟨s, h1, h2⟩; rw [key h1] at hs; exact h.lent hs h2
  · rintro j x hs ⟨s, h1, h2⟩; rw [key h1] at hs; exact h.shared hs h2
  · exact h.kept
  · rintro j j' x hj g g' ⟨s, h1, h2⟩ ⟨s', h1', h2'⟩
    rw [key h1] at g; rw [key h1'] at g'
    refine h.apart (fun e => hj ?_) g g' h2 h2'
    subst e
    obtain ⟨a, _⟩ := List.getElem?_eq_some_iff.1 h1
    exact (List.Nodup.getElem?_inj a hn).1 (h1.trans h1'.symm)
  · intro g hg; exact ⟨0, h0, h.globals hg⟩
  · cases names with
    | nil => simp at h0
    | cons a as => simp
end

/-! ### The checker is right about what a thread may touch -/

theorem bind_ok {x : M α} {f : α → M β} {b : β} : (x >>= f) = .ok b ↔ ∃ a, x = .ok a ∧ f a = .ok b := by
  cases x <;> simp [bind, Except.bind]
theorem pure_ok {a b : α} : (pure a : M α) = .ok b ↔ a = b := by simp [pure, Except.pure]
theorem require_ok {c : Bool} {m : String} {u} : require c m = .ok u ↔ c = true := by
  unfold require; split <;> simp_all [fail]
theorem fail_ok {m : String} {a : α} : fail m = .ok a ↔ False := by simp [fail]
theorem data_ok {a : Known} {o rs} : a.data! = .ok (o, rs) ↔ a = .data o rs := by
  cases a <;> simp [Known.data!, fail]

theorem leave_ok {n a s b} : leave n a s = .ok b ↔
    (∀ t, t ∈ a.regions → t < n ∨ s.at t = .own) ∧ b = a.rename fun t => if t < n then t else n := by
  simp only [leave, bind_ok, require_ok, pure_ok]
  simp only [List.all_eq_true, Bool.or_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨_, h1, h2⟩; exact ⟨h1, h2.symm⟩
  · rintro ⟨h1, h2⟩; exact ⟨(), h1, h2.symm⟩

theorem once_nodup : ∀ rs, (once rs).Nodup
  | [] => List.nodup_nil
  | r :: rs => by
    simp only [once]; split
    · exact once_nodup rs
    · next h => exact List.nodup_cons.2 ⟨h, once_nodup rs⟩
theorem mem_once {r} : ∀ {rs}, r ∈ once rs ↔ r ∈ rs
  | [] => Iff.rfl
  | r' :: rs => by
    simp only [once]; split
    · next h =>
      rw [mem_once, List.mem_cons]; constructor
      · exact .inr
      · rintro (e | e); subst e; exact mem_once.1 h; exact e
    · rw [List.mem_cons, List.mem_cons, mem_once]

/-- What `pass` puts together is what `bindAll` does. -/
theorem pass_ok {I ρ Γ st} (hΓ : RelAll I Γ ρ) : ∀ {ps xs Δ Δ' σ σ'}, pass Γ st ps xs Δ = .ok Δ' → RelAll I Δ σ →
    bindAll ρ ps xs σ = some σ' → RelAll I Δ' σ'
  | [], [], Δ, Δ', σ, σ', h, hr, hb => by
    simp [pass] at h; simp [bindAll] at hb; subst h; subst hb; exact hr
  | p :: ps, x :: xs, Δ, Δ', σ, σ', h, hr, hb => by
    simp only [pass] at h
    split at h
    · next a ha =>
      simp only [bind_ok, require_ok] at h
      obtain ⟨_, -, h⟩ := h
      obtain ⟨v, h1, h2⟩ := hΓ.get ha
      simp only [bindAll, h1, Option.bind_some] at hb
      exact pass_ok hΓ h (hr.put h2.lend) hb
    · simp [fail_ok] at h
  | [], _ :: _, _, _, _, _, h, _, _ => by simp [pass, fail_ok] at h
  | _ :: _, [], _, _, _, _, h, _, _ => by simp [pass, fail_ok] at h
theorem pass_regions {Γ st} : ∀ {ps xs Δ Δ'}, pass Γ st ps xs Δ = .ok Δ' → ∀ s, s ∈ Δ'.regions → s ∈ Δ.regions ∨ s ∈ Γ.regions
  | [], [], Δ, Δ', h, s, hs => by simp [pass] at h; subst h; exact .inl hs
  | p :: ps, x :: xs, Δ, Δ', h, s, hs => by
    simp only [pass] at h
    split at h
    · next a ha =>
      simp only [bind_ok, require_ok] at h
      obtain ⟨_, -, h⟩ := h
      rcases pass_regions h s hs with h | h
      · rcases Scope.put_regions h with h | h
        · rw [Known.regions_lend] at h; exact .inr (Scope.get_regions ha s h)
        · exact .inl h
      · exact .inr h
    · simp [fail_ok] at h
  | [], _ :: _, _, _, h, _, _ => by simp [pass, fail_ok] at h
  | _ :: _, [], _, _, h, _, _ => by simp [pass, fail_ok] at h

/-- The scope of a call ends: what came out of it, for who called. -/
theorem After.leave {sets I st F w l r J s a b w' v} (h : Holds sets I st F w l r)
    (hs : Holds sets J s (lentOut I st F) w' l r) (hJ : ∀ t, t < st.length → J t = I t) (hv : Rel J a v)
    (hb : Lanes.leave st.length a s = .ok b) : After sets I st (st ++ [.own]) b F l r v w' := by
  obtain ⟨h1, rfl⟩ := leave_ok.1 hb
  refine ⟨plus I st.length (made J s st.length), fun t ht => plus_old ht, by simp, ?_, ?_, ?_⟩
  · intro t ht
    rw [Known.regions_rename, List.mem_map] at ht
    obtain ⟨t', -, rfl⟩ := ht
    simp only [List.length_append, List.length_cons, List.length_nil]; split <;> omega
  · exact h.give (fun x => hs.kept) fun _ ⟨_, _, h2, h3⟩ => hs.own h2 h3
  · refine hv.rename fun t ht x hx => ?_
    by_cases e : t < st.length
    · simp only [e, ite_true]; rw [plus_old e, ← hJ t e]; exact hx
    · simp only [e, ite_false]; rw [plus_new]; exact ⟨t, by omega, (h1 t ht).resolve_left e, hx⟩

theorem idx_spec {names : List Nat} {s : Nat} (h : s ∈ names) : names[names.idxOf s]? = some s := by
  rw [List.getElem?_eq_getElem (List.idxOf_lt_length_of_mem h)]; simp

theorem part_things {r i n q : Val} (h : r.part? i n = some q) : q.isData ∧ ∀ x, q.things x → r.things x := by
  unfold Val.part? at h
  split at h
  · split at h
    · next a lo len i n hi =>
      cases h
      refine ⟨trivial, fun x hx => ?_⟩
      cases x with
      | cell b j =>
        simp only [Val.things] at hx ⊢
        exact ⟨hx.1, by omega, by omega⟩
      | handle _ => exact hx.elim
    · simp at h
  · simp at h
theorem cell_things {r i : Val} {c} (h : r.cell? i = some c) : r.things (.cell c.1 c.2) := by
  unfold Val.cell? at h
  split at h
  · split at h
    · next hi => cases h; simp only [Val.things]; exact ⟨trivial, by omega, by omega⟩
    · simp at h
  · simp at h

theorem Safe.readAll {sets a lo k Q w l r} (hc : ∀ j, lo ≤ j → j < lo + n → w (.cell a j) ∨ l (.cell a j) ∨ r (.cell a j))
    (hk : ∀ xs, Safe sets (k xs) Q w l r) : ∀ xs, Safe sets (readAll a lo k n xs) Q w l r := by
  induction n generalizing lo with
  | zero => exact hk
  | succ n ih =>
    intro xs
    refine ⟨?_, fun x => ih (fun j h1 h2 => hc j (by omega) (by omega)) _⟩
    rcases hc lo (by omega) (by omega) with h | h | h
    · exact .inl h
    · exact .inr (.inl h)
    · exact .inr (.inr (.inl h))

theorem part_apart {lo len s i j k : Nat} (h : lo + i * s ≤ k ∧ k < lo + i * s + min s (len - i * s))
    (h' : lo + j * s ≤ k ∧ k < lo + j * s + min s (len - j * s)) : i = j := by
  have : ∀ {i j : Nat}, lo + i * s ≤ k → k < lo + i * s + s → lo + j * s ≤ k → ¬ i < j := by
    intro i j h1 h2 h3 h4
    have := Nat.mul_le_mul_right s (Nat.succ_le_of_lt h4)
    rw [Nat.succ_mul] at this
    omega
  have a := this (i := i) (j := j) h.1 (by omega) h'.1
  have b := this (i := j) (j := i) h'.1 (by omega) h.1
  omega

def SoundFor (P : Program) (V : List Visit) (fuel : Nat) : Prop :=
  ∀ ⦃e deep Γ st a st' ρ I F w l r⦄, look P P.sets V deep e Γ st = .ok (a, st') → RelAll I Γ ρ → Below st.length Γ.regions →
    Holds P.sets I st F w l r → Safe P.sets (run P fuel e ρ) (After P.sets I st st' a F l r) w l r

theorem Holds.num {sets I st F w l r n} (h : Holds sets I st F w l r) : After sets I st st .int F l r (.int n) w :=
  ⟨I, fun _ _ => rfl, Nat.le_refl _, by simp [Below, Known.regions], h, trivial, by simp [Val.things]⟩

theorem Below.mono {n m rs} (h : Below n rs) (hm : n ≤ m) : Below m rs := fun r hr => Nat.lt_of_lt_of_le (h r hr) hm

theorem sound {P : Program} {V : List Visit} (hV : ∀ v, v ∈ V → lookInside P V v = .ok ()) : ∀ fuel, SoundFor P V fuel
  | 0 => by intro; intros; exact trivial
  | fuel + 1 => by
    intro e deep Γ st a st' ρ I F w l r h hΓ hb hh
    have ih : SoundFor P V fuel := sound hV fuel
    cases deep with
    | zero => simp [look, fail_ok] at h
    | succ deep =>
    cases e with
    | num n =>
      simp only [look, Except.ok.injEq, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      exact hh.num
    | var x =>
      simp only [look] at h
      split at h
      · next b hx =>
        simp only [bind_ok, require_ok, pure_ok, Prod.mk.injEq] at h
        obtain ⟨_, _, rfl, rfl⟩ := h
        refine Safe.orHalt fun v hv => ?_
        obtain ⟨v', h1, h2⟩ := hΓ.get hx
        rw [hv] at h1; cases h1
        exact ⟨I, fun _ _ => rfl, Nat.le_refl _, by rw [Known.regions_lend]; exact fun r hr => hb r (Scope.get_regions hx r hr), hh, h2.lend⟩
      · simp [fail_ok] at h
    | move x =>
      simp only [look] at h
      split at h
      · next b hx =>
        simp only [bind_ok, require_ok, pure_ok, data_ok, Prod.exists, Prod.mk.injEq, Bool.and_eq_true, all_iff, mine_iff] at h
        obtain ⟨o, rs, rfl, _, ⟨-, hm⟩, rfl, rfl⟩ := h
        refine Safe.orHalt fun v hv => ?_
        obtain ⟨v', h1, h2⟩ := hΓ.get hx
        rw [hv] at h1; cases h1
        refine ⟨plus I st.length (fun x => ∃ s, s ∈ rs ∧ I s x), fun s hs => plus_old hs, by simp, by simp [Below, Known.regions], ?_, h2.1, ?_⟩
        · refine hh.swap rs hm (fun x hx _ => hx) ?_ ?_
          · rintro x ⟨s, h3, h4⟩; exact hh.own (hm s h3) h4
          · rintro x s ⟨s', h3, h4⟩ h5 h6
            exact hh.apart (fun e => h5 (by rw [← e]; exact h3)) (by rw [hm s' h3]; simp) h6 h4
        · intro x hx; exact ⟨st.length, by simp, by rw [plus_new]; exact h2.2 x hx⟩
      · simp [fail_ok] at h
    | arr xs =>
      simp only [look, Except.ok.injEq, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      intro t m hf
      refine ⟨plus I st.length (block (.at t m)), fun s hs => plus_old hs, by simp, by simp [Below, Known.regions], ?_, trivial, ?_⟩
      · refine hh.new fun x hx => ?_
        cases x with
        | cell b j => cases hx; exact hf j
        | handle _ => exact hx.elim
      · intro x hx; refine ⟨st.length, by simp, ?_⟩
        rw [plus_new]
        cases x with
        | cell b j => exact hx.1.symm
        | handle _ => exact hx.elim
    | copy e =>
      simp only [look, bind_ok, require_ok, pure_ok, data_ok, Prod.exists, Prod.mk.injEq, all_iff, usable_iff] at h
      obtain ⟨_, st₁, h1, o, rs, rfl, _, h2, rfl, rfl⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, _, hh, hv⟩
      cases v <;> try exact trivial
      next b lo len =>
      refine Safe.readAll (fun j h3 h4 => ?_) (fun xs => ?_) []
      · obtain ⟨s, h5, h6⟩ := hv.2 (.cell b j) ⟨rfl, h3, h4⟩
        exact hh.reads (h2 s h5) h6
      intro t m hf
      refine After.next (I' := J) (st₁ := st₁) ?_ hJ hn
      refine ⟨plus J st₁.length (block (.at t m)), fun s hs => plus_old hs, by simp, by simp [Below, Known.regions], ?_, trivial, ?_⟩
      · refine hh.new fun x hx => ?_
        cases x with
        | cell b j => cases hx; exact hf j
        | handle _ => exact hx.elim
      · intro x hx; refine ⟨st₁.length, by simp, ?_⟩
        rw [plus_new]
        cases x with
        | cell b j => exact hx.1.symm
        | handle _ => exact hx.elim
    | len e =>
      simp only [look, bind_ok, pure_ok, Prod.exists, Prod.mk.injEq] at h
      obtain ⟨_, st₁, h1, rfl, rfl⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, _, hh, hv⟩
      cases v <;> first | exact trivial | exact hh.num.next hJ hn
    | get e i =>
      simp only [look, bind_ok, require_ok, pure_ok, data_ok, Prod.exists, Prod.mk.injEq, all_iff, usable_iff] at h
      obtain ⟨_, st₁, h1, o, rs, rfl, _, st₂, h2, _, h3, rfl, rfl⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, hb₁, hh, hv⟩
      refine (ih h2 (hΓ.old hb hJ) (hb.mono hn) hh).bind ?_
      rintro v₂ w₂ ⟨J₂, hJ₂, hn₂, _, hh, _⟩
      refine Safe.orHalt fun c hc => ?_
      obtain ⟨s, h5, h6⟩ := (hv.old hb₁ hJ₂).2 _ (cell_things hc)
      refine ⟨?_, fun n => (hh.num.next hJ₂ hn₂).next hJ hn⟩
      rcases hh.reads (h3 s h5) h6 with h | h | h
      · exact .inl h
      · exact .inr (.inl h)
      · exact .inr (.inr (.inl h))
    | set e i e' =>
      simp only [look, bind_ok, require_ok, pure_ok, data_ok, Prod.exists, Prod.mk.injEq, all_iff, writable_iff] at h
      obtain ⟨_, st₁, h1, o, rs, rfl, _, st₂, h2, _, st₃, h4, _, h3, rfl, rfl⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, hb₁, hh, hv⟩
      have hΓ := hΓ.old hb hJ
      refine (ih h2 hΓ (hb.mono hn) hh).bind ?_
      rintro v₂ w₂ ⟨J₂, hJ₂, hn₂, _, hh, _⟩
      refine (ih h4 (hΓ.old (hb.mono hn) hJ₂) (hb.mono (Nat.le_trans hn hn₂)) hh).bind ?_
      rintro v₃ w₃ ⟨J₃, hJ₃, hn₃, _, hh, _⟩
      refine Safe.orHalt fun c hc => Safe.orHalt fun n _ => ?_
      obtain ⟨s, h5, h6⟩ := ((hv.old hb₁ hJ₂).old (hb₁.mono hn₂) hJ₃).2 _ (cell_things hc)
      exact ⟨hh.writes (h3 s h5) h6, ((hh.num.next hJ₃ hn₃).next hJ₂ hn₂).next hJ hn⟩
    | part e i e' =>
      simp only [look, bind_ok, pure_ok, data_ok, Prod.exists, Prod.mk.injEq] at h
      obtain ⟨_, st₁, h1, o, rs, rfl, _, st₂, h2, _, st₃, h4, rfl, rfl⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, hb₁, hh, hv⟩
      have hΓ := hΓ.old hb hJ
      refine (ih h2 hΓ (hb.mono hn) hh).bind ?_
      rintro v₂ w₂ ⟨J₂, hJ₂, hn₂, _, hh, _⟩
      refine (ih h4 (hΓ.old (hb.mono hn) hJ₂) (hb.mono (Nat.le_trans hn hn₂)) hh).bind ?_
      rintro v₃ w₃ ⟨J₃, hJ₃, hn₃, _, hh, _⟩
      refine Safe.orHalt fun q hq => ?_
      have hv := (hv.old hb₁ hJ₂).old (hb₁.mono hn₂) hJ₃
      refine After.next (After.next (After.next ?_ hJ₃ hn₃) hJ₂ hn₂) hJ hn
      exact ⟨J₃, fun _ _ => rfl, Nat.le_refl _, hb₁.mono (Nat.le_trans hn₂ hn₃), hh, (part_things hq).1,
        fun x hx => hv.2 x ((part_things hq).2 x hx)⟩
    | add e e' =>
      simp only [look, bind_ok, pure_ok, Prod.exists, Prod.mk.injEq] at h
      obtain ⟨_, st₁, h1, _, st₂, h2, rfl, rfl⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, _, hh, _⟩
      refine (ih h2 (hΓ.old hb hJ) (hb.mono hn) hh).bind ?_
      rintro v₂ w₂ ⟨J₂, hJ₂, hn₂, _, hh, _⟩
      exact Safe.orHalt fun _ _ => Safe.orHalt fun _ _ => (hh.num.next hJ₂ hn₂).next hJ hn
    | lt e e' =>
      simp only [look, bind_ok, pure_ok, Prod.exists, Prod.mk.injEq] at h
      obtain ⟨_, st₁, h1, _, st₂, h2, rfl, rfl⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, _, hh, _⟩
      refine (ih h2 (hΓ.old hb hJ) (hb.mono hn) hh).bind ?_
      rintro v₂ w₂ ⟨J₂, hJ₂, hn₂, _, hh, _⟩
      exact Safe.orHalt fun _ _ => Safe.orHalt fun _ _ => (hh.num.next hJ₂ hn₂).next hJ hn
    | getGlobal g =>
      simp only [look, bind_ok, require_ok, pure_ok, Prod.mk.injEq, Bool.or_eq_true, decide_eq_true_eq, usable_iff] at h
      obtain ⟨_, h1, rfl, rfl⟩ := h
      refine ⟨?_, fun n => hh.num⟩
      by_cases hg : g ∈ P.sets
      · rcases hh.reads (h1.resolve_left (fun h => h hg)) (hh.globals hg) with h | h | h
        · exact .inl h
        · exact .inr (.inl h)
        · exact .inr (.inr (.inl h))
      · exact .inr (.inr (.inr hg))
    | setGlobal g e =>
      simp only [look, bind_ok, require_ok, pure_ok, Prod.exists, Prod.mk.injEq, Bool.and_eq_true, decide_eq_true_eq, writable_iff] at h
      obtain ⟨_, st₁, h1, _, ⟨hg, h2⟩, rfl, rfl⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, _, hh, _⟩
      exact Safe.orHalt fun _ _ => ⟨hh.writes h2 (hh.globals hg), hh.num.next hJ hn⟩
    | letE x e e' =>
      simp only [look, bind_ok, Prod.exists] at h
      obtain ⟨b, st₁, h1, h2⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, hb₁, hh, hv⟩
      refine (ih h2 ((hΓ.old hb hJ).put hv) ?_ hh).mono fun v w h => h.next hJ hn
      intro r hr
      rcases Scope.put_regions hr with h | h
      · exact hb₁ r h
      · exact hb.mono hn r h
    | seq e e' =>
      simp only [look, bind_ok, Prod.exists] at h
      obtain ⟨b, st₁, h1, h2⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, hb₁, hh, hv⟩
      exact (ih h2 (hΓ.old hb hJ) (hb.mono hn) hh).mono fun v w h => h.next hJ hn
    | ite c e e' =>
      simp only [look, bind_ok, pure_ok, Prod.exists, Prod.mk.injEq] at h
      obtain ⟨_, st₁, h1, a₁, s₁, h2, a₂, s₂, h3, b₁, h4, b₂, h5, b, h6, rfl, rfl⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, _, hh, _⟩
      refine Safe.orHalt fun n _ => ?_
      have hΓ := hΓ.old hb hJ
      -- Both branches: what comes out of one of them is what the checker says of the two.
      have branch : ∀ {e a s b₀}, look P P.sets V deep e Γ st₁ = .ok (a, s) → leave st₁.length a s = .ok b₀ →
          (∀ t, (Regions.both st₁.length s₁ s₂).at t ≠ .gone → (Regions.both st₁.length s₁ s₂).at t = s.at t) →
          (∀ {I v}, Rel I b₀ v → Rel I b v) → Below (st₁.length + 1) b.regions →
          Safe P.sets (run P fuel e ρ) (After P.sets I st (Regions.both st₁.length s₁ s₂ ++ [.own]) b F l r) w₁ l r := by
        intro e a s b₀ he hl hs hr hb'
        refine (ih he hΓ (hb.mono hn) hh).mono ?_
        rintro v w₂ ⟨K, hK, hn', _, hh', hv⟩
        obtain ⟨h7, rfl⟩ := leave_ok.1 hl
        refine After.next (I' := J) (st₁ := st₁) ?_ hJ hn
        have hh'' := hh'.shrink (m := Regions.both st₁.length s₁ s₂) (by simpa using hh.first) hs
        rw [len_both] at hh''
        refine ⟨_, fun t ht => (plus_old ht).trans (hK t ht), by simp, by simpa using hb', hh'', hr ?_⟩
        refine hv.rename fun t ht x hx => ?_
        by_cases e : t < st₁.length
        · simp only [e, ite_true]; rw [plus_old e]; exact hx
        · simp only [e, ite_false]; rw [plus_new]; exact ⟨t, by omega, (h7 t ht).resolve_left e, hx⟩
      have small : ∀ {a s b₀}, leave st₁.length a s = .ok b₀ → Below (st₁.length + 1) b₀.regions := by
        intro a s b₀ hl t ht
        obtain ⟨_, rfl⟩ := leave_ok.1 hl
        rw [Known.regions_rename, List.mem_map] at ht
        obtain ⟨t', -, rfl⟩ := ht
        split <;> omega
      have one : (∀ {I v}, Rel I b₁ v → Rel I b v) ∧ (∀ {I v}, Rel I b₂ v → Rel I b v) ∧ Below (st₁.length + 1) b.regions := by
        have s1 := small h4
        have s2 := small h5
        unfold either at h6
        split at h6
        · cases h6
          refine ⟨fun h => ⟨h.1, fun x hx => ?_⟩, fun h => ⟨h.1, fun x hx => ?_⟩, fun t ht => ?_⟩
          · obtain ⟨s, h7, h8⟩ := h.2 x hx; exact ⟨s, List.mem_append_left _ h7, h8⟩
          · obtain ⟨s, h7, h8⟩ := h.2 x hx; exact ⟨s, List.mem_append_right _ h7, h8⟩
          · rcases List.mem_append.1 ht with h | h
            · exact s1 t h
            · exact s2 t h
        · split at h6
          · next he => cases h6; have := Known.beq_eq he; subst this; exact ⟨id, id, s1⟩
          · simp [fail_ok] at h6
      split
      · refine branch h3 h5 (fun t ht => ?_) one.2.1 one.2.2
        rw [at_both] at ht ⊢; split at ht
        · next h => rw [ite_eq_left h]; exact h.2
        · exact absurd rfl ht
      · refine branch h2 h4 (fun t ht => ?_) one.1 one.2.2
        rw [at_both] at ht ⊢; split at ht
        · next h => rw [ite_eq_left h]
        · exact absurd rfl ht
    | loop c b =>
      have h' := h
      simp only [look, bind_ok, pure_ok, require_ok, Prod.exists, Prod.mk.injEq, beq_iff_eq] at h
      obtain ⟨_, st₁, h1, _, h2, _, st₂, h3, _, h4, rfl, rfl⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, _, hh₁, _⟩
      refine Safe.orHalt fun n _ => ?_
      split
      · exact (hh₁.take hh.first h2).num.next hJ (Nat.le_refl _)
      refine (ih h3 (hΓ.old hb hJ) (hb.mono hn) hh₁).bind ?_
      rintro v₂ w₂ ⟨J₂, hJ₂, hn₂, _, hh₂, _⟩
      have hJ' : ∀ s, s < st.length → J₂ s = I s := fun s hs => (hJ₂ s (by omega)).trans (hJ s hs)
      exact (ih h' (hΓ.old hb hJ') hb (hh₂.take hh.first h4)).mono fun v w h => h.next hJ' (Nat.le_refl _)
    | lam ps b =>
      simp only [look, Except.ok.injEq, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      exact ⟨I, fun _ _ => rfl, Nat.le_refl _, fun r hr => hb r (Scope.keep_regions hr), hh, ρ, rfl, hΓ.keep⟩
    | app f xs =>
      simp only [look] at h
      split at h
      · next b hf =>
        split at h
        · simp [fail_ok] at h
        next ps b Δ =>
        simp only [bind_ok, pure_ok, require_ok, Prod.exists, Prod.mk.injEq] at h
        obtain ⟨_, _, Δ', h1, a₁, s₁, h2, b₁, h3, rfl, rfl⟩ := h
        obtain ⟨v, h4, σ, rfl, h5⟩ := hΓ.get hf
        simp only [run, h4]
        refine Safe.orHalt fun σ' hσ => ?_
        refine (ih h2 (pass_ok hΓ h1 h5 hσ) ?_ hh.toLend).mono ?_
        · intro t ht
          rw [len_lend]
          rcases pass_regions h1 t ht with h | h
          · exact hb t (Scope.get_regions hf t h)
          · exact hb t h
        rintro v w₁ ⟨J, hJ, _, _, hh₁, hv⟩
        exact After.leave hh hh₁ (by simpa using hJ) hv h3
      · simp [fail_ok] at h
    | call f xs =>
      simp only [look] at h
      split at h
      · next G hG =>
        simp only [bind_ok] at h
        obtain ⟨Δ, h1, h⟩ := h
        split at h
        · next hv =>
          simp only [run, hG, orHalt]
          refine Safe.orHalt fun σ hσ => ?_
          obtain ⟨v, hv, hsame⟩ := List.any_eq_true.1 hv
          simp only [Visit.same, Bool.and_eq_true, beq_iff_eq] at hsame
          obtain ⟨⟨hname, hscope⟩, hregions⟩ := hsame
          have hscope := Scope.beq_eq hscope
          let rs := (once Δ.regions).filter (· ≠ 0)
          have rs_mem : ∀ {s}, s ∈ rs ↔ s ∈ Δ.regions ∧ s ≠ 0 := by intro s; simp [rs, mem_once]
          have names_mem : ∀ {s}, s ∈ Δ.regions → s ∈ 0 :: rs := by
            intro s hs; by_cases e : s = 0
            · simp [e]
            · exact List.mem_cons_of_mem _ (rs_mem.2 ⟨hs, e⟩)
          have nodup : (0 :: rs).Nodup := List.nodup_cons.2 ⟨fun h => (rs_mem.1 h).2 rfl, (once_nodup _).filter _⟩
          have hbΔ : ∀ s, s ∈ Δ.regions → s < st.length := fun s hs => by
            rcases pass_regions h1 s hs with h | h
            · simp [Scope.regions] at h
            · exact hb s h
          -- This visit is one of those that were checked.
          have hin := hV v hv
          simp only [lookInside, ← hname, hG, ← hscope, ← hregions, bind_ok, data_ok, Prod.exists] at hin
          obtain ⟨a₁, s₁, h2, o, rs₁, rfl, h3⟩ := hin
          have hrel : RelAll (renamed I (0 :: rs)) (Δ.rename (0 :: rs).idxOf) σ :=
            (pass_ok hΓ h1 trivial hσ).rename fun s hs x hx => ⟨s, idx_spec (names_mem hs), hx⟩
          have hlen : (List.map st.lend.at (0 :: rs)).length = (0 :: rs).length := by simp
          refine (ih h2 hrel ?_ (hh.toLend.visit nodup rfl)).mono ?_
          · intro t ht
            rw [Scope.regions_rename, List.mem_map] at ht
            obtain ⟨s, hs, rfl⟩ := ht
            rw [hlen]; exact List.idxOf_lt_length_of_mem (names_mem hs)
          rintro u w₁ ⟨J, hJ, _, _, hh₁, hu⟩
          rw [hlen] at hJ h3
          split at h
          · next hl =>
            simp only [pure_ok, Prod.mk.injEq] at h
            obtain ⟨rfl, rfl⟩ := h
            simp only [hl, ite_true, require_ok, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h3
            refine ⟨I, fun _ _ => rfl, Nat.le_refl _, fun s hs => hbΔ s (rs_mem.1 hs).1, hh.back fun x => hh₁.kept, hu.1, fun x hx => ?_⟩
            obtain ⟨t, h4, h5⟩ := hu.2 x hx
            obtain ⟨h6, h7⟩ := h3 t h4
            rw [hJ t h7] at h5
            obtain ⟨s, h8, h9⟩ := h5
            refine ⟨s, ?_, h9⟩
            cases t with
            | zero => omega
            | succ t => rw [List.getElem?_cons_succ] at h8; exact List.mem_of_getElem? h8
          · next hl =>
            simp only [pure_ok, Prod.mk.injEq] at h
            obtain ⟨rfl, rfl⟩ := h
            rw [ite_eq_right hl] at h3; simp only [require_ok, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h3
            refine ⟨plus I st.length (made J s₁ (0 :: rs).length), fun s hs => plus_old hs, by simp, by simp [Below, Known.regions],
              hh.give (fun x => hh₁.kept) fun x ⟨_, _, h4, h5⟩ => hh₁.own h4 h5, hu.1, fun x hx => ?_⟩
            obtain ⟨t, h4, h5⟩ := hu.2 x hx
            exact ⟨st.length, by simp, by rw [plus_new]; exact ⟨t, (h3.2 t h4).1, (h3.2 t h4).2, h5⟩⟩
        · simp at h
      · simp [fail_ok] at h
    | lanes n i b =>
      simp only [look, bind_ok, pure_ok, Prod.exists, Prod.mk.injEq] at h
      obtain ⟨_, st₁, h1, _, _, h2, rfl, rfl⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, _, hh, _⟩
      refine Safe.orHalt fun n _ => ?_
      refine ⟨fun _ => none', fun _ x => w₁ x ∨ l x ∨ r x, fun _ _ _ h => h.elim, fun _ _ _ h => h, fun _ _ _ _ _ _ h => h.elim, ?_,
        hh.num.next hJ hn⟩
      intro lane _
      refine (ih h2 ((hΓ.old hb hJ).put (v := .int lane) ⟨trivial, by simp [Val.things]⟩) ?_ hh.lane).bind ?_
      · intro t ht
        rw [len_share]
        rcases Scope.put_regions ht with h | h
        · simp [Known.regions] at h
        · exact hb.mono hn t h
      · exact fun _ _ _ => ⟨trivial, by simp [Val.things]⟩
    | split e size p i b =>
      simp only [look, bind_ok, require_ok, pure_ok, data_ok, Prod.exists, Prod.mk.injEq, all_iff, writable_iff] at h
      obtain ⟨_, st₁, h1, o, rs, rfl, _, st₂, h2, _, h3, _, _, h4, rfl, rfl⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, hb₁, hh, hv⟩
      have hΓ := hΓ.old hb hJ
      refine (ih h2 hΓ (hb.mono hn) hh).bind ?_
      rintro v₂ w₂ ⟨J₂, hJ₂, hn₂, _, hh, _⟩
      have hΓ := hΓ.old (hb.mono hn) hJ₂
      have hv := hv.old hb₁ hJ₂
      cases v <;> cases v₂ <;> try exact trivial
      next a lo len hv size _ =>
      show Safe _ (if _ then _ else _) _ _ _ _
      split
      · trivial
      let part := fun lane : Nat => Val.ref a (lo + lane * size.toNat) (min size.toNat (len - lane * size.toNat))
      have sub : ∀ lane x, (part lane).things x → (Val.ref a lo len).things x := by
        intro lane x hx
        cases x with
        | cell b j => exact ⟨hx.1, by have := hx.2.1; omega, by have := hx.2; omega⟩
        | handle _ => exact hx.elim
      have use : ∀ x, (Val.ref a lo len).things x → w₂ x ∨ l x := fun x hx => by
        obtain ⟨s, h5, h6⟩ := hv.2 x hx; exact hh.writes (h3 s h5) h6
      refine ⟨fun lane => (part lane).things, fun _ x => (w₂ x ∨ l x ∨ r x) ∧ ¬ (Val.ref a lo len).things x,
        fun lane x _ hx => use x (sub lane x hx), fun _ _ _ hx => hx.1, ?_, ?_, (hh.num.next hJ₂ hn₂).next hJ hn⟩
      · intro i j x _ _ hij hx
        refine ⟨fun hx' => ?_, fun hx' => hx'.2 (sub i x hx)⟩
        cases x with
        | cell b k => exact hij (part_apart hx.2 hx'.2)
        | handle _ => exact hx.elim
      intro lane _
      refine (ih h4 (((hΓ.old (I' := plus J₂ st₂.length (part lane).things) (n := st₂.length) (hb.mono (Nat.le_trans hn hn₂)) (fun s hs => plus_old hs)).put (v := part lane) (a := .data false [st₂.length])
        ⟨trivial, fun x hx => ⟨st₂.length, by simp, by rw [plus_new]; exact hx⟩⟩).put (v := .int lane) ⟨trivial, by simp [Val.things]⟩) ?_
        (hh.laneOfSplit (Y := (Val.ref a lo len).things) (M := rs) ?_ (sub lane))).bind ?_
      · intro t ht
        simp only [List.length_append, len_share, len_lose, List.length_cons, List.length_nil]
        rcases Scope.put_regions ht with h | h
        · simp [Known.regions] at h
        rcases Scope.put_regions h with h | h
        · simp [Known.regions] at h; omega
        · have := hb t h; omega
      · intro x hx
        obtain ⟨s, h5, h6⟩ := hv.2 x hx
        exact ⟨s, h5, by rcases h3 s h5 with h | h <;> simp [h], h6⟩
      · exact fun _ _ _ => ⟨trivial, by simp [Val.things]⟩
    | spawn xs b =>
      simp only [look, bind_ok, require_ok, pure_ok, data_ok, Prod.exists, Prod.mk.injEq, all_iff, mine_iff, Bool.and_eq_true] at h
      obtain ⟨_, -, _, hm, _, s₁, h1, o, rs, rfl, _, ⟨-, h2⟩, rfl, rfl⟩ := h
      let Δ := Γ.keep fun x a => decide (x ∈ xs) || a.regions.isEmpty
      refine ⟨fun x => ∃ s, s ∈ Δ.regions ∧ I s x, ?_, ?_, ?_⟩
      · rintro x ⟨s, h3, h4⟩; exact (hh.own (hm s h3) h4).1
      · refine (ih h1 hΓ.keep ?_ (hh.thread hm)).mono ?_
        · intro t ht; rw [len_only]; exact hb t (Scope.keep_regions ht)
        · rintro v w₁ ⟨J, _, _, _, hh₁, hv⟩
          refine ⟨hv.1, fun x hx => ?_⟩
          obtain ⟨s, h3, h4⟩ := hv.2 x hx
          exact (hh₁.own (h2 s h3) h4).1
      · intro t hw hl hr
        refine ⟨plus I st.length (fun x => x = .handle t), fun s hs => plus_old hs, by simp, by simp [Below, Known.regions], ?_, trivial, ?_⟩
        · refine hh.swap Δ.regions hm (fun x hx hn => .inl ⟨hx, fun ⟨s, h3, h4⟩ => hn s h3 h4⟩) ?_ ?_
          · rintro x rfl; exact ⟨.inr rfl, fun h => hw (hh.kept h), hl, hr⟩
          · rintro x s rfl _ hs hx
            rcases hh.reads hs hx with h | h | h
            · exact hw h
            · exact hl h
            · exact hr h
        · intro x hx; refine ⟨st.length, by simp, ?_⟩
          rw [plus_new]
          cases x with
          | cell b j => exact hx.elim
          | handle _ => cases hx; rfl
    | join e =>
      simp only [look, bind_ok, require_ok, pure_ok, data_ok, Prod.exists, Prod.mk.injEq, all_iff, mine_iff, Bool.and_eq_true] at h
      obtain ⟨_, st₁, h1, o, rs, rfl, _, ⟨-, hm⟩, rfl, rfl⟩ := h
      refine (ih h1 hΓ hb hh).bind ?_
      rintro v w₁ ⟨J, hJ, hn, _, hh, hv⟩
      cases v <;> try exact trivial
      next t =>
      obtain ⟨s, h2, h3⟩ := hv.2 (.handle t) rfl
      refine ⟨(hh.own (hm s h2) h3).1, fun v hd hf => ?_⟩
      refine After.next (I' := J) (st₁ := st₁) ?_ hJ hn
      refine ⟨plus J st₁.length v.things, fun s hs => plus_old hs, by simp, by simp [Below, Known.regions], ?_, hd, ?_⟩
      · refine hh.swap rs hm (fun x hx hn => .inl ⟨hx, ?_⟩) ?_ ?_
        · rintro rfl; exact hn s h2 h3
        · intro x hx; exact ⟨.inr hx, fun h => (hf x hx).1 (hh.kept h), (hf x hx).2⟩
        · intro x s hx _ hs hx'
          rcases hh.reads hs hx' with h | h | h
          · exact (hf x hx).1 h
          · exact (hf x hx).2.1 h
          · exact (hf x hx).2.2 h
      · intro x hx; exact ⟨st₁.length, by simp, by rw [plus_new]; exact hx⟩

/-- The names that a program can begin with: region 0 is all globals that it sets. -/
def ofProgram (sets : List String) : Things
  | .cell (.global g) j => g ∈ sets ∧ j = 0
  | _ => False

theorem lookAll_visits {P : Program} : ∀ {V W : List Visit}, W.forM (lookInside P V) = .ok () → ∀ v, v ∈ W → lookInside P V v = .ok ()
  | _, [], _, _, h => by cases h
  | V, w :: W, h, v, hv => by
    simp only [List.forM, bind_ok] at h
    obtain ⟨_, h1, h2⟩ := h
    rcases List.mem_cons.1 hv with e | hv
    · subst e; exact h1
    · exact lookAll_visits h2 v hv

theorem check_all {P : Program} : ∀ {fuel V}, checkFrom P fuel V = .ok () → ∃ V, lookAll P V = .ok ()
  | 0, _, h => by simp [checkFrom] at h
  | fuel + 1, V, h => by
    simp only [checkFrom] at h
    split at h
    · next h1 => exact ⟨V, h1⟩
    · simp at h
    · exact check_all h

/-- A program that passes stays within what it may use. The first thread owns nothing yet, and can write to the globals. -/
theorem check_safe {P : Program} (h : check P = .ok ()) (fuel : Nat) :
    Safe P.sets (run P fuel P.main .nil) (fun _ _ => True) none' (ofProgram P.sets) none' := by
  obtain ⟨V, h⟩ := check_all h
  simp only [lookAll, bind_ok, Prod.exists] at h
  obtain ⟨a, st, h1, h2⟩ := h
  refine (sound (lookAll_visits h2) fuel h1 (I := fun s => if s = 0 then ofProgram P.sets else none') (F := none') trivial ?_ ?_).mono
    fun _ _ _ => trivial
  · intro r hr; simp [Scope.regions] at hr
  have key : ∀ {s}, Regions.at [.lent] s ≠ .gone → s = 0 ∧ Regions.at [.lent] s = .lent := by
    intro s hs
    have := at_small hs
    have : s = 0 := by simpa using this
    subst this; exact ⟨rfl, rfl⟩
  constructor
  · intro s x hs _; have := (key (s := s) (by simp [hs])).2; simp [hs] at this
  · intro s x hs hx; obtain ⟨rfl, -⟩ := key (s := s) (by simp [hs]); exact .inr (by simpa using hx)
  · intro s x hs _; have := (key (s := s) (by simp [hs])).2; simp [hs] at this
  · exact id
  · intro s s' x hn h1 h2; exact absurd ((key h1).1.trans (key h2).1.symm) hn
  · intro g hg; exact ⟨hg, rfl⟩
  · exact Nat.zero_lt_one

/-! ### Who has what, while they all run

`Held` gives each thread what it may use at this moment. The program knows nothing of that: it is only there for the proof.
`Inv` says that it fits the threads and what has happened, and every step keeps it so. -/

def Thread.next : Thread → Nat | running m _ => m | waiting m _ _ _ => m
def Thread.rest : Thread → Proc | running _ p => p | waiting _ _ _ k => k
abbrev Threads := Tid → Option Thread

structure Held where
  own : Tid → Things
  lent : Tid → Things
  seen : Tid → Things
  /-- Somebody has what this thread left behind. -/
  joined : Tid → Prop

def Held.write (H : Held) (t : Tid) : Things := fun x => H.own t x ∨ H.lent t x
def Held.any (H : Held) (t : Tid) : Things := fun x => H.own t x ∨ H.lent t x ∨ H.seen t x

/-- Thread t waits for its child c. -/
def Waits (ts : Threads) (t c : Tid) : Prop := ∃ m f n k i, ts t = some (.waiting m f n k) ∧ i < n ∧ c = (f + i) :: t
/-- Thread t waits for u, or for one that does. -/
inductive Under (ts : Threads) : Tid → Tid → Prop
  | child : Waits ts t c → Under ts t c
  | trans : Waits ts t c → Under ts c u → Under ts t u

/-- What happened at place i is before all that thread t still does. -/
def Knows (tr : List Event) (t : Tid) (i : Nat) : Prop := ∃ j e, (i = j ∨ Before tr i j) ∧ tr[j]? = some e ∧ e.begins t
/-- The same, or it will be when t is done waiting. -/
inductive Sees (ts : Threads) (tr : List Event) : Tid → Nat → Prop
  | knows : Knows tr t i → Sees ts tr t i
  | child : Waits ts t c → Sees ts tr c i → Sees ts tr t i

def Born (ts : Threads) : Thing → Prop
  | .cell (.global _) _ => True
  | .cell (.at t k) _ => ∃ th, ts t = some th ∧ k < th.next
  | .handle t => ∃ th, ts t = some th

/-- What a thread leaves behind. Nobody joins the first one. -/
def ends (t : Tid) (v : Val) (w : Things) : Prop := t ≠ [] → leaves v w

structure Inv (sets : List String) (tr : List Event) (ts : Threads) (H : Held) : Prop where
  safe : ∀ {t th}, ts t = some th → ¬ H.joined t → Safe sets th.rest (ends t) (H.own t) (H.lent t) (H.seen t)
  done : ∀ {t}, H.joined t → ∃ m v, ts t = some (.running m (.done v))
  kids : ∀ {k t th}, ts (k :: t) = some th → ∃ th', ts t = some th' ∧ k < th'.next
  born : ∀ {t x}, H.any t x → Born ts x
  self : ∀ {t x}, H.own t x → ¬ H.lent t x ∧ ¬ H.seen t x
  own_own : ∀ {t u x}, t ≠ u → H.own t x → ¬ H.own u x
  own_any : ∀ {t u x}, t ≠ u → H.own t x → H.lent u x ∨ H.seen u x → Under ts t u
  lent_any : ∀ {t u x}, t ≠ u → H.lent t x → H.lent u x ∨ H.seen u x → Under ts t u ∨ Under ts u t
  not_fixed : ∀ {t x}, H.write t x → ¬ fixed sets x
  handle : ∀ {t u}, H.own t (.handle u) → ¬ H.joined u ∧ u ≠ []
  touched : ∀ {i : Nat} {e : Event} {a j}, tr[i]? = some e → e.touches a j → Born ts (.cell a j)
  wrote : ∀ {i : Nat} {e : Event} {a j}, tr[i]? = some e → e.writes a j → ¬ fixed sets (.cell a j)
  know : ∀ {i : Nat} {e : Event} {t a j}, tr[i]? = some e → (e.writes a j ∧ H.any t (.cell a j)) ∨ (e.touches a j ∧ H.write t (.cell a j)) → Sees ts tr t i

theorem writes_touches : ∀ {e : Event} {a j}, e.writes a j → e.touches a j
  | .read _ _ _, _, _, h => h.elim
  | .write _ _ _, _, _, h => h
  | .alloc _ _, _, _, h => h
  | .start _ _ _, _, _, h => h
  | .join _ _, _, _, h => h
  | .joinAll _ _ _, _, _, h => h

theorem get_grow {tr : List Event} {e f : Event} {i : Nat} (h : tr[i]? = some f) : (tr ++ [e])[i]? = some f := by
  rw [List.getElem?_append_left (List.getElem?_eq_some_iff.1 h).1]; exact h
theorem get_last {tr : List Event} {e : Event} : (tr ++ [e])[tr.length]? = some e := by simp
theorem get_split {tr : List Event} {e f : Event} {i : Nat} (h : (tr ++ [e])[i]? = some f) :
    tr[i]? = some f ∨ (i = tr.length ∧ f = e) := by
  by_cases hi : i < tr.length
  · rw [List.getElem?_append_left hi] at h; exact .inl h
  · have : i < (tr ++ [e]).length := (List.getElem?_eq_some_iff.1 h).1
    have : i = tr.length := by simp at this; omega
    subst this; rw [get_last] at h; cases h; exact .inr ⟨rfl, rfl⟩

theorem Before.grow {tr e i j} (h : Before tr i j) : Before (tr ++ [e]) i j := by
  induction h with
  | thread h1 h2 h3 h4 h5 => exact .thread h1 (get_grow h2) (get_grow h3) h4 h5
  | trans _ _ h1 h2 => exact h1.trans h2
theorem Knows.grow {tr e t i} (h : Knows tr t i) : Knows (tr ++ [e]) t i := by
  obtain ⟨j, f, h1, h2, h3⟩ := h
  exact ⟨j, f, h1.imp_right (·.grow), get_grow h2, h3⟩
/-- What t knows is before the next thing that t does, or that waits for t. -/
theorem Knows.before {tr e t i} (h : Knows tr t i) (he : e.ends t) : Before (tr ++ [e]) i tr.length := by
  obtain ⟨j, f, h1, h2, h3⟩ := h
  have : Before (tr ++ [e]) j tr.length := .thread (List.getElem?_eq_some_iff.1 h2).1 (get_grow h2) get_last h3 he
  rcases h1 with rfl | h1
  · exact this
  · exact h1.grow.trans this
theorem Knows.pass {tr e t u i} (h : Knows tr t i) (he : e.ends t) (hu : e.begins u) : Knows (tr ++ [e]) u i :=
  ⟨tr.length, e, .inr (h.before he), get_last, hu⟩

theorem Under.map {ts ts' t u} (hw : ∀ t c, Waits ts t c → Waits ts' t c) (h : Under ts t u) : Under ts' t u := by
  induction h with
  | child h => exact .child (hw _ _ h)
  | trans h _ ih => exact .trans (hw _ _ h) ih
theorem Under.tail {ts t u c} (h : Under ts t u) (hw : Waits ts u c) : Under ts t c := by
  induction h with
  | child h => exact .trans h (.child hw)
  | trans h _ ih => exact .trans h (ih hw)
theorem Sees.map {ts ts' tr e t i} (hw : ∀ t c, Waits ts t c → Waits ts' t c) (h : Sees ts tr t i) : Sees ts' (tr ++ [e]) t i := by
  induction h with
  | knows h => exact .knows h.grow
  | child h _ ih => exact .child (hw _ _ h) ih
theorem Under.sees {ts tr t u i} (h : Under ts t u) (hk : Knows tr u i) : Sees ts tr t i := by
  induction h with
  | child h => exact .child h (.knows hk)
  | trans h _ ih => exact .child h (ih hk)
theorem not_waits {ts t m p c} (h : ts t = some (.running m p)) : ¬ Waits ts t c := by
  rintro ⟨m', f, n, k, i, h', _⟩; rw [h] at h'; cases h'
theorem not_under {ts t m p u} (h : ts t = some (.running m p)) : ¬ Under ts t u := by
  intro h'; cases h' with
  | child h' => exact not_waits h h'
  | trans h' _ => exact not_waits h h'
theorem Sees.now {ts tr t m p i} (h : ts t = some (.running m p)) (hs : Sees ts tr t i) : Knows tr t i := by
  cases hs with
  | knows h => exact h
  | child h' _ => exact absurd h' (not_waits h)

/-- Threads stay, and their numbers only grow. -/
def Grows (ts ts' : Threads) : Prop := ∀ t th, ts t = some th → ∃ th', ts' t = some th' ∧ th.next ≤ th'.next
theorem Born.grow {ts ts'} (hg : Grows ts ts') : ∀ {x}, Born ts x → Born ts' x
  | .cell (.global _) _, _ => trivial
  | .cell (.at _ _) _, ⟨_, h1, h2⟩ => by
    obtain ⟨th', h3, h4⟩ := hg _ _ h1; exact ⟨th', h3, by omega⟩
  | .handle _, ⟨_, h1⟩ => by obtain ⟨th', h3, _⟩ := hg _ _ h1; exact ⟨th', h3⟩

section
variable {sets : List String} {tr : List Event} {ts ts' : Threads} {H : Held}

/-- Thread t does something on its own: it reads, writes, makes an array or gets what a thread left behind, `New`. -/
theorem Inv.go (h : Inv sets tr ts H) {t m m' p p'} {e : Event} {H' : Held} {New : Things}
    (ht : ts t = some (.running m p)) (ht' : ts' t = some (.running m' p')) (hm : m ≤ m')
    (hts : ∀ u, u ≠ t → ts' u = ts u) (hj : ¬ H.joined t) (he : e.by = t)
    (hsafe : Safe sets p' (ends t) (H'.own t) (H.lent t) (H.seen t))
    (hsame : ∀ u, u ≠ t → ¬ H'.joined u → H'.own u = H.own u ∧ H'.lent u = H.lent u ∧ H'.seen u = H.seen u ∧ ¬ H.joined u)
    (hown : ∀ u x, u ≠ t → H'.own u x → H.own u x)
    (hlent : ∀ u x, H'.lent u x → H.lent u x) (hseen : ∀ u x, H'.seen u x → H.seen u x)
    (ht_own : ∀ x, H'.own t x → H.own t x ∨ New x)
    (hl : H'.lent t = H.lent t) (hs : H'.seen t = H.seen t)
    (hdone : ∀ u, H'.joined u → u ≠ t ∧ ∃ m v, ts u = some (.running m (.done v)))
    (hhandle : ∀ u v, H'.own u (.handle v) → ¬ H'.joined v ∧ v ≠ [])
    (hnew : ∀ x, New x → Born ts' x ∧ ¬ fixed sets x ∧ ¬ H.lent t x ∧ ¬ H.seen t x ∧ ∀ u, u ≠ t → ¬ H'.any u x)
    (hnewK : ∀ i f a j, tr[i]? = some f → f.touches a j → New (.cell a j) → Knows (tr ++ [e]) t i)
    (het : ∀ a j, e.touches a j → H.any t (.cell a j) ∨ fixed sets (.cell a j) ∨ New (.cell a j))
    (hew : ∀ a j, e.writes a j → H.write t (.cell a j) ∨ New (.cell a j)) :
    Inv sets (tr ++ [e]) ts' H' := by
  have hg : Grows ts ts' := by
    intro u th hu
    by_cases e : u = t
    · subst e; rw [ht] at hu; cases hu; exact ⟨_, ht', hm⟩
    · exact ⟨th, (hts u e).trans hu, Nat.le_refl _⟩
  have hw : ∀ a c, Waits ts a c → Waits ts' a c := by
    rintro a c ⟨m, f, n, k, i, h1, h2⟩
    have : a ≠ t := by rintro rfl; rw [ht] at h1; cases h1
    exact ⟨m, f, n, k, i, (hts a this).trans h1, h2⟩
  have last : Knows (tr ++ [e]) t tr.length := ⟨_, e, .inl rfl, get_last, .inl he⟩
  constructor
  · intro u th hu hju
    by_cases e : u = t
    · subst e; rw [ht'] at hu; cases hu; rw [hl, hs]; exact hsafe
    · obtain ⟨h1, h2, h3, h4⟩ := hsame u e hju
      rw [h1, h2, h3]; exact h.safe ((hts u e).symm.trans hu) h4
  · intro u hu
    obtain ⟨h1, m, v, h2⟩ := hdone u hu
    exact ⟨m, v, (hts u h1).trans h2⟩
  · intro k u th hu
    have : ∃ th, ts (k :: u) = some th := by
      by_cases e : k :: u = t
      · exact ⟨_, e ▸ ht⟩
      · exact ⟨th, (hts _ e).symm.trans hu⟩
    obtain ⟨_, h1⟩ := this
    obtain ⟨_, h2, h3⟩ := h.kids h1
    obtain ⟨th', h4, h5⟩ := hg _ _ h2
    exact ⟨th', h4, by omega⟩
  · intro u x hx
    rcases hx with hx | hx | hx
    · by_cases e : u = t
      · subst e; rcases ht_own x hx with hx | hx
        · exact (h.born (.inl hx)).grow hg
        · exact (hnew x hx).1
      · exact (h.born (.inl (hown u x e hx))).grow hg
    · exact (h.born (.inr (.inl (hlent u x hx)))).grow hg
    · exact (h.born (.inr (.inr (hseen u x hx)))).grow hg
  · intro u x hx
    by_cases e : u = t
    · subst e; rcases ht_own x hx with hx | hx
      · rw [hl, hs]; exact h.self hx
      · rw [hl, hs]; exact ⟨(hnew x hx).2.2.1, (hnew x hx).2.2.2.1⟩
    · exact ⟨fun h' => (h.self (hown u x e hx)).1 (hlent u x h'), fun h' => (h.self (hown u x e hx)).2 (hseen u x h')⟩
  · intro u v x hn hx hx'
    by_cases e : u = t
    · subst e; rcases ht_own x hx with hx | hx
      · exact h.own_own hn hx (hown v x (Ne.symm hn) hx')
      · exact (hnew x hx).2.2.2.2 v (Ne.symm hn) (.inl hx')
    · by_cases e' : v = t
      · subst e'; rcases ht_own x hx' with hx' | hx'
        · exact h.own_own hn (hown u x e hx) hx'
        · exact (hnew x hx').2.2.2.2 u e (.inl hx)
      · exact h.own_own hn (hown u x e hx) (hown v x e' hx')
  · intro u v x hn hx hx'
    by_cases e : u = t
    · subst e; rcases ht_own x hx with hx | hx
      · exact (h.own_any hn hx (hx'.imp (hlent v x) (hseen v x))).map hw
      · exact absurd (.inr hx') ((hnew x hx).2.2.2.2 v (Ne.symm hn))
    · exact (h.own_any hn (hown u x e hx) (hx'.imp (hlent v x) (hseen v x))).map hw
  · intro u v x hn hx hx'
    exact (h.lent_any hn (hlent u x hx) (hx'.imp (hlent v x) (hseen v x))).imp (·.map hw) (·.map hw)
  · intro u x hx
    rcases hx with hx | hx
    · by_cases e : u = t
      · subst e; rcases ht_own x hx with hx | hx
        · exact h.not_fixed (.inl hx)
        · exact (hnew x hx).2.1
      · exact h.not_fixed (.inl (hown u x e hx))
    · exact h.not_fixed (.inr (hlent u x hx))
  · exact fun {u v} => hhandle u v
  · intro i f a j hi ha
    rcases get_split hi with hi | ⟨rfl, rfl⟩
    · exact (h.touched hi ha).grow hg
    · rcases het a j ha with h' | h' | h'
      · exact (h.born h').grow hg
      · cases a with
        | global _ => trivial
        | «at» _ _ => exact h'.elim
      · exact (hnew _ h').1
  · intro i f a j hi ha
    rcases get_split hi with hi | ⟨rfl, rfl⟩
    · exact h.wrote hi ha
    · rcases hew a j ha with h' | h'
      · exact h.not_fixed h'
      · exact (hnew _ h').2.1
  · intro i f u a j hi hc
    rcases get_split hi with hi | ⟨rfl, rfl⟩
    · by_cases e : u = t
      · subst e
        have new : f.touches a j → New (.cell a j) → Sees ts' (tr ++ [_]) u i := fun h1 h2 => .knows (hnewK i f a j hi h1 h2)
        rcases hc with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · rcases h2 with h2 | h2
          · rcases ht_own _ h2 with h2 | h2
            · exact (h.know hi (.inl ⟨h1, .inl h2⟩)).map hw
            · exact new (writes_touches h1) h2
          · exact (h.know hi (.inl ⟨h1, .inr (h2.imp (hlent u _) (hseen u _))⟩)).map hw
        · rcases h2 with h2 | h2
          · rcases ht_own _ h2 with h2 | h2
            · exact (h.know hi (.inr ⟨h1, .inl h2⟩)).map hw
            · exact new h1 h2
          · exact (h.know hi (.inr ⟨h1, .inr (hlent u _ h2)⟩)).map hw
      · refine (h.know hi (hc.imp (fun h' => ⟨h'.1, ?_⟩) (fun h' => ⟨h'.1, ?_⟩))).map hw
        · exact h'.2.imp (hown u _ e) (Or.imp (hlent u _) (hseen u _))
        · exact h'.2.imp (hown u _ e) (hlent u _)
    · by_cases e : u = t
      · subst e; exact .knows last
      have no : ∀ {x}, New x → ¬ H'.any u x := fun hx => (hnew _ hx).2.2.2.2 u e
      have nu : ∀ {v}, ¬ Under ts t v := not_under ht
      -- Whoever has this cell too waits for t.
      have up : Under ts u t := by
        rcases hc with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · rcases hew a j h1 with h3 | h3
          · rcases h2 with h2 | h2
            · have h2 := hown u _ e h2
              rcases h3 with h3 | h3
              · exact absurd h2 (h.own_own (Ne.symm e) h3)
              · exact h.own_any e h2 (.inl h3)
            · have h2 := h2.imp (hlent u _) (hseen u _)
              rcases h3 with h3 | h3
              · exact absurd (h.own_any (Ne.symm e) h3 h2) nu
              · exact (h.lent_any (Ne.symm e) h3 h2).resolve_left nu
          · exact absurd h2 (no h3)
        · have h2 : H.write u (.cell a j) := h2.imp (hown u _ e) (hlent u _)
          have h2' := h2
          rcases het a j h1 with h3 | h3 | h3
          · rcases h2 with h2 | h2
            · rcases h3 with h3 | h3
              · exact absurd h2 (h.own_own (Ne.symm e) h3)
              · exact h.own_any e h2 h3
            · rcases h3 with h3 | h3
              · exact absurd (h.own_any (Ne.symm e) h3 (.inl h2)) nu
              · exact (h.lent_any e h2 h3).resolve_right nu
          · exact absurd h3 (h.not_fixed h2')
          · rename_i hq; exact absurd (hq.imp_right .inl) (no h3)
      exact (up.map hw).sees last
end

section
variable {sets : List String} {tr : List Event} {ts ts' : Threads} {H : Held}

theorem kid_ne {t : Tid} {k} : (k :: t) ≠ t := fun h => by have := congrArg List.length h; simp at this

/-- Thread t starts n children. Child i gets `ws i` for good, and `ls i` and `rs i` as long as t waits for it. -/
theorem Inv.start (h : Inv sets tr ts H) {t m p n} {ps : Nat → Proc} {self : Thread} {H' : Held} {ws ls rs : Nat → Things}
    (ht : ts t = some (.running m p)) (ht' : ts' t = some self) (hj : ¬ H.joined t) (hm : self.next = m + n)
    (hkid : ∀ i, i < n → ts' ((m + i) :: t) = some (.running 0 (ps i)))
    (hts : ∀ u, u ≠ t → (∀ i, i < n → u ≠ (m + i) :: t) → ts' u = ts u)
    (hself : (∃ k, self = .running (m + n) k) ∨ ∃ k, self = .waiting (m + n) m n k)
    (hwait : ∀ i x, i < n → ls i x ∨ rs i x → ∃ k, self = .waiting (m + n) m n k)
    (hsafe : Safe sets self.rest (ends t) (H'.own t) (H.lent t) (H.seen t))
    (hsafeK : ∀ i, i < n → Safe sets (ps i) leaves (ws i) (ls i) (rs i))
    (hl : H'.lent t = H.lent t) (hs : H'.seen t = H.seen t) (hjoined : H'.joined = H.joined)
    (hother : ∀ u, u ≠ t → (∀ i, i < n → u ≠ (m + i) :: t) → H'.own u = H.own u ∧ H'.lent u = H.lent u ∧ H'.seen u = H.seen u)
    (hkids : ∀ i, i < n → H'.own ((m + i) :: t) = ws i ∧ H'.lent ((m + i) :: t) = ls i ∧ H'.seen ((m + i) :: t) = rs i)
    (hown : ∀ x, H'.own t x → (H.own t x ∧ ∀ i, i < n → ¬ ws i x) ∨ ∃ i, i < n ∧ x = .handle ((m + i) :: t))
    (hws : ∀ i x, i < n → ws i x → H.own t x ∧ (∀ j, j < n → ¬ ls j x ∧ ¬ rs j x) ∧ ∀ j, j < n → i ≠ j → ¬ ws j x)
    (hls : ∀ i x, i < n → ls i x → H.write t x) (hrs : ∀ i x, i < n → rs i x → H.any t x)
    (hapart : ∀ i j x, i < n → j < n → i ≠ j → ls i x → ¬ ls j x ∧ ¬ rs j x) :
    Inv sets (tr ++ [.start t m n]) ts' H' := by
  have new : ∀ i, ts ((m + i) :: t) = none := by
    intro i
    cases e : ts ((m + i) :: t) with
    | none => rfl
    | some th => obtain ⟨_, h1, h2⟩ := h.kids e; rw [ht] at h1; cases h1; simp [Thread.next] at h2; omega
  have old : ∀ {u th}, ts u = some th → ∀ i, i < n → u ≠ (m + i) :: t := by
    rintro u th hu i _ rfl; rw [new i] at hu; cases hu
  have which : ∀ u, u = t ∨ (∃ i, i < n ∧ u = (m + i) :: t) ∨ (u ≠ t ∧ ∀ i, i < n → u ≠ (m + i) :: t) := by
    intro u
    by_cases e : u = t
    · exact .inl e
    · by_cases e' : ∃ i, i < n ∧ u = (m + i) :: t
      · exact .inr (.inl e')
      · exact .inr (.inr ⟨e, fun i hi h => e' ⟨i, hi, h⟩⟩)
  have hg : Grows ts ts' := by
    intro u th hu
    by_cases e : u = t
    · subst e; rw [ht] at hu; cases hu; exact ⟨_, ht', by rw [hm]; simp [Thread.next]⟩
    · exact ⟨th, (hts u e (old hu)).trans hu, Nat.le_refl _⟩
  have hw : ∀ a c, Waits ts a c → Waits ts' a c := by
    rintro a c ⟨m, f, n, k, i, h1, h2⟩
    have : a ≠ t := by rintro rfl; rw [ht] at h1; cases h1
    exact ⟨m, f, n, k, i, (hts a this (old h1)).trans h1, h2⟩
  have nu : ∀ {v}, ¬ Under ts t v := not_under ht
  have unborn : ∀ {u i}, ¬ H.any u (.handle ((m + i) :: t)) := by
    intro u i hx; obtain ⟨_, h1⟩ := h.born hx; rw [new i] at h1; cases h1
  have waits : ∀ {i x}, i < n → ls i x ∨ rs i x → Waits ts' t ((m + i) :: t) := by
    intro i x hi hx
    obtain ⟨k, hk⟩ := hwait i x hi hx
    subst hk
    exact ⟨_, _, _, _, i, ht', hi, rfl⟩
  -- What a child can use, t could.
  have kidOwn : ∀ {i x}, i < n → H'.own ((m + i) :: t) x → ws i x := fun hi hx => by rw [(hkids _ hi).1] at hx; exact hx
  have kidLent : ∀ {i x}, i < n → H'.lent ((m + i) :: t) x → ls i x := fun hi hx => by rw [(hkids _ hi).2.1] at hx; exact hx
  have kidAny : ∀ {i x}, i < n → H'.lent ((m + i) :: t) x ∨ H'.seen ((m + i) :: t) x → ls i x ∨ rs i x :=
    fun hi hx => by rw [(hkids _ hi).2.1, (hkids _ hi).2.2] at hx; exact hx
  have ofAny : ∀ {i x}, i < n → ls i x ∨ rs i x → H.any t x := fun hi hx => by
    rcases hx with hx | hx
    · exact (hls _ _ hi hx).imp_right .inl
    · exact hrs _ _ hi hx
  constructor
  · intro u th hu hju
    rw [hjoined] at hju
    rcases which u with rfl | ⟨i, hi, rfl⟩ | ⟨h1, h2⟩
    · rw [ht'] at hu; cases hu; rw [hl, hs]; exact hsafe
    · rw [hkid i hi] at hu; cases hu
      obtain ⟨h1, h2, h3⟩ := hkids i hi
      rw [h1, h2, h3]; exact (hsafeK i hi).mono fun _ _ h _ => h
    · obtain ⟨h3, h4, h5⟩ := hother u h1 h2
      rw [h3, h4, h5]; exact h.safe ((hts u h1 h2).symm.trans hu) hju
  · intro u hu
    rw [hjoined] at hu
    obtain ⟨k, v, h1⟩ := h.done hu
    exact ⟨k, v, (hts u (fun e => hj (e ▸ hu)) (old h1)).trans h1⟩
  · intro k u th hu
    rcases which (k :: u) with e | ⟨i, hi, e⟩ | ⟨h1, h2⟩
    · obtain ⟨_, h2, h3⟩ := h.kids (e ▸ ht)
      obtain ⟨th', h4, h5⟩ := hg _ _ h2
      exact ⟨th', h4, by omega⟩
    · cases e; exact ⟨_, ht', by rw [hm]; omega⟩
    · obtain ⟨_, h2, h3⟩ := h.kids ((hts _ h1 h2).symm.trans hu)
      obtain ⟨th', h4, h5⟩ := hg _ _ h2
      exact ⟨th', h4, by omega⟩
  · intro u x hx
    rcases which u with rfl | ⟨i, hi, rfl⟩ | ⟨h1, h2⟩
    · rcases hx with hx | hx
      · rcases hown x hx with hx | ⟨i, hi, rfl⟩
        · exact (h.born (.inl hx.1)).grow hg
        · exact ⟨_, hkid i hi⟩
      · rw [hl, hs] at hx; exact (h.born (.inr hx)).grow hg
    · rcases hx with hx | hx
      · exact (h.born (.inl (hws i x hi (kidOwn hi hx)).1)).grow hg
      · exact (h.born (ofAny hi (kidAny hi hx))).grow hg
    · obtain ⟨h3, h4, h5⟩ := hother u h1 h2
      unfold Held.any at hx; rw [h3, h4, h5] at hx; exact (h.born hx).grow hg
  · intro u x hx
    rcases which u with rfl | ⟨i, hi, rfl⟩ | ⟨h1, h2⟩
    · rw [hl, hs]
      rcases hown x hx with hx | ⟨i, hi, rfl⟩
      · exact h.self hx.1
      · exact ⟨fun h' => unborn (.inr (.inl h')), fun h' => unborn (.inr (.inr h'))⟩
    · have := (hws i x hi (kidOwn hi hx)).2.1 i hi
      rw [(hkids i hi).2.1, (hkids i hi).2.2]; exact this
    · obtain ⟨h3, h4, h5⟩ := hother u h1 h2
      rw [h3] at hx; rw [h4, h5]; exact h.self hx
  · intro u v x hn hx hx'
    rcases which u with rfl | ⟨i, hi, rfl⟩ | ⟨h1, h2⟩ <;> rcases which v with rfl | ⟨j, hj, rfl⟩ | ⟨h1', h2'⟩
    · exact hn rfl
    · have hx' := kidOwn hj hx'
      rcases hown x hx with hx | ⟨i, hi, rfl⟩
      · exact hx.2 j hj hx'
      · exact unborn (.inl (hws j _ hj hx').1)
    · rw [(hother v h1' h2').1] at hx'
      rcases hown x hx with hx | ⟨i, hi, rfl⟩
      · exact h.own_own hn hx.1 hx'
      · exact unborn (.inl hx')
    · have hx := kidOwn hi hx
      rcases hown x hx' with hx' | ⟨j, hj, rfl⟩
      · exact hx'.2 i hi hx
      · exact unborn (.inl (hws i _ hi hx).1)
    · exact (hws i x hi (kidOwn hi hx)).2.2 j hj (fun e => hn (by rw [e])) (kidOwn hj hx')
    · rw [(hother v h1' h2').1] at hx'
      exact h.own_own (Ne.symm h1') (hws i x hi (kidOwn hi hx)).1 hx'
    · rw [(hother u h1 h2).1] at hx
      rcases hown x hx' with hx' | ⟨i, hi, rfl⟩
      · exact h.own_own hn hx hx'.1
      · exact unborn (.inl hx)
    · rw [(hother u h1 h2).1] at hx
      exact h.own_own h1 hx (hws j x hj (kidOwn hj hx')).1
    · rw [(hother u h1 h2).1] at hx; rw [(hother v h1' h2').1] at hx'
      exact h.own_own hn hx hx'
  · intro u v x hn hx hx'
    rcases which u with rfl | ⟨i, hi, rfl⟩ | ⟨h1, h2⟩ <;> rcases which v with rfl | ⟨j, hj, rfl⟩ | ⟨h1', h2'⟩
    · exact absurd rfl hn
    · exact .child (waits hj (kidAny hj hx'))
    · rw [(hother v h1' h2').2.1, (hother v h1' h2').2.2] at hx'
      rcases hown x hx with hx | ⟨i, hi, rfl⟩
      · exact absurd (h.own_any hn hx.1 hx') nu
      · exact absurd (.inr hx') unborn
    · rw [hl, hs] at hx'
      have := h.self (hws i x hi (kidOwn hi hx)).1
      exact absurd hx' (fun h => h.elim this.1 this.2)
    · have := (hws i x hi (kidOwn hi hx)).2.1 j hj
      exact absurd (kidAny hj hx') (fun h => h.elim this.1 this.2)
    · rw [(hother v h1' h2').2.1, (hother v h1' h2').2.2] at hx'
      exact absurd (h.own_any (Ne.symm h1') (hws i x hi (kidOwn hi hx)).1 hx') nu
    · rw [(hother u h1 h2).1] at hx; rw [hl, hs] at hx'
      exact (h.own_any hn hx hx').map hw
    · rw [(hother u h1 h2).1] at hx
      have hx' := kidAny hj hx'
      have w := waits hj hx'
      rcases ofAny hj hx' with hx' | hx'
      · exact absurd hx' (h.own_own h1 hx)
      · exact ((h.own_any h1 hx hx').map hw).tail w
    · rw [(hother u h1 h2).1] at hx; rw [(hother v h1' h2').2.1, (hother v h1' h2').2.2] at hx'
      exact (h.own_any hn hx hx').map hw
  · intro u v x hn hx hx'
    -- One of the two is a child, and the other neither that nor t.
    have side : ∀ {v i}, v ≠ t → i < n → H.write t x → H.lent v x ∨ H.seen v x → Waits ts' t ((m + i) :: t) →
        Under ts' v ((m + i) :: t) := by
      intro v i hv hi h3 h4 w
      rcases h3 with h3 | h3
      · exact absurd (h.own_any (Ne.symm hv) h3 h4) nu
      · exact (((h.lent_any (Ne.symm hv) h3 h4).resolve_left nu).map hw).tail w
    rcases which u with rfl | ⟨i, hi, rfl⟩ | ⟨h1, h2⟩ <;> rcases which v with rfl | ⟨j, hj, rfl⟩ | ⟨h1', h2'⟩
    · exact absurd rfl hn
    · exact .inl (.child (waits hj (kidAny hj hx')))
    · rw [(hother v h1' h2').2.1, (hother v h1' h2').2.2] at hx'
      rw [hl] at hx
      exact (h.lent_any hn hx hx').imp (·.map hw) (·.map hw)
    · exact .inr (.child (waits hi (.inl (kidLent hi hx))))
    · have := hapart i j x hi hj (fun e => hn (by rw [e])) (kidLent hi hx)
      exact absurd (kidAny hj hx') (fun h => h.elim this.1 this.2)
    · rw [(hother v h1' h2').2.1, (hother v h1' h2').2.2] at hx'
      have hx := kidLent hi hx
      exact .inr (side h1' hi (hls i x hi hx) hx' (waits hi (.inl hx)))
    · rw [(hother u h1 h2).2.1] at hx; rw [hl, hs] at hx'
      exact (h.lent_any hn hx hx').imp (·.map hw) (·.map hw)
    · rw [(hother u h1 h2).2.1] at hx
      have hx' := kidAny hj hx'
      have w := waits hj hx'
      rcases ofAny hj hx' with hx' | hx'
      · exact .inl (side h1 hj (.inl hx') (.inl hx) w)
      · exact .inl ((((h.lent_any h1 hx hx').resolve_right nu).map hw).tail w)
    · rw [(hother u h1 h2).2.1] at hx; rw [(hother v h1' h2').2.1, (hother v h1' h2').2.2] at hx'
      exact (h.lent_any hn hx hx').imp (·.map hw) (·.map hw)
  · intro u x hx
    rcases which u with rfl | ⟨i, hi, rfl⟩ | ⟨h1, h2⟩
    · rcases hx with hx | hx
      · rcases hown x hx with hx | ⟨i, hi, rfl⟩
        · exact h.not_fixed (.inl hx.1)
        · exact id
      · rw [hl] at hx; exact h.not_fixed (.inr hx)
    · rcases hx with hx | hx
      · exact h.not_fixed (.inl (hws i x hi (kidOwn hi hx)).1)
      · exact h.not_fixed (hls i x hi (kidLent hi hx))
    · obtain ⟨h3, h4, h5⟩ := hother u h1 h2
      unfold Held.write at hx; rw [h3, h4] at hx; exact h.not_fixed hx
  · intro u v hx
    rw [hjoined]
    rcases which u with rfl | ⟨i, hi, rfl⟩ | ⟨h1, h2⟩
    · rcases hown _ hx with hx | ⟨i, hi, e⟩
      · exact h.handle hx.1
      · cases e; refine ⟨fun hj => ?_, by simp⟩
        obtain ⟨_, _, h1⟩ := h.done hj; rw [new i] at h1; cases h1
    · exact h.handle (hws i _ hi (kidOwn hi hx)).1
    · rw [(hother u h1 h2).1] at hx; exact h.handle hx
  · intro i f a j hi ha
    rcases get_split hi with hi | ⟨rfl, rfl⟩
    · exact (h.touched hi ha).grow hg
    · exact ha.elim
  · intro i f a j hi ha
    rcases get_split hi with hi | ⟨rfl, rfl⟩
    · exact h.wrote hi ha
    · exact ha.elim
  · intro i f u a j hi hc
    rcases get_split hi with hi' | ⟨rfl, rfl⟩
    · rcases which u with rfl | ⟨k, hk, rfl⟩ | ⟨h1, h2⟩
      · refine (h.know hi' (hc.imp (fun h' => ⟨h'.1, ?_⟩) (fun h' => ⟨h'.1, ?_⟩))).map hw
        · rcases h'.2 with hx | hx
          · rcases hown _ hx with hx | ⟨i, hi, e⟩
            · exact .inl hx.1
            · cases e
          · rw [hl, hs] at hx; exact .inr hx
        · rcases h'.2 with hx | hx
          · rcases hown _ hx with hx | ⟨i, hi, e⟩
            · exact .inl hx.1
            · cases e
          · rw [hl] at hx; exact .inr hx
      · have : Sees ts tr t i := by
          refine h.know (a := a) (j := j) hi' (hc.imp (fun h' => ⟨h'.1, ?_⟩) (fun h' => ⟨h'.1, ?_⟩))
          · rcases h'.2 with hx | hx
            · exact .inl (hws k _ hk (kidOwn hk hx)).1
            · exact ofAny hk (kidAny hk hx)
          · rcases h'.2 with hx | hx
            · exact .inl (hws k _ hk (kidOwn hk hx)).1
            · exact hls k _ hk (kidLent hk hx)
        exact .knows ((this.now ht).pass (.inl rfl) (.inr ⟨k, hk, rfl⟩))
      · obtain ⟨h3, h4, h5⟩ := hother u h1 h2
        unfold Held.any Held.write at hc; rw [h3, h4, h5] at hc; exact (h.know hi' hc).map hw
    · rcases hc with ⟨h1, _⟩ | ⟨h1, _⟩ <;> exact h1.elim

/-- All children of t are done, and t goes on. What they could use is for t again. -/
theorem Inv.wake (h : Inv sets tr ts H) {t m f n k} {H' : Held}
    (ht : ts t = some (.waiting m f n k)) (ht' : ts' t = some (.running m k)) (hts : ∀ u, u ≠ t → ts' u = ts u)
    (hdone : ∀ i, i < n → ∃ m v, ts ((f + i) :: t) = some (.running m (.done v)))
    (hown : H'.own = H.own) (hjoined : H'.joined = H.joined)
    (hkids : ∀ i x, i < n → ¬ H'.lent ((f + i) :: t) x ∧ ¬ H'.seen ((f + i) :: t) x)
    (hother : ∀ u, (∀ i, i < n → u ≠ (f + i) :: t) → H'.lent u = H.lent u ∧ H'.seen u = H.seen u) :
    Inv sets (tr ++ [.joinAll t f n]) ts' H' := by
  have which : ∀ u, (∃ i, i < n ∧ u = (f + i) :: t) ∨ (∀ i, i < n → u ≠ (f + i) :: t) := by
    intro u
    by_cases e' : ∃ i, i < n ∧ u = (f + i) :: t
    · exact .inl e'
    · exact .inr fun i hi h => e' ⟨i, hi, h⟩
  have hlent : ∀ {u x}, H'.lent u x → H.lent u x := by
    intro u x hx; rcases which u with ⟨i, hi, rfl⟩ | h1
    · exact absurd hx (hkids i x hi).1
    · rw [(hother u h1).1] at hx; exact hx
  have hseen : ∀ {u x}, H'.seen u x → H.seen u x := by
    intro u x hx; rcases which u with ⟨i, hi, rfl⟩ | h1
    · exact absurd hx (hkids i x hi).2
    · rw [(hother u h1).2] at hx; exact hx
  have tkid : ∀ i, i < n → t ≠ (f + i) :: t := fun i _ => Ne.symm kid_ne
  have hg : Grows ts ts' := by
    intro u th hu
    by_cases e : u = t
    · subst e; rw [ht] at hu; cases hu; exact ⟨_, ht', Nat.le_refl _⟩
    · exact ⟨th, (hts u e).trans hu, Nat.le_refl _⟩
  have mine : ∀ {c}, Waits ts t c → ∃ i, i < n ∧ c = (f + i) :: t := by
    rintro c ⟨_, _, _, _, i, h1, h2⟩; rw [ht] at h1; cases h1; exact ⟨i, h2⟩
  have hw : ∀ {a c}, a ≠ t → Waits ts a c → Waits ts' a c := by
    rintro a c ha ⟨m, f, n, k, i, h1, h2⟩; exact ⟨m, f, n, k, i, (hts a ha).trans h1, h2⟩
  -- Only its children were waited for through t, as those are done.
  have under : ∀ {a b}, Under ts a b → (∀ i, i < n → b ≠ (f + i) :: t) → Under ts' a b := by
    intro a b hu hb
    induction hu with
    | @child a c h1 =>
      refine .child (hw ?_ h1)
      rintro rfl; obtain ⟨i, h2, h3⟩ := mine h1; exact hb i h2 h3
    | @trans a c b h1 h2 ih =>
      refine .trans (hw ?_ h1) (ih hb)
      rintro rfl; obtain ⟨i, h3, rfl⟩ := mine h1
      obtain ⟨_, _, h4⟩ := hdone i h3; exact not_under h4 h2
  have sees : ∀ {u i}, Sees ts tr u i → Sees ts' (tr ++ [.joinAll t f n]) u i := by
    intro u i hs
    induction hs with
    | knows h => exact .knows h.grow
    | @child a c i h1 h2 ih =>
      by_cases e : a = t
      · subst e; obtain ⟨i, h3, rfl⟩ := mine h1
        obtain ⟨_, _, h4⟩ := hdone i h3
        exact .knows ((h2.now h4).pass (.inr ⟨i, h3, rfl⟩) (.inl rfl))
      · exact .child (hw e h1) ih
  have notKid : ∀ {u x}, H'.lent u x ∨ H'.seen u x → ∀ i, i < n → u ≠ (f + i) :: t := by
    rintro u x hx i hi rfl; exact hx.elim (hkids i x hi).1 (hkids i x hi).2
  constructor
  · intro u th hu hju
    rw [hjoined] at hju; rw [hown]
    by_cases e : u = t
    · subst e; rw [ht'] at hu; cases hu
      rw [(hother u tkid).1, (hother u tkid).2]; have := h.safe ht hju; exact this
    · rw [hts u e] at hu
      rcases which u with ⟨i, hi, rfl⟩ | h1
      · have := h.safe hu hju
        obtain ⟨_, _, h4⟩ := hdone i hi; rw [h4] at hu; cases hu; exact this
      · rw [(hother u h1).1, (hother u h1).2]; exact h.safe hu hju
  · intro u hu
    rw [hjoined] at hu
    obtain ⟨m', v, h1⟩ := h.done hu
    exact ⟨m', v, (hts u (by rintro rfl; rw [ht] at h1; cases h1)).trans h1⟩
  · intro k' u th hu
    have : ∃ th, ts (k' :: u) = some th := by
      by_cases e : k' :: u = t
      · exact ⟨_, e ▸ ht⟩
      · exact ⟨th, (hts _ e).symm.trans hu⟩
    obtain ⟨_, h1⟩ := this
    obtain ⟨_, h2, h3⟩ := h.kids h1
    obtain ⟨th', h4, h5⟩ := hg _ _ h2
    exact ⟨th', h4, by omega⟩
  · intro u x hx
    refine (h.born (t := u) ?_).grow hg
    rcases hx with hx | hx | hx
    · rw [hown] at hx; exact .inl hx
    · exact .inr (.inl (hlent hx))
    · exact .inr (.inr (hseen hx))
  · intro u x hx
    rw [hown] at hx; exact ⟨fun h' => (h.self hx).1 (hlent h'), fun h' => (h.self hx).2 (hseen h')⟩
  · intro u v x hn hx hx'
    rw [hown] at hx hx'; exact h.own_own hn hx hx'
  · intro u v x hn hx hx'
    rw [hown] at hx; exact under (h.own_any hn hx (hx'.imp hlent hseen)) (notKid hx')
  · intro u v x hn hx hx'
    exact (h.lent_any hn (hlent hx) (hx'.imp hlent hseen)).imp (under · (notKid hx')) (under · (notKid (.inl hx)))
  · intro u x hx
    rcases hx with hx | hx
    · rw [hown] at hx; exact h.not_fixed (.inl hx)
    · exact h.not_fixed (.inr (hlent hx))
  · intro u v hx; rw [hown] at hx; rw [hjoined]; exact h.handle hx
  · intro i f a j hi ha
    rcases get_split hi with hi | ⟨rfl, rfl⟩
    · exact (h.touched hi ha).grow hg
    · exact ha.elim
  · intro i f a j hi ha
    rcases get_split hi with hi | ⟨rfl, rfl⟩
    · exact h.wrote hi ha
    · exact ha.elim
  · intro i f u a j hi hc
    rcases get_split hi with hi | ⟨rfl, rfl⟩
    · refine sees (h.know (a := a) (j := j) hi (hc.imp (fun h' => ⟨h'.1, ?_⟩) (fun h' => ⟨h'.1, ?_⟩)))
      · exact h'.2.imp (fun h => hown ▸ h) (Or.imp hlent hseen)
      · exact h'.2.imp (fun h => hown ▸ h) hlent
    · rcases hc with ⟨h1, _⟩ | ⟨h1, _⟩ <;> exact h1.elim
end

theorem forChildren_kid {t : Tid} {m n i : Nat} {f : Nat → α} {o : Tid → α} (h : i < n) :
    forChildren t m n f o ((m + i) :: t) = f i := by
  simp [forChildren, h]
theorem forChildren_other {t u : Tid} {m n : Nat} {f : Nat → α} {o : Tid → α} (h : ∀ i, i < n → u ≠ (m + i) :: t) :
    forChildren t m n f o u = o u := by
  cases u with
  | nil => rfl
  | cons j s =>
    simp only [forChildren]
    split
    · next h' =>
      obtain ⟨rfl, h1, h2⟩ := h'
      exact absurd (by rw [Nat.add_sub_cancel' h1]) (h (j - m) (by omega))
    · rfl
theorem forChildren_self {t : Tid} {m n : Nat} {f : Nat → α} {o : Tid → α} : forChildren t m n f o t = o t :=
  forChildren_other fun _ _ => Ne.symm kid_ne

section
variable {sets : List String} {tr : List Event} {c : State} {H : Held}

theorem after_self {t s} : (c.after t s).threads t = some s.self := by simp [State.after]
theorem after_kid {t s i} (h : i < s.n) : (c.after t s).threads ((s.first + i) :: t) = some (.running 0 (s.children i)) := by
  simp only [State.after, kid_ne, ite_false]; exact forChildren_kid h
theorem after_other {t s u} (h : u ≠ t) (h' : ∀ i, i < s.n → u ≠ (s.first + i) :: t) : (c.after t s).threads u = c.threads u := by
  simp only [State.after, h, ite_false]; exact forChildren_other h'

theorem Inv.unborn (h : Inv sets tr c.threads H) {t th i} (ht : c.threads t = some th) (hi : th.next ≤ i) : c.threads (i :: t) = none := by
  cases e : c.threads (i :: t) with
  | none => rfl
  | some th => obtain ⟨_, h1, h2⟩ := h.kids e; rw [ht] at h1; cases h1; omega

theorem Inv.going (h : Inv sets tr c.threads H) {t m p} (ht : c.threads t = some (.running m p)) (hp : ∀ v, p ≠ .done v) : ¬ H.joined t := by
  intro hj; obtain ⟨_, v, h1⟩ := h.done hj; rw [ht] at h1; cases h1; exact hp v rfl

theorem Grows.one {ts ts' : Threads} {t m m' p p'} (ht : ts t = some (.running m p)) (ht' : ts' t = some (.running m' p')) (hm : m ≤ m')
    (hts : ∀ u, u ≠ t → ts' u = ts u) : Grows ts ts' := by
  intro u th hu
  by_cases e : u = t
  · subst e; rw [ht] at hu; cases hu; exact ⟨_, ht', hm⟩
  · exact ⟨th, (hts u e).trans hu, Nat.le_refl _⟩

/-- Every step of a thread keeps `Inv`. -/
theorem Inv.step (h : Inv sets tr c.threads H) {t s} (hs : c.step t = some s) :
    ∃ H', Inv sets (tr ++ [s.event]) (c.after t s).threads H' := by
  have same : s.n = 0 → ∀ u, u ≠ t → (c.after t s).threads u = c.threads u := fun h0 u hu =>
    after_other hu fun i hi => by omega
  unfold State.step at hs
  split at hs
  · -- read
    next m a j k ht =>
    simp only [Option.map_eq_some_iff] at hs
    obtain ⟨n, hn, rfl⟩ := hs
    have hj := h.going ht (by simp)
    have safe := h.safe ht hj
    refine ⟨H, h.go (New := none') ht after_self (Nat.le_refl _) (same rfl) hj rfl (safe.2 n) (fun u _ hu => ⟨rfl, rfl, rfl, hu⟩) (fun _ _ _ hx => hx)
      (fun _ _ hx => hx) (fun _ _ hx => hx) (fun _ hx => .inl hx) rfl rfl ?_ (fun _ _ => h.handle) (fun _ hx => hx.elim)
      (fun _ _ _ _ _ _ hx => hx.elim) ?_ (fun _ _ hx => hx.elim)⟩
    · intro u hu; exact ⟨fun e => hj (e ▸ hu), h.done hu⟩
    · rintro _ _ ⟨rfl, rfl⟩
      rcases safe.1 with h | h | h | h
      · exact .inl (.inl h)
      · exact .inl (.inr (.inl h))
      · exact .inl (.inr (.inr h))
      · exact .inr (.inl h)
  · -- write
    next m a j n k ht =>
    split at hs
    · cases hs
      have hj := h.going ht (by simp)
      have safe := h.safe ht hj
      refine ⟨H, h.go (New := none') ht after_self (Nat.le_refl _) (same rfl) hj rfl safe.2 (fun u _ hu => ⟨rfl, rfl, rfl, hu⟩) (fun _ _ _ hx => hx)
        (fun _ _ hx => hx) (fun _ _ hx => hx) (fun _ hx => .inl hx) rfl rfl ?_ (fun _ _ => h.handle) (fun _ hx => hx.elim)
        (fun _ _ _ _ _ _ hx => hx.elim) ?_ ?_⟩
      · intro u hu; exact ⟨fun e => hj (e ▸ hu), h.done hu⟩
      · rintro _ _ ⟨rfl, rfl⟩; exact .inl (safe.1.imp_right .inl)
      · rintro _ _ ⟨rfl, rfl⟩; exact .inl safe.1
    · cases hs
  · -- alloc
    next m xs k ht =>
    cases hs
    have hj := h.going ht (by simp)
    have fresh : ∀ {j}, ¬ Born c.threads (.cell (.at t m) j) := by
      rintro j ⟨_, h1, h2⟩; rw [ht] at h1; cases h1; exact Nat.lt_irrefl _ h2
    have none : ∀ {u x}, block (.at t m) x → ¬ H.any u x := by
      intro u x hx hu
      cases x with
      | cell b j => cases hx; exact fresh (h.born hu)
      | handle _ => exact hx.elim
    have safe := h.safe ht hj t m fun j => ⟨fun hx => fresh (h.born (.inl hx)), fun hx => fresh (h.born (.inr (.inl hx))), fun hx => fresh (h.born (.inr (.inr hx)))⟩
    refine ⟨{ H with own := fun u => if u = t then (fun x => H.own t x ∨ block (.at t m) x) else H.own u },
      h.go (New := block (.at t m)) ht after_self (Nat.le_succ _) (same rfl) hj rfl ?_ ?_ ?_
      (fun _ _ hx => hx) (fun _ _ hx => hx) ?_ rfl rfl ?_ ?_ ?_ ?_ ?_ ?_⟩
    · simpa using safe
    · intro u hu hju; simp only [hu, ite_false]; exact ⟨trivial, trivial, trivial, hju⟩
    · intro u x hu hx; simpa only [hu, ite_false] using hx
    · intro x hx; simpa using hx
    · intro u hu; exact ⟨fun e => hj (e ▸ hu), h.done hu⟩
    · intro u v hx
      dsimp only at hx; split at hx
      · exact hx.elim h.handle fun h => h.elim
      · exact h.handle hx
    · intro x hx
      refine ⟨?_, ?_, fun h => none hx (.inr (.inl h)), fun h => none hx (.inr (.inr h)), ?_⟩
      · cases x with
        | cell b j => cases hx; exact ⟨_, after_self, Nat.lt_succ_self _⟩
        | handle _ => exact hx.elim
      · cases x with
        | cell b j => cases hx; exact id
        | handle _ => exact hx.elim
      · intro u hu hx'
        unfold Held.any at hx'; simp only [hu, ite_false] at hx'; exact none hx hx'
    · rintro i f a j hi hf hx; cases hx; exact absurd (h.touched hi hf) fresh
    · rintro _ j rfl; exact .inr (.inr rfl)
    · rintro _ j rfl; exact .inr rfl
  · -- spawn
    next m p k ht =>
    cases hs
    have hj := h.going ht (by simp)
    have kid : c.threads (m :: t) = none := h.unborn ht (Nat.le_refl _)
    have none : ∀ {u}, ¬ H.any u (.handle (m :: t)) := by
      intro u hu; obtain ⟨_, h1⟩ := h.born hu; rw [kid] at h1; cases h1
    obtain ⟨v, h1, h2, h3⟩ := h.safe ht hj
    have h3 := h3 (m :: t) (fun h => none (.inl h)) (fun h => none (.inr (.inl h))) (fun h => none (.inr (.inr h)))
    refine ⟨⟨fun u => if u = t then (fun x => (H.own t x ∧ ¬ v x) ∨ x = .handle (m :: t)) else forChildren t m 1 (fun _ => v) H.own u,
        forChildren t m 1 (fun _ => none') H.lent, forChildren t m 1 (fun _ => none') H.seen, H.joined⟩,
      h.start (n := 1) (ps := fun _ => p) (ws := fun _ => v) (ls := fun _ => none') (rs := fun _ => none') ht after_self hj rfl
        (fun i hi => after_kid hi) (fun u h h' => after_other h h') (.inl ⟨_, rfl⟩) (fun _ _ _ hx => (hx.elim id id : False).elim) ?_ (fun _ _ => h2)
        (by dsimp only; exact forChildren_self) (by dsimp only; exact forChildren_self) rfl ?_ ?_ ?_ ?_ (fun _ _ _ hx => hx.elim) (fun _ _ _ hx => hx.elim) (fun _ _ _ _ _ _ hx => hx.elim)⟩
    · simpa [Thread.rest] using h3
    · intro u hu hu'; simp only [hu, ite_false]; exact ⟨forChildren_other hu', forChildren_other hu', forChildren_other hu'⟩
    · intro i hi; simp only [kid_ne, ite_false]; exact ⟨forChildren_kid hi, forChildren_kid hi, forChildren_kid hi⟩
    · intro x hx
      simp only [ite_true] at hx
      exact hx.imp (fun h => ⟨h.1, fun _ _ => h.2⟩) fun h => ⟨0, Nat.zero_lt_one, h⟩
    · intro i x hi hx
      exact ⟨h1 x hx, fun _ _ => ⟨id, id⟩, fun j hj hij => absurd (by omega) hij⟩
  · -- join
    next m u k ht =>
    split at hs
    · next m' v hu =>
      cases hs
      have hj := h.going ht (by simp)
      obtain ⟨h1, h2⟩ := h.safe ht hj
      obtain ⟨h3, h4⟩ := h.handle h1
      have hut : u ≠ t := by rintro rfl; rw [ht] at hu; cases hu
      obtain ⟨h5, h6⟩ : leaves v (H.own u) := h.safe hu h3 h4
      have only : ∀ {w x}, v.things x → w ≠ u → ¬ H.any w x := by
        rintro w x hx hw (h' | h')
        · exact h.own_own (Ne.symm hw) (h6 x hx) h'
        · exact not_under hu (h.own_any (Ne.symm hw) (h6 x hx) h')
      have hg : Grows c.threads (c.after t { event := .join t u, self := .running m (k v) }).threads :=
        .one ht after_self (Nat.le_refl _) (same rfl)
      refine ⟨⟨fun w => if w = t then (fun x => (H.own t x ∧ x ≠ .handle u) ∨ v.things x) else if w = u then none' else H.own w,
          fun w => if w = u then none' else H.lent w, fun w => if w = u then none' else H.seen w, fun w => w = u ∨ H.joined w⟩,
        h.go (New := v.things) ht after_self (Nat.le_refl _) (same rfl) hj rfl ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ (fun _ _ hx => hx.elim) (fun _ _ hx => hx.elim)⟩
      · simp only [ite_true]
        exact h2 v h5 fun x hx => ⟨fun h => only hx (Ne.symm hut) (.inl h), fun h => only hx (Ne.symm hut) (.inr (.inl h)),
          fun h => only hx (Ne.symm hut) (.inr (.inr h))⟩
      · intro w hw hj'
        have : w ≠ u := fun e => hj' (.inl e)
        simp only [hw, this, ite_false]; exact ⟨trivial, trivial, trivial, fun h => hj' (.inr h)⟩
      · intro w x hw hx
        simp only [hw, ite_false] at hx; split at hx
        · exact hx.elim
        · exact hx
      · intro w x hx; dsimp only at hx; split at hx
        · exact hx.elim
        · exact hx
      · intro w x hx; dsimp only at hx; split at hx
        · exact hx.elim
        · exact hx
      · intro x hx; simp only [ite_true] at hx; exact hx.imp_left (·.1)
      · simp only [Ne.symm hut, ite_false]
      · simp only [Ne.symm hut, ite_false]
      · rintro w (rfl | hw)
        · exact ⟨hut, _, _, hu⟩
        · exact ⟨fun e => hj (e ▸ hw), h.done hw⟩
      · intro w v' hx
        dsimp only at hx; split at hx
        · rcases hx with hx | hx
          · refine ⟨fun h' => h'.elim (fun e => hx.2 (by rw [e])) (h.handle hx.1).1, (h.handle hx.1).2⟩
          · refine ⟨fun h' => h'.elim (fun e => ?_) (h.handle (h6 _ hx)).1, (h.handle (h6 _ hx)).2⟩
            subst e; exact h.own_own hut (h6 _ hx) h1
        · next hw =>
          split at hx
          · exact hx.elim
          · refine ⟨fun h' => h'.elim (fun e => ?_) (h.handle hx).1, (h.handle hx).2⟩
            subst e; exact h.own_own hw hx h1
      · intro x hx
        have hx' := h6 x hx
        refine ⟨(h.born (.inl hx')).grow hg, h.not_fixed (.inl hx'), fun h => only hx (Ne.symm hut) (.inr (.inl h)),
          fun h => only hx (Ne.symm hut) (.inr (.inr h)), fun w hw h' => ?_⟩
        by_cases e : w = u
        · unfold Held.any at h'; simp only [e, hut, ite_true, ite_false] at h'
          exact h'.elim id (·.elim id id)
        · unfold Held.any at h'; simp only [e, hw, ite_false] at h'; exact only hx e h'
      · intro i f a j hi hf hx
        exact ((h.know hi (.inr ⟨hf, .inl (h6 _ hx)⟩)).now hu).pass (.inr rfl) (.inl rfl)
    · cases hs
  · -- par
    next m n ps k ht =>
    cases hs
    have hj := h.going ht (by simp)
    obtain ⟨ls, rs, h1, h2, h3, h4, h5⟩ := h.safe ht hj
    refine ⟨⟨forChildren t m n (fun _ => none') H.own, forChildren t m n ls H.lent, forChildren t m n rs H.seen, H.joined⟩,
      h.start (n := n) (ps := ps) (ws := fun _ => none') (ls := ls) (rs := rs) ht after_self hj rfl
        (fun i hi => after_kid hi) (fun u h h' => after_other h h') (.inr ⟨_, rfl⟩) (fun _ _ _ _ => ⟨_, rfl⟩) ?_ h4
        (by dsimp only; exact forChildren_self) (by dsimp only; exact forChildren_self) rfl ?_ ?_ ?_ (fun _ _ _ hx => hx.elim) (fun i x => h1 i x) (fun i x => h2 i x) h3⟩
    · dsimp only; rw [forChildren_self]; exact h5
    · intro u _ hu'; dsimp only; exact ⟨forChildren_other hu', forChildren_other hu', forChildren_other hu'⟩
    · intro i hi; dsimp only; exact ⟨forChildren_kid hi, forChildren_kid hi, forChildren_kid hi⟩
    · intro x hx
      dsimp only at hx; rw [forChildren_self] at hx; exact .inl ⟨hx, fun _ _ h => h⟩
  · -- all children are done
    next m f n k ht =>
    split at hs
    · next hall =>
      cases hs
      refine ⟨{ H with lent := forChildren t f n (fun _ => none') H.lent, seen := forChildren t f n (fun _ => none') H.seen },
        h.wake ht after_self (same rfl) ?_ rfl rfl ?_ fun u hu => by dsimp only; exact ⟨forChildren_other hu, forChildren_other hu⟩⟩
      · intro i hi
        have := List.all_eq_true.1 hall i (List.mem_range.2 hi)
        unfold isDone at this; split at this
        · next h' => exact ⟨_, _, h'⟩
        · cases this
      · intro i x hi
        dsimp only; rw [forChildren_kid hi, forChildren_kid hi]; exact ⟨id, id⟩
    · cases hs
  · cases hs

/-- What a step touches, the thread could use. Or it is a new array, that was not there before. -/
theorem Inv.touches (h : Inv sets tr c.threads H) {t s} (hs : c.step t = some s) :
    s.event.by = t ∧
    (∀ a j, s.event.touches a j → (∃ m p, c.threads t = some (.running m p)) ∧
      (H.any t (.cell a j) ∨ fixed sets (.cell a j) ∨ ¬ Born c.threads (.cell a j))) ∧
    (∀ a j, s.event.writes a j → H.write t (.cell a j) ∨ ¬ Born c.threads (.cell a j)) := by
  unfold State.step at hs
  split at hs
  · next m a j k ht =>
    simp only [Option.map_eq_some_iff] at hs
    obtain ⟨n, hn, rfl⟩ := hs
    have safe := h.safe ht (h.going ht (by simp))
    refine ⟨rfl, ?_, fun _ _ hx => hx.elim⟩
    rintro _ _ ⟨rfl, rfl⟩
    refine ⟨⟨_, _, ht⟩, ?_⟩
    rcases safe.1 with h | h | h | h
    · exact .inl (.inl h)
    · exact .inl (.inr (.inl h))
    · exact .inl (.inr (.inr h))
    · exact .inr (.inl h)
  · next m a j n k ht =>
    split at hs
    · cases hs
      have safe := h.safe ht (h.going ht (by simp))
      refine ⟨rfl, ?_, ?_⟩
      · rintro _ _ ⟨rfl, rfl⟩; exact ⟨⟨_, _, ht⟩, .inl (safe.1.imp_right .inl)⟩
      · rintro _ _ ⟨rfl, rfl⟩; exact .inl safe.1
    · cases hs
  · next m xs k ht =>
    cases hs
    have fresh : ∀ {j}, ¬ Born c.threads (.cell (.at t m) j) := by
      rintro j ⟨_, h1, h2⟩; rw [ht] at h1; cases h1; exact Nat.lt_irrefl _ h2
    refine ⟨rfl, ?_, ?_⟩
    · rintro _ j rfl; exact ⟨⟨_, _, ht⟩, .inr (.inr fresh)⟩
    · rintro _ j rfl; exact .inr fresh
  · cases hs; exact ⟨rfl, fun _ _ hx => hx.elim, fun _ _ hx => hx.elim⟩
  · split at hs
    · cases hs; exact ⟨rfl, fun _ _ hx => hx.elim, fun _ _ hx => hx.elim⟩
    · cases hs
  · cases hs; exact ⟨rfl, fun _ _ hx => hx.elim, fun _ _ hx => hx.elim⟩
  · split at hs
    · cases hs; exact ⟨rfl, fun _ _ hx => hx.elim, fun _ _ hx => hx.elim⟩
    · cases hs
  · cases hs

/-- What a step touches was written before, and what it writes was touched before: all of that happened before it. -/
theorem Inv.before (h : Inv sets tr c.threads H) {t s} (hs : c.step t = some s) {i : Nat} {f : Event} {a k} (hi : tr[i]? = some f)
    (hc : (f.writes a k ∧ s.event.touches a k) ∨ (f.touches a k ∧ s.event.writes a k)) : Before (tr ++ [s.event]) i tr.length := by
  obtain ⟨hby, h1, h2⟩ := h.touches hs
  have ht : s.event.touches a k := hc.elim (·.2) fun h => writes_touches h.2
  have hf : f.touches a k := hc.elim (fun h => writes_touches h.1) (·.1)
  obtain ⟨⟨m, p, h3⟩, h4⟩ := h1 a k ht
  have : Sees c.threads tr t i := by
    rcases hc with ⟨h5, -⟩ | ⟨-, h5⟩
    · rcases h4 with h4 | h4 | h4
      · exact h.know hi (.inl ⟨h5, h4⟩)
      · exact absurd h4 (h.wrote hi h5)
      · exact absurd (h.touched hi hf) h4
    · rcases h2 a k h5 with h6 | h6
      · exact h.know hi (.inr ⟨hf, h6⟩)
      · exact absurd (h.touched hi hf) h6
  exact (this.now h3).before (.inl hby)
end

/-- At the start there is one thread, and it can write to all globals that the program sets. -/
theorem start_inv {P : Program} (h : check P = .ok ()) (fuel : Nat) :
    Inv P.sets [] (start P fuel).threads ⟨fun _ => none', fun t => if t = [] then ofProgram P.sets else none', fun _ => none', fun _ => False⟩ := by
  have only : ∀ {t th}, (start P fuel).threads t = some th → t = [] ∧ th = .running 0 (run P fuel P.main .nil) := by
    intro t th ht
    cases t with
    | nil => cases ht; exact ⟨rfl, rfl⟩
    | cons _ _ => cases ht
  constructor
  · intro t th ht _
    obtain ⟨rfl, rfl⟩ := only ht
    exact (check_safe h fuel).mono fun _ _ _ hn => absurd rfl hn
  · intro _ h; exact h.elim
  · intro k t th ht; exact absurd (only ht).1 (by simp)
  · rintro t x (h | h | h)
    · exact h.elim
    · dsimp only at h; split at h
      · cases x with
        | cell a j => cases a with
          | global _ => trivial
          | «at» _ _ => exact h.elim
        | handle _ => exact h.elim
      · exact h.elim
    · exact h.elim
  · intro _ _ h; exact h.elim
  · intro _ _ _ _ h; exact h.elim
  · intro _ _ _ _ h; exact h.elim
  · intro t u x hn h1 h2
    rcases h2 with h2 | h2
    · dsimp only at h1 h2
      by_cases e : t = []
      · rw [ite_eq_right (fun e' => hn (e.trans e'.symm))] at h2; exact h2.elim
      · rw [ite_eq_right e] at h1; exact h1.elim
    · exact h2.elim
  · rintro t x (h | h) hf
    · exact h
    · dsimp only at h; split at h
      · cases x with
        | cell a j => cases a with
          | global _ => exact hf h.1
          | «at» _ _ => exact h
        | handle _ => exact h
      · exact h
  · intro _ _ h; exact h.elim
  · intro i e a j hi; simp at hi
  · intro i e a j hi; simp at hi
  · intro i e t a j hi; simp at hi

theorem runs_inv {P : Program} (h : check P = .ok ()) {fuel tr c} (hr : Runs (start P fuel) tr c) :
    (∃ H, Inv P.sets tr c.threads H) ∧
    ∀ (i j : Nat) (e f : Event) (a : Addr) (k : Nat), i < j → tr[i]? = some e → tr[j]? = some f →
      ((e.writes a k ∧ f.touches a k) ∨ (e.touches a k ∧ f.writes a k)) → Before tr i j := by
  induction hr with
  | nil => exact ⟨⟨_, start_inv h fuel⟩, fun i j e f a k _ hi => by simp at hi⟩
  | @step tr d t s _ hs ih =>
    obtain ⟨⟨H, hH⟩, ih⟩ := ih
    refine ⟨hH.step hs, fun i j e f a k hij hi hj hc => ?_⟩
    rcases get_split hj with hj | ⟨rfl, rfl⟩
    · have hlt := (List.getElem?_eq_some_iff.1 hj).1
      rcases get_split hi with hi | ⟨rfl, rfl⟩
      · exact (ih i j e f a k hij hi hj hc).grow
      · omega
    · rcases get_split hi with hi | ⟨rfl, rfl⟩
      · exact hH.before hs hi hc
      · omega

/-- **A program that passes the check has no data race**, however far it runs, and in whatever order its threads take their
steps. -/
theorem no_data_race {P : Program} (h : check P = .ok ()) {fuel tr c} (hr : Runs (start P fuel) tr c) : ¬ Race tr := by
  rintro ⟨i, j, e, f, a, k, hi, hj, hne, hc, h1, h2⟩
  have all := (runs_inv h hr).2
  rcases Nat.lt_trichotomy i j with hij | rfl | hij
  · exact h1 (all i j e f a k hij hi hj hc)
  · rw [hi] at hj; cases hj; exact hne rfl
  · exact h2 (all j i f e a k hij hj hi (hc.symm.imp And.symm And.symm))

/-! ### The same answer in every order

Two steps of different threads can be swapped: neither changes what the other one sees, as they do not touch the same cell. So
two runs of a program that go different ways can always meet again. -/

section
variable {sets : List String} {tr : List Event} {c : State} {H : Held}

/-- The number that a step gives its first child, or its new array, was not used before. -/
theorem step_shape {t s} (hs : c.step t = some s) : ∃ th, c.threads t = some th ∧ (∀ m v, th ≠ .running m (.done v)) ∧
    (s.n ≠ 0 → s.first = th.next) ∧
    (∀ a j n, s.effect = .write a j n → s.event = .write t a j ∧ ∃ m p, th = .running m p) ∧
    (∀ a xs, s.effect = .alloc a xs → a = .at t th.next) := by
  unfold State.step at hs
  split at hs
  · next ht =>
    simp only [Option.map_eq_some_iff] at hs; obtain ⟨n, hn, rfl⟩ := hs
    exact ⟨_, ht, by simp, by simp, by simp, by simp⟩
  · next ht =>
    split at hs
    · cases hs; exact ⟨_, ht, by simp, by simp, by rintro a j n h; cases h; exact ⟨rfl, _, _, rfl⟩, by simp⟩
    · cases hs
  · next ht => cases hs; exact ⟨_, ht, by simp, by simp, by simp, by rintro a xs h; cases h; rfl⟩
  · next ht => cases hs; exact ⟨_, ht, by simp, by simp [Thread.next], by simp, by simp⟩
  · next ht =>
    split at hs
    · cases hs; exact ⟨_, ht, by simp, by simp, by simp, by simp⟩
    · cases hs
  · next ht => cases hs; exact ⟨_, ht, by simp, by simp [Thread.next], by simp, by simp⟩
  · next ht =>
    split at hs
    · cases hs; exact ⟨_, ht, by simp, by simp, by simp, by simp⟩
    · cases hs
  · cases hs

theorem Inv.newKid (h : Inv sets tr c.threads H) {t s} (hs : c.step t = some s) {i} (hi : i < s.n) :
    c.threads ((s.first + i) :: t) = none := by
  obtain ⟨th, h1, -, h2, -⟩ := step_shape hs
  exact h.unborn h1 (by rw [h2 (by omega)]; omega)

/-- A step changes no other thread that is there. -/
theorem Inv.stays (h : Inv sets tr c.threads H) {t s} (hs : c.step t = some s) {u th} (hu : c.threads u = some th) (hne : u ≠ t) :
    (c.after t s).threads u = some th := by
  rw [after_other hne, hu]
  rintro i hi rfl; rw [h.newKid hs hi] at hu; cases hu

/-- What one thread writes now, no other thread can touch now. -/
theorem Inv.exclusive (h : Inv sets tr c.threads H) {t u m p m' p'} (hne : t ≠ u) (ht : c.threads t = some (.running m p))
    (hu : c.threads u = some (.running m' p')) {x} (hx : H.write t x) : ¬ H.any u x := by
  intro hx'
  rcases hx with hx | hx
  · rcases hx' with hx' | hx'
    · exact h.own_own hne hx hx'
    · exact not_under ht (h.own_any hne hx hx')
  · rcases hx' with hx' | hx'
    · exact not_under hu (h.own_any (Ne.symm hne) hx' (.inl hx))
    · exact (h.lent_any hne hx hx').elim (not_under ht) (not_under hu)

theorem Inv.heap_stays (h : Inv sets tr c.threads H) {t u s m p} (hs : c.step t = some s) (hne : t ≠ u)
    (hu : c.threads u = some (.running m p)) {a j} (hx : H.any u (.cell a j) ∨ fixed sets (.cell a j)) :
    ((c.after t s).heap a)[j]? = (c.heap a)[j]? := by
  obtain ⟨th, h1, -, -, h2, h3⟩ := step_shape hs
  show (s.effect.on c.heap a)[j]? = _
  cases e : s.effect with
  | nothing => rfl
  | write b k n =>
    obtain ⟨h4, m', p', rfl⟩ := h2 b k n e
    simp only [Effect.on]; split
    · next hab =>
      subst hab
      have hw : H.write t (.cell a k) := by
        have h5 := h1
        unfold State.step at hs; rw [h1] at hs
        split at hs <;> try (first | (cases hs; done) | (cases hs; cases e; done))
        · simp only [Option.map_eq_some_iff] at hs; obtain ⟨n, hn, rfl⟩ := hs; cases e
        · next heq =>
          split at hs
          · cases hs; cases heq; cases e; exact (h.safe h5 (h.going h5 (by simp))).1
          · cases hs
        · split at hs
          · cases hs; cases e
          · cases hs
        · split at hs
          · cases hs; cases e
          · cases hs
      have : k ≠ j := by
        rintro rfl
        exact hx.elim (h.exclusive hne h1 hu hw) (h.not_fixed hw)
      exact List.getElem?_set_ne this
    · rfl
  | alloc b xs =>
    simp only [Effect.on]; split
    · next hab =>
      subst hab; have := h3 a xs e; subst this
      rcases hx with hx | hx
      · obtain ⟨_, h4, h5⟩ := h.born hx; rw [h1] at h4; cases h4; exact absurd h5 (Nat.lt_irrefl _)
      · exact hx.elim
    · rfl

theorem len_stays {t s a} (hs : c.step t = some s) (hx : ∃ j, Born c.threads (.cell a j)) :
    ((c.after t s).heap a).length = (c.heap a).length := by
  obtain ⟨th, h1, -, -, -, h3⟩ := step_shape hs
  show (s.effect.on c.heap a).length = _
  cases e : s.effect with
  | nothing => rfl
  | write b k n => simp only [Effect.on]; split <;> simp
  | alloc b xs =>
    simp only [Effect.on]; split
    · next hab =>
      subst hab; have := h3 a xs e; subst this
      obtain ⟨_, _, h4, h5⟩ := hx; rw [h1] at h4; cases h4; exact absurd h5 (Nat.lt_irrefl _)
    · rfl

/-- Thread u can still take its step after t took one. -/
theorem Inv.still (h : Inv sets tr c.threads H) {t u s r} (hne : t ≠ u) (hs : c.step t = some s) (hr : c.step u = some r) :
    (c.after t s).step u = some r := by
  obtain ⟨th, hu, -⟩ := step_shape hr
  have hu' := h.stays hs hu (Ne.symm hne)
  have over : ∀ {w}, isDone (c.threads w) = true → (c.after t s).threads w = c.threads w := by
    intro w hw
    cases e : c.threads w with
    | none => rw [e] at hw; cases hw
    | some th' =>
      refine h.stays hs e ?_
      rintro rfl
      obtain ⟨th'', h1, h2, -⟩ := step_shape hs
      rw [e] at h1; cases h1; rw [e] at hw
      unfold isDone at hw; split at hw
      · next h3 => cases h3; exact h2 _ _ rfl
      · cases hw
  unfold State.step at hr ⊢
  rw [hu] at hr; rw [hu']
  cases th with
  | running m p =>
    have hj := h.going hu
    cases p with
    | halt => cases hr
    | done v => cases hr
    | read a j k =>
      have safe := h.safe hu (hj (by simp))
      dsimp only at hr ⊢
      rw [h.heap_stays hs hne hu]; exact hr
      rcases safe.1 with h | h | h | h
      · exact .inl (.inl h)
      · exact .inl (.inr (.inl h))
      · exact .inl (.inr (.inr h))
      · exact .inr h
    | write a j n k =>
      have safe := h.safe hu (hj (by simp))
      dsimp only at hr ⊢
      rw [len_stays hs ⟨j, h.born (safe.1.imp_right .inl)⟩]; exact hr
    | alloc xs k => exact hr
    | spawn p k => exact hr
    | join w k =>
      dsimp only at hr ⊢
      have : isDone (c.threads w) = true := by
        split at hr
        · next h1 => rw [h1]; rfl
        · cases hr
      rw [over this]; exact hr
    | par n ps k => exact hr
  | waiting m f n k =>
    dsimp only at hr ⊢
    split at hr
    · next hall =>
      rw [ite_eq_left]; exact hr
      refine List.all_eq_true.2 fun i hi => ?_
      have := List.all_eq_true.1 hall i hi
      rw [over this]; exact this
    · cases hr

/-- In which of the two orders does not matter. -/
theorem Inv.swap (h : Inv sets tr c.threads H) {t u s r} (hne : t ≠ u) (hs : c.step t = some s) (hr : c.step u = some r) :
    (c.after t s).after u r = (c.after u r).after t s := by
  obtain ⟨th, h1, -, -, -, h3⟩ := step_shape hs
  obtain ⟨th', h1', -, -, -, h3'⟩ := step_shape hr
  have writes : ∀ {t s a j n}, c.step t = some s → s.effect = .write a j n → H.write t (.cell a j) ∧ ∃ m p, c.threads t = some (.running m p) := by
    intro t s a j n hs he
    obtain ⟨th, h4, -, -, h5, -⟩ := step_shape hs
    obtain ⟨h6, m, p, rfl⟩ := h5 a j n he
    refine ⟨?_, m, p, h4⟩
    unfold State.step at hs; rw [h4] at hs
    cases p with
    | write a j n k =>
      dsimp only at hs; split at hs
      · cases hs; cases he; exact (h.safe h4 (h.going h4 (by simp))).1
      · cases hs
    | read a j k => simp only [Option.map_eq_some_iff] at hs; obtain ⟨n, hn, rfl⟩ := hs; cases he
    | join w k => dsimp only at hs; split at hs <;> cases hs; cases he
    | halt | done _ => cases hs
    | _ => cases hs; cases he
  have old : ∀ {t s u r a j n b xs}, c.step t = some s → s.effect = .write a j n → c.step u = some r → r.effect = .alloc b xs → a ≠ b := by
    rintro t s u r a j n b xs hs he hr he' rfl
    obtain ⟨th, h4, -, -, -, h5⟩ := step_shape hr
    have := h5 a xs he'; subst this
    obtain ⟨_, h6, h7⟩ := h.born ((writes hs he).1.imp_right .inl)
    rw [h4] at h6; cases h6; exact Nat.lt_irrefl _ h7
  unfold State.after
  congr 1
  · funext b
    cases e : s.effect with
    | nothing => rfl
    | write a j n =>
      cases e' : r.effect with
      | nothing => rfl
      | write a' j' n' =>
        simp only [Effect.on]
        by_cases hb : b = a
        case neg => simp only [hb, ite_false]
        by_cases hb' : b = a'
        case neg => simp only [hb', ite_false]
        subst hb; subst hb'
        simp only [ite_true]
        refine List.set_comm _ _ ?_
        rintro rfl
        obtain ⟨h4, m, p, h5⟩ := writes hs e
        obtain ⟨h4', m', p', h5'⟩ := writes hr e'
        exact h.exclusive hne h5 h5' h4 (h4'.imp_right .inl)
      | alloc a' xs =>
        have := old hs e hr e'
        simp only [Effect.on]
        by_cases hb : b = a
        · subst hb; simp [this]
        · simp [hb]
    | alloc a xs =>
      cases e' : r.effect with
      | nothing => rfl
      | write a' j' n' =>
        have := old hr e' hs e
        simp only [Effect.on]
        by_cases hb : b = a'
        · subst hb; simp [this]
        · simp [hb]
      | alloc a' xs' =>
        have : a ≠ a' := by
          rw [h3 a xs e, h3' a' xs' e']; intro e; injection e with e _; exact hne e
        simp only [Effect.on]
        by_cases hb : b = a
        · subst hb; simp [this]
        · simp [hb]
  · funext w
    have old : ∀ {t s u th}, c.step t = some s → c.threads u = some th → ∀ i, i < s.n → u ≠ (s.first + i) :: t := by
      rintro t s u th hs hu i hi rfl; rw [h.newKid hs hi] at hu; cases hu
    by_cases hw : w = t
    · subst hw
      simp only [hne, ite_true, ite_false]
      rw [forChildren_other (old hr h1)]; simp
    · by_cases hw' : w = u
      · subst hw'
        simp only [hw, ite_true, ite_false]
        rw [forChildren_other (old hs h1')]; simp
      · simp only [hw, hw', ite_false]
        by_cases k : ∃ i, i < s.n ∧ w = (s.first + i) :: t
        · obtain ⟨i, hi, rfl⟩ := k
          rw [forChildren_kid hi, forChildren_other (u := (s.first + i) :: t) (t := u)]
          · simp only [hw, ite_false]; rw [forChildren_kid hi]
          · intro j _ e; injection e with _ e; exact hne e
        · have k : ∀ i, i < s.n → w ≠ (s.first + i) :: t := fun i hi e => k ⟨i, hi, e⟩
          by_cases k' : ∃ i, i < r.n ∧ w = (r.first + i) :: u
          · obtain ⟨i, hi, rfl⟩ := k'
            rw [forChildren_kid hi, forChildren_other k]
            simp only [hw', ite_false]; rw [forChildren_kid hi]
          · have k' : ∀ i, i < r.n → w ≠ (r.first + i) :: u := fun i hi e => k' ⟨i, hi, e⟩
            rw [forChildren_other k', forChildren_other k]
            simp only [hw, ite_false]
            rw [forChildren_other k]
            simp only [hw', ite_false]
            rw [forChildren_other k']
end

/-- Steps without what they did, from the front. -/
inductive Reaches : State → State → Prop
  | refl {c} : Reaches c c
  | step {c : State} {t s d} : c.step t = some s → Reaches (c.after t s) d → Reaches c d

theorem Reaches.trans {a b c} (h : Reaches a b) (h' : Reaches b c) : Reaches a c := by
  induction h with
  | refl => exact h'
  | step hs _ ih => exact .step hs (ih h')
theorem Runs.reaches {c tr d} (h : Runs c tr d) : Reaches c d := by
  induction h with
  | nil => exact .refl
  | step _ hs ih => exact ih.trans (.step hs .refl)

def Good (sets : List String) (c : State) : Prop := ∃ tr H, Inv sets tr c.threads H
theorem Good.step {sets c t s} (h : Good sets c) (hs : c.step t = some s) : Good sets (c.after t s) := by
  obtain ⟨tr, H, h⟩ := h
  obtain ⟨H', h'⟩ := h.step hs
  exact ⟨_, H', h'⟩

theorem meet_one {sets c d t s} (hc : Good sets c) (hs : c.step t = some s) (hd : Reaches c d) :
    ∃ e, Reaches (c.after t s) e ∧ (d = e ∨ ∃ t s, d.step t = some s ∧ d.after t s = e) := by
  induction hd generalizing t s with
  | refl => exact ⟨_, .refl, .inr ⟨t, s, hs, rfl⟩⟩
  | @step c u r d hr hd ih =>
    by_cases e : t = u
    · subst e; rw [hs] at hr; cases hr; exact ⟨d, hd, .inl rfl⟩
    · obtain ⟨tr, H, h⟩ := id hc
      obtain ⟨e', h1, h2⟩ := ih (hc.step hr) (h.still (Ne.symm e) hr hs)
      refine ⟨e', .step (h.still e hs hr) ?_, h2⟩
      rw [h.swap e hs hr]; exact h1

/-- However two runs differ, they can go on to the same state. -/
theorem meet {sets c b d} (hc : Good sets c) (hb : Reaches c b) (hd : Reaches c d) : ∃ e, Reaches b e ∧ Reaches d e := by
  induction hb generalizing d with
  | refl => exact ⟨d, hd, .refl⟩
  | @step c t s b hs _ ih =>
    obtain ⟨e, h1, h2⟩ := meet_one hc hs hd
    obtain ⟨e', h3, h4⟩ := ih (hc.step hs) h1
    refine ⟨e', h3, ?_⟩
    rcases h2 with rfl | ⟨t, s, h5, rfl⟩
    · exact h4
    · exact .step h5 h4

/-- What the first thread gave, if it is done. -/
def State.answer (c : State) : Option Val :=
  match c.threads [] with
  | some (.running _ (.done v)) => some v
  | _ => none

theorem Reaches.answer {c d v} (h : Reaches c d) (hv : c.answer = some v) : d.answer = some v := by
  induction h with
  | refl => exact hv
  | @step c t s d hs _ ih =>
    refine ih ?_
    have : [] ≠ t := by
      rintro rfl
      unfold State.answer at hv; split at hv
      · next h => unfold State.step at hs; rw [h] at hs; cases hs
      · cases hv
    unfold State.answer at hv ⊢
    rw [show (c.after t s).threads [] = c.threads [] from by simp [State.after, this, forChildren]]; exact hv

/-- Nobody can go on. -/
def State.over (c : State) : Prop := ∀ t, c.step t = none

/-- **All orders end the same**: two runs that cannot go on have the same arrays, and every thread gave the same. -/
theorem same_end {P : Program} (h : check P = .ok ()) {fuel tr tr' c d} (hc : Runs (start P fuel) tr c) (hd : Runs (start P fuel) tr' d)
    (oc : c.over) (od : d.over) : c = d := by
  obtain ⟨e, h1, h2⟩ := meet ⟨_, _, start_inv h fuel⟩ hc.reaches hd.reaches
  have stop : ∀ {c}, c.over → Reaches c e → c = e := by
    intro c oc h; cases h with
    | refl => rfl
    | step hs _ => rw [oc] at hs; cases hs
  rw [stop oc h1, stop od h2]

/-! Fuel is only there because a program can run forever. With more of it, a thread does the same and then more. -/

/-- q does what p does, and maybe goes on where p halts. -/
inductive Longer : Proc → Proc → Prop
  | halt : Longer .halt q
  | done : Longer (.done v) (.done v)
  | read : (∀ n, Longer (k n) (k' n)) → Longer (.read a j k) (.read a j k')
  | write : Longer k k' → Longer (.write a j n k) (.write a j n k')
  | alloc : (∀ a, Longer (k a) (k' a)) → Longer (.alloc xs k) (.alloc xs k')
  | spawn : Longer p p' → (∀ t, Longer (k t) (k' t)) → Longer (.spawn p k) (.spawn p' k')
  | join : (∀ v, Longer (k v) (k' v)) → Longer (.join t k) (.join t k')
  | par : (∀ i, Longer (ps i) (ps' i)) → Longer k k' → Longer (.par n ps k) (.par n ps' k')

theorem Longer.refl : ∀ p, Longer p p
  | .halt => .halt
  | .done _ => .done
  | .read _ _ k => .read fun n => .refl (k n)
  | .write _ _ _ k => .write (.refl k)
  | .alloc _ k => .alloc fun a => .refl (k a)
  | .spawn p k => .spawn (.refl p) fun t => .refl (k t)
  | .join _ k => .join fun v => .refl (k v)
  | .par _ ps k => .par (fun i => .refl (ps i)) (.refl k)

theorem Longer.bind {p q f g} (h : Longer p q) (hf : ∀ v, Longer (f v) (g v)) : Longer (p.bind f) (q.bind g) := by
  induction h with
  | halt => exact .halt
  | done => exact hf _
  | read _ ih => exact .read ih
  | write _ ih => exact .write ih
  | alloc _ ih => exact .alloc ih
  | spawn h _ _ ih => exact .spawn h ih
  | join _ ih => exact .join ih
  | par h _ _ ih => exact .par h ih
theorem Longer.orHalt {o : Option α} {k k' : α → Proc} (h : ∀ a, Longer (k a) (k' a)) : Longer (orHalt o k) (orHalt o k') := by
  cases o with
  | none => exact .halt
  | some a => exact h a

theorem run_longer {P : Program} : ∀ {f g : Nat}, f ≤ g → ∀ e ρ, Longer (run P f e ρ) (run P g e ρ)
  | 0, _, _, _, _ => .halt
  | f + 1, 0, h, _, _ => absurd h (Nat.not_succ_le_zero f)
  | f + 1, g + 1, h, e, ρ => by
    have ih := run_longer (P := P) (Nat.le_of_succ_le_succ h)
    cases e with
    | num | var | move | arr | getGlobal | lam => exact .refl _
    | copy e => exact (ih e ρ).bind fun v => .refl _
    | len e => exact (ih e ρ).bind fun v => .refl _
    | get e i => exact (ih e ρ).bind fun _ => (ih i ρ).bind fun _ => .refl _
    | set e i e' => exact (ih e ρ).bind fun _ => (ih i ρ).bind fun _ => (ih e' ρ).bind fun _ => .refl _
    | part e i e' => exact (ih e ρ).bind fun _ => (ih i ρ).bind fun _ => (ih e' ρ).bind fun _ => .refl _
    | add e e' => exact (ih e ρ).bind fun _ => (ih e' ρ).bind fun _ => .refl _
    | lt e e' => exact (ih e ρ).bind fun _ => (ih e' ρ).bind fun _ => .refl _
    | setGlobal g e => exact (ih e ρ).bind fun _ => .refl _
    | letE x e e' => exact (ih e ρ).bind fun _ => ih e' _
    | seq e e' => exact (ih e ρ).bind fun _ => ih e' _
    | ite c e e' => exact (ih c ρ).bind fun _ => .orHalt fun _ => ih _ _
    | loop c b =>
      refine (ih c ρ).bind fun _ => .orHalt fun n => ?_
      split
      · exact .refl _
      · exact (ih b ρ).bind fun _ => ih _ _
    | app x xs =>
      simp only [run]; split
      · exact .orHalt fun _ => ih _ _
      · exact .halt
    | call x xs => exact .orHalt fun _ => .orHalt fun _ => ih _ _
    | lanes n i b => exact (ih n ρ).bind fun _ => .orHalt fun _ => .par (fun _ => (ih b _).bind fun _ => .refl _) (.refl _)
    | split r size p i b =>
      refine (ih r ρ).bind fun v => (ih size ρ).bind fun v' => ?_
      split
      · split
        · exact .halt
        · exact .par (fun _ => (ih b _).bind fun _ => .refl _) (.refl _)
      · exact .halt
    | spawn xs b => exact .spawn (ih b ρ) fun _ => .refl _
    | join t => exact (ih t ρ).bind fun _ => .refl _

inductive LongerThread : Option Thread → Option Thread → Prop
  | none : LongerThread none none
  | running : Longer p q → LongerThread (some (.running m p)) (some (.running m q))
  | waiting : Longer p q → LongerThread (some (.waiting m f n p)) (some (.waiting m f n q))

def LongerState (c d : State) : Prop := c.heap = d.heap ∧ ∀ t, LongerThread (c.threads t) (d.threads t)

theorem LongerThread.isDone {a b} (h : LongerThread a b) (hd : isDone a = true) : isDone b = true := by
  cases h with
  | none => exact hd
  | waiting _ => cases hd
  | running h => cases h <;> first | rfl | cases hd

theorem LongerState.after {c d t s r} (h : LongerState c d) (h1 : LongerThread (some s.self) (some r.self))
    (h2 : s.effect = r.effect) (h3 : s.first = r.first) (h4 : s.n = r.n) (h5 : ∀ i, Longer (s.children i) (r.children i)) :
    LongerState (c.after t s) (d.after t r) := by
  refine ⟨by simp only [State.after, h.1, h2], fun u => ?_⟩
  simp only [State.after, ← h3, ← h4]
  split
  · exact h1
  · cases u with
    | nil => exact h.2 _
    | cons j u =>
      simp only [forChildren]; split
      · exact .running (h5 _)
      · exact h.2 _

theorem LongerState.step {c d t s} (h : LongerState c d) (hs : c.step t = some s) :
    ∃ r, d.step t = some r ∧ LongerState (c.after t s) (d.after t r) := by
  have ht := h.2 t
  unfold State.step at hs
  generalize hc : c.threads t = a at hs ht
  generalize hd : d.threads t = b at ht
  cases ht with
  | none => cases hs
  | @running p q m hp =>
    cases hp with
    | halt => cases hs
    | done => cases hs
    | @read k k' a j hk =>
      simp only [Option.map_eq_some_iff] at hs
      obtain ⟨n, hn, rfl⟩ := hs
      exact ⟨{ event := .read t a j, self := .running m (k' n) }, by unfold State.step; rw [hd]; simp only; rw [← h.1, hn]; rfl,
        h.after (.running (hk n)) rfl rfl rfl fun _ => .halt⟩
    | @write k k' a j n hk =>
      dsimp only at hs; split at hs
      · next hl =>
        cases hs
        exact ⟨{ event := .write t a j, self := .running m k', effect := .write a j n }, by unfold State.step; rw [hd]; simp only; rw [← h.1, ite_eq_left hl],
          h.after (.running hk) rfl rfl rfl fun _ => .halt⟩
      · cases hs
    | @alloc k k' xs hk =>
      cases hs
      exact ⟨{ event := .alloc t (.at t m), self := .running (m + 1) (k' (.at t m)), effect := .alloc (.at t m) xs }, by unfold State.step; rw [hd], h.after (.running (hk _)) rfl rfl rfl fun _ => .halt⟩
    | @spawn p p' k k' hp hk =>
      cases hs
      exact ⟨{ event := .start t m 1, self := .running (m + 1) (k' (m :: t)), first := m, n := 1, children := fun _ => p' }, by unfold State.step; rw [hd], h.after (.running (hk _)) rfl rfl rfl fun _ => hp⟩
    | @join k k' u hk =>
      dsimp only at hs; split at hs
      · next hu =>
        cases hs
        have hu' := h.2 u
        rw [hu] at hu'
        generalize hb : d.threads u = b at hu'
        cases hu' with
        | running hv =>
          cases hv
          exact ⟨{ event := .join t u, self := .running m (k' _) }, by unfold State.step; rw [hd]; simp only; rw [hb], h.after (.running (hk _)) rfl rfl rfl fun _ => .halt⟩
      · cases hs
    | @par ps ps' k k' n hp hk =>
      cases hs
      exact ⟨{ event := .start t m n, self := .waiting (m + n) m n k', first := m, n := n, children := ps' }, by unfold State.step; rw [hd], h.after (.waiting hk) rfl rfl rfl hp⟩
  | @waiting p q m f n hk =>
    dsimp only at hs; split at hs
    · next hall =>
      cases hs
      refine ⟨{ event := .joinAll t f n, self := .running m q }, ?_, h.after (.running hk) rfl rfl rfl fun _ => .halt⟩
      unfold State.step; rw [hd]; simp only; rw [ite_eq_left]
      exact List.all_eq_true.2 fun i hi => (h.2 _).isDone (List.all_eq_true.1 hall i hi)
    · cases hs

theorem LongerState.runs {c d tr c'} (h : LongerState c d) (hr : Runs c tr c') : ∃ d', Reaches d d' ∧ LongerState c' d' := by
  induction hr with
  | nil => exact ⟨d, .refl, h⟩
  | step _ hs ih =>
    obtain ⟨d', h1, h2⟩ := ih
    obtain ⟨r, h3, h4⟩ := h2.step hs
    exact ⟨_, h1.trans (.step h3 .refl), h4⟩

theorem LongerState.answer {c d v} (h : LongerState c d) (hv : c.answer = some v) : d.answer = some v := by
  have h' := h.2 []
  unfold State.answer at hv ⊢
  split at hv
  · next hc =>
    rw [hc] at h'
    generalize d.threads [] = b at h' ⊢
    cases h' with
    | running hp => cases hp; exact hv
  · cases hv

/-- **A program that passes the check has one answer**: if two runs of it finish, in whatever order their threads took
their steps, then `main` gave the same. -/
theorem same_answer {P : Program} (h : check P = .ok ()) {fuel fuel' tr tr' c d v v'} (hc : Runs (start P fuel) tr c)
    (hd : Runs (start P fuel') tr' d) (hv : c.answer = some v) (hv' : d.answer = some v') : v = v' := by
  have more : ∀ {f}, f ≤ max fuel fuel' → LongerState (start P f) (start P (max fuel fuel')) := fun hf => by
    refine ⟨rfl, fun t => ?_⟩
    cases t with
    | nil => exact .running (run_longer hf _ _)
    | cons _ _ => exact .none
  obtain ⟨c', h1, h2⟩ := (more (Nat.le_max_left _ _)).runs hc
  obtain ⟨d', h3, h4⟩ := (more (Nat.le_max_right _ _)).runs hd
  obtain ⟨e, h5, h6⟩ := meet ⟨_, _, start_inv h _⟩ h1 h3
  have a := h5.answer (h2.answer hv)
  have b := h6.answer (h4.answer hv')
  rw [a] at b; exact Option.some.inj b

/-! ## Examples

They are the cases of `tests/errors.md`, as far as this language can say them. First what the check says of them, and then what
happens if one runs that it refuses. -/

section
open Expr

def verdict (P : Program) : String := match check P with | .ok () => "accepted" | .error message => message

/-- `xs` and `ys` are references to arrays, and `put` writes to what it gets. -/
def program (b : Expr) : Program where
  funs := [
    ⟨"put", ["xs"], false, .set (var "xs") (num 0) (num 1)⟩,
    ⟨"itself", ["xs"], true, var "xs"⟩,
    ⟨"one-of", ["xs", "ys", "i"], true, .ite (var "i") (var "xs") (var "ys")⟩,
    ⟨"call-put", ["xs"], false, .call "put" ["xs"]⟩,
    ⟨"tick", [], false, setGlobal "count" (add (getGlobal "count") (num 1))⟩,
    ⟨"both", ["xs", "ys"], false, split (var "xs") (num 1) "part" "i" (.set (var "part") (num 0) (.get (var "ys") (num 0)))⟩,
    -- It calls itself, for a part that is one shorter.
    ⟨"fill", ["xs"], false, .ite (len (var "xs"))
      (letE "rest" (part (var "xs") (num 1) (add (len (var "xs")) (num (-1)))) (seq (.call "put" ["xs"]) (.call "fill" ["rest"]))) (num 0)⟩]
  main := letE "a" (arr [1, 2, 3]) <| letE "b" (arr [4, 5, 6]) <| letE "xs" (var "a") <| letE "ys" (var "b") b

abbrev each (b : Expr) : Program := program (lanes (num 3) "i" b)
abbrev splitting (b : Expr) : Program := program (split (var "xs") (num 1) "part" "i" b)

-- What all lanes have is only read.
example : verdict (each (.set (var "xs") (var "i") (num 1))) = "data race: this is shared, and written here" := by decide
example : verdict (each (.get (var "xs") (var "i"))) = "accepted" := by decide
example : verdict (each (len (var "xs"))) = "accepted" := by decide
example : verdict (each (letE "own" (copy (var "xs")) (.set (var "own") (var "i") (num 1)))) = "accepted" := by decide
example : verdict (each (letE "own" (arr [0]) (.call "put" ["own"]))) = "accepted" := by decide
-- Through a call, or what a call gave.
example : verdict (each (.call "put" ["xs"])) = "data race: this is shared, and written here" := by decide
example : verdict (each (.call "call-put" ["xs"])) = "data race: this is shared, and written here" := by decide
example : verdict (each (letE "z" (.call "itself" ["xs"]) (.set (var "z") (num 0) (num 1)))) = "data race: this is shared, and written here" := by decide
example : verdict (each (letE "own" (arr [0]) (letE "z" (.call "one-of" ["own", "xs", "i"]) (.set (var "z") (num 0) (num 1))))) =
  "data race: this is shared, and written here" := by decide
example : verdict (each (letE "own" (arr [0]) (letE "z" (.call "one-of" ["own", "own", "i"]) (.set (var "z") (num 0) (num 1))))) =
  "accepted" := by decide
example : verdict (each (.call "fill" ["xs"])) = "data race: this is shared, and written here" := by decide
example : verdict (each (letE "own" (copy (var "xs")) (.call "fill" ["own"]))) = "accepted" := by decide
-- Through a fn that captured it.
example : verdict (program (letE "f" (lam ["i"] (.call "put" ["xs"])) (lanes (num 3) "i" (app "f" ["i"])))) =
  "data race: this is shared, and written here" := by decide
example : verdict (program (letE "f" (lam ["i"] (len (var "xs"))) (lanes (num 3) "i" (app "f" ["i"])))) = "accepted" := by decide
example : verdict (program (letE "f" (lam ["i"] (.call "put" ["xs"])) (letE "i" (num 0) (app "f" ["i"])))) = "accepted" := by decide
example : verdict (each (letE "o" (arr [0]) (letE "f" (lam [] (.call "put" ["o"])) (app "f" [])))) = "accepted" := by decide
-- Globals.
example : verdict (each (setGlobal "count" (var "i"))) = "data race: count is shared by the whole program, and written here" := by decide
example : verdict (each (.call "tick" [])) = "data race: count is shared by the whole program, and written here" := by decide
example : verdict (each (getGlobal "count")) = "accepted" := by decide
example : verdict (program (seq (.call "tick" []) (seq (lanes (num 3) "i" (getGlobal "count")) (.call "tick" [])))) = "accepted" := by decide

-- A lane of a split can write to its part. Nobody else can be there.
example : verdict (splitting (.call "put" ["part"])) = "accepted" := by decide
example : verdict (splitting (.call "put" ["xs"])) = "xs is gone: it was moved, or it is split here" := by decide
example : verdict (splitting (.call "put" ["a"])) = "a is gone: it was moved, or it is split here" := by decide
example : verdict (splitting (.call "put" ["ys"])) = "data race: this is shared, and written here" := by decide
example : verdict (splitting (.set (var "part") (num 0) (.get (var "ys") (num 0)))) = "accepted" := by decide
example : verdict (splitting (.set (var "part") (num 0) (.get (var "xs") (num 0)))) = "xs is gone: it was moved, or it is split here" := by decide
example : verdict (program (.call "both" ["xs", "ys"])) = "accepted" := by decide
example : verdict (program (.call "both" ["xs", "xs"])) = "ys is gone: it was moved, or it is split here" := by decide
example : verdict (program (letE "half" (part (var "xs") (num 0) (num 1)) (letE "rest" (part (var "xs") (num 1) (num 1)) (.call "both" ["half", "rest"])))) =
  "ys is gone: it was moved, or it is split here" := by decide
example : verdict (program (letE "f" (lam ["p", "q"] (.call "both" ["p", "q"])) (app "f" ["xs", "ys"]))) = "accepted" := by decide
example : verdict (program (letE "f" (lam ["p", "q"] (.call "both" ["p", "q"])) (app "f" ["xs", "xs"]))) =
  "ys is gone: it was moved, or it is split here" := by decide
example : verdict (each (split (var "xs") (num 1) "part" "j" (.call "put" ["part"]))) = "data race: this is shared, and split here" := by decide
-- Lanes in lanes.
example : verdict (splitting (split (var "part") (num 1) "own" "j" (.call "put" ["own"]))) = "accepted" := by decide
example : verdict (splitting (split (var "part") (num 1) "own" "j" (.call "put" ["part"]))) = "part is gone: it was moved, or it is split here" := by decide
example : verdict (splitting (lanes (num 2) "j" (.get (var "part") (num 0)))) = "accepted" := by decide
example : verdict (splitting (lanes (num 2) "j" (.call "put" ["part"]))) = "data race: this is shared, and written here" := by decide

-- A thread lives on, so it gets what is moved to it.
example : verdict (program (join (spawn [] (num 1)))) = "accepted" := by decide
example : verdict (program (join (spawn ["a"] (seq (.set (var "a") (num 0) (num 5)) (len (var "a")))))) = "accepted" := by decide
example : verdict (program (join (spawn ["xs"] (len (var "xs"))))) = "cannot go to another thread: a reference" := by decide
example : verdict (program (letE "own" (copy (var "xs")) (join (spawn ["own"] (len (var "own")))))) = "accepted" := by decide
example : verdict (program (letE "t" (spawn ["a"] (.call "put" ["a"])) (.get (var "xs") (num 0)))) = "xs is gone: it was moved, or it is split here" := by decide
example : verdict (program (letE "t" (spawn ["a"] (.call "put" ["a"])) (.get (var "ys") (num 0)))) = "accepted" := by decide
example : verdict (each (join (spawn ["a"] (len (var "a"))))) = "cannot go to another thread: what was only lent, or is gone" := by decide
example : verdict (program (join (spawn [] (getGlobal "count")))) = "data race: count is shared by the whole program, and read here" := by decide
example : verdict (program (join (spawn [] (.call "tick" [])))) = "data race: count is shared by the whole program, and read here" := by decide
example : verdict (program (join (spawn [] (getGlobal "fixed")))) = "accepted" := by decide
example : verdict (program (letE "f" (lam [] (len (var "a"))) (join (spawn ["f"] (app "f" []))))) = "accepted" := by decide
example : verdict (program (letE "f" (lam [] (len (var "xs"))) (join (spawn ["f"] (app "f" []))))) = "cannot go to another thread: a reference" := by decide
example : verdict (program (letE "zs" (join (spawn [] (arr [1, 2]))) (.call "put" ["zs"]))) = "accepted" := by decide
example : verdict (program (letE "t" (spawn ["a"] (move "a")) (letE "zs" (join (move "t")) (.call "put" ["zs"])))) = "accepted" := by decide
example : verdict (program (join (spawn ["a"] (var "a")))) = "cannot come back from another thread: a reference" := by decide
example : verdict (program (letE "t" (spawn [] (num 1)) (seq (join (move "t")) (join (move "t"))))) = "cannot move: t" := by decide
example : verdict (each (letE "own" (arr [1]) (join (spawn ["own"] (.call "put" ["own"]))))) = "accepted" := by decide

/-! ### What is refused can race

The machine runs any program, so it can also show what the check is for. Each of these is refused, and has a run in which two
threads are in the same cell. -/

/-- The run in which the threads take their steps in this order. -/
def follow (c : State) (tr : List Event) : List Tid → Option (List Event × State)
  | [] => some (tr, c)
  | t :: ts => match c.step t with
    | some s => follow (c.after t s) (tr ++ [s.event]) ts
    | none => none

theorem follow_runs {c₀ : State} : ∀ {ts c tr tr' d}, Runs c₀ tr c → follow c tr ts = some (tr', d) → Runs c₀ tr' d
  | [], _, _, _, _, h, h' => by cases h'; exact h
  | t :: ts, c, tr, _, _, h, h' => by
    simp only [follow] at h'; split at h'
    · next hs => exact follow_runs (h.step hs) h'
    · cases h'

/-- Two threads are in the same cell, and one of them writes. -/
def clash : Event → Event → Bool
  | .write t a j, .write u b k | .write t a j, .read u b k | .read t a j, .write u b k => t ≠ u && a = b && j = k
  | _, _ => false

theorem clash_race {tr : List Event} {e f : Event} (h : clash e f = true) : Race (tr ++ [e] ++ [f]) := by
  have hi : (tr ++ [e] ++ [f])[tr.length]? = some e := by simp
  have hj : (tr ++ [e] ++ [f])[tr.length + 1]? = some f := by simp
  have lt : ∀ {l : List Event} {i j}, Before l i j → i < j := by
    intro l i j h; induction h with
    | thread h => exact h
    | trans _ _ h1 h2 => omega
  have direct : ∀ {i j}, Before (tr ++ [e] ++ [f]) i j → i = tr.length → j = tr.length + 1 → ∃ u, e.begins u ∧ f.ends u := by
    intro i j h h1 h2; cases h with
    | thread _ h3 h4 h5 h6 => subst h1; subst h2; rw [hi] at h3; rw [hj] at h4; cases h3; cases h4; exact ⟨_, h5, h6⟩
    | trans h3 h4 => have := lt h3; have := lt h4; omega
  have shape : e.by ≠ f.by ∧ (∃ a k, (e.writes a k ∧ f.touches a k) ∨ (e.touches a k ∧ f.writes a k)) ∧ ∀ u, ¬ e.starts u ∧ ¬ f.joins u := by
    unfold clash at h
    split at h <;> simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.false_eq_true] at h
    · obtain ⟨⟨h1, rfl⟩, rfl⟩ := h; exact ⟨h1, ⟨_, _, .inl ⟨⟨rfl, rfl⟩, rfl, rfl⟩⟩, fun _ => ⟨id, id⟩⟩
    · obtain ⟨⟨h1, rfl⟩, rfl⟩ := h; exact ⟨h1, ⟨_, _, .inl ⟨⟨rfl, rfl⟩, rfl, rfl⟩⟩, fun _ => ⟨id, id⟩⟩
    · obtain ⟨⟨h1, rfl⟩, rfl⟩ := h; exact ⟨h1, ⟨_, _, .inr ⟨⟨rfl, rfl⟩, rfl, rfl⟩⟩, fun _ => ⟨id, id⟩⟩
  obtain ⟨hne, ⟨a, k, hc⟩, no⟩ := shape
  refine ⟨_, _, e, f, a, k, hi, hj, hne, hc, fun h => ?_, fun h => absurd (lt h) (by omega)⟩
  obtain ⟨u, h1, h2⟩ := direct h rfl rfl
  exact hne ((h1.resolve_right (no u).1).trans (h2.resolve_right (no u).2).symm)

/-- In this order, do the last two steps clash? -/
def races (P : Program) (order : List Tid) (t u : Tid) : Bool :=
  match follow (start P 20) [] order with
  | none => false
  | some (_, c) => match c.step t with
    | none => false
    | some s => match (c.after t s).step u with
      | none => false
      | some r => clash s.event r.event

theorem races_race {P order t u} (h : races P order t u = true) : ∃ tr c, Runs (start P 20) tr c ∧ Race tr := by
  unfold races at h
  split at h
  · cases h
  next h1 =>
  split at h
  · cases h
  next s h2 =>
  split at h
  · cases h
  next r h3 => exact ⟨_, _, ((follow_runs .nil h1).step h2).step h3, clash_race h⟩

/-- Refused, and rightly so. -/
def ReallyRaces (P : Program) : Prop := check P ≠ .ok () ∧ ∃ tr c, Runs (start P 20) tr c ∧ Race tr
theorem really {P : Program} (order : List Tid) (t u : Tid) (h : (verdict P ≠ "accepted" ∧ races P order t u = true)) : ReallyRaces P :=
  ⟨fun h' => h.1 (by unfold verdict; rw [h']), races_race h.2⟩

/-- Two lanes write to the same array. The first thread makes `a` and `b`, and starts lanes 2 and 3 of its children. -/
theorem it_races : ReallyRaces (program (lanes (num 2) "i" (.set (var "xs") (num 0) (var "i")))) :=
  really [[], [], []] [2] [3] (by decide)
-- One reads what the other writes.
example : ReallyRaces (each (.set (var "xs") (var "i") (.get (var "xs") (num 0)))) := really [[], [], [], [2]] [2] [3] (by decide)
-- A lane of a split looks at the part of another one.
example : ReallyRaces (splitting (.set (var "part") (num 0) (.get (var "xs") (num 0)))) := really [[], [], [], [2]] [2] [3] (by decide)
-- Both at once, through a function.
example : ReallyRaces (program (.call "both" ["xs", "xs"])) := really [[], [], [], [2]] [2] [3] (by decide)
-- Lanes that count in a global.
example : ReallyRaces (each (.call "tick" [])) := really [[], [], [], [2]] [2] [3] (by decide)
-- A thread has the array, and whoever started it looks at it too.
example : ReallyRaces (program (letE "t" (spawn ["a"] (.call "put" ["a"])) (.get (var "xs") (num 0)))) := really [[], [], []] [2] [] (by decide)
-- A thread reads a global that is set in the meantime.
example : ReallyRaces (program (letE "t" (spawn [] (getGlobal "count")) (setGlobal "count" (num 1)))) := really [[], [], []] [2] [] (by decide)

/-- Then the answer depends on which lane was last. -/
theorem two_answers : ∃ P tr tr' c d, Runs (start P 20) tr c ∧ Runs (start P 20) tr' d ∧
    c.answer.bind Val.int? = some 0 ∧ d.answer.bind Val.int? = some 1 := by
  let P := program (seq (lanes (num 2) "i" (.set (var "xs") (num 0) (var "i"))) (.get (var "xs") (num 0)))
  have run : ∀ order n, ((follow (start P 20) [] order).bind fun r => r.2.answer.bind Val.int?) = some n →
      ∃ tr c, Runs (start P 20) tr c ∧ c.answer.bind Val.int? = some n := by
    intro order n h
    obtain ⟨⟨tr, c⟩, h1, h2⟩ := Option.bind_eq_some_iff.1 h
    exact ⟨tr, c, follow_runs .nil h1, h2⟩
  obtain ⟨tr, c, h1, h2⟩ := run [[], [], [], [3], [2], [], []] 0 (by decide)
  obtain ⟨tr', d, h3, h4⟩ := run [[], [], [], [2], [3], [], []] 1 (by decide)
  exact ⟨P, tr, tr', c, d, h1, h3, h2, h4⟩

/-! ### What is accepted runs

So the theorems are not about programs that all stand still. This one splits an array, writes to all of it, gives it to a
thread that adds up two elements, and waits for that. -/

def works : Program := program (seq
  (split (var "xs") (num 2) "part" "i" (.set (var "part") (num 0) (add (var "i") (num 10))))
  (join (spawn ["a"] (add (.get (var "a") (num 0)) (.get (var "a") (num 2))))))

example : verdict works = "accepted" := by decide
example : ((follow (start works 20) [] [[], [], [], [3], [2], [], [], [4], [4], []]).bind fun r => r.2.answer.bind Val.int?) = some 21 := by
  decide
end

/-! No axioms but those of Lean itself. The build fails if that changes, or if a proof is left open with `sorry`. -/

/-- info: 'Slarp.Lanes.no_data_race' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms no_data_race
/-- info: 'Slarp.Lanes.same_answer' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms same_answer
/-- info: 'Slarp.Lanes.same_end' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms same_end
/-- info: 'Slarp.Lanes.it_races' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms it_races

end Slarp.Lanes
