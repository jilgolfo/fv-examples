import unprocessed_deposit_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundBits

namespace unprocessed_deposit_refund.properties
open Acir AcirLib AcirLib.Gadgets AcirLib.Shape Oxide.RefundArithmetic Oxide.RefundHashes Oxide.RefundBits unprocessed_deposit_refund.transpile_acir_lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Every in-range original block number admits the shared binary selectors used by the
two archive paths. These satisfy the actual lower-side decomposition gates and preserve all ABI fields. -/
theorem realize_archive_position (σ : Assignment) (bound : (σ (ABI.frozen_tip.first + 14)).val < 2 ^ 30) :
    let wires := (List.range 30).map (fun i => 635 + i)
    let gates := toRadix 10 1 24 wires
    ((List.range 32).map (fun i => mainOp Cert.parts ((523+i)/200) ((523+i)%200)) = gates.map some) ∧
    ∃ (τ : Assignment) (bits : List Bool), bits.length = 30 ∧ binaryValue bits = (σ 24).val ∧
      (∀ w, w < 579 → τ w = σ w) ∧ lanes τ wires = bits.map Bool.toNat ∧ Holds .lower gates τ := by
  refine ⟨rfl, ?_⟩
  obtain ⟨bs, length, exactBits⟩ := binary_of_lt 30 (σ 24).val bound
  let τ := install σ 635 bs
  have preserve : ∀ i, i < 579 → τ i = σ i := by
    intro i hi
    have low : ¬ 635 ≤ i := by omega
    simp [τ, install, low]
  have lanesEq := installed_lanes σ 635 bs
  rw [length] at lanesEq
  refine ⟨τ, bs, length, exactBits, preserve, lanesEq, fillRadix 10 24 _ bs (by simp) ?_ lanesEq⟩
  rw [preserve 24 (by decide)]
  exact exactBits

end unprocessed_deposit_refund.properties
