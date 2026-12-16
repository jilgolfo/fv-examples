import crates.signal.proofs.property_16.Joint

/-!
Q6.1 · Completeness
∀ v w, Ideal v w → ∃ σ, Execution v w σ ∧ Q6 v w σ.
Keep the full public pair of inputs, all three returns and all private wires.
Wire 4704 carries the slope on the full secret, external nullifier and ID.
The share equation has the exact prescribed public result on wire 37.
-/
namespace RLN.Signal

theorem share_complete (v : Public) (w : Private) (h : Ideal v w) :
    ∃ σ, Execution v w σ ∧ Q6 v w σ := by
  obtain ⟨σ,ex,joint⟩ := realize h
  exact ⟨σ,ex,joint.2.2.2.2.2.2.2.1⟩

end RLN.Signal
