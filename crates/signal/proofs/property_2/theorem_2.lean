import crates.signal.proofs.property_2.Merkle

/-!
P2.1 · Soundness
∀ v w, R .upper v w → v.root = pathRoot w.
The public root is derived from the unary secret commitment, the full
private limit and the 16 siblings, swapping exactly on a direction of one.
The induction follows both memory reads and the pair hash at each level.
-/
namespace RLN.Signal

theorem root_sound (v : Public) (w : Private) (h : R .upper v w) : v.root = pathRoot w := by
  obtain ⟨σ, accepted, rfl, rfl⟩ := h
  exact root_output ((accepted_iff _ _).mp accepted)

end RLN.Signal
