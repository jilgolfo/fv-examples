import crates.signal.proofs.property_16.Joint

/-!
Q5.1 · Completeness
∀ v w, Ideal v w → ∃ σ, Execution v w σ ∧ Q5 w σ.
Keep the full public pair of inputs, all three returns and all private wires.
Strict order and both widths put B + ID − limit in the 32-bit range.
The comparison realizes this difference at 4442 with zero high part at 4441.
-/
namespace RLN.Signal

theorem order_complete (v : Public) (w : Private) (h : Ideal v w) :
    ∃ σ, Execution v w σ ∧ Q5 w σ := by
  obtain ⟨σ,ex,joint⟩ := realize h
  exact ⟨σ,ex,joint.2.2.2.2.2.2.1⟩

end RLN.Signal
