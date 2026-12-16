import crates.withdraw.proofs.property_1.theorem_1
import crates.withdraw.proofs.property_3.theorem_3
/-!
P-shared.2 · Soundness refutation
¬ ∀ v w, R .upper v w → Ideal v w.
Here v fixes all public inputs and returns and w fixes the private inputs.
The certified lower execution has an address at least 2^160. This falsifies the first conjunct.
Lower acceptance implies upper acceptance on this same assignment.
-/
namespace RLN.Withdraw

theorem withdrawIdeal_refuted :
    ¬ ∀ (v : Public) (w : Private), R .upper v w → Ideal v w := by
  intro h
  exact LargeAddress.facts.1 (h _ _ LargeAddress.upper).1

/-- W-all. Keep the public-field and hash guarantees together on the same pair.
Every new field recipient has an extension for this secret and commitment. -/
theorem withdrawal_sound (v : Public) (w : Private) (h : R .upper v w) :
    FieldSpec v w ∧
    (∃ σ, crates.withdraw.transpile_acir_lean.Cert.program.accepts .upper σ ∧
      readPublic σ = v ∧ readPrivate σ = w ∧ σ 1 = v.address ∧
      main.publicInputs σ = [v.address.val, v.commitment.val]) ∧
    ∀ a : F, R .lower { v with address := a } w :=
  ⟨commitment v w h, recipient_public v w h, replace_address v w h⟩

/-- Exact characterization of both sides for the reference field reading. -/
theorem withdrawal_exact (s : Acir.Side) (v : Public) (w : Private) :
    R s v w ↔ FieldSpec v w := by
  have lift : R .lower v w → R .upper v w := by
    rintro ⟨σ, accepted, pub, priv⟩
    exact ⟨σ, Acir.Program.accepts_lower_upper accepted, pub, priv⟩
  cases s with
  | upper => exact ⟨commitment v w, fun h => lift (field_complete h)⟩
  | lower => exact ⟨fun h => commitment v w (lift h), field_complete⟩

end RLN.Withdraw
