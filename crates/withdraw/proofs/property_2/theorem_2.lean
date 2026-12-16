import crates.withdraw.proofs.property_2.Block

/-!
P2.1 · Soundness
∀ v w, R .upper v w → v.commitment = H1 w.identitySecret.
The recipient in the public pair v is unrestricted. The ABI fixes the secret in w.
All 330 constraints match the unary block, whose output is the reference hash.
-/
namespace RLN.Withdraw
open Poseidon

theorem commitment (v : Public) (w : Private) (h : R .upper v w) :
    v.commitment = H1 w.identitySecret := by
  obtain ⟨σ, accepted, rfl, rfl⟩ := h
  exact commit_output ((accepted_iff _ _).mp accepted)

end RLN.Withdraw
