import crates.signal.proofs.property_1.Counterexample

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

end RLN.Signal
