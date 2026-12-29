/-!
A model of the core of Slarp: the type and ownership checker of
`src/slarpc.slarp`, and what the generated code does with memory.

`check` follows the compiler function by function (named in the comments),
including the order of its checks, so both report the same error.
`tests/conformance.slarp` compares them. `eval` gets *stuck* on everything
ownership has to prevent: using a moved value, following a dangling reference
and freeing twice. `Slarp/Sound.lean` proves that checked programs never do.
-/
namespace Slarp

inductive Base | int | bool | arr | vec   -- arr = (Array Int), the managed type, and vec = Intx2, two numbers
  deriving DecidableEq, Repr
inductive Ty | unit | base (b : Base) | ref (b : Base)
  deriving DecidableEq, Repr

def Base.name : Base → String
  | .int => "Int" | .bool => "Bool" | .arr => "(Array Int)" | .vec => "Intx2"
def Ty.name : Ty → String
  | .unit => "Unit" | .base b => b.name | .ref b => s!"(Ref {b.name})"

abbrev Ty.int := Ty.base .int
abbrev Ty.bool := Ty.base .bool
abbrev Ty.arr := Ty.base .arr
abbrev Ty.vec := Ty.base .vec

inductive Expr
  | num (n : Int) | bool (b : Bool)
  | var (x : String)
  | borrow (x : String)               -- &x
  | tmp (e : Expr)                    -- &e, e not a variable
  | copy (e : Expr)                   -- @e
  | new (e : Expr)                    -- [e]
  | len (r : Expr)                    -- (Array.length r)
  | nth (r i : Expr)                  -- (Array.nth r i)
  | push (a e : Expr)                 -- (Array.push-back a e)
  | eat (a : Expr)                    -- (eat a): a function that takes an array and sums it
  | least (a b : Expr)                -- (least a b): a function that returns one of its references
  | add (a b : Expr) | lt (a b : Expr)
  | splat (e : Expr)                  -- (Intx2.splat e)
  | load (r i : Expr)                 -- (Intx2.load r i): elements i and i + 1
  | sum (v : Expr)                    -- (Intx2.sum v)
  | letE (x : String) (a b : Expr)
  | seq (a b : Expr)                  -- (do a b)
  | set (x : String) (e : Expr)
  | ite (c a b : Expr)
  | loop (c b : Expr)                 -- (while c b)
  deriving Repr

/-! ## The checker -/

/-- The locals a reference may borrow from: an inclusive range of indices. -/
inductive Range | none | some (lo hi : Nat)
  deriving DecidableEq, Repr

def Range.has (i : Nat) : Range → Bool
  | .none => false | .some lo hi => lo ≤ i && i ≤ hi
/-- `widen-borrow` -/
def Range.join : Range → Range → Range
  | .none, r => r | r, .none => r
  | .some a b, .some c d => .some (min a c) (max b d)
def Range.below (n : Nat) : Range → Bool
  | .none => true | .some _ hi => hi < n

/-- A local: `env-sym`, `env-type`, `env-lo`/`env-hi`, `env-moved`. Temporaries have no name. -/
structure Entry where
  name : Option String
  ty : Ty
  rng : Range
  moved : Bool
  deriving Repr
abbrev Env := List Entry

/-- `lookup`: index of the innermost binding. -/
def lookup (x : String) (names : List (Option String)) : Option Nat :=
  names.zipIdx.foldl (fun found (n, i) => if n = some x then some i else found) none

abbrev M := Except String
def require (c : Bool) (msg : String) : M Unit := if c then .ok () else .error msg
def expect (got want : Ty) : M Unit :=
  require (got = want) s!"expected {want.name}, got {got.name}"

/-- `check-unborrowed`; `args` are the arguments still waiting for their call. -/
def unborrowed (args : List Range) (Γ : Env) (i : Nat) : Bool :=
  Γ.all (fun e => !e.rng.has i) && args.all (fun r => !r.has i)
/-- `scope-end`, for a result that borrows from `ρ`. -/
def leave (depth : Nat) (ρ : Range) (Γ : Env) : M Env := do
  require (ρ.below depth) "reference outlives the value it borrows"
  return Γ.take depth
/-- `moves-merge` -/
def merge (Γ Δ : Env) : Env := Γ.zipWith (fun a b => { a with moved := a.moved || b.moved }) Δ
/-- `check-loop-moves` -/
def loopMoves (before after : Env) : M Unit :=
  match (before.zip after).find? (fun (a, b) => b.moved && !a.moved) with
  | some (a, _) => .error s!"moved in a loop: {a.name.getD ""}"
  | none => .ok ()
/-- `arithmetic-type`: what both sides of an operator have to be. -/
def operand : Ty → Ty → Ty
  | .base .vec, _ => .vec | .base .int, _ => .int | _, .base .vec => .vec | _, _ => .int
def setMoved (Γ : Env) (i : Nat) (e : Entry) (m : Bool) : Env := Γ.set i { e with moved := m }

/-- `gen`: the type of an expression, what it borrows from and the locals after it. -/
def check (args : List Range) (Γ : Env) : Expr → M (Ty × Range × Env)
  | .num _ => .ok (.int, .none, Γ)
  | .bool _ => .ok (.bool, .none, Γ)
  | .var x => do                                                        -- gen-local
    let some i := lookup x (Γ.map (·.name)) | throw s!"unbound symbol: {x}"
    let some e := Γ[i]? | throw "unreachable"
    require (!e.moved) s!"used after move: {x}"
    if e.ty = .arr then
      require (unborrowed args Γ i) s!"still borrowed: {x}"
      return (e.ty, e.rng, setMoved Γ i e true)
    return (e.ty, e.rng, Γ)
  | .borrow x => do                                                     -- gen-ref
    let some i := lookup x (Γ.map (·.name)) | throw s!"unbound symbol: {x}"
    let some e := Γ[i]? | throw "unreachable"
    require (!e.moved) s!"used after move: {x}"
    match e.ty with
    | .base b => return (.ref b, .some i i, Γ)
    | _ => throw "cannot borrow a reference"
  | .tmp a => do                                                        -- gen-ref
    let (τ, ρ, Γ) ← check args Γ a
    match τ with
    | .base b => return (.ref b, .some Γ.length Γ.length, Γ ++ [⟨none, τ, ρ, false⟩])
    | .unit => throw "cannot borrow Unit"
    | .ref _ => throw "cannot borrow a reference"
  | .copy a => do                                                       -- gen-copy
    let (τ, _, Γ) ← check args Γ a
    match τ with
    | .ref b => return (.base b, .none, Γ)
    | _ => throw s!"expected a reference, got {τ.name}"
  | .new a => do                                                        -- gen-array
    let (τ, _, Γ) ← check args Γ a
    match τ with
    | .base .int => return (.arr, .none, Γ)
    | .base _ | .ref _ => throw "unsupported"                           -- fine, but not in Base
    | .unit => throw s!"cannot store in an array: {τ.name}"
  | .len a => do                                                        -- gen-length
    let (τ, _, Γ) ← check args Γ a
    arrayRef τ
    return (.int, .none, Γ)
  | .nth a b => do                                                      -- gen-nth
    let (τ, ρ, Γ) ← check args Γ a
    arrayRef τ
    let (σ, _, Γ) ← check (ρ :: args) Γ b
    expect σ .int
    return (.ref .int, ρ, Γ)
  | .push a b => do                                                     -- gen-push-back
    let (τ, _, Γ) ← check args Γ a
    require (τ = .arr) s!"expected an array, got {τ.name}"
    let (σ, _, Γ) ← check args Γ b
    expect σ .int
    return (.arr, .none, Γ)
  | .eat a => do                                                        -- gen-call
    let (τ, _, Γ) ← check args Γ a
    expect τ .arr
    return (.int, .none, Γ)
  | .least a b => do                                                    -- gen-call
    let (τ, ρ, Γ) ← check args Γ a
    expect τ (.ref .int)
    let (σ, ρ', Γ) ← check (ρ :: args) Γ b
    expect σ (.ref .int)
    return (.ref .int, ρ.join ρ', Γ)
  | .add a b => do                                                      -- gen-arith
    let (τ, _, Γ) ← check args Γ a
    let (σ, _, Γ) ← check args Γ b
    expect τ (operand τ σ)
    expect σ (operand τ σ)
    return (operand τ σ, .none, Γ)
  | .lt a b => do                                                       -- gen-compare
    let (τ, _, Γ) ← check args Γ a
    let (σ, _, Γ) ← check args Γ b
    require (τ = .int || τ = .bool) s!"cannot compare {τ.name}"
    expect σ τ
    return (.bool, .none, Γ)
  | .splat a => do                                                      -- gen-vector
    let (τ, _, Γ) ← check args Γ a
    expect τ .int
    return (.vec, .none, Γ)
  | .load a b => do                                                     -- gen-vector
    let (τ, ρ, Γ) ← check args Γ a
    expect τ (.ref .arr)
    let (σ, _, Γ) ← check (ρ :: args) Γ b
    expect σ .int
    return (.vec, .none, Γ)
  | .sum a => do                                                        -- gen-vector
    let (τ, _, Γ) ← check args Γ a
    expect τ .vec
    return (.int, .none, Γ)
  | .letE x a b => do                                                   -- gen-let
    let depth := Γ.length
    let (τ, ρ, Γ) ← check args Γ a
    require (τ ≠ .unit) "cannot bind Unit"
    let (σ, ρ', Γ) ← check args (Γ ++ [⟨some x, τ, ρ, false⟩]) b
    let Γ ← leave depth ρ' Γ
    return (σ, ρ', Γ)
  | .seq a b => do                                                      -- gen-do, gen-discard
    let depth := Γ.length
    let (_, _, Γ) ← check args Γ a
    let Γ ← leave depth .none Γ
    check args Γ b
  | .set x a => do                                                      -- gen-set
    let (τ, _, Γ) ← check args Γ a
    let some i := lookup x (Γ.map (·.name)) | throw s!"cannot set!: {x}"
    let some e := Γ[i]? | throw "unreachable"
    match e.ty with
    | .base _ =>
      expect τ e.ty
      require (τ ≠ .arr || unborrowed args Γ i) s!"still borrowed: {x}"
      return (.unit, .none, setMoved Γ i e false)
    | _ => throw s!"cannot set!: {x}"
  | .ite c a b => do                                                    -- gen-cond, branch-else, branch-end
    let (τ, _, Γ) ← check args Γ c
    expect τ .bool
    let depth := Γ.length
    let (σ, ρ, Γ₁) ← check args Γ a
    let Γ₁ ← leave depth ρ Γ₁
    let (σ', ρ', Γ₂) ← check args Γ b
    let Γ₂ ← leave depth ρ' Γ₂
    expect σ' σ
    return (σ, ρ.join ρ', merge Γ₂ Γ₁)
  | .loop c b => do                                                     -- gen-while
    let depth := Γ.length
    let (τ, ρ, Γ₁) ← check args Γ c
    expect τ .bool
    let Γ₁ ← leave depth ρ Γ₁
    loopMoves Γ Γ₁
    let (_, _, Γ₂) ← check args Γ₁ b
    let Γ₂ ← leave depth .none Γ₂
    loopMoves Γ Γ₂
    return (.unit, .none, merge Γ₂ Γ)
where
  arrayRef : Ty → M Unit                                                -- gen-array-ref
    | .ref .arr => .ok ()
    | .ref b => .error s!"expected an array, got {b.name}"
    | τ => .error s!"expected a reference, got {τ.name}"

/-- `define`, for a function without parameters that returns an Int. -/
def checkProgram (e : Expr) : M Unit := do
  let (τ, ρ, Γ) ← check [] [] e
  expect τ .int
  let _ ← leave 0 ρ Γ

/-! ## The machine -/

inductive Val
  | unit | int (n : Int) | bool (b : Bool)
  | arr (a : Option Nat)              -- owned block, or null once moved out
  | slot (i : Nat)                    -- reference to local i
  | elem (a j : Nat)                  -- reference into block a
  | vec (lanes : Int × Int)
  deriving Repr

/-- Blocks are never reused; a freed one is `none`. -/
abbrev Heap := List (Option (List Int))
abbrev Stack := List (Option String × Val)

inductive Res (α : Type)
  | ok (a : α)
  | stuck                             -- what ownership must rule out
  | trap                              -- failed bounds check
  | timeout
  deriving Repr

def Res.bind : Res α → (α → Res β) → Res β
  | .ok a, f => f a | .stuck, _ => .stuck | .trap, _ => .trap | .timeout, _ => .timeout
instance : Monad Res where
  pure := .ok
  bind := Res.bind

def block (h : Heap) (a : Nat) : Res (List Int) :=
  match h[a]? with | some (some xs) => .ok xs | _ => .stuck
def alloc (h : Heap) (xs : List Int) : Val × Heap := (.arr (some h.length), h ++ [some xs])

/-- `emit-drop` -/
def drop (v : Val) (h : Heap) : Res Heap :=
  match v with
  | .arr (some a) => do let _ ← block h a; return h.set a none
  | _ => .ok h
def dropAll : Stack → Heap → Res Heap
  | [], h => .ok h
  | (_, v) :: s, h => do dropAll s (← drop v h)
/-- `scope-end` -/
def endScope (depth : Nat) (s : Stack) (h : Heap) : Res (Stack × Heap) := do
  return (s.take depth, ← dropAll (s.drop depth) h)

def getInt : Val → Res Int | .int n => .ok n | _ => .stuck
def getBool : Val → Res Bool | .bool b => .ok b | _ => .stuck
def getArr : Val → Res Nat | .arr (some a) => .ok a | _ => .stuck
/-- One element of a block. What is past the end belongs to something else, so whoever reads it has to check first. -/
def element (xs : List Int) (j : Nat) : Res Int :=
  match xs[j]? with | some n => .ok n | none => .stuck
def getVec : Val → Res (Int × Int) | .vec p => .ok p | _ => .stuck
def plus : Val → Val → Res Val
  | .int a, .int b => .ok (.int (a + b))
  | .vec a, .vec b => .ok (.vec (a.1 + b.1, a.2 + b.2))
  | _, _ => .stuck
def local? (s : Stack) (i : Nat) : Res Val :=
  match s[i]? with | some (_, v) => .ok v | none => .stuck
def find (x : String) (s : Stack) : Res Nat :=
  match lookup x (s.map (·.1)) with | some i => .ok i | none => .stuck

/-- What a reference points to. A moved-out array does not count as a value. -/
def deref (v : Val) (s : Stack) (h : Heap) : Res Val :=
  match v with
  | .slot i => do
    match ← local? s i with
    | .arr none => .stuck
    | v => .ok v
  | .elem a j => do
    match (← block h a)[j]? with
    | some n => .ok (.int n)
    | none => .stuck
  | _ => .stuck

def less : Val → Val → Res Bool
  | .int a, .int b => .ok (a < b)
  | .bool a, .bool b => .ok (!a && b)
  | _, _ => .stuck

/-- Fuel bounds the depth of the evaluation, where every loop iteration is one deeper. -/
def eval : Nat → Expr → Stack → Heap → Res (Val × Stack × Heap)
  | 0, _, _, _ => .timeout
  | fuel + 1, e, s, h =>
    match e with
    | .num n => .ok (.int n, s, h)
    | .bool b => .ok (.bool b, s, h)
    | .var x => do
      let i ← find x s
      match ← local? s i with
      | .arr none => .stuck
      | .arr (some a) => return (.arr (some a), s.set i (some x, .arr none), h)
      | v => return (v, s, h)
    | .borrow x => do
      let i ← find x s
      match ← local? s i with
      | .arr none => .stuck
      | _ => return (.slot i, s, h)
    | .tmp a => do
      let (v, s, h) ← eval fuel a s h
      return (.slot s.length, s ++ [(none, v)], h)
    | .copy a => do
      let (r, s, h) ← eval fuel a s h
      match ← deref r s h with
      | .arr a => do
        let xs ← block h (← getArr (.arr a))
        let (v, h) := alloc h xs
        return (v, s, h)
      | v => return (v, s, h)
    | .new a => do
      let (v, s, h) ← eval fuel a s h
      let (v, h) := alloc h [← getInt v]
      return (v, s, h)
    | .len a => do
      let (r, s, h) ← eval fuel a s h
      let xs ← block h (← getArr (← deref r s h))
      return (.int xs.length, s, h)
    | .nth a b => do
      let (r, s, h) ← eval fuel a s h
      let (i, s, h) ← eval fuel b s h
      let i ← getInt i
      let a ← getArr (← deref r s h)
      let xs ← block h a
      if 0 ≤ i ∧ i.toNat < xs.length then return (.elem a i.toNat, s, h) else .trap
    | .push a b => do                 -- as if it always has to grow
      let (v, s, h) ← eval fuel a s h
      let (n, s, h) ← eval fuel b s h
      let n ← getInt n
      let xs ← block h (← getArr v)
      let h ← drop v h
      let (v, h) := alloc h (xs ++ [n])
      return (v, s, h)
    | .eat a => do
      let (v, s, h) ← eval fuel a s h
      let xs ← block h (← getArr v)
      let h ← drop v h
      return (.int xs.sum, s, h)
    | .least a b => do
      let (p, s, h) ← eval fuel a s h
      let (q, s, h) ← eval fuel b s h
      let x ← getInt (← deref p s h)
      let y ← getInt (← deref q s h)
      return (if x < y then p else q, s, h)
    | .add a b => do
      let (x, s, h) ← eval fuel a s h
      let (y, s, h) ← eval fuel b s h
      return (← plus x y, s, h)
    | .lt a b => do
      let (x, s, h) ← eval fuel a s h
      let (y, s, h) ← eval fuel b s h
      return (.bool (← less x y), s, h)
    | .splat a => do
      let (v, s, h) ← eval fuel a s h
      let n ← getInt v
      return (.vec (n, n), s, h)
    | .load a b => do                 -- one check for all lanes, as `.lanes` in the generated code
      let (r, s, h) ← eval fuel a s h
      let (i, s, h) ← eval fuel b s h
      let i ← getInt i
      let a ← getArr (← deref r s h)
      let xs ← block h a
      if 0 ≤ i ∧ i.toNat + 1 < xs.length then
        let x ← element xs i.toNat
        let y ← element xs (i.toNat + 1)
        return (.vec (x, y), s, h)
      else .trap
    | .sum a => do
      let (v, s, h) ← eval fuel a s h
      let p ← getVec v
      return (.int (p.1 + p.2), s, h)
    | .letE x a b => do
      let depth := s.length
      let (v, s, h) ← eval fuel a s h
      let (v, s, h) ← eval fuel b (s ++ [(some x, v)]) h
      let (s, h) ← endScope depth s h
      return (v, s, h)
    | .seq a b => do
      let depth := s.length
      let (v, s, h) ← eval fuel a s h
      let h ← drop v h
      let (s, h) ← endScope depth s h
      eval fuel b s h
    | .set x a => do
      let (v, s, h) ← eval fuel a s h
      let i ← find x s
      let h ← drop (← local? s i) h
      return (.unit, s.set i (some x, v), h)
    | .ite c a b => do
      let (v, s, h) ← eval fuel c s h
      let depth := s.length
      let (v, s, h) ← eval fuel (if ← getBool v then a else b) s h
      let (s, h) ← endScope depth s h
      return (v, s, h)
    | .loop c b => do
      let depth := s.length
      let (v, s, h) ← eval fuel c s h
      let (s, h) ← endScope depth s h
      if ← getBool v then
        let (v, s, h) ← eval fuel b s h
        let h ← drop v h
        let (s, h) ← endScope depth s h
        eval fuel (.loop c b) s h
      else
        return (.unit, s, h)

/-- Run a program: its result and the heap it leaves behind. -/
def run (fuel : Nat) (e : Expr) : Res (Int × Heap) := do
  let (v, s, h) ← eval fuel e [] []
  let (_, h) ← endScope 0 s h
  return (← getInt v, h)

end Slarp
