import crates.signal.proofs.property_3.Counterexample

/-!
P5.1 · Soundness refutation
¬ ∀ v w, R .upper v w → w.messageId.val < w.userMessageLimit.val.
Here v fixes all public inputs and returns and w fixes the private inputs. For counters, B is 2^32.
The certified lower execution has an ID of B + 3 and a limit of four. The ID bound also fails.
Lower acceptance implies upper acceptance on this same assignment.
-/
namespace RLN.Signal

theorem fullOrder_refuted :
    ¬ ∀ (v : Public) (w : Private), R .upper v w → w.messageId.val < w.userMessageLimit.val := by
  intro h
  exact LargeId.facts.2.2.2.2.1 (h _ _ LargeId.upper)

end RLN.Signal
