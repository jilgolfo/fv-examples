import frozen_notes_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundHashes

namespace frozen_notes_refund.properties
open Acir AcirLib AcirLib.Shape AcirLib.Gadgets Oxide.RefundHashes frozen_notes_refund.transpile_acir_lean frozen_notes_refund.proofs.satisfiability
local instance : NeZero Acir.p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The credential verification transcript hashes the public executor and payload digest with
the Oxide migration domain. This establishes the challenge computation for every accepted trace. -/
theorem migration_digest (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    (σ 17280).val = hashPair 358678810846051009145421233757733135863644216409704864641399289958908268755 (σ ABI.executor.first).val (σ ABI.user_payload_hash.first).val := by
  exact hashPair_at (pp := Cert.parts) h 75 25 17279 6 7 2524 17280 17281 17282 17283 358678810846051009145421233757733135863644216409704864641399289958908268755
    (constant_at (pp := Cert.parts) h 75 24 17279 358678810846051009145421233757733135863644216409704864641399289958908268755 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl

/-- The master's public key commitment binds the supplied scalar limbs through the enabled
Grumpkin multiplication when the original limbs fit the black-box input widths. -/
theorem master_key_binding (σ : Assignment) (h : Cert.program.accepts .upper σ)
    (lo : (σ 1913).val < 2 ^ 128) (hi : (σ 1914).val < 2 ^ 128) :
    let point := BlackBox.Grumpkin.msm [(1, 17631683881184975370165255887551781615748388533673675138860)] [(σ 1913).val + 2^128 * (σ 1914).val]
    (σ 1902).val = hashPair 3452068255 point.1 point.2 := by
  have msm := blackBox_at (PP := Cert.parts) h 4 48
    (show mainOp Cert.parts 4 48 = some (.blackBox (.multiScalarMul
      [.const 1, .const 17631683881184975370165255887551781615748388533673675138860] [.wit 1913, .wit 1914] (.const 1) 2883 2884)) by rfl)
  have sizeLo := (Sem.bitLength_le_iff (σ 1913).val 128).mpr lo
  have sizeHi := (Sem.bitLength_le_iff (σ 1914).val 128).mpr hi
  have size : Sem.msmShape [1,17631683881184975370165255887551781615748388533673675138860] [(σ 1913).val,(σ 1914).val] = true := by
    change (true && (Nat.ble _ 128 && (Nat.ble _ 128 && true))) = true
    simp [Nat.ble_eq, sizeLo,sizeHi]
  have point := msm (by rfl) size
  have hc := hashPair_at (pp := Cert.parts) h 4 50 2885 2883 2884 2524 2886 2887 2888 2889 3452068255
    (constant_at (pp := Cert.parts) h 4 49 2885 3452068255 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 180 2524 55340232221128654848 (by decide) rfl) rfl
  have eq := congrArg Fin.val (eq_of_neg_add (x := 1902) (y := 2886)
    (assertZero_at (PP := Cert.parts) h 4 51 rfl))
  have hleft := congrArg Prod.fst point
  have hright := congrArg Prod.snd point
  exact eq.trans (hc.trans (by rw [show (σ 2883).val = _ from hleft, show (σ 2884).val = _ from hright]; rfl))

end frozen_notes_refund.properties
