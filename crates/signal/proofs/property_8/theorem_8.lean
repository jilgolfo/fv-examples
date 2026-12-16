import crates.signal.proofs.property_1.theorem_1
import crates.signal.proofs.property_3.theorem_3
import crates.signal.proofs.property_4.theorem_4
import crates.signal.proofs.property_5.theorem_5
import crates.signal.proofs.property_6.theorem_6
import crates.signal.proofs.property_7.theorem_7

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

/-- W-all. On the very same public and private pair, retain the three
output equations, binary interpretation and all effective counter bounds.
Neither directions nor counters are restricted in the premise. -/
theorem signal_sound (v : Public) (w : Private) (h : R .upper v w) :
    ResidueSpec v w ∧
    (Directions (normalize w) ∧ v.root = pathRoot (normalize w) ∧
      ∀ i, (normalize w).pathIndices i = 1 ↔ w.pathIndices i = 1) ∧
    (w.messageId.val % B + 1 < B ∧ w.messageId.val % B < w.userMessageLimit.val) ∧
    (0 < w.userMessageLimit.val % B ∧ w.userMessageLimit.val % B < B ∧
      0 < w.userMessageLimit.val) := by
  have ho := residue_order v w h
  exact ⟨⟨ho.1, root_sound v w h, share_sound v w h, nullifier_sound v w h⟩,
    binary_path v w h, id_residue v w h, limit_residue v w h⟩

/-- Exact remaining requirements for the ideal on an accepted assignment.
This identifies the missing conditions without assuming them for soundness. -/
theorem ideal_iff_on_accepted (v : Public) (w : Private) (h : R .upper v w) :
    Ideal v w ↔ Directions w ∧ w.messageId.val < B ∧ w.userMessageLimit.val < B := by
  constructor
  · exact fun ⟨d,m,l,_⟩ => ⟨d,m,l⟩
  · exact fun ⟨d,m,l⟩ => ⟨d,m,l,order_if_id_fits v w h m,(signal_sound v w h).1.2⟩

end RLN.Signal
