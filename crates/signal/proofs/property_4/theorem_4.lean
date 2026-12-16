import crates.signal.proofs.property_4.Counterexample

/-!
P4.1 · Soundness refutation
¬ ∀ v w, R .upper v w → w.userMessageLimit.val < B.
Here v fixes all public inputs and returns and w fixes the private inputs. For counters, B is 2^32.
The certified lower execution has a limit of B + 4. All other predicates hold.
Lower acceptance implies upper acceptance on this same assignment.
-/
namespace RLN.Signal

theorem limitWidth_refuted :
    ¬ ∀ (v : Public) (w : Private), R .upper v w → w.userMessageLimit.val < B := by
  intro h
  exact LargeLimit.facts.2.2.2.1 (h _ _ LargeLimit.upper)

end RLN.Signal
