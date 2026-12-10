import frozen_deposits_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundHashes

namespace frozen_deposits_refund.properties
open Acir AcirLib AcirLib.Shape AcirLib.Gadgets Oxide.RefundHashes frozen_deposits_refund.transpile_acir_lean frozen_deposits_refund.proofs.satisfiability
local instance : NeZero Acir.p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The credential verification transcript hashes the public executor and payload digest with
the Oxide migration domain. This establishes the challenge computation for every accepted trace. -/
theorem migration_digest (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    (σ 13629).val = hashPair 358678810846051009145421233757733135863644216409704864641399289958908268755 (σ ABI.executor.first).val (σ ABI.user_payload_hash.first).val := by
  exact hashPair_at (pp := Cert.parts) h 82 77 13628 5 6 1094 13629 13630 13631 13632 358678810846051009145421233757733135863644216409704864641399289958908268755
    (constant_at (pp := Cert.parts) h 82 76 13628 358678810846051009145421233757733135863644216409704864641399289958908268755 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl

/-- The master's public key commitment binds the supplied scalar limbs through the enabled
Grumpkin multiplication when the original limbs fit the black-box input widths. -/
theorem master_key_binding (σ : Assignment) (h : Cert.program.accepts .upper σ)
    (lo : (σ 73).val < 2 ^ 128) (hi : (σ 74).val < 2 ^ 128) :
    let point := BlackBox.Grumpkin.msm [(1, 17631683881184975370165255887551781615748388533673675138860)] [(σ 73).val + 2^128 * (σ 74).val]
    (σ 62).val = hashPair 3452068255 point.1 point.2 := by
  have msm := blackBox_at (PP := Cert.parts) h 4 33
    (show mainOp Cert.parts 4 33 = some (.blackBox (.multiScalarMul
      [.const 1, .const 17631683881184975370165255887551781615748388533673675138860] [.wit 73, .wit 74] (.const 1) 1453 1454)) by rfl)
  have sizeLo := (Sem.bitLength_le_iff (σ 73).val 128).mpr lo
  have sizeHi := (Sem.bitLength_le_iff (σ 74).val 128).mpr hi
  have size : Sem.msmShape [1,17631683881184975370165255887551781615748388533673675138860] [(σ 73).val,(σ 74).val] = true := by
    change (true && (Nat.ble _ 128 && (Nat.ble _ 128 && true))) = true
    simp [Nat.ble_eq, sizeLo,sizeHi]
  have point := msm (by rfl) size
  have hc := hashPair_at (pp := Cert.parts) h 4 35 1455 1453 1454 1094 1456 1457 1458 1459 3452068255
    (constant_at (pp := Cert.parts) h 4 34 1455 3452068255 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl
  have eq := congrArg Fin.val (eq_of_neg_add (x := 62) (y := 1456)
    (assertZero_at (PP := Cert.parts) h 4 36 rfl))
  have hleft := congrArg Prod.fst point
  have hright := congrArg Prod.snd point
  exact eq.trans (hc.trans (by rw [show (σ 1453).val = _ from hleft, show (σ 1454).val = _ from hright]; rfl))

end frozen_deposits_refund.properties
