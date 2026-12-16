import crates.withdraw.proofs.property_7.Extension

/-!
Q1.1 · Completeness
∀ v w, Ideal v w → ∃ σ, Execution v w σ ∧ Q1 v σ.
The joint lower execution preserves the private secret and both public fields.
In particular its first public input at wire 1 equals the recipient in v.
The construction also works for the wider field-only interpretation.
-/
namespace RLN.Withdraw

theorem recipient_complete (v : Public) (w : Private) (h : Ideal v w) :
    ∃ σ, Execution v w σ ∧ Q1 v σ := by
  obtain ⟨σ, run, ha, _⟩ := realize h.2
  exact ⟨σ, run, ha⟩

end RLN.Withdraw
