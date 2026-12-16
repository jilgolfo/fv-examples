import crates.signal.proofs.property_8.Binding

/-! The three inputs to the slope hash and the two uses of its output. -/
namespace RLN.Signal
open Acir Poseidon

theorem share_iff (σ : Assignment) :
    shareExpr.eval σ = 0 ↔ σ 37 = σ 0 + σ 4704 * σ 35 := by
  rw [shareExpr, zero_iff]
  simp only [products, linear, field_one, field_neg, field_zero]
  grind

theorem slope_output {σ : Assignment} (h : SignalChecks σ) :
    σ 4704 = H3 (σ 0) (σ 36) (σ 2) :=
  slopeCall.output h.2.2.2.2.1

theorem share_output {σ : Assignment} (h : SignalChecks σ) :
    σ 37 = σ 0 + H3 (σ 0) (σ 36) (σ 2) * σ 35 := by
  rw [← slope_output h]
  exact (share_iff σ).mp h.2.2.2.2.2.2

theorem null_output {σ : Assignment} (h : SignalChecks σ) :
    σ 39 = H1 (H3 (σ 0) (σ 36) (σ 2)) := by
  rw [← slope_output h]
  exact nullCall.output h.2.2.2.2.2.1

end RLN.Signal
