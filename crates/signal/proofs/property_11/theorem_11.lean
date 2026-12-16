import crates.signal.proofs.property_16.Joint

/-!
Q3.1 · Completeness
∀ v w, Ideal v w → ∃ σ, Execution v w σ ∧ Q3 w σ.
Keep the full public pair of inputs, all three returns and all private wires.
The specified ID fits 32 bits. The first wide decomposition accepts,
with zero quotient at 4429 and the original ID at 4430.
-/
namespace RLN.Signal

theorem id_complete (v : Public) (w : Private) (h : Ideal v w) :
    ∃ σ, Execution v w σ ∧ Q3 w σ := by
  obtain ⟨σ,ex,joint⟩ := realize h
  exact ⟨σ,ex,joint.2.2.2.2.1⟩

end RLN.Signal
