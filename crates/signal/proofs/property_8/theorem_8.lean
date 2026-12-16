import crates.signal.proofs.property_1.Counterexample

/-!
P-shared.1 · Soundness refutation
¬ ∀ v w, R .upper v w → Ideal v w.
Here v fixes all public inputs and returns and w fixes the private inputs.
The certified lower execution has a first direction of two. This falsifies the first conjunct.
Lower acceptance implies upper acceptance on this same assignment.
-/
namespace RLN.Signal

theorem signalIdeal_refuted :
    ¬ ∀ (v : Public) (w : Private), R .upper v w → Ideal v w := by
  intro h
  exact Direction.facts.1 (h _ _ Direction.upper).1

end RLN.Signal
