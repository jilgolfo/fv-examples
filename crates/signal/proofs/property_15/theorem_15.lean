import crates.signal.proofs.property_16.Joint

/-!
Q7.1 · Completeness
∀ v w, Ideal v w → ∃ σ, Execution v w σ ∧ Q7 v w σ.
Keep the full public pair of inputs, all three returns and all private wires.
The unary block consumes that same slope wire 4704 and returns the
specified nullifier at 39. The local interval includes the delayed output.
-/
namespace RLN.Signal

theorem nullifier_complete (v : Public) (w : Private) (h : Ideal v w) :
    ∃ σ, Execution v w σ ∧ Q7 v w σ := by
  obtain ⟨σ,ex,joint⟩ := realize h
  exact ⟨σ,ex,joint.2.2.2.2.2.2.2.2⟩

end RLN.Signal
