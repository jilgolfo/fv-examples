import frozen_notes_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundPermutation
import shared_proof_support.RefundSum

namespace frozen_notes_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundPermutation Oxide.RefundSum frozen_notes_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 1000000
set_option maxRecDepth 100000

/-- Any public executor and payload admit a lower-side challenge transcript at the certified
migration hash, including both fixed sponge constants. All ABI coordinates are preserved. -/
theorem realize_migration_digest (σ : Assignment) :
    ∃ τ : Assignment, (∀ i, i < 2435 → τ i = σ i) ∧
      GateAt Cert.parts τ 75 24 ∧ GateAt Cert.parts τ 2 180 ∧
      GateAt Cert.parts τ 75 25 ∧
      (τ 17280).val = hashPair 358678810846051009145421233757733135863644216409704864641399289958908268755 (σ ABI.executor.first).val (σ ABI.user_payload_hash.first).val := by
  obtain ⟨a,b,c,d,eq⟩ := permutation_available 358678810846051009145421233757733135863644216409704864641399289958908268755 (σ 6).val (σ 7).val 55340232221128654848
  let τ : Assignment := fun i => if i < 2435 then σ i else match i with
    | 17279 => ⟨358678810846051009145421233757733135863644216409704864641399289958908268755, by decide⟩
    | 2524 => ⟨55340232221128654848, by decide⟩
    | 17280 => a
    | 17281 => b
    | 17282 => c
    | 17283 => d
    | w => σ w
  refine ⟨τ, fun _ hi => ite_eq_left hi, ?_, ?_, ?_, ?_⟩
  · exact constantGate (pp := Cert.parts) τ 75 24 17279 358678810846051009145421233757733135863644216409704864641399289958908268755 rfl rfl
  · exact constantGate (pp := Cert.parts) τ 2 180 2524 55340232221128654848 rfl rfl
  · refine ⟨.blackBox (.poseidon2Permutation [.wit 17279, .wit 6, .wit 7, .wit 2524] [17280, 17281, 17282, 17283]), rfl, rfl, ?_⟩
    exact eq
  · exact congrArg (fun xs : List Nat => xs.headD 0) eq

end frozen_notes_refund.properties
