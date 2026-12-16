import crates.signal.proofs.property_8.Layout

/-! No hash block changes an earlier wire. The local index maps are injective. -/
namespace RLN.Signal

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem identity_located : identityCall.located rank 0 = true := layout_ok (by decide +kernel)
theorem leaf_located : leafCall.located rank 1 = true := layout_ok (by decide +kernel)
theorem slope_located : slopeCall.located rank 35 = true := layout_ok (by decide +kernel)
theorem null_located : nullCall.located rank 36 = true := layout_ok (by decide +kernel)

theorem levels_located (i : Fin 16) : (level i.val).located rank (3+2*i.val) = true := by
  have h : ∀ j : Fin 16, layout (level j.val) (3+2*j.val) = true := by decide +kernel
  exact layout_ok (h i)

end RLN.Signal
