import crates.withdraw.proofs.property_1.Counterexample

/-!
P-shared.2 · Soundness refutation
¬ ∀ v w, R .upper v w → Ideal v w.
Here v fixes all public inputs and returns and w fixes the private inputs.
The certified lower execution has an address at least 2^160. This falsifies the first conjunct.
Lower acceptance implies upper acceptance on this same assignment.
-/
namespace RLN.Withdraw

theorem withdrawIdeal_refuted :
    ¬ ∀ (v : Public) (w : Private), R .upper v w → Ideal v w := by
  intro h
  exact LargeAddress.facts.1 (h _ _ LargeAddress.upper).1

end RLN.Withdraw
