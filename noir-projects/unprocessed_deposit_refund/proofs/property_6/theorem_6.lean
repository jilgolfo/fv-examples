import unprocessed_deposit_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundHashes

namespace unprocessed_deposit_refund.properties
open Acir AcirLib AcirLib.Shape AcirLib.Gadgets Oxide.RefundHashes unprocessed_deposit_refund.transpile_acir_lean unprocessed_deposit_refund.proofs.satisfiability
local instance : NeZero Acir.p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The single public return uses the ABI token, message hash and both master scalar limbs.
The hash ordering, domains and sponge IVs are fixed by the certified ACIR. -/
def applicationKey (hi lo token : Nat) : Nat :=
  let st := BlackBox.Poseidon2.permute [242137788, hi, lo, 4 * 2^64]
  (BlackBox.Poseidon2.permute [ (token + st.getD 0 0) % p, st.getD 1 0,
    st.getD 2 0, st.getD 3 0]).headD 0

theorem returned_nullifier {x w} (hr : R .upper x w) :
    (x.getD 9 0).val = hashPair 57496191 (w.getD 0 0).val
      (hashPair 3551547679 (x.getD 7 0).val
        (applicationKey (w.getD 68 0).val (w.getD 67 0).val (w.getD 0 0).val)) := by
  obtain ⟨σ, h, rfl, rfl⟩ := hr
  have initial := perm_at (pp := Cert.parts) h 64 116 [8980, 77, 76, 8981] [8982,8983,8984,8985] rfl
  change _ = BlackBox.Poseidon2.permute [(σ 8980).val, (σ 77).val, (σ 76).val, (σ 8981).val] at initial
  rw [constant_at (pp := Cert.parts) h 64 114 8980 242137788 (by decide) rfl,
      constant_at (pp := Cert.parts) h 64 115 8981 73786976294838206464 (by decide) rfl] at initial
  have next := perm_at (pp := Cert.parts) h 64 118 [8986,8983,8984,8985] [8987,8988,8989,8990] rfl
  change _ = BlackBox.Poseidon2.permute [(σ 8986).val, (σ 8983).val, (σ 8984).val, (σ 8985).val] at next
  rw [add_mod_at (pp := Cert.parts) h 64 117 9 8982 8986 rfl] at next
  have app : (σ 8987).val = applicationKey (σ 77).val (σ 76).val (σ 9).val := by
    unfold applicationKey
    rw [← initial]
    exact congrArg (fun st : List Nat => st.headD 0) next
  have iv := constant_at (pp := Cert.parts) h 2 160 668 55340232221128654848 (by decide) rfl
  have inner := hashPair_at (pp := Cert.parts) h 64 120 8991 7 8987 668 8992 8993 8994 8995 3551547679
    (constant_at (pp := Cert.parts) h 64 119 8991 3551547679 (by decide) rfl) iv rfl
  have outer := hashPair_at (pp := Cert.parts) h 64 122 8996 9 8992 668 8997 8998 8999 9000 57496191
    (constant_at (pp := Cert.parts) h 64 121 8996 57496191 (by decide) rfl) iv rfl
  have out := congrArg Fin.val (eq_of_sub (x := 578) (y := 8997) (assertZero_at (PP := Cert.parts) h 64 123 rfl))
  rw [outer, inner, app] at out
  exact out

end unprocessed_deposit_refund.properties
