import crates.signal.proofs.property_6.Share

/-!
P6.1 · Soundness
∀ v w, R .upper v w → v.y = w.identitySecret + slope v w * v.x.
The public share equation consumes wire 4704. Its checked hash operands
are the secret, external nullifier and original ID. No width is assumed.
-/
namespace RLN.Signal

theorem share_sound (v : Public) (w : Private) (h : R .upper v w) :
    v.y = w.identitySecret + slope v w * v.x := by
  obtain ⟨σ, accepted, rfl, rfl⟩ := h
  exact share_output ((accepted_iff _ _).mp accepted)

end RLN.Signal
