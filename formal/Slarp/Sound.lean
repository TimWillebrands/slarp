import Slarp.Model
/-!
Checked programs never get stuck, and free everything they allocate:
`program_safe` at the end. It is about the model; `tests/conformance.slarp`
compares the model with the compiler.
-/
namespace Slarp

/-! ## Monads -/

theorem bind_ok {x : M α} {f : α → M β} {b : β} :
    (x >>= f) = .ok b ↔ ∃ a, x = .ok a ∧ f a = .ok b := by
  cases x <;> simp [bind, Except.bind]
theorem pure_ok {a b : α} : (pure a : M α) = .ok b ↔ a = b := by simp [pure, Except.pure]
theorem throw_ok {m : String} {b : α} : (throw m : M α) = .ok b ↔ False := by
  simp [throw, throwThe, MonadExceptOf.throw]
theorem require_ok {c : Bool} {m : String} {u : Unit} : require c m = .ok u ↔ c = true := by
  unfold require; split <;> simp_all
theorem expect_ok {τ σ : Ty} {u : Unit} : expect τ σ = .ok u ↔ τ = σ := by
  simp [expect, require_ok]
theorem leave_ok {d : Nat} {ρ : Range} {Γ Δ : Env} :
    leave d ρ Γ = .ok Δ ↔ ρ.below d = true ∧ Γ.take d = Δ := by
  unfold leave require
  split <;> simp_all [bind, Except.bind, pure, Except.pure]

/-- Not stuck, and `P` holds if there is a result. -/
def Res.Sat (r : Res α) (P : α → Prop) : Prop :=
  match r with | .ok a => P a | .stuck => False | .trap => True | .timeout => True

theorem sat_ok {a : α} {P : α → Prop} : (Res.ok a).Sat P ↔ P a := Iff.rfl
theorem sat_pure {a : α} {P : α → Prop} : (pure a : Res α).Sat P ↔ P a := Iff.rfl
theorem sat_bind {r : Res α} {f : α → Res β} {P : β → Prop} :
    (r >>= f).Sat P ↔ r.Sat (fun a => (f a).Sat P) := by
  cases r <;> simp [bind, Res.bind, Res.Sat]
theorem Res.Sat.mono {r : Res α} {P Q : α → Prop} (h : r.Sat P) (hq : ∀ a, P a → Q a) : r.Sat Q := by
  cases r <;> simp_all [Res.Sat]

/-! ## Ranges -/

theorem has_join {i : Nat} {ρ σ : Range} (h : ρ.has i = true ∨ σ.has i = true) :
    (ρ.join σ).has i = true := by
  cases ρ <;> cases σ <;> simp_all [Range.has, Range.join] <;> omega
theorem below_mono {n m : Nat} {ρ : Range} (h : ρ.below n = true) (hn : n ≤ m) : ρ.below m = true := by
  cases ρ <;> simp_all [Range.below]; omega
theorem below_join {n : Nat} {ρ σ : Range} (h : ρ.below n = true) (h' : σ.below n = true) :
    (ρ.join σ).below n = true := by
  cases ρ <;> cases σ <;> simp_all [Range.below, Range.join]; omega
theorem has_below {n i : Nat} {ρ : Range} (h : ρ.below n = true) (hi : ρ.has i = true) : i < n := by
  cases ρ <;> simp_all [Range.below, Range.has]; omega

/-! ## The checker only changes moved flags of outer locals -/

def Wf (Γ : Env) : Prop := ∀ (i : Nat) (e : Entry), Γ[i]? = some e →
  e.rng.below i = true ∧ (∀ b, e.ty = .base b → e.rng = .none) ∧ e.ty ≠ .unit

def Ext (Γ Δ : Env) : Prop := Γ.length ≤ Δ.length ∧
  ∀ (i : Nat) (e : Entry), Γ[i]? = some e → ∃ m, Δ[i]? = some { e with moved := m }

theorem Ext.refl (Γ : Env) : Ext Γ Γ := ⟨Nat.le_refl _, fun _ e h => ⟨e.moved, h⟩⟩
theorem Ext.trans {Γ Δ Θ : Env} (h : Ext Γ Δ) (h' : Ext Δ Θ) : Ext Γ Θ := by
  refine ⟨Nat.le_trans h.1 h'.1, fun i e he => ?_⟩
  obtain ⟨m, hm⟩ := h.2 i e he
  obtain ⟨m', hm'⟩ := h'.2 i _ hm
  exact ⟨m', hm'⟩
theorem Ext.append (Γ Δ : Env) : Ext Γ (Γ ++ Δ) := by
  refine ⟨by simp, fun i e h => ⟨e.moved, ?_⟩⟩
  have := (List.getElem?_eq_some_iff.1 h).1
  rw [List.getElem?_append_left this]; exact h
theorem Ext.take {Γ Δ : Env} (h : Ext Γ Δ) : Ext Γ (Δ.take Γ.length) := by
  refine ⟨by have := h.1; simp; omega, fun i e he => ?_⟩
  have hi := (List.getElem?_eq_some_iff.1 he).1
  rw [List.getElem?_take_of_lt hi]; exact h.2 i e he
theorem Ext.setMoved {Γ : Env} {i : Nat} {e : Entry} (m : Bool) (h : Γ[i]? = some e) :
    Ext Γ (setMoved Γ i e m) := by
  refine ⟨by simp [Slarp.setMoved], fun j e' h' => ?_⟩
  have hi := (List.getElem?_eq_some_iff.1 h).1
  unfold Slarp.setMoved
  by_cases hj : i = j
  · subst hj; rw [h] at h'; cases h'; exact ⟨m, by simp [hi]⟩
  · exact ⟨e'.moved, by simp [List.getElem?_set_ne hj, h']⟩

theorem Wf.append {Γ : Env} {x : Option String} {τ : Ty} {ρ : Range} {m : Bool} (h : Wf Γ)
    (hb : ρ.below Γ.length = true) (hp : ∀ b, τ = .base b → ρ = .none) (hu : τ ≠ .unit) :
    Wf (Γ ++ [⟨x, τ, ρ, m⟩]) := by
  intro i e he
  by_cases hi : i < Γ.length
  · rw [List.getElem?_append_left hi] at he; exact h i e he
  · have : i = Γ.length := by
      have := (List.getElem?_eq_some_iff.1 he).1; simp at this; omega
    subst this; simp at he; subst he; exact ⟨hb, hp, hu⟩
theorem Wf.take {Γ : Env} (h : Wf Γ) (d : Nat) : Wf (Γ.take d) := by
  intro i e he
  rw [List.getElem?_take] at he; split at he
  · exact h i e he
  · simp at he
theorem Wf.setMoved {Γ : Env} {i : Nat} {e : Entry} (m : Bool) (h : Wf Γ) (he : Γ[i]? = some e) :
    Wf (setMoved Γ i e m) := by
  intro j e' h'
  unfold Slarp.setMoved at h'
  rw [List.getElem?_set] at h'
  split at h'
  · split at h' <;> simp at h'; subst_vars; exact h _ e he
  · exact h j e' h'

/-- Same locals, but `Δ` may consider more of them moved. -/
def Le (Γ Δ : Env) : Prop := Γ.length = Δ.length ∧
  ∀ (i : Nat) (e : Entry), Γ[i]? = some e → ∃ m, Δ[i]? = some { e with moved := m } ∧ (e.moved = true → m = true)

theorem merge_spec {Γ A B : Env} (ha : Ext Γ A) (hb : Ext Γ B)
    (la : A.length = Γ.length) (lb : B.length = Γ.length) :
    Ext Γ (merge A B) ∧ Le A (merge A B) ∧ Le B (merge A B) := by
  have get : ∀ i, i < Γ.length → ∃ e m n, Γ[i]? = some e ∧ A[i]? = some { e with moved := m } ∧
      B[i]? = some { e with moved := n } ∧ (merge A B)[i]? = some { e with moved := m || n } := by
    intro i hi
    have he : Γ[i]? = some Γ[i] := by simp [hi]
    obtain ⟨m, hm⟩ := ha.2 i _ he
    obtain ⟨n, hn⟩ := hb.2 i _ he
    exact ⟨_, m, n, he, hm, hn, by simp [merge, List.getElem?_zipWith, hm, hn]⟩
  have hl : (merge A B).length = Γ.length := by simp [merge, la, lb]
  refine ⟨⟨by omega, fun i e he => ?_⟩, ⟨by omega, fun i e he => ?_⟩, ⟨by omega, fun i e he => ?_⟩⟩ <;>
    (have hi := (List.getElem?_eq_some_iff.1 he).1
     obtain ⟨e', m, n, h1, h2, h3, h4⟩ := get i (by omega))
  · rw [h1] at he; cases he; exact ⟨_, h4⟩
  · rw [h2] at he; cases he; exact ⟨_, h4, by simp_all⟩
  · rw [h3] at he; cases he; exact ⟨_, h4, by simp_all⟩

theorem Wf.ext {Γ Δ : Env} (h : Wf Γ) (he : Ext Γ Δ) (hl : Δ.length = Γ.length) : Wf Δ := by
  intro i e hi
  have hlt := (List.getElem?_eq_some_iff.1 hi).1
  have hg : Γ[i]? = some Γ[i] := by simp
  obtain ⟨m, hm⟩ := he.2 i _ hg
  rw [hm] at hi; cases hi; exact h i Γ[i] hg

theorem Ext.take_length {Γ Δ : Env} (h : Ext Γ Δ) : (Δ.take Γ.length).length = Γ.length := by
  have := h.1; simp; omega

theorem loopMoves_ok {B A : Env} {u : Unit} (h : loopMoves B A = .ok u) (he : Ext B A)
    (hl : A.length = B.length) : Le A B := by
  refine ⟨hl, fun i a ha => ?_⟩
  have hi := (List.getElem?_eq_some_iff.1 ha).1
  have hb : B[i]? = some B[i] := by simp
  obtain ⟨m, hm⟩ := he.2 i _ hb
  rw [hm] at ha; cases ha
  refine ⟨B[i].moved, hb, fun hmv => ?_⟩
  unfold loopMoves at h
  split at h
  · simp at h
  · next hn =>
    rw [List.find?_eq_none] at hn
    have := hn (B[i], { B[i] with moved := m }) (by
      apply List.mem_of_getElem? (i := i); simp [List.getElem?_zip_eq_some, hb, hm])
    simp_all

theorem arrayRef_ok {τ : Ty} {u : Unit} : check.arrayRef τ = .ok u ↔ τ = .ref .arr := by
  unfold check.arrayRef; split <;> simp_all

theorem check_static {e : Expr} : ∀ {args : List Range} {Γ : Env} {τ : Ty} {ρ : Range} {Δ : Env},
    check args Γ e = .ok (τ, ρ, Δ) → Wf Γ →
    Wf Δ ∧ Ext Γ Δ ∧ ρ.below Δ.length = true ∧ (∀ b, τ = .base b → ρ = .none) := by
  induction e <;> intro args Γ τ ρ Δ h wf <;>
    simp only [check, bind_ok, require_ok, expect_ok, leave_ok, arrayRef_ok, Prod.exists] at h
  case num | bool => cases h; exact ⟨wf, .refl _, rfl, fun _ _ => rfl⟩
  case var x =>
    split at h; rotate_left; · simp [throw_ok] at h
    split at h; rotate_left; · simp [throw_ok] at h
    rename_i i _ _ e he
    simp only [bind_ok, require_ok] at h
    obtain ⟨-, -, h⟩ := h
    have hi := (List.getElem?_eq_some_iff.1 he).1
    have hw := wf i e he
    split at h
    · simp only [bind_ok, require_ok, pure_ok] at h
      obtain ⟨-, -, h⟩ := h; cases h
      exact ⟨wf.setMoved _ he, .setMoved _ he, below_mono hw.1 (by simp [setMoved]; omega), hw.2.1⟩
    · simp only [pure_ok] at h; cases h
      exact ⟨wf, .refl _, below_mono hw.1 (by omega), hw.2.1⟩
  case borrow x =>
    split at h; rotate_left; · simp [throw_ok] at h
    split at h; rotate_left; · simp [throw_ok] at h
    rename_i i _ _ e he
    simp only [bind_ok, require_ok] at h
    obtain ⟨-, -, h⟩ := h
    have hi := (List.getElem?_eq_some_iff.1 he).1
    split at h <;> simp only [pure_ok, throw_ok] at h
    cases h; exact ⟨wf, .refl _, by simp [Range.below, hi], by simp⟩
  case tmp a ih =>
    obtain ⟨σ, ρ', Γ', ha, h⟩ := h
    obtain ⟨w, x, b, p⟩ := ih ha wf
    split at h <;> simp only [pure_ok, throw_ok] at h
    cases h
    exact ⟨w.append b p (by simp), x.trans (.append _ _), by simp [Range.below], by simp⟩
  case copy a ih =>
    obtain ⟨σ, ρ', Γ', ha, h⟩ := h
    obtain ⟨w, x, b, p⟩ := ih ha wf
    split at h <;> simp only [pure_ok, throw_ok] at h
    cases h; exact ⟨w, x, rfl, fun _ _ => rfl⟩
  case new a ih =>
    obtain ⟨σ, ρ', Γ', ha, h⟩ := h
    obtain ⟨w, x, b, p⟩ := ih ha wf
    split at h <;> simp only [pure_ok, throw_ok] at h
    cases h; exact ⟨w, x, rfl, fun _ _ => rfl⟩
  case len a ih =>
    obtain ⟨σ, ρ', Γ', ha, -, -, h⟩ := h
    simp only [pure_ok] at h; cases h
    obtain ⟨w, x, b, p⟩ := ih ha wf
    exact ⟨w, x, rfl, fun _ _ => rfl⟩
  case eat a ih =>
    obtain ⟨σ, ρ', Γ', ha, -, -, h⟩ := h
    simp only [pure_ok] at h; cases h
    obtain ⟨w, x, b, p⟩ := ih ha wf
    exact ⟨w, x, rfl, fun _ _ => rfl⟩
  case nth a b iha ihb =>
    obtain ⟨σ, ρ₁, Γ₁, ha, -, -, σ', ρ₂, Γ₂, hb, -, -, h⟩ := h
    simp only [pure_ok] at h; cases h
    obtain ⟨w, x, b, p⟩ := iha ha wf
    obtain ⟨w', x', b', p'⟩ := ihb hb w
    exact ⟨w', x.trans x', below_mono b x'.1, by simp⟩
  case push a b iha ihb =>
    obtain ⟨σ, ρ₁, Γ₁, ha, -, -, σ', ρ₂, Γ₂, hb, -, -, h⟩ := h
    simp only [pure_ok] at h; cases h
    obtain ⟨w, x, b, p⟩ := iha ha wf
    obtain ⟨w', x', b', p'⟩ := ihb hb w
    exact ⟨w', x.trans x', rfl, fun _ _ => rfl⟩
  case least a b iha ihb =>
    obtain ⟨σ, ρ₁, Γ₁, ha, -, -, σ', ρ₂, Γ₂, hb, -, -, h⟩ := h
    simp only [pure_ok] at h; cases h
    obtain ⟨w, x, b, p⟩ := iha ha wf
    obtain ⟨w', x', b', p'⟩ := ihb hb w
    exact ⟨w', x.trans x', below_join (below_mono b x'.1) b', by simp⟩
  case add a b iha ihb =>
    obtain ⟨σ, ρ₁, Γ₁, ha, σ', ρ₂, Γ₂, hb, -, -, -, -, h⟩ := h
    simp only [pure_ok] at h; cases h
    obtain ⟨w, x, b, p⟩ := iha ha wf
    obtain ⟨w', x', b', p'⟩ := ihb hb w
    exact ⟨w', x.trans x', rfl, fun _ _ => rfl⟩
  case splat a ih | sum a ih =>
    obtain ⟨σ, ρ', Γ', ha, -, -, h⟩ := h
    simp only [pure_ok] at h; cases h
    obtain ⟨w, x, b, p⟩ := ih ha wf
    exact ⟨w, x, rfl, fun _ _ => rfl⟩
  case load a b iha ihb =>
    obtain ⟨σ, ρ₁, Γ₁, ha, -, -, σ', ρ₂, Γ₂, hb, -, -, h⟩ := h
    simp only [pure_ok] at h; cases h
    obtain ⟨w, x, b, p⟩ := iha ha wf
    obtain ⟨w', x', b', p'⟩ := ihb hb w
    exact ⟨w', x.trans x', rfl, fun _ _ => rfl⟩
  case lt a b iha ihb =>
    obtain ⟨σ, ρ₁, Γ₁, ha, σ', ρ₂, Γ₂, hb, -, -, -, -, h⟩ := h
    simp only [pure_ok] at h; cases h
    obtain ⟨w, x, b, p⟩ := iha ha wf
    obtain ⟨w', x', b', p'⟩ := ihb hb w
    exact ⟨w', x.trans x', rfl, fun _ _ => rfl⟩
  case letE n a b iha ihb =>
    obtain ⟨σ, ρ₁, Γ₁, ha, -, hu, σ', ρ₂, Γ₂, hb, Γ₃, ⟨hr, rfl⟩, h⟩ := h
    simp only [pure_ok] at h; cases h
    obtain ⟨w, x, b, p⟩ := iha ha wf
    obtain ⟨w', x', b', p'⟩ := ihb hb (w.append b p (by simpa using hu))
    have hx := (x.trans (.append _ _)).trans x'
    exact ⟨w'.take _, hx.take, by rw [hx.take_length]; exact hr, p'⟩
  case seq a b iha ihb =>
    obtain ⟨σ, ρ₁, Γ₁, ha, Γ₂, ⟨-, rfl⟩, h⟩ := h
    obtain ⟨w, x, b, p⟩ := iha ha wf
    obtain ⟨w', x', b', p'⟩ := ihb h (w.take _)
    exact ⟨w', x.take.trans x', b', p'⟩
  case set n a ih =>
    obtain ⟨σ, ρ₁, Γ₁, ha, h⟩ := h
    obtain ⟨w, x, b, p⟩ := ih ha wf
    split at h; rotate_left; · simp [throw_ok] at h
    split at h; rotate_left; · simp [throw_ok] at h
    rename_i he
    split at h; rotate_left; · simp [throw_ok] at h
    simp only [bind_ok, require_ok, pure_ok] at h
    obtain ⟨-, -, -, -, h⟩ := h; cases h
    exact ⟨w.setMoved _ he, x.trans (.setMoved _ he), rfl, fun _ _ => rfl⟩
  case ite c a b ihc iha ihb =>
    obtain ⟨σ, ρ₁, Γ₁, hc, -, -, σ₂, ρ₂, Γ₂, ha, Γ₂', ⟨hr, rfl⟩, σ₃, ρ₃, Γ₃, hb, Γ₃', ⟨hr', rfl⟩, -, rfl, h⟩ := h
    simp only [pure_ok] at h; cases h
    obtain ⟨w, x, -, -⟩ := ihc hc wf
    obtain ⟨wa, xa, -, pa⟩ := iha ha w
    obtain ⟨wb, xb, -, pb⟩ := ihb hb w
    have hm := merge_spec xb.take xa.take xb.take_length xa.take_length
    have hl := hm.2.1.1
    rw [xb.take_length] at hl
    exact ⟨w.ext hm.1 hl.symm, x.trans hm.1, by rw [← hl]; exact below_join hr hr',
      fun b hb => by rw [pa b hb, pb b hb]; rfl⟩
  case loop c b ihc ihb =>
    obtain ⟨σ, ρ₁, Γ₁, hc, -, -, Γ₁', ⟨hr, rfl⟩, -, hm₁, σ₂, ρ₂, Γ₂, hb, Γ₂', ⟨-, rfl⟩, -, hm₂, h⟩ := h
    simp only [pure_ok] at h; cases h
    obtain ⟨w, x, -, -⟩ := ihc hc wf
    obtain ⟨wb, xb, -, -⟩ := ihb hb (w.take _)
    have hx := x.take.trans xb
    have hm := merge_spec hx.take (.refl _) hx.take_length rfl
    have hl := hm.2.2.1
    exact ⟨wf.ext hm.1 hl.symm, hm.1, rfl, fun _ _ => rfl⟩

/-! ## What values mean -/

def Holds (b : Base) (v : Val) : Prop :=
  match b with
  | .int => ∃ n, v = .int n
  | .bool => ∃ x, v = .bool x
  | .arr => ∃ a, v = .arr (some a)
  | .vec => ∃ p, v = .vec p

/-- `v` is a reference to a `b` that is there, owned by a local in the range `ρ`. -/
def Points (s : Stack) (h : Heap) (v : Val) (b : Base) (ρ : Range) : Prop :=
  match v with
  | .slot i => ρ.has i = true ∧ ∃ nm w, s[i]? = some (nm, w) ∧ Holds b w
  | .elem a j => b = .int ∧ ∃ i nm, ρ.has i = true ∧ s[i]? = some (nm, .arr (some a)) ∧
      ∃ xs, h[a]? = some (some xs) ∧ j < xs.length
  | _ => False

def Typed (s : Stack) (h : Heap) (v : Val) (τ : Ty) (ρ : Range) : Prop :=
  match τ with
  | .unit => v = .unit
  | .base b => Holds b v
  | .ref b => Points s h v b ρ

/-- Local `e` may be null only if the checker considers it moved. -/
def Fits (s : Stack) (h : Heap) (e : Entry) (v : Val) : Prop :=
  (e.ty = .arr ∧ v = .arr none ∧ e.moved = true) ∨ Typed s h v e.ty e.rng

structure Ok (Γ : Env) (s : Stack) (h : Heap) : Prop where
  len : s.length = Γ.length
  fits : ∀ (i : Nat) (e : Entry), Γ[i]? = some e → ∃ v, s[i]? = some (e.name, v) ∧ Fits s h e v

/-! ## Ownership: every live block has exactly one owner -/

def own (a : Nat) : Val → Nat
  | .arr (some b) => if a = b then 1 else 0
  | _ => 0
def owns (a : Nat) (s : Stack) : Nat := (s.map (fun x => own a x.2)).sum
def live (h : Heap) (a : Nat) : Nat := match h[a]? with | some (some _) => 1 | _ => 0

/-- `F` counts the owners outside the stack: values an enclosing expression still holds. -/
def Bal (F : Nat → Nat) (s : Stack) (h : Heap) : Prop := ∀ a, F a + owns a s = live h a

theorem live_le (h : Heap) (a : Nat) : live h a ≤ 1 := by unfold live; split <;> omega
theorem live_pos {h : Heap} {a : Nat} (hp : 0 < live h a) : ∃ xs, h[a]? = some (some xs) := by
  unfold live at hp; split at hp
  · exact ⟨_, by assumption⟩
  · omega
theorem live_congr {h h' : Heap} {a : Nat} (e : h'[a]? = h[a]?) : live h' a = live h a := by
  simp [live, e]
@[simp] theorem own_self (a : Nat) : own a (.arr (some a)) = 1 := by simp [own]
@[simp] theorem owns_nil (a : Nat) : owns a [] = 0 := rfl
@[simp] theorem owns_append (a : Nat) (s t : Stack) : owns a (s ++ t) = owns a s + owns a t := by
  simp [owns]
@[simp] theorem owns_cons (a : Nat) (x : Option String × Val) (t : Stack) :
    owns a (x :: t) = own a x.2 + owns a t := by simp [owns]
theorem owns_get {s : Stack} {i : Nat} {nm : Option String} {v : Val} (h : s[i]? = some (nm, v))
    (a : Nat) : own a v ≤ owns a s := by
  induction s generalizing i with
  | nil => simp at h
  | cons x t ih =>
    cases i with
    | zero => simp at h; subst h; simp
    | succ i => simp at h; have := ih h; simp; omega
theorem owns_set {s : Stack} {i : Nat} {nm nm' : Option String} {v : Val} (w : Val)
    (h : s[i]? = some (nm, v)) (a : Nat) : owns a (s.set i (nm', w)) + own a v = owns a s + own a w := by
  induction s generalizing i with
  | nil => simp at h
  | cons x t ih =>
    cases i with
    | zero => simp at h; subst h; simp; omega
    | succ i => simp at h; have := ih h; simp; omega
theorem owns_split (a d : Nat) (s : Stack) : owns a (s.take d) + owns a (s.drop d) = owns a s := by
  rw [← owns_append, List.take_append_drop]

/-- The blocks owned by locals are untouched. -/
def HeapEq (s : Stack) (h h' : Heap) : Prop := ∀ a, 0 < owns a s → h'[a]? = h[a]?

theorem Points.heap {s : Stack} {h h' : Heap} {v : Val} {b : Base} {ρ : Range}
    (p : Points s h v b ρ) (he : HeapEq s h h') : Points s h' v b ρ := by
  cases v <;> simp only [Points] at *
  · exact p
  · rename_i a j
    obtain ⟨hb, i, nm, hi, hs, xs, hx, hj⟩ := p
    refine ⟨hb, i, nm, hi, hs, xs, ?_, hj⟩
    rw [he a (by have := owns_get hs a; simp at this; omega)]; exact hx
theorem Typed.heap {s : Stack} {h h' : Heap} {v : Val} {τ : Ty} {ρ : Range}
    (p : Typed s h v τ ρ) (he : HeapEq s h h') : Typed s h' v τ ρ := by
  cases τ <;> simp only [Typed] at * <;> first | exact p | exact Points.heap p he
theorem Ok.heap {Γ : Env} {s : Stack} {h h' : Heap} (o : Ok Γ s h) (he : HeapEq s h h') : Ok Γ s h' :=
  ⟨o.len, fun i e hi => let ⟨v, hv, f⟩ := o.fits i e hi; ⟨v, hv, f.imp id (·.heap he)⟩⟩

theorem Points.append {s : Stack} {h : Heap} {v : Val} {b : Base} {ρ : Range}
    (p : Points s h v b ρ) (t : Stack) : Points (s ++ t) h v b ρ := by
  have get : ∀ (i : Nat) x, s[i]? = some x → (s ++ t)[i]? = some x := fun i x hx => by
    rw [List.getElem?_append_left (List.getElem?_eq_some_iff.1 hx).1]; exact hx
  cases v <;> simp only [Points] at *
  · obtain ⟨hi, nm, w, hs, hw⟩ := p; exact ⟨hi, nm, w, get _ _ hs, hw⟩
  · obtain ⟨hb, i, nm, hi, hs, r⟩ := p; exact ⟨hb, i, nm, hi, get _ _ hs, r⟩
theorem Points.take {s : Stack} {h : Heap} {v : Val} {b : Base} {ρ : Range} {d : Nat}
    (p : Points s h v b ρ) (hr : ρ.below d = true) : Points (s.take d) h v b ρ := by
  cases v <;> simp only [Points] at *
  · obtain ⟨hi, nm, w, hs, hw⟩ := p
    exact ⟨hi, nm, w, by rw [List.getElem?_take_of_lt (has_below hr hi)]; exact hs, hw⟩
  · obtain ⟨hb, i, nm, hi, hs, r⟩ := p
    exact ⟨hb, i, nm, hi, by rw [List.getElem?_take_of_lt (has_below hr hi)]; exact hs, r⟩
theorem Points.widen {s : Stack} {h : Heap} {v : Val} {b : Base} {ρ σ : Range}
    (p : Points s h v b ρ) (hr : ∀ i, ρ.has i = true → σ.has i = true) : Points s h v b σ := by
  cases v <;> simp only [Points] at *
  · exact ⟨hr _ p.1, p.2⟩
  · obtain ⟨hb, i, nm, hi, r⟩ := p; exact ⟨hb, i, nm, hr _ hi, r⟩
theorem Typed.append {s : Stack} {h : Heap} {v : Val} {τ : Ty} {ρ : Range}
    (p : Typed s h v τ ρ) (t : Stack) : Typed (s ++ t) h v τ ρ := by
  cases τ <;> simp only [Typed] at * <;> first | exact p | exact Points.append p t
theorem Typed.take {s : Stack} {h : Heap} {v : Val} {τ : Ty} {ρ : Range} {d : Nat}
    (p : Typed s h v τ ρ) (hr : ρ.below d = true) : Typed (s.take d) h v τ ρ := by
  cases τ <;> simp only [Typed] at * <;> first | exact p | exact Points.take p hr
theorem Typed.widen {s : Stack} {h : Heap} {v : Val} {τ : Ty} {ρ σ : Range}
    (p : Typed s h v τ ρ) (hr : ∀ i, ρ.has i = true → σ.has i = true) : Typed s h v τ σ := by
  cases τ <;> simp only [Typed] at * <;> first | exact p | exact Points.widen p hr

theorem Ok.push {Γ : Env} {s : Stack} {h : Heap} {v : Val} {τ : Ty} {ρ : Range} (o : Ok Γ s h)
    (x : Option String) (p : Typed s h v τ ρ) : Ok (Γ ++ [⟨x, τ, ρ, false⟩]) (s ++ [(x, v)]) h := by
  refine ⟨by simp [o.len], fun i e hi => ?_⟩
  by_cases hl : i < Γ.length
  · rw [List.getElem?_append_left hl] at hi
    obtain ⟨w, hw, f⟩ := o.fits i e hi
    exact ⟨w, by rw [List.getElem?_append_left (by rw [o.len]; exact hl)]; exact hw,
      f.imp id (·.append _)⟩
  · have : i = Γ.length := by
      have := (List.getElem?_eq_some_iff.1 hi).1; simp at this; omega
    subst this; simp at hi; subst hi
    exact ⟨v, by simp [← o.len], .inr (p.append _)⟩
theorem Ok.take {Γ : Env} {s : Stack} {h : Heap} (o : Ok Γ s h) (wf : Wf Γ) (d : Nat) :
    Ok (Γ.take d) (s.take d) h := by
  refine ⟨by simp [o.len], fun i e hi => ?_⟩
  rw [List.getElem?_take] at hi; split at hi; rotate_left; · simp at hi
  rename_i hd
  obtain ⟨w, hw, f⟩ := o.fits i e hi
  exact ⟨w, by rw [List.getElem?_take_of_lt hd]; exact hw,
    f.imp id (·.take (below_mono (wf i e hi).1 (by omega)))⟩
theorem Ok.weaken {Γ Δ : Env} {s : Stack} {h : Heap} (o : Ok Γ s h) (l : Le Γ Δ) : Ok Δ s h := by
  refine ⟨by rw [o.len, l.1], fun i e hi => ?_⟩
  have hl := (List.getElem?_eq_some_iff.1 hi).1
  rw [← l.1] at hl
  have hg : Γ[i]? = some Γ[i] := by simp
  obtain ⟨m, hm, himp⟩ := l.2 i _ hg
  rw [hm] at hi; cases hi
  obtain ⟨w, hw, f⟩ := o.fits i _ hg
  exact ⟨w, hw, f.imp (fun ⟨a, b, c⟩ => ⟨a, b, himp c⟩) id⟩

theorem Ok.find {Γ : Env} {s : Stack} {h : Heap} (o : Ok Γ s h) {x : String} {i : Nat}
    (hl : lookup x (Γ.map (·.name)) = some i) : find x s = .ok i := by
  have : s.map (·.1) = Γ.map (·.name) := by
    apply List.ext_getElem?; intro j
    simp only [List.getElem?_map]
    cases hj : Γ[j]? with
    | none => simp at hj; simp [o.len, hj]
    | some e => obtain ⟨v, hv, -⟩ := o.fits j e hj; simp [hv]
  simp [Slarp.find, this, hl]

/-! ## Borrowed locals keep their value -/

def kind : Val → Nat | .unit => 0 | .int _ => 1 | .bool _ => 2 | .arr _ => 3 | .vec _ => 4 | _ => 5

def Frozen (args : List Range) (s : Stack) (h : Heap) (s' : Stack) (h' : Heap) : Prop :=
  ∀ (i : Nat) (nm : Option String) (v : Val), s[i]? = some (nm, v) →
    ∃ v', s'[i]? = some (nm, v') ∧ kind v' = kind v ∧
      ∀ a, v = .arr (some a) → (∃ ρ ∈ args, ρ.has i = true) → v' = v ∧ h'[a]? = h[a]?

theorem Holds.kind {b : Base} {v w : Val} (h : Holds b v) (hk : kind w = kind v)
    (ha : ∀ a, v = .arr (some a) → w = v) : Holds b w := by
  cases b <;> simp only [Holds] at * <;> obtain ⟨x, rfl⟩ := h
  · cases w <;> simp_all [Slarp.kind]
  · cases w <;> simp_all [Slarp.kind]
  · exact ⟨x, ha x rfl⟩
  · cases w <;> simp_all [Slarp.kind]
theorem Points.frozen {args : List Range} {s s' : Stack} {h h' : Heap} {v : Val} {b : Base} {ρ : Range}
    (p : Points s h v b ρ) (f : Frozen args s h s' h') (hr : ρ ∈ args) : Points s' h' v b ρ := by
  cases v <;> simp only [Points] at *
  · obtain ⟨hi, nm, w, hs, hw⟩ := p
    obtain ⟨w', hs', hk, ha⟩ := f _ _ _ hs
    exact ⟨hi, nm, w', hs', hw.kind hk (fun a e => (ha a e ⟨ρ, hr, hi⟩).1)⟩
  · obtain ⟨hb, i, nm, hi, hs, xs, hx, hj⟩ := p
    obtain ⟨w', hs', hk, ha⟩ := f _ _ _ hs
    obtain ⟨rfl, he⟩ := ha _ rfl ⟨ρ, hr, hi⟩
    exact ⟨hb, i, nm, hi, hs', xs, by rw [he]; exact hx, hj⟩
theorem Frozen.refl (args : List Range) (s : Stack) (h : Heap) : Frozen args s h s h :=
  fun _ _ v hv => ⟨v, hv, rfl, fun _ _ _ => ⟨rfl, rfl⟩⟩
theorem Frozen.trans {args : List Range} {s₁ s₂ s₃ : Stack} {h₁ h₂ h₃ : Heap}
    (f : Frozen args s₁ h₁ s₂ h₂) (g : Frozen args s₂ h₂ s₃ h₃) : Frozen args s₁ h₁ s₃ h₃ := by
  intro i nm v hv
  obtain ⟨v₂, hv₂, k₂, a₂⟩ := f i nm v hv
  obtain ⟨v₃, hv₃, k₃, a₃⟩ := g i nm v₂ hv₂
  refine ⟨v₃, hv₃, k₃.trans k₂, fun a ha hr => ?_⟩
  obtain ⟨rfl, e₂⟩ := a₂ a ha hr
  obtain ⟨rfl, e₃⟩ := a₃ a ha hr
  exact ⟨rfl, e₃.trans e₂⟩
theorem Frozen.mono {args args' : List Range} {s s' : Stack} {h h' : Heap}
    (f : Frozen args s h s' h') (hs : ∀ ρ ∈ args', ρ ∈ args) : Frozen args' s h s' h' := by
  intro i nm v hv
  obtain ⟨v', a, b, c⟩ := f i nm v hv
  exact ⟨v', a, b, fun x hx ⟨ρ, hr, hi⟩ => c x hx ⟨ρ, hs ρ hr, hi⟩⟩
theorem HeapEq.frozen {s : Stack} {h h' : Heap} (e : HeapEq s h h') (args : List Range) :
    Frozen args s h s h' :=
  fun _ _ v hv => ⟨v, hv, rfl, fun a ha _ => ⟨rfl, e a (by
    have := owns_get hv a; subst ha; simp at this; omega)⟩⟩
theorem Frozen.append (args : List Range) (s : Stack) (h : Heap) (t : Stack) : Frozen args s h (s ++ t) h :=
  fun _ _ v hv => ⟨v, by rw [List.getElem?_append_left (List.getElem?_eq_some_iff.1 hv).1]; exact hv,
    rfl, fun _ _ _ => ⟨rfl, rfl⟩⟩
/-- Leaving a scope keeps the locals from before it. -/
theorem Frozen.leave {args : List Range} {s s' : Stack} {h h' h'' : Heap} (f : Frozen args s h s' h')
    (e : HeapEq (s'.take s.length) h' h'') : Frozen args s h (s'.take s.length) h'' := by
  refine Frozen.trans (h₂ := h') ?_ (e.frozen args)
  intro i nm v hv
  obtain ⟨v', a, b⟩ := f i nm v hv
  exact ⟨v', by rw [List.getElem?_take_of_lt (List.getElem?_eq_some_iff.1 hv).1]; exact a, b⟩

/-! ## The primitive operations -/

theorem block_sat {h : Heap} {a : Nat} (hl : 0 < live h a) :
    ∃ xs, h[a]? = some (some xs) ∧ block h a = .ok xs := by
  obtain ⟨xs, hx⟩ := live_pos hl
  exact ⟨xs, hx, by simp [block, hx]⟩

theorem drop_sat {F : Nat → Nat} {s : Stack} {h : Heap} {v : Val}
    (b : Bal (fun a => F a + own a v) s h) :
    (drop v h).Sat fun h' => Bal F s h' ∧ HeapEq s h h' := by
  unfold drop
  split
  · next a =>
    have ha := b a
    simp at ha
    obtain ⟨xs, hx, hb⟩ := block_sat (h := h) (a := a) (by omega)
    have hlen := (List.getElem?_eq_some_iff.1 hx).1
    have hle := live_le h a
    rw [sat_bind, hb]; show Res.Sat (pure _) _; rw [sat_pure]
    refine ⟨fun c => ?_, fun c hc => ?_⟩
    · have hc := b c
      by_cases hca : c = a
      · subst hca; simp [live, hlen]; omega
      · have : (h.set a none)[c]? = h[c]? := List.getElem?_set_ne (Ne.symm hca)
        rw [live_congr this]; simp [own, hca] at hc; omega
    · have : c ≠ a := by intro e; subst e; omega
      exact List.getElem?_set_ne (Ne.symm this)
  · next hv =>
    refine ⟨fun a => ?_, fun _ _ => rfl⟩
    have := b a
    dsimp only at this
    have h0 : own a v = 0 := by
      unfold own; split
      · exact absurd rfl (hv _)
      · rfl
    omega

theorem dropAll_sat {t : Stack} : ∀ {F : Nat → Nat} {s : Stack} {h : Heap},
    Bal (fun a => F a + owns a t) s h → (dropAll t h).Sat fun h' => Bal F s h' ∧ HeapEq s h h' := by
  induction t with
  | nil => intro F s h b; exact ⟨by simpa using b, fun _ _ => rfl⟩
  | cons x t ih =>
    intro F s h b
    obtain ⟨nm, v⟩ := x
    unfold dropAll
    rw [sat_bind]
    refine (drop_sat (F := fun a => F a + owns a t) (s := s) (v := v) (fun a => ?_)).mono
      fun h' ⟨b', e'⟩ => (ih b').mono fun h'' ⟨b'', e''⟩ => ⟨b'', fun a ha => ?_⟩
    · have := b a; simp at this; dsimp only; omega
    · rw [e'' a ha, e' a ha]

theorem endScope_sat {F : Nat → Nat} {s : Stack} {h : Heap} (d : Nat) (b : Bal F s h) :
    (endScope d s h).Sat fun (s', h') => s' = s.take d ∧ Bal F s' h' ∧ HeapEq s' h h' := by
  unfold endScope
  rw [sat_bind]
  refine (dropAll_sat (F := F) (s := s.take d) (fun a => ?_)).mono fun h' ⟨b', e'⟩ => ⟨rfl, b', e'⟩
  have := b a; have := owns_split a d s; dsimp only; omega

theorem alloc_ok {F : Nat → Nat} {s : Stack} {h : Heap} (xs : List Int) (b : Bal F s h) :
    Bal (fun a => F a + own a (alloc h xs).1) s (alloc h xs).2 ∧ HeapEq s h (alloc h xs).2 := by
  have old : ∀ a, a < h.length → (h ++ [some xs])[a]? = h[a]? := fun a ha => List.getElem?_append_left ha
  refine ⟨fun a => ?_, fun a ha => ?_⟩
  · have := b a
    simp only [alloc]
    by_cases hl : a < h.length
    · rw [live_congr (old a hl)]; have : a ≠ h.length := by omega
      simp [own, this]; omega
    · have h0 : live h a = 0 := by simp [live, List.getElem?_eq_none (Nat.le_of_not_lt hl)]
      by_cases he : a = h.length
      · subst he; simp [live]; omega
      · have : (h ++ [some xs])[a]? = none := List.getElem?_eq_none (by simp; omega)
        simp [live, this, own, he]; omega
  · have := b a
    obtain ⟨ys, hy⟩ := live_pos (h := h) (a := a) (by omega)
    exact old a (List.getElem?_eq_some_iff.1 hy).1

/-- Overwriting local `i`, which no live reference points to if it holds an array. -/
theorem Points.set {s : Stack} {h : Heap} {v : Val} {b : Base} {ρ : Range} {i : Nat}
    {nm : Option String} {old new : Val} (p : Points s h v b ρ) (hs : s[i]? = some (nm, old))
    (hk : kind new = kind old) (hb : ∀ a, old = .arr (some a) → ρ.has i = false) :
    Points (s.set i (nm, new)) h v b ρ := by
  have hi := (List.getElem?_eq_some_iff.1 hs).1
  cases v <;> simp only [Points] at *
  · next j =>
    obtain ⟨hj, nm', w, hw, hh⟩ := p
    by_cases e : i = j
    · subst e; rw [hs] at hw; cases hw
      refine ⟨hj, nm, new, by simp [hi], hh.kind hk fun a ha => ?_⟩
      rw [hb a ha] at hj; cases hj
    · exact ⟨hj, nm', w, by rw [List.getElem?_set_ne e]; exact hw, hh⟩
  · obtain ⟨hbi, j, nm', hj, hw, r⟩ := p
    have e : i ≠ j := by
      intro e; subst e; rw [hs] at hw; cases hw; rw [hb _ rfl] at hj; cases hj
    exact ⟨hbi, j, nm', hj, by rw [List.getElem?_set_ne e]; exact hw, r⟩

theorem Frozen.set {args : List Range} {s : Stack} {h : Heap} {i : Nat}
    {nm : Option String} {old new : Val} (hs : s[i]? = some (nm, old))
    (hk : kind new = kind old) (hb : ∀ a, old = .arr (some a) → ∀ ρ ∈ args, ρ.has i = false) :
    Frozen args s h (s.set i (nm, new)) h := by
  intro j nm' v hv
  have hi := (List.getElem?_eq_some_iff.1 hs).1
  by_cases e : i = j
  · subst e; rw [hs] at hv; cases hv
    refine ⟨new, by simp [hi], hk, fun a ha ⟨ρ, hr, hj⟩ => ?_⟩
    rw [hb a ha ρ hr] at hj; cases hj
  · exact ⟨v, by rw [List.getElem?_set_ne e]; exact hv, rfl, fun _ _ _ => ⟨rfl, rfl⟩⟩

theorem Ok.set {Γ : Env} {s : Stack} {h : Heap} {i : Nat} {e : Entry} {old new : Val}
    {m : Bool} (o : Ok Γ s h) (he : Γ[i]? = some e)
    (hs : s[i]? = some (e.name, old)) (hk : kind new = kind old)
    (hn : Fits (s.set i (e.name, new)) h { e with moved := m } new)
    (hb : ∀ a, old = .arr (some a) → ∀ e' ∈ Γ, e'.rng.has i = false) :
    Ok (setMoved Γ i e m) (s.set i (e.name, new)) h := by
  have hi := (List.getElem?_eq_some_iff.1 hs).1
  have hi' := (List.getElem?_eq_some_iff.1 he).1
  refine ⟨by simp [setMoved, o.len], fun j e' hj => ?_⟩
  unfold setMoved at hj
  by_cases c : i = j
  · subst c; simp [hi'] at hj; subst hj; exact ⟨new, by simp [hi], hn⟩
  · rw [List.getElem?_set_ne c] at hj
    obtain ⟨w, hw, f⟩ := o.fits j e' hj
    refine ⟨w, by rw [List.getElem?_set_ne c]; exact hw, f.imp id fun t => ?_⟩
    unfold Typed at *
    split at t
    · exact t
    · exact t
    · exact t.set hs hk fun a ha => hb a ha e' (List.mem_of_getElem? hj)

theorem unborrowed_ok {args : List Range} {Γ : Env} {i : Nat} (h : unborrowed args Γ i = true) :
    (∀ e ∈ Γ, e.rng.has i = false) ∧ ∀ ρ ∈ args, ρ.has i = false := by
  simpa [unborrowed] using h

theorem deref_ok {F : Nat → Nat} {s : Stack} {h : Heap} {v : Val} {b : Base} {ρ : Range}
    (p : Points s h v b ρ) (bal : Bal F s h) :
    ∃ w, deref v s h = .ok w ∧ Holds b w ∧
      ∀ a, w = .arr (some a) → 0 < live h a ∧ ∃ i nm, ρ.has i = true ∧ s[i]? = some (nm, .arr (some a)) := by
  cases v <;> simp only [Points] at p
  · obtain ⟨hi, nm, w, hs, hw⟩ := p
    refine ⟨w, ?_, hw, fun a ha => ?_⟩
    · simp only [deref, local?, hs]
      show Res.bind (.ok w) _ = _
      simp only [Res.bind]
      split
      · cases b <;> simp [Holds] at hw
      · rfl
    · subst ha
      have := owns_get hs a; have := bal a; simp at *
      exact ⟨by omega, _, hi, _, hs⟩
  · rename_i a j
    obtain ⟨rfl, i, nm, hi, hs, xs, hx, hj⟩ := p
    refine ⟨.int xs[j], ?_, ⟨_, rfl⟩, by simp⟩
    simp only [deref, block, hx]
    show Res.bind (.ok xs) _ = _
    simp [Res.bind, hj]

theorem element_ok {xs : List Int} {j : Nat} (h : j < xs.length) : element xs j = .ok xs[j] := by
  simp [element, h]
theorem operand_ok {τ σ : Ty} (h : τ = operand τ σ) (h' : σ = operand τ σ) :
    (τ = .int ∧ σ = .int) ∨ (τ = .vec ∧ σ = .vec) := by
  rcases τ with _ | b | b <;> rcases σ with _ | c | c <;> (try cases b) <;> (try cases c) <;> simp [operand] at h h' ⊢

/-! ## Soundness -/

theorem lookup_name {x : String} {l : List (Option String)} {i : Nat} (h : lookup x l = some i) :
    l[i]? = some (some x) := by
  have gen : ∀ (l : List (Option String)) (k : Nat) (acc : Option Nat),
      (l.zipIdx k).foldl (fun found (n, i) => if n = some x then some i else found) acc = some i →
      acc = some i ∨ (k ≤ i ∧ l[i - k]? = some (some x)) := by
    intro l
    induction l with
    | nil => intro k acc h; exact .inl (by simpa using h)
    | cons n t ih =>
      intro k acc h
      rw [List.zipIdx_cons, List.foldl_cons] at h
      rcases ih _ _ h with h | ⟨hk, h⟩
      · dsimp only at h; split at h
        · cases h; exact .inr ⟨Nat.le_refl _, by simp_all⟩
        · exact .inl h
      · refine .inr ⟨by omega, ?_⟩
        rw [show i - k = (i - (k + 1)) + 1 by omega]; simpa using h
  rcases gen l 0 none h with h | ⟨-, h⟩
  · cases h
  · simpa using h

theorem Points.own {s : Stack} {h : Heap} {v : Val} {b : Base} {ρ : Range} (p : Points s h v b ρ)
    (a : Nat) : own a v = 0 := by cases v <;> simp_all [Points, Slarp.own]
theorem Bal.free {F : Nat → Nat} {s : Stack} {h : Heap} {v : Val}
    (b : Bal (fun a => F a + own a v) s h) (h0 : ∀ a, own a v = 0) : Bal F s h := by
  intro a; have := b a; simpa [h0 a] using this
theorem Bal.keep {F : Nat → Nat} {s : Stack} {h : Heap} {v : Val}
    (b : Bal F s h) (h0 : ∀ a, own a v = 0) : Bal (fun a => F a + own a v) s h := by
  intro a; have := b a; simpa [h0 a] using this
theorem Bal.live {F : Nat → Nat} {s : Stack} {h : Heap} {a : Nat}
    (b : Bal (fun c => F c + Slarp.own c (.arr (some a))) s h) : 0 < live h a := by
  have := b a; simp at this; omega
theorem HeapEq.trans {s : Stack} {h₁ h₂ h₃ : Heap} (a : HeapEq s h₁ h₂) (b : HeapEq s h₂ h₃) :
    HeapEq s h₁ h₃ := fun c hc => (b c hc).trans (a c hc)

def Post (args : List Range) (Δ : Env) (τ : Ty) (ρ : Range) (F : Nat → Nat) (s : Stack) (h : Heap) :
    Val × Stack × Heap → Prop := fun (v, s', h') =>
  Ok Δ s' h' ∧ Typed s' h' v τ ρ ∧ Bal (fun a => F a + own a v) s' h' ∧ Frozen args s h s' h'

theorem sound (fuel : Nat) : ∀ {e : Expr} {args : List Range} {Γ : Env} {τ : Ty} {ρ : Range} {Δ : Env}
    {s : Stack} {h : Heap} {F : Nat → Nat},
    check args Γ e = .ok (τ, ρ, Δ) → Wf Γ → Ok Γ s h → Bal F s h →
    (eval fuel e s h).Sat (Post args Δ τ ρ F s h) := by
  induction fuel with
  | zero => intros; exact trivial
  | succ n ih =>
  intro e args Γ τ ρ Δ s h F hc wf o bal
  have whole := hc
  cases e <;>
    simp only [check, bind_ok, require_ok, expect_ok, leave_ok, arrayRef_ok, Prod.exists] at hc <;>
    unfold eval <;> dsimp only
  case num => cases hc; exact ⟨o, ⟨_, rfl⟩, bal.keep fun _ => rfl, .refl _ _ _⟩
  case bool => cases hc; exact ⟨o, ⟨_, rfl⟩, bal.keep fun _ => rfl, .refl _ _ _⟩
  case var x =>
    split at hc; rotate_left; · simp [throw_ok] at hc
    split at hc; rotate_left; · simp [throw_ok] at hc
    rename_i i hl _ e he
    simp only [bind_ok, require_ok] at hc
    obtain ⟨-, hm, hc⟩ := hc
    obtain ⟨v, hs, f⟩ := o.fits i e he
    have hname : e.name = some x := by have := lookup_name hl; simp [he] at this; exact this
    have t : Typed s h v e.ty e.rng := by
      rcases f with ⟨-, -, hmv⟩ | t
      · simp [hmv] at hm
      · exact t
    rw [sat_bind, o.find hl, sat_ok, sat_bind]
    simp only [local?, hs, sat_ok]
    split at hc
    · next ha =>
      simp only [bind_ok, require_ok, pure_ok] at hc
      obtain ⟨-, hu, hc⟩ := hc; cases hc
      obtain ⟨hu, hu'⟩ := unborrowed_ok hu
      rw [ha] at t; obtain ⟨a, rfl⟩ := t
      dsimp only; rw [sat_pure, ← hname]
      refine ⟨o.set he hs rfl (.inl ⟨ha, rfl, rfl⟩) fun _ _ => hu, by rw [ha]; exact ⟨a, rfl⟩,
        fun c => ?_, .set hs rfl fun _ _ => hu'⟩
      have := owns_set (nm' := e.name) (.arr none) hs c
      have := bal c
      simp [own] at *; omega
    · next ha =>
      simp only [pure_ok] at hc; cases hc
      have h0 : ∀ a, own a v = 0 := by
        intro a; unfold Typed at t; split at t
        · subst t; rfl
        · next b hb => cases b <;> first | exact absurd hb ha | (obtain ⟨_, rfl⟩ := t; rfl)
        · exact Points.own t a
      have hv : ∀ a, v ≠ .arr a := by
        intro a e'; subst e'; unfold Typed at t; split at t
        · cases t
        · next b hb => cases b <;> first | exact absurd hb ha | (obtain ⟨_, h⟩ := t; cases h)
        · exact t
      split
      · exact absurd rfl (hv _)
      · exact absurd rfl (hv _)
      · exact ⟨o, t, bal.keep h0, .refl _ _ _⟩
  case borrow x =>
    split at hc; rotate_left; · simp [throw_ok] at hc
    split at hc; rotate_left; · simp [throw_ok] at hc
    rename_i i hl _ e he
    simp only [bind_ok, require_ok] at hc
    obtain ⟨-, hm, hc⟩ := hc
    split at hc <;> simp only [pure_ok, throw_ok] at hc
    cases hc
    rename_i b hb
    obtain ⟨v, hs, f⟩ := o.fits i e he
    have t : Holds b v := by
      rcases f with ⟨-, -, hmv⟩ | t
      · simp [hmv] at hm
      · rw [hb] at t; exact t
    rw [sat_bind, o.find hl, sat_ok, sat_bind]
    simp only [local?, hs, sat_ok]
    split
    · cases b <;> simp [Holds] at t
    · exact ⟨o, ⟨by simp [Range.has], _, _, hs, t⟩, bal.keep fun _ => rfl, .refl _ _ _⟩
  case tmp a =>
    obtain ⟨σ, ρ', Γ₁, ha, hc⟩ := hc
    split at hc <;> simp only [pure_ok, throw_ok] at hc
    cases hc
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    refine ⟨o₁.push none t₁, ⟨by simp [Range.has, o₁.len], none, v, by simp, t₁⟩, fun c => ?_,
      f₁.trans (.append _ _ _ _)⟩
    have := b₁ c; simp [own] at *; omega
  case copy a =>
    obtain ⟨σ, ρ', Γ₁, ha, hc⟩ := hc
    split at hc <;> simp only [pure_ok, throw_ok] at hc
    cases hc
    rename_i b
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    have b₁ := b₁.free (Points.own t₁)
    obtain ⟨w, hd, hw, hl⟩ := deref_ok t₁ b₁
    dsimp only; rw [sat_bind, hd, sat_ok]
    cases b
    · obtain ⟨k, rfl⟩ := hw; exact ⟨o₁, ⟨_, rfl⟩, b₁.keep fun _ => rfl, f₁⟩
    · obtain ⟨k, rfl⟩ := hw; exact ⟨o₁, ⟨_, rfl⟩, b₁.keep fun _ => rfl, f₁⟩
    · obtain ⟨k, rfl⟩ := hw
      obtain ⟨xs, -, hx⟩ := block_sat (hl k rfl).1
      dsimp only; rw [sat_bind]; simp only [getArr, sat_ok]; rw [sat_bind, hx, sat_ok]
      obtain ⟨b₂, e₂⟩ := alloc_ok xs b₁
      exact ⟨o₁.heap e₂, ⟨_, rfl⟩, b₂, f₁.trans (e₂.frozen _)⟩
    · obtain ⟨k, rfl⟩ := hw; exact ⟨o₁, ⟨_, rfl⟩, b₁.keep fun _ => rfl, f₁⟩
  case new a =>
    obtain ⟨σ, ρ', Γ₁, ha, hc⟩ := hc
    split at hc <;> simp only [pure_ok, throw_ok] at hc
    cases hc
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    obtain ⟨k, rfl⟩ := t₁
    dsimp only; rw [sat_bind]; simp only [getInt, sat_ok]
    obtain ⟨b₂, e₂⟩ := alloc_ok [k] (b₁.free fun _ => rfl)
    exact ⟨o₁.heap e₂, ⟨_, rfl⟩, b₂, f₁.trans (e₂.frozen _)⟩
  case len a =>
    obtain ⟨σ, ρ', Γ₁, ha, -, rfl, hc⟩ := hc
    simp only [pure_ok] at hc; cases hc
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    have b₁ := b₁.free (Points.own t₁)
    obtain ⟨w, hd, ⟨k, rfl⟩, hl⟩ := deref_ok t₁ b₁
    obtain ⟨xs, -, hx⟩ := block_sat (hl k rfl).1
    dsimp only; rw [sat_bind, hd, sat_ok, sat_bind]; simp only [getArr, sat_ok]; rw [sat_bind, hx, sat_ok]
    exact ⟨o₁, ⟨_, rfl⟩, b₁.keep fun _ => rfl, f₁⟩
  case nth a b =>
    obtain ⟨σ, ρ₁, Γ₁, ha, -, rfl, σ', ρ₂, Γ₂, hb, -, rfl, hc⟩ := hc
    simp only [pure_ok] at hc; cases hc
    have wf₁ := (check_static ha wf).1
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    dsimp only; rw [sat_bind]
    refine (ih hb wf₁ o₁ (b₁.free (Points.own t₁))).mono fun ⟨w, s₂, h₂⟩ ⟨o₂, t₂, b₂, f₂⟩ => ?_
    obtain ⟨k, rfl⟩ := t₂
    have b₂ := b₂.free fun _ => rfl
    have p := Points.frozen t₁ f₂ (by simp)
    obtain ⟨w, hd, ⟨c, rfl⟩, hl⟩ := deref_ok p b₂
    obtain ⟨hl, i, nm, hi, hs⟩ := hl c rfl
    obtain ⟨xs, hx', hx⟩ := block_sat hl
    dsimp only; rw [sat_bind]; simp only [getInt, sat_ok]
    rw [sat_bind, hd, sat_ok, sat_bind]; simp only [getArr, sat_ok]; rw [sat_bind, hx, sat_ok]
    split
    · next hk =>
      exact ⟨o₂, ⟨rfl, i, nm, hi, hs, xs, hx', hk.2⟩, b₂.keep fun _ => rfl,
        f₁.trans (f₂.mono fun _ h => List.mem_cons_of_mem _ h)⟩
    · trivial
  case push a b =>
    obtain ⟨σ, ρ₁, Γ₁, ha, -, hσ, σ', ρ₂, Γ₂, hb, -, rfl, hc⟩ := hc
    simp only [decide_eq_true_eq] at hσ; subst hσ
    simp only [pure_ok] at hc; cases hc
    have wf₁ := (check_static ha wf).1
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    dsimp only; rw [sat_bind]
    refine (ih hb wf₁ o₁ b₁).mono fun ⟨w, s₂, h₂⟩ ⟨o₂, t₂, b₂, f₂⟩ => ?_
    obtain ⟨k, rfl⟩ := t₂
    obtain ⟨c, rfl⟩ := t₁
    have b₂ := b₂.free fun _ => rfl
    obtain ⟨xs, -, hx⟩ := block_sat b₂.live
    dsimp only; rw [sat_bind]; simp only [getInt, sat_ok]
    rw [sat_bind]; simp only [getArr, sat_ok]; rw [sat_bind, hx, sat_ok, sat_bind]
    refine (drop_sat b₂).mono fun h₃ ⟨b₃, e₃⟩ => ?_
    obtain ⟨b₄, e₄⟩ := alloc_ok (xs ++ [k]) b₃
    have e := e₃.trans e₄
    exact ⟨o₂.heap e, ⟨_, rfl⟩, b₄, (f₁.trans f₂).trans (e.frozen _)⟩
  case eat a =>
    obtain ⟨σ, ρ', Γ₁, ha, -, rfl, hc⟩ := hc
    simp only [pure_ok] at hc; cases hc
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    obtain ⟨c, rfl⟩ := t₁
    obtain ⟨xs, -, hx⟩ := block_sat b₁.live
    dsimp only; rw [sat_bind]; simp only [getArr, sat_ok]; rw [sat_bind, hx, sat_ok, sat_bind]
    refine (drop_sat b₁).mono fun h₂ ⟨b₂, e₂⟩ => ?_
    exact ⟨o₁.heap e₂, ⟨_, rfl⟩, b₂.keep fun _ => rfl, f₁.trans (e₂.frozen _)⟩
  case least a b =>
    obtain ⟨σ, ρ₁, Γ₁, ha, -, rfl, σ', ρ₂, Γ₂, hb, -, rfl, hc⟩ := hc
    simp only [pure_ok] at hc; cases hc
    have wf₁ := (check_static ha wf).1
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    dsimp only; rw [sat_bind]
    refine (ih hb wf₁ o₁ (b₁.free (Points.own t₁))).mono fun ⟨w, s₂, h₂⟩ ⟨o₂, t₂, b₂, f₂⟩ => ?_
    have b₂ := b₂.free (Points.own t₂)
    have p : Points s₂ h₂ v .int ρ₁ := Points.frozen t₁ f₂ (by simp)
    have q : Points s₂ h₂ w .int ρ₂ := t₂
    obtain ⟨_, hd, ⟨x, rfl⟩, -⟩ := deref_ok p b₂
    obtain ⟨_, hd', ⟨y, rfl⟩, -⟩ := deref_ok q b₂
    dsimp only; rw [sat_bind, hd, sat_ok, sat_bind]; simp only [getInt, sat_ok]
    rw [sat_bind, hd', sat_ok, sat_bind]; simp only [sat_ok]
    have f := f₁.trans (f₂.mono fun _ h => List.mem_cons_of_mem ρ₁ h)
    rw [sat_pure]
    split
    · exact ⟨o₂, p.widen fun _ h => has_join (.inl h), b₂.keep p.own, f⟩
    · exact ⟨o₂, q.widen fun _ h => has_join (.inr h), b₂.keep q.own, f⟩
  case add a b =>
    obtain ⟨σ, ρ₁, Γ₁, ha, σ', ρ₂, Γ₂, hb, -, hσ, -, hσ', hc⟩ := hc
    simp only [pure_ok] at hc; cases hc
    have wf₁ := (check_static ha wf).1
    -- Both sides are two numbers or two vectors.
    rcases operand_ok hσ hσ' with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    all_goals
      rw [sat_bind]
      refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
      obtain ⟨x, rfl⟩ := t₁
      dsimp only; rw [sat_bind]
      refine (ih hb wf₁ o₁ (b₁.free fun _ => rfl)).mono fun ⟨w, s₂, h₂⟩ ⟨o₂, t₂, b₂, f₂⟩ => ?_
      obtain ⟨y, rfl⟩ := t₂
      exact ⟨o₂, ⟨_, rfl⟩, b₂, f₁.trans f₂⟩
  case splat a =>
    obtain ⟨σ, ρ', Γ₁, ha, -, rfl, hc⟩ := hc
    simp only [pure_ok] at hc; cases hc
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    obtain ⟨k, rfl⟩ := t₁
    exact ⟨o₁, ⟨_, rfl⟩, b₁, f₁⟩
  case sum a =>
    obtain ⟨σ, ρ', Γ₁, ha, -, rfl, hc⟩ := hc
    simp only [pure_ok] at hc; cases hc
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    obtain ⟨p, rfl⟩ := t₁
    exact ⟨o₁, ⟨_, rfl⟩, b₁, f₁⟩
  case load a b =>
    obtain ⟨σ, ρ₁, Γ₁, ha, -, rfl, σ', ρ₂, Γ₂, hb, -, rfl, hc⟩ := hc
    simp only [pure_ok] at hc; cases hc
    have wf₁ := (check_static ha wf).1
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    dsimp only; rw [sat_bind]
    refine (ih hb wf₁ o₁ (b₁.free (Points.own t₁))).mono fun ⟨w, s₂, h₂⟩ ⟨o₂, t₂, b₂, f₂⟩ => ?_
    obtain ⟨k, rfl⟩ := t₂
    have b₂ := b₂.free fun _ => rfl
    have p := Points.frozen t₁ f₂ (by simp)
    obtain ⟨w, hd, ⟨c, rfl⟩, hl⟩ := deref_ok p b₂
    obtain ⟨xs, -, hx⟩ := block_sat (hl c rfl).1
    dsimp only; rw [sat_bind]; simp only [getInt, sat_ok]
    rw [sat_bind, hd, sat_ok, sat_bind]; simp only [getArr, sat_ok]; rw [sat_bind, hx, sat_ok]
    split
    · next hk =>
      -- The check is about the last lane, and that is enough for the first.
      rw [sat_bind, element_ok (by omega : k.toNat < xs.length), sat_ok, sat_bind, element_ok hk.2, sat_ok]
      exact ⟨o₂, ⟨_, rfl⟩, b₂.keep fun _ => rfl, f₁.trans (f₂.mono fun _ h => List.mem_cons_of_mem _ h)⟩
    · trivial
  case lt a b =>
    obtain ⟨σ, ρ₁, Γ₁, ha, σ', ρ₂, Γ₂, hb, -, hσ, -, rfl, hc⟩ := hc
    simp only [pure_ok] at hc; cases hc
    have wf₁ := (check_static ha wf).1
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    dsimp only; rw [sat_bind]
    simp only [Bool.or_eq_true, decide_eq_true_eq] at hσ
    rcases hσ with rfl | rfl <;> obtain ⟨x, rfl⟩ := t₁
    all_goals
      refine (ih hb wf₁ o₁ (b₁.free fun _ => rfl)).mono fun ⟨w, s₂, h₂⟩ ⟨o₂, t₂, b₂, f₂⟩ => ?_
      obtain ⟨y, rfl⟩ := t₂
      exact ⟨o₂, ⟨_, rfl⟩, b₂, f₁.trans f₂⟩
  case letE x a b =>
    obtain ⟨σ, ρ₁, Γ₁, ha, -, hu, σ', ρ₂, Γ₂, hb, Γ₃, ⟨hr, rfl⟩, hc⟩ := hc
    simp only [pure_ok] at hc; cases hc
    obtain ⟨wf₁, x₁, r₁, p₁⟩ := check_static ha wf
    have wf₁' := wf₁.append (x := some x) (m := false) r₁ p₁ (by simpa using hu)
    have wf₂ := (check_static hb wf₁').1
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    dsimp only; rw [sat_bind]
    refine (ih (F := F) hb wf₁' (o₁.push (some x) t₁) (fun c => ?_)).mono
      fun ⟨w, s₂, h₂⟩ ⟨o₂, t₂, b₂, f₂⟩ => ?_
    · have := b₁ c; simp at *; omega
    dsimp only; rw [sat_bind]
    refine (endScope_sat s.length b₂).mono fun ⟨s₃, h₃⟩ ⟨es, b₃, e₃⟩ => ?_
    subst es
    have f := (f₁.trans (.append _ _ _ _)).trans f₂
    refine ⟨?_, ?_, b₃, f.leave e₃⟩
    · rw [← o.len]; exact (o₂.take wf₂ _).heap e₃
    · rw [← o.len] at hr; exact (t₂.take hr).heap e₃
  case seq a b =>
    obtain ⟨σ, ρ₁, Γ₁, ha, Γ₂, ⟨-, rfl⟩, hb⟩ := hc
    have wf₁ := (check_static ha wf).1
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    dsimp only; rw [sat_bind]
    refine (drop_sat b₁).mono fun h₂ ⟨b₂, e₂⟩ => ?_
    rw [sat_bind]
    refine (endScope_sat s.length b₂).mono fun ⟨s₃, h₃⟩ ⟨es, b₃, e₃⟩ => ?_
    subst es
    have f := (f₁.trans (e₂.frozen _)).leave e₃
    rw [← o.len] at hb
    refine (ih hb (wf₁.take _) (((o₁.heap e₂).take wf₁ _).heap e₃) b₃).mono
      fun ⟨w, s₄, h₄⟩ ⟨o₄, t₄, b₄, f₄⟩ => ⟨o₄, t₄, b₄, f.trans f₄⟩
  case set x a =>
    obtain ⟨σ, ρ₁, Γ₁, ha, hc⟩ := hc
    split at hc; rotate_left; · simp [throw_ok] at hc
    split at hc; rotate_left; · simp [throw_ok] at hc
    rename_i i hl _ e he
    split at hc; rotate_left; · simp [throw_ok] at hc
    rename_i b hty
    simp only [bind_ok, require_ok, expect_ok, pure_ok] at hc
    obtain ⟨-, rfl, -, hu, hc⟩ := hc; cases hc
    rw [sat_bind]
    refine (ih ha wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    obtain ⟨old, hs, f⟩ := o₁.fits i e he
    have hname : e.name = some x := by have := lookup_name hl; simp [he] at this; exact this
    dsimp only; rw [sat_bind, o₁.find hl, sat_ok, sat_bind]
    simp only [local?, hs, sat_ok]
    rw [sat_bind]
    rw [hty] at t₁
    -- The old value moves out of the stack, the new one in.
    have hk : kind v = kind old := by
      rcases f with ⟨ht, rfl, -⟩ | t
      · rw [hty] at ht; cases ht; obtain ⟨_, rfl⟩ := t₁; rfl
      · rw [hty] at t
        cases b <;> obtain ⟨_, rfl⟩ := t <;> obtain ⟨_, rfl⟩ := t₁ <;> rfl
    have hb : ∀ a, old = .arr (some a) → (∀ e ∈ Γ₁, e.rng.has i = false) ∧ ∀ ρ ∈ args, ρ.has i = false := by
      intro a e'; subst e'
      have : b = .arr := by
        cases b <;> obtain ⟨_, rfl⟩ := t₁ <;> first | rfl | simp [kind] at hk
      subst this
      exact unborrowed_ok (by simpa [hty] using hu)
    have o₂ : Ok (setMoved Γ₁ i e false) (s₁.set i (e.name, v)) h₁ :=
      o₁.set he hs hk (.inr (by rw [hty]; exact t₁)) fun a h => (hb a h).1
    have b₂ : Bal (fun a => F a + own a old) (s₁.set i (e.name, v)) h₁ := by
      intro c; have := owns_set (nm' := e.name) v hs c; have := b₁ c; dsimp only at *; omega
    refine (drop_sat b₂).mono fun h₂ ⟨b₃, e₃⟩ => ?_
    rw [sat_pure, ← hname]
    exact ⟨o₂.heap e₃, rfl, b₃.keep fun _ => rfl,
      (f₁.trans (.set hs hk fun a h => (hb a h).2)).trans (e₃.frozen _)⟩
  case ite c a b =>
    obtain ⟨σ, ρ₁, Γ₁, hcond, -, rfl, σ₂, ρ₂, Γ₂, ha, Γ₂', ⟨hr, rfl⟩, σ₃, ρ₃, Γ₃, hb, Γ₃', ⟨hr', rfl⟩, -, rfl, hc⟩ := hc
    simp only [pure_ok] at hc; cases hc
    have wf₁ := (check_static hcond wf).1
    obtain ⟨wa, xa, -, -⟩ := check_static ha wf₁
    obtain ⟨wb, xb, -, -⟩ := check_static hb wf₁
    obtain ⟨-, lb, la⟩ := merge_spec xb.take xa.take xb.take_length xa.take_length
    rw [sat_bind]
    refine (ih hcond wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    obtain ⟨x, rfl⟩ := t₁
    have b₁ := b₁.free fun _ => rfl
    dsimp only; rw [sat_bind]; simp only [getBool, sat_ok]; rw [sat_bind]
    rw [← o₁.len] at hr hr' la lb ⊢
    cases x
    · refine (ih hb wf₁ o₁ b₁).mono fun ⟨w, s₂, h₂⟩ ⟨o₂, t₂, b₂, f₂⟩ => ?_
      dsimp only; rw [sat_bind]
      refine (endScope_sat s₁.length b₂).mono fun ⟨s₃, h₃⟩ ⟨es, b₃, e₃⟩ => ?_
      subst es
      exact ⟨((o₂.take wb _).heap e₃).weaken lb,
        ((t₂.take hr').heap e₃).widen fun _ h => has_join (.inr h), b₃, f₁.trans (f₂.leave e₃)⟩
    · refine (ih ha wf₁ o₁ b₁).mono fun ⟨w, s₂, h₂⟩ ⟨o₂, t₂, b₂, f₂⟩ => ?_
      dsimp only; rw [sat_bind]
      refine (endScope_sat s₁.length b₂).mono fun ⟨s₃, h₃⟩ ⟨es, b₃, e₃⟩ => ?_
      subst es
      exact ⟨((o₂.take wa _).heap e₃).weaken la,
        ((t₂.take hr).heap e₃).widen fun _ h => has_join (.inl h), b₃, f₁.trans (f₂.leave e₃)⟩
  case loop c b =>
    obtain ⟨σ, ρ₁, Γ₁, hcond, -, rfl, Γ₁', ⟨hr, rfl⟩, _, hm₁, σ₂, ρ₂, Γ₂, hb, Γ₂', ⟨-, rfl⟩, _, hm₂, hc⟩ := hc
    simp only [pure_ok] at hc; cases hc
    obtain ⟨wf₁, x₁, -, -⟩ := check_static hcond wf
    obtain ⟨wf₂, x₂, -, -⟩ := check_static hb (wf₁.take _)
    have x₂ := x₁.take.trans x₂
    have l₁ := loopMoves_ok hm₁ x₁.take x₁.take_length
    have l₂ := loopMoves_ok hm₂ x₂.take x₂.take_length
    obtain ⟨-, -, l₃⟩ := merge_spec x₂.take (.refl _) x₂.take_length rfl
    rw [sat_bind]
    refine (ih hcond wf o bal).mono fun ⟨v, s₁, h₁⟩ ⟨o₁, t₁, b₁, f₁⟩ => ?_
    obtain ⟨x, rfl⟩ := t₁
    dsimp only; rw [sat_bind]
    refine (endScope_sat s.length (b₁.free fun _ => rfl)).mono fun ⟨s₂, h₂⟩ ⟨es, b₂, e₂⟩ => ?_
    subst es
    have f₂ := f₁.leave e₂
    have o₂ := (o₁.take wf₁ s.length).heap e₂
    have hlen : (s₁.take s.length).length = s.length := by
      have := o₂.len; have := x₁.1; simp [o.len] at *; omega
    dsimp only; rw [sat_bind]; simp only [getBool, sat_ok]
    cases x
    · rw [o.len] at o₂ ⊢ f₂ b₂
      exact ⟨(o₂.weaken l₁).weaken l₃, rfl, b₂.keep fun _ => rfl, f₂⟩
    · rw [ite_eq_left rfl, sat_bind]
      rw [← o.len] at hb
      refine (ih hb (wf₁.take _) o₂ b₂).mono fun ⟨w, s₃, h₃⟩ ⟨o₃, t₃, b₃, f₃⟩ => ?_
      dsimp only; rw [sat_bind]
      refine (drop_sat b₃).mono fun h₄ ⟨b₄, e₄⟩ => ?_
      rw [sat_bind]
      refine (endScope_sat s.length b₄).mono fun ⟨s₅, h₅⟩ ⟨es, b₅, e₅⟩ => ?_
      subst es
      have o₅ := ((o₃.heap e₄).take wf₂ s.length).heap e₅
      have f₅ : Frozen args (s₁.take s.length) h₂ (s₃.take s.length) h₅ := by
        have := (f₃.trans (e₄.frozen _)).leave (h'' := h₅) (by rw [hlen]; exact e₅)
        rw [hlen] at this; exact this
      rw [o.len] at o₅
      refine (ih whole wf (by rw [o.len]; exact o₅.weaken l₂) b₅).mono
        fun ⟨u, s₆, h₆⟩ ⟨o₆, t₆, b₆, f₆⟩ => ⟨o₆, t₆, b₆, (f₂.trans f₅).trans f₆⟩

/-- A program the checker accepts never uses a moved value, follows a dangling
reference or frees twice, and when it finishes every block has been freed. -/
theorem program_safe {e : Expr} (hc : checkProgram e = .ok ()) (fuel : Nat) :
    run fuel e ≠ .stuck ∧ ∀ n h, run fuel e = .ok (n, h) → ∀ b ∈ h, b = none := by
  have key : (run fuel e).Sat fun (_, h) => ∀ a, live h a = 0 := by
    simp only [checkProgram, bind_ok, expect_ok, leave_ok, Prod.exists] at hc
    obtain ⟨τ, ρ, Γ, h₁, -, rfl, _, -, -⟩ := hc
    unfold run
    rw [sat_bind]
    refine (sound fuel (F := fun _ => 0) h₁ (by intro i e he; simp at he)
      ⟨rfl, by intro i e he; simp at he⟩ (by intro a; simp [live])).mono
      fun ⟨v, s, h⟩ ⟨o, t, b, _⟩ => ?_
    obtain ⟨n, rfl⟩ := t
    dsimp only; rw [sat_bind]
    refine (endScope_sat 0 (b.free fun _ => rfl)).mono fun ⟨s', h'⟩ ⟨es, b', _⟩ => ?_
    subst es
    intro a; have := b' a; simp at this; exact this.symm
  constructor
  · intro h; rw [h] at key; exact key
  · intro n h hr b hb
    rw [hr] at key
    obtain ⟨a, ha⟩ := List.getElem?_of_mem hb
    have := key a
    cases b with
    | none => rfl
    | some xs => simp [live, ha] at this

/-- info: 'Slarp.program_safe' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms program_safe

end Slarp
