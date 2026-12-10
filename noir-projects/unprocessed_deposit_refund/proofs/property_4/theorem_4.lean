import unprocessed_deposit_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundHashes

namespace unprocessed_deposit_refund.properties
open Acir AcirLib AcirLib.Shape AcirLib.Gadgets Oxide.RefundHashes unprocessed_deposit_refund.transpile_acir_lean unprocessed_deposit_refund.proofs.satisfiability
local instance : NeZero Acir.p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The credential verification transcript hashes the public executor and payload digest with
the Oxide migration domain. This establishes the challenge computation for every accepted trace. -/
theorem migration_digest (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    (σ 3937).val = hashPair 358678810846051009145421233757733135863644216409704864641399289958908268755 (σ ABI.executor.first).val (σ ABI.user_payload_hash.first).val := by
  exact hashPair_at (pp := Cert.parts) h 24 2 3936 5 6 668 3937 3938 3939 3940 358678810846051009145421233757733135863644216409704864641399289958908268755
    (constant_at (pp := Cert.parts) h 24 1 3936 358678810846051009145421233757733135863644216409704864641399289958908268755 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 160 668 55340232221128654848 (by decide) rfl) rfl

/-- The master's public key commitment binds the supplied scalar limbs through the enabled
Grumpkin multiplication when the original limbs fit the black-box input widths. -/
theorem master_key_binding (σ : Assignment) (h : Cert.program.accepts .upper σ)
    (lo : (σ 76).val < 2 ^ 128) (hi : (σ 77).val < 2 ^ 128) :
    let point := BlackBox.Grumpkin.msm [(1, 17631683881184975370165255887551781615748388533673675138860)] [(σ 76).val + 2^128 * (σ 77).val]
    (σ 65).val = hashPair 3452068255 point.1 point.2 := by
  have msm := blackBox_at (PP := Cert.parts) h 64 111
    (show mainOp Cert.parts 64 111 = some (.blackBox (.multiScalarMul
      [.const 1, .const 17631683881184975370165255887551781615748388533673675138860] [.wit 76, .wit 77] (.const 1) 8974 8975)) by rfl)
  have sizeLo := (Sem.bitLength_le_iff (σ 76).val 128).mpr lo
  have sizeHi := (Sem.bitLength_le_iff (σ 77).val 128).mpr hi
  have size : Sem.msmShape [1,17631683881184975370165255887551781615748388533673675138860] [(σ 76).val,(σ 77).val] = true := by
    change (true && (Nat.ble _ 128 && (Nat.ble _ 128 && true))) = true
    simp [Nat.ble_eq, sizeLo,sizeHi]
  have point := msm (by rfl) size
  have hc := hashPair_at (pp := Cert.parts) h 64 112 3899 8974 8975 668 8976 8977 8978 8979 3452068255
    (constant_at (pp := Cert.parts) h 23 177 3899 3452068255 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 160 668 55340232221128654848 (by decide) rfl) rfl
  have eq := congrArg Fin.val (eq_of_neg_add (x := 65) (y := 8976)
    (assertZero_at (PP := Cert.parts) h 64 113 rfl))
  have hleft := congrArg Prod.fst point
  have hright := congrArg Prod.snd point
  exact eq.trans (hc.trans (by rw [show (σ 8974).val = _ from hleft, show (σ 8975).val = _ from hright]; rfl))

end unprocessed_deposit_refund.properties
