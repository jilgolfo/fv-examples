import frozen_deposits_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundPermutation
import shared_proof_support.RefundSum

namespace frozen_deposits_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundPermutation Oxide.RefundSum frozen_deposits_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 1000000
set_option maxRecDepth 100000

/-- Any public executor and payload admit a lower-side challenge transcript at the certified
migration hash, including both fixed sponge constants. All ABI coordinates are preserved. -/
theorem realize_migration_digest (σ : Assignment) :
    ∃ τ : Assignment, (∀ i, i < 1005 → τ i = σ i) ∧
      GateAt Cert.parts τ 82 76 ∧ GateAt Cert.parts τ 2 165 ∧
      GateAt Cert.parts τ 82 77 ∧
      (τ 13629).val = hashPair 358678810846051009145421233757733135863644216409704864641399289958908268755 (σ ABI.executor.first).val (σ ABI.user_payload_hash.first).val := by
  obtain ⟨a,b,c,d,eq⟩ := permutation_available 358678810846051009145421233757733135863644216409704864641399289958908268755 (σ 5).val (σ 6).val 55340232221128654848
  let τ : Assignment := fun i => if i < 1005 then σ i else match i with
    | 13628 => ⟨358678810846051009145421233757733135863644216409704864641399289958908268755, by decide⟩
    | 1094 => ⟨55340232221128654848, by decide⟩
    | 13629 => a
    | 13630 => b
    | 13631 => c
    | 13632 => d
    | w => σ w
  refine ⟨τ, fun _ hi => ite_eq_left hi, ?_, ?_, ?_, ?_⟩
  · exact constantGate (pp := Cert.parts) τ 82 76 13628 358678810846051009145421233757733135863644216409704864641399289958908268755 rfl rfl
  · exact constantGate (pp := Cert.parts) τ 2 165 1094 55340232221128654848 rfl rfl
  · refine ⟨.blackBox (.poseidon2Permutation [.wit 13628, .wit 5, .wit 6, .wit 1094] [13629, 13630, 13631, 13632]), rfl, rfl, ?_⟩
    exact eq
  · exact congrArg (fun xs : List Nat => xs.headD 0) eq

end frozen_deposits_refund.properties
