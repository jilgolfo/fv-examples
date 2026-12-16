import crates.signal.proofs.property_3.Counterexample
import crates.signal.proofs.property_5.Residues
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

/-- W4. Strict order holds for the two low 32-bit representatives.
The reduced ID is also strictly below the original limit. -/
theorem residue_order (v : Public) (w : Private) (h : R .upper v w) :
    w.messageId.val % B < w.userMessageLimit.val % B ∧
    w.messageId.val % B < w.userMessageLimit.val :=
  ⟨ordered_residues v w h, below_full_limit v w h⟩

/-- In particular, a violation of P5 alone is impossible. A bound on
the original ID suffices for full order, even without the limit bound. -/
theorem order_if_id_fits (v : Public) (w : Private) (h : R .upper v w)
    (hm : w.messageId.val < B) : w.messageId.val < w.userMessageLimit.val := by
  have ho := below_full_limit v w h
  rwa [Nat.mod_eq_of_lt hm] at ho

end RLN.Signal
