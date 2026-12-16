import Lampe

open Lampe
namespace OrderBand
variable {p : Prime} {Γ : Env} {s : State p} {t u : Tp}

/-- A deterministic, heap-preserving step with a success guard. -/
def Step (e : Expr (Tp.denote p) t) (guard : Prop) (v : Tp.denote p t) : Prop :=
  ∀ Γ s Q, ¬ Q none → (Omni p Γ s e Q ↔ guard ∧ Q (some (s,v)))

theorem bindStep {e : Expr (Tp.denote p) t} {v g}
    {k : Tp.denote p t → Expr (Tp.denote p) u} {Q}
    (h : Step e g v) (hn : ¬ Q none) :
    Omni p Γ s (.letIn e k) Q ↔ g ∧ Omni p Γ s (k v) Q := by
  constructor
  · intro run
    cases run with
    | letIn first next fail =>
      obtain ⟨hg, hv⟩ := (h _ _ _ (fun h => hn (fail h))).mp first
      exact ⟨hg, next _ _ hv⟩
  · rintro ⟨hg, hk⟩
    apply Omni.letIn (Q₁ := fun r => r = some (s,v))
    · exact (h _ _ _ (by simp)).mpr ⟨hg, rfl⟩
    · intro _ _ he
      cases he
      exact hk
    · simp


theorem uLeqStep {n : Nat} {a b : U n} :
    Step (p := p) (.callBuiltin [.u n,.u n] .bool .uLeq h![a,b]) True (decide (a ≤ b)) := by
  intro Γ s Q hn
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      unfold Builtin.uLeq Builtin.newGenericTotalPureBuiltin Builtin.newGenericPureBuiltin at hb
      simp only at hb
      cases hb with
      | ok hg hq => exact ⟨hg, hq⟩
      | err _ hq => exact (hn hq).elim
  · rintro ⟨hg, hq⟩
    exact .callBuiltin (.ok (a := n) hg hq)

theorem uLtStep {n : Nat} {a b : U n} :
    Step (p := p) (.callBuiltin [.u n,.u n] .bool .uLt h![a,b]) True (decide (a < b)) := by
  intro Γ s Q hn
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      unfold Builtin.uLt Builtin.newGenericTotalPureBuiltin Builtin.newGenericPureBuiltin at hb
      simp only at hb
      cases hb with
      | ok hg hq => exact ⟨hg, hq⟩
      | err _ hq => exact (hn hq).elim
  · rintro ⟨hg, hq⟩
    exact .callBuiltin (.ok (a := n) hg hq)

theorem uEqStep {n : Nat} {a b : U n} :
    Step (p := p) (.callBuiltin [.u n,.u n] .bool .uEq h![a,b]) True (decide (a = b)) := by
  intro Γ s Q hn
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      unfold Builtin.uEq Builtin.newGenericTotalPureBuiltin Builtin.newGenericPureBuiltin at hb
      simp only at hb
      cases hb with
      | ok hg hq => exact ⟨hg, hq⟩
      | err _ hq => exact (hn hq).elim
  · rintro ⟨hg, hq⟩
    exact .callBuiltin (.ok (a := n) hg hq)

theorem uAddStep {n : Nat} {a b : U n} :
    Step (p := p) (.callBuiltin [.u n,.u n] (.u n) .uAdd h![a,b]) (a.toNat + b.toNat < 2^n) (a + b) := by
  intro Γ s Q hn
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      unfold Builtin.uAdd Builtin.newGenericPureBuiltin at hb
      simp only at hb
      cases hb with
      | ok hg hq => exact ⟨hg, hq⟩
      | err _ hq => exact (hn hq).elim
  · rintro ⟨hg, hq⟩
    exact .callBuiltin (.ok (a := n) hg hq)

theorem uMulStep {n : Nat} {a b : U n} :
    Step (p := p) (.callBuiltin [.u n,.u n] (.u n) .uMul h![a,b]) (a.toNat * b.toNat < 2^n) (a * b) := by
  intro Γ s Q hn
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      unfold Builtin.uMul Builtin.newGenericPureBuiltin at hb
      simp only at hb
      cases hb with
      | ok hg hq => exact ⟨hg, hq⟩
      | err _ hq => exact (hn hq).elim
  · rintro ⟨hg, hq⟩
    exact .callBuiltin (.ok (a := n) hg hq)

theorem uSubStep {n : Nat} {a b : U n} :
    Step (p := p) (.callBuiltin [.u n,.u n] (.u n) .uSub h![a,b]) (b ≤ a) (a - b) := by
  intro Γ s Q hn
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      unfold Builtin.uSub Builtin.newGenericPureBuiltin at hb
      simp only at hb
      cases hb with
      | ok hg hq => exact ⟨hg, hq⟩
      | err _ hq => exact (hn hq).elim
  · rintro ⟨hg, hq⟩
    exact .callBuiltin (.ok (a := n) hg hq)

theorem assertStep {a : Bool} :
    Step (p := p) (.callBuiltin [.bool] .unit .assert h![a]) ((a == true) = true) () := by
  intro Γ s Q hn
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      unfold Builtin.assert Builtin.newPureBuiltin Builtin.newGenericPureBuiltin at hb
      simp only at hb
      cases hb with
      | ok hg hq => exact ⟨hg, hq⟩
      | err _ hq => exact (hn hq).elim
  · rintro ⟨hg, hq⟩
    exact .callBuiltin (.ok (a := ()) hg hq)


theorem castStep {a : U 32} :
    Step (p := p) (.callBuiltin [.u 32] (.u 64) .cast h![a]) True (a.zeroExtend 64) := by
  intro Γ s Q hn
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      obtain ⟨_, hq⟩ := Builtin.castOmni_inv hb
      exact ⟨trivial, hq⟩
  · rintro ⟨_, hq⟩
    exact .callBuiltin (.ok hq)

theorem litStep {n : Nat} {a : Int} :
    Step (p := p) (.litNum (.u n) a) True (a : U n) := by
  intro Γ s Q hn
  constructor
  · intro h
    cases h with
    | litU hq => exact ⟨trivial, hq⟩
  · rintro ⟨_, hq⟩
    exact .litU hq

def Run (Γ : Env) (s z : State p) (e : Expr (Tp.denote p) .unit) :=
  Omni p Γ s e (fun r => r = some (z, ()))

theorem seqStep {e : Expr (Tp.denote p) t} {v g} {z : State p}
    {k : Tp.denote p t → Expr (Tp.denote p) .unit} (h : Step e g v) :
    Run Γ s z (.letIn e k) ↔ g ∧ Run Γ s z (k v) :=
  bindStep h (by simp)

end OrderBand
