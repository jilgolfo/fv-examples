import crates.signal.proofs.property_3.Counterexample
import crates.signal.proofs.property_5.Residues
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

/-- W2. The effective ID leaves room for a strictly greater 32-bit limit.
It is strictly below the full limit too. No original width is assumed. -/
theorem id_residue (v : Public) (w : Private) (h : R .upper v w) :
    w.messageId.val % B + 1 < B ∧ w.messageId.val % B < w.userMessageLimit.val := by
  have ho := ordered_residues v w h
  have hb := Nat.mod_lt w.userMessageLimit.val (by decide : 0 < B)
  exact ⟨by omega, below_full_limit v w h⟩

end RLN.Signal
