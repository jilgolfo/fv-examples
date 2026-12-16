import crates.signal.proofs.property_16.Joint

/-!
Q2.1 · Completeness
∀ v w, Ideal v w → ∃ σ, Execution v w σ ∧ Q2 v σ ∧ PathValues w σ.
Keep the full public pair of inputs, all three returns and all private wires.
On this same lower execution, the initial hashes and all sixteen pairs
compute the specified public root. Q1 covers the delayed intermediate outputs.
-/
namespace RLN.Signal

def PathValues (w : Private) (σ : Acir.Assignment) : Prop :=
  ∀ n : Nat, n ≤ 16 →
    σ (node n) = ((List.finRange 16).take n).foldl (pathStep w) (leaf w)

theorem path_complete (v : Public) (w : Private) (h : Ideal v w) :
    ∃ σ, Execution v w σ ∧ Q2 v σ ∧ PathValues w σ := by
  obtain ⟨σ,ex,joint⟩ := realize h
  have all := (accepted_iff _ _).mp ex.1
  refine ⟨σ,ex,joint.2.2.2.1,?_⟩
  rw [← ex.2.2]
  exact path_prefix all

end RLN.Signal
