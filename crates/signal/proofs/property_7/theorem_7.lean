import crates.signal.proofs.property_6.Share

/-!
P7.1 · Soundness
∀ v w, R .upper v w → v.nullifier = H1 (slope v w).
The public nullifier is the unary output on the same coefficient used for
the share, with the original ID. Both hashes have checked reference equations.
-/
namespace RLN.Signal
open Poseidon

theorem nullifier_sound (v : Public) (w : Private) (h : R .upper v w) :
    v.nullifier = H1 (slope v w) := by
  obtain ⟨σ, accepted, rfl, rfl⟩ := h
  exact null_output ((accepted_iff _ _).mp accepted)

end RLN.Signal
