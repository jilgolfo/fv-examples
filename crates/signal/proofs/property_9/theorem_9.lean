import crates.signal.proofs.property_16.Joint

/-!
Q1.1 · Completeness
∀ v w, Ideal v w → ∃ σ, Execution v w σ ∧ Q1 σ ∧ Selections σ.
Keep the full public pair of inputs, all three returns and all private wires.
The selector intervals include all sixteen equality tests and both reads.
The extra conclusion records the complementary indices and the two values.
-/
namespace RLN.Signal

def Selections (σ : Acir.Assignment) : Prop :=
  ∀ i : Fin 16,
    (σ (19+i.val) = 1 ∧ σ (flag i.val) = 1 ∧ σ (other i.val) = 0 ∧
     σ (left i.val) = σ (3+i.val) ∧ σ (right i.val) = σ (node i.val)) ∨
    (σ (19+i.val) ≠ 1 ∧ σ (flag i.val) = 0 ∧ σ (other i.val) = 1 ∧
     σ (left i.val) = σ (node i.val) ∧ σ (right i.val) = σ (3+i.val))

theorem directions_complete (v : Public) (w : Private) (h : Ideal v w) :
    ∃ σ, Execution v w σ ∧ Q1 σ ∧ Selections σ := by
  obtain ⟨σ,ex,joint⟩ := realize h
  have all := (accepted_iff _ _).mp ex.1
  exact ⟨σ,ex,joint.2.2.1,fun i => (all.2.2.1 i).1.selected⟩

end RLN.Signal
