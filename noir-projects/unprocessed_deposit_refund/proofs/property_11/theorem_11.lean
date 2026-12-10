import unprocessed_deposit_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundPermutation
import shared_proof_support.RefundSum

namespace unprocessed_deposit_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundPermutation Oxide.RefundSum unprocessed_deposit_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 1000000
set_option maxRecDepth 100000

/-- Any public executor and payload admit a lower-side challenge transcript at the certified
migration hash, including both fixed sponge constants. All ABI coordinates are preserved. -/
theorem realize_migration_digest (σ : Assignment) :
    ∃ τ : Assignment, (∀ i, i < 579 → τ i = σ i) ∧
      GateAt Cert.parts τ 24 1 ∧ GateAt Cert.parts τ 2 160 ∧
      GateAt Cert.parts τ 24 2 ∧
      (τ 3937).val = hashPair 358678810846051009145421233757733135863644216409704864641399289958908268755 (σ ABI.executor.first).val (σ ABI.user_payload_hash.first).val := by
  obtain ⟨a,b,c,d,eq⟩ := permutation_available 358678810846051009145421233757733135863644216409704864641399289958908268755 (σ 5).val (σ 6).val 55340232221128654848
  let τ : Assignment := fun i => if i < 579 then σ i else match i with
    | 3936 => ⟨358678810846051009145421233757733135863644216409704864641399289958908268755, by decide⟩
    | 668 => ⟨55340232221128654848, by decide⟩
    | 3937 => a
    | 3938 => b
    | 3939 => c
    | 3940 => d
    | w => σ w
  refine ⟨τ, fun _ hi => ite_eq_left hi, ?_, ?_, ?_, ?_⟩
  · exact constantGate (pp := Cert.parts) τ 24 1 3936 358678810846051009145421233757733135863644216409704864641399289958908268755 rfl rfl
  · exact constantGate (pp := Cert.parts) τ 2 160 668 55340232221128654848 rfl rfl
  · refine ⟨.blackBox (.poseidon2Permutation [.wit 3936, .wit 5, .wit 6, .wit 668] [3937, 3938, 3939, 3940]), rfl, rfl, ?_⟩
    exact eq
  · exact congrArg (fun xs : List Nat => xs.headD 0) eq

end unprocessed_deposit_refund.properties
