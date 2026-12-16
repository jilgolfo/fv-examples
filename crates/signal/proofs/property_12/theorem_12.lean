import crates.signal.proofs.property_16.Joint

/-!
Q4.1 · Completeness
∀ v w, Ideal v w → ∃ σ, Execution v w σ ∧ Q4 w σ.
Keep the full public pair of inputs, all three returns and all private wires.
The specified limit fits 32 bits. The second wide decomposition accepts,
with zero quotient at 4435 and the original limit at 4436.
-/
namespace RLN.Signal

theorem limit_complete (v : Public) (w : Private) (h : Ideal v w) :
    ∃ σ, Execution v w σ ∧ Q4 w σ := by
  obtain ⟨σ,ex,joint⟩ := realize h
  exact ⟨σ,ex,joint.2.2.2.2.2.1⟩

end RLN.Signal
