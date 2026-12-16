import crates.signal.proofs.property_1.Counterexample
import crates.signal.proofs.property_1.Normalized
import crates.signal.proofs.property_2.theorem_2
/-!
P1.1 · Soundness refutation
¬ ∀ v w, R .upper v w → Directions w.
Here v fixes all public inputs and returns and w fixes the private inputs.
The certified lower execution has a first direction of two. All other predicates hold.
Lower acceptance implies upper acceptance on this same assignment.
-/
namespace RLN.Signal

theorem directions_refuted :
    ¬ ∀ (v : Public) (w : Private), R .upper v w → Directions w := by
  intro h
  exact Direction.facts.1 (h _ _ Direction.upper)

/-- W1. Every accepted path has a binary interpretation for the same
siblings, leaf and public root. Only the field one selects the right branch. -/
theorem binary_path (v : Public) (w : Private) (h : R .upper v w) :
    Directions (normalize w) ∧ v.root = pathRoot (normalize w) ∧
    ∀ i, (normalize w).pathIndices i = 1 ↔ w.pathIndices i = 1 :=
  ⟨normalized_bits w, (root_sound v w h).trans (normalized_root w).symm, normalized_order w⟩

end RLN.Signal
