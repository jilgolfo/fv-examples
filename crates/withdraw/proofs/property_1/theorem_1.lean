import crates.withdraw.proofs.property_1.Counterexample

/-!
P1.1 · Soundness refutation
¬ ∀ v w, R .upper v w → Canonical v.
Here v fixes all public inputs and returns and w fixes the private inputs.
The certified lower execution has an address at least 2^160. The commitment relation holds.
Lower acceptance implies upper acceptance on this same assignment.
-/
namespace RLN.Withdraw

theorem addressBound_refuted :
    ¬ ∀ (v : Public) (w : Private), R .upper v w → Canonical v := by
  intro h
  exact LargeAddress.facts.1 (h _ _ LargeAddress.upper)

/-- Weaker soundness guarantee for P1. Every accepted assignment carries the
entire supplied field in the first public slot, with no truncation here. -/
theorem recipient_public (v : Public) (w : Private) (h : R .upper v w) :
    ∃ σ, crates.withdraw.transpile_acir_lean.Cert.program.accepts .upper σ ∧
      readPublic σ = v ∧ readPrivate σ = w ∧ σ 1 = v.address ∧
      main.publicInputs σ = [v.address.val, v.commitment.val] := by
  obtain ⟨σ, accepted, rfl, rfl⟩ := h
  exact ⟨σ, accepted, rfl, rfl, rfl, public_vector σ⟩

end RLN.Withdraw
