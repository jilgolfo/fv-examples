import frozen_deposits_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundBits

namespace frozen_deposits_refund.properties
open Acir AcirLib AcirLib.Gadgets AcirLib.Shape Oxide.RefundArithmetic Oxide.RefundHashes Oxide.RefundBits frozen_deposits_refund.transpile_acir_lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Every in-range original block number admits the shared binary selectors used by the
two archive paths. These satisfy the actual lower-side decomposition gates and preserve all ABI fields. -/
theorem realize_archive_position (σ : Assignment) (bound : (σ (ABI.frozen_tip.first + 14)).val < 2 ^ 30) :
    let wires := (List.range 30).map (fun i => 1061 + i)
    let gates := toRadix 11 1 22 wires
    ((List.range 32).map (fun i => mainOp Cert.parts ((528+i)/200) ((528+i)%200)) = gates.map some) ∧
    ∃ (τ : Assignment) (bits : List Bool), bits.length = 30 ∧ binaryValue bits = (σ 22).val ∧
      (∀ w, w < 1005 → τ w = σ w) ∧ lanes τ wires = bits.map Bool.toNat ∧ Holds .lower gates τ := by
  refine ⟨rfl, ?_⟩
  obtain ⟨bs, length, exactBits⟩ := binary_of_lt 30 (σ 22).val bound
  let τ := install σ 1061 bs
  have preserve : ∀ i, i < 1005 → τ i = σ i := by
    intro i hi
    have low : ¬ 1061 ≤ i := by omega
    simp [τ, install, low]
  have lanesEq := installed_lanes σ 1061 bs
  rw [length] at lanesEq
  refine ⟨τ, bs, length, exactBits, preserve, lanesEq, fillRadix 11 22 _ bs (by simp) ?_ lanesEq⟩
  rw [preserve 22 (by decide)]
  exact exactBits

end frozen_deposits_refund.properties
