import crates.withdraw.proofs.property_7.Extension

/-!
Q2.1 · Completeness
∀ v w, Ideal v w → ∃ σ, Execution v w σ ∧ Q2 v w σ.
The lower execution realizes all 330 equations of the unary block with
wire 0 equal to the specified secret and wire 2 equal to its specified hash.
The exact recipient field is preserved in the same execution.
-/
namespace RLN.Withdraw

theorem commitment_complete (v : Public) (w : Private) (h : Ideal v w) :
    ∃ σ, Execution v w σ ∧ Q2 v w σ := by
  obtain ⟨σ, run, _, hc⟩ := realize h.2
  exact ⟨σ, run, hc⟩

end RLN.Withdraw
