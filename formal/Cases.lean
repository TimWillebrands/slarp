import Slarp.Model
/-! `cases SEED COUNT` prints random programs with what the model says about them:
`reject<TAB>message<TAB>program`, `value<TAB>n<TAB>program`, `trap<TAB><TAB>program` or
`timeout<TAB><TAB>program`. -/
open Slarp

def Slarp.Expr.show : Expr → String
  | .num n => toString n
  | .bool b => toString b
  | .var x => x
  | .borrow x => s!"&{x}"
  | .tmp e => s!"&{e.show}"
  | .copy e => s!"@{e.show}"
  | .new e => s!"[{e.show}]"
  | .len a => s!"(Array.length {a.show})"
  | .nth a b => s!"(Array.nth {a.show} {b.show})"
  | .push a b => s!"(Array.push-back {a.show} {b.show})"
  | .eat a => s!"(eat {a.show})"
  | .least a b => s!"(least {a.show} {b.show})"
  | .add a b => s!"(+ {a.show} {b.show})"
  | .lt a b => s!"(< {a.show} {b.show})"
  | .splat a => s!"(Intx2.splat {a.show})"
  | .load a b => s!"(Intx2.load {a.show} {b.show})"
  | .sum a => s!"(Intx2.sum {a.show})"
  | .letE x a b => s!"(let [{x} {a.show}] {b.show})"
  | .seq a b => s!"(do {a.show} {b.show})"
  | .set x a => s!"(set! {x} {a.show})"
  | .ite c a b => s!"(if {c.show} {a.show} {b.show})"
  | .loop c b => s!"(while {c.show} {b.show})"

deriving instance Inhabited for Slarp.Ty, Slarp.Expr

abbrev Gen := StateM Nat
def below (n : Nat) : Gen Nat := do
  let s := (← get) * 6364136223846793005 % 2 ^ 64 + 1442695040888963407
  let s := s % 2 ^ 64
  set s
  return s / 2 ^ 33 % n
def pick [Inhabited α] (xs : List α) : Gen α := return xs[← below xs.length]!

abbrev Scope := List (String × Ty)

/-- A program of roughly type `τ`. Moves and borrows are up to chance, types rarely wrong. -/
partial def gen (size : Nat) (Γ : Scope) (τ : Ty) : Gen Expr := do
  let τ ← if (← below 60) = 0 then pick [.unit, .int, .bool, .arr, .vec, .ref .int, .ref .arr, .ref .vec] else pure τ
  let vars := (Γ.filter (·.2 = τ)).map (·.1)
  let sub := gen (size - 1 - (← below 2))
  if size = 0 || (vars ≠ [] && (← below 4) = 0) then
    if vars ≠ [] && (← below 5) ≠ 0 then return .var (← pick vars)
    match τ with
    | .base .int => return .num (← below 4)
    | .base .bool => return .bool ((← below 2) = 0)
    | .base .arr => return .new (.num (← below 4))
    | .base .vec => return .splat (.num (← below 4))
    | .unit => return .loop (.bool false) (.num 0)
    | .ref b => borrow b Γ (gen 0)
  else
    let name := s!"v{← below 4}"
    let any : Gen Ty := pick [.int, .bool, .arr, .arr, .arr, .ref .int, .ref .int, .ref .arr, .ref .arr, .vec, .ref .vec]
    match ← below 14 with
    | 0 | 1 | 2 | 3 => let σ ← any; return .letE name (← sub Γ σ) (← sub ((name, σ) :: Γ) τ)
    | 4 | 5 => return .seq (← sub Γ (← pick [.unit, .unit, .int, .arr])) (← sub Γ τ)
    | 6 => return .ite (← sub Γ .bool) (← sub Γ τ) (← sub Γ τ)
    | _ =>
      match τ with
      | .base .int => match ← below 6 with
        | 5 => return .sum (← sub Γ .vec)
        | 0 => return .add (← sub Γ .int) (← sub Γ .int)
        | 1 => return .eat (← sub Γ .arr)
        | 2 => return .len (← sub Γ (.ref .arr))
        | _ => return .copy (← sub Γ (.ref .int))
      | .base .bool => return .lt (← sub Γ .int) (← sub Γ .int)
      | .base .arr => match ← below 4 with
        | 0 => return .new (← sub Γ .int)
        | 1 => return .copy (← sub Γ (.ref .arr))
        | _ => return .push (← sub Γ .arr) (← sub Γ .int)
      | .base .vec => match ← below 6 with
        | 0 => return .splat (← sub Γ .int)
        | 1 => return .add (← sub Γ .vec) (← sub Γ .vec)
        | 2 => return .copy (← sub Γ (.ref .vec))
        | _ => return .load (← sub Γ (.ref .arr)) (← if (← below 4) = 0 then sub Γ .int else pure (.num 0))
      | .ref .int => match ← below 4 with
        | 0 => borrow .int Γ sub
        | 1 => return .least (← sub Γ (.ref .int)) (← sub Γ (.ref .int))
        | _ => return .nth (← sub Γ (.ref .arr)) (← if (← below 4) = 0 then sub Γ .int else pure (.num 0))
      | .ref b => borrow b Γ sub
      | .unit =>
        let set := Γ.filter fun (_, σ) => σ matches .base _
        if set ≠ [] && (← below 4) ≠ 0 then
          let (x, σ) := set[← below set.length]!
          return .set x (← sub Γ σ)
        -- A loop that usually ends, by counting.
        let Δ := (name, Ty.int) :: Γ
        return .letE name (.num 0) (.loop (.lt (.var name) (.add (.num 2) (.num 0)))
          (.seq (← sub Δ (← pick [.unit, .int])) (.set name (.add (.var name) (.num 1)))))
where
  borrow (b : Base) (Γ : Scope) (sub : Scope → Ty → Gen Expr) : Gen Expr := do
    let vars := (Γ.filter (·.2 = .base b)).map (·.1)
    if vars ≠ [] && (← below 12) ≠ 0 then return .borrow (← pick vars)
    match ← sub Γ (.base b) with
    | .var x => return .borrow x
    | e => return .tmp e

/-- Most programs start with a few arrays to move and borrow. -/
def program : Gen Expr := do
  let size := 3 + (← below 4)
  if (← below 4) = 0 then return ← gen size [] .int
  let body ← gen size [("v2", .int), ("v1", .arr), ("v0", .arr)] .int
  return .letE "v0" (.new (.num 1)) (.letE "v1" (.push (.new (.num 2)) (.num 3)) (.letE "v2" (.num 0) body))

def verdict (e : Expr) : String :=
  match checkProgram e with
  | .error msg => s!"reject\t{msg}"
  | .ok () => match run 60 e with
    | .ok (n, h) => if h.all (·.isNone) then s!"value\t{n}" else "leak\t"
    | .stuck => "stuck\t"
    | .trap => "trap\t"
    | .timeout => "timeout\t"

def main : List String → IO UInt32
  | [seed, count] => do
    let mut s := seed.toNat!
    for _ in [0:count.toNat!] do
      let (e, s') := program.run s
      s := s'
      IO.println s!"{verdict e}\t{e.show}"
    return 0
  | _ => do IO.eprintln "usage: cases SEED COUNT"; return 1
