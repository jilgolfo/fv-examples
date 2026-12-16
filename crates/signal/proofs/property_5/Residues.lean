import crates.signal.proofs.property_8.Binding
import crates.signal.proofs.property_5.Comparison

/-! Entry-level consequences of the two wide field decompositions.
The original values remain full fields. -/
namespace RLN.Signal

theorem ordered_residues (v : Public) (w : Private) (h : R .upper v w) :
    w.messageId.val % B < w.userMessageLimit.val % B := by
  obtain ⟨σ,accepted,rfl,rfl⟩ := h
  have checks := (accepted_iff _ _).mp accepted
  exact (counter_facts checks.2.2.2.1).order

theorem below_full_limit (v : Public) (w : Private) (h : R .upper v w) :
    w.messageId.val % B < w.userMessageLimit.val :=
  Nat.lt_of_lt_of_le (ordered_residues v w h) (Nat.mod_le _ _)

end RLN.Signal
