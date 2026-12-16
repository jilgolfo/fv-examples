import crates.signal.proofs.property_3.Counterexample

/-!
P3.1 · Soundness refutation
¬ ∀ v w, R .upper v w → w.messageId.val < B.
Here v fixes all public inputs and returns and w fixes the private inputs. For counters, B is 2^32.
The certified lower execution has an ID of B + 3 and a limit of four. Full order also fails.
Lower acceptance implies upper acceptance on this same assignment.
-/
namespace RLN.Signal

theorem idWidth_refuted :
    ¬ ∀ (v : Public) (w : Private), R .upper v w → w.messageId.val < B := by
  intro h
  exact LargeId.facts.2.2.1 (h _ _ LargeId.upper)

/-- With the limit bound and full order, violating only the ID bound is impossible. -/
theorem idWidth_of_limitWidth_and_order (w : Private)
    (hL : w.userMessageLimit.val < B) (ho : w.messageId.val < w.userMessageLimit.val) :
    w.messageId.val < B := Nat.lt_trans ho hL

end RLN.Signal
