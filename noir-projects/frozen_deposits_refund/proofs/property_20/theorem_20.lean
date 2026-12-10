import frozen_deposits_refund.proofs.property_11.theorem_11
import frozen_deposits_refund.proofs.property_13.theorem_13

namespace frozen_deposits_refund.properties
open Acir AcirLib Oxide.RefundArithmetic Oxide.RefundHashes AcirLib.Shape AcirLib.Gadgets frozen_deposits_refund.transpile_acir_lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- An arbitrary in-range refund amount and archive position admit a common lower-side
assignment to the original amount gate and the certified 30-bit archive selector. -/
theorem common_amount_archive (σ : Assignment) (amount : (σ ABI.amount.first).val < 2 ^ 128)
    (position : (σ (ABI.frozen_tip.first + 14)).val < 2 ^ 30) :
    let wires := (List.range 30).map (fun i => 1061 + i)
    let gates := toRadix 11 1 22 wires
    ((List.range 32).map (fun i => mainOp Cert.parts ((528+i)/200) ((528+i)%200)) = gates.map some) ∧
    ∃ (τ : Assignment) (amountBits pathBits : List Bool), (∀ i, i < 1005 → τ i = σ i) ∧
      amountBits.length = 128 ∧ binaryValue amountBits = (σ ABI.amount.first).val ∧
      pathBits.length = 30 ∧ binaryValue pathBits = (σ 22).val ∧
      lanes τ wires = pathBits.map Bool.toNat ∧ Holds .lower gates τ ∧
      ∃ b : BlackBox, mainOp Cert.parts 0 0 = some (.blackBox b) ∧ b.holds .lower τ := by
  obtain ⟨shape, τ, path, length, exactBits, same, selectedBits, valid⟩ := realize_archive_position σ position
  have keep : (τ ABI.amount.first).val = (σ ABI.amount.first).val :=
    congrArg Fin.val (same 4 (by decide))
  obtain ⟨⟨amountBits, count, value⟩, gate⟩ := realize_amount τ (keep ▸ amount)
  exact ⟨shape, τ, amountBits, path, same, count, value.trans keep, length, exactBits, selectedBits, valid, gate⟩

end frozen_deposits_refund.properties
