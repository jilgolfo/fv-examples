import crates.withdraw.proofs.property_1.Counterexample

/-!
P1.1 · Soundness refutation
¬ ∀ v w, R .upper v w → Canonical v.
Here v fixes all public inputs and returns and w fixes the private inputs.
The certified lower execution has an address at least 2^160. The commitment relation holds.
Lower acceptance implies upper acceptance on this same assignment.
-/
namespace RLN.Withdraw

theorem addressBound_refuted :
    ¬ ∀ (v : Public) (w : Private), R .upper v w → Canonical v := by
  intro h
  exact LargeAddress.facts.1 (h _ _ LargeAddress.upper)

end RLN.Withdraw
