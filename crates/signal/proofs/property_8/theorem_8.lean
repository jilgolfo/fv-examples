import crates.signal.proofs.property_1.theorem_1
import crates.signal.proofs.property_3.theorem_3
import crates.signal.proofs.property_4.theorem_4
import crates.signal.proofs.property_5.theorem_5
import crates.signal.proofs.property_6.theorem_6
import crates.signal.proofs.property_7.theorem_7
import crates.signal.proofs.property_16.Construct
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

/-- Converse to W-all. The low-bit comparison and the three output
equations characterize both sides, with no restriction on the direction fields. -/
theorem signal_exact (s : Acir.Side) (v : Public) (w : Private) :
    R s v w ↔ ResidueSpec v w := by
  have lift : R .lower v w → R .upper v w := by
    rintro ⟨σ, accepted, pub, priv⟩
    exact ⟨σ, Acir.Program.accepts_lower_upper accepted, pub, priv⟩
  cases s with
  | upper => exact ⟨fun h => (signal_sound v w h).1, fun h => lift (realize_residues h)⟩
  | lower => exact ⟨fun h => (signal_sound v w (lift h)).1, realize_residues⟩

/-- Every accepted tuple admits the binary interpretation as a lower witness
for the same public vector, without changing either private counter. -/
theorem normalized_acceptance (v : Public) (w : Private) (h : R .upper v w) :
    R .lower v (normalize w) := by
  obtain ⟨⟨order,_,share,nullifier⟩,⟨_,root,_⟩,_⟩ := signal_sound v w h
  exact realize_residues ⟨order,root,share,nullifier⟩

end RLN.Signal
