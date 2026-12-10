import unprocessed_deposit_refund.transpile_acir_lean.ABI
import shared_proof_support.RefundSum

namespace unprocessed_deposit_refund.properties
open Acir AcirLib AcirLib.Shape AcirLib.Gadgets Oxide.RefundSum unprocessed_deposit_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- A canonical inbox position at or beyond the frozen cursor admits the original comparison
fragment on the lower side. Both comparison operands are set to the specified ABI integers. -/
theorem realize_inbox_comparison (σ : Assignment) (hpos : (σ 8).val < 2 ^ 36)
    (eligible : (σ 13).val ≤ (σ 8).val) :
    ∃ τ : Assignment, (∀ w, w < 579 → τ w = σ w) ∧ τ 1028 = σ 8 ∧ τ 1035 = σ 13 ∧
      (τ 1042).val = (σ 8).val - (σ 13).val ∧
      ∀ jk ∈ ([(4,54),(4,55),(4,56),(4,57),(4,58),(4,59)] : List (Nat × Nat)),
        GateAt Cert.parts τ jk.1 jk.2 := by
  let diff := (σ 8).val - (σ 13).val
  let complement := 2^128 - 1 - diff
  have hd : diff < 2 ^ 128 := by dsimp [diff]; omega
  have hc : complement < 2 ^ 128 := by dsimp [complement]; omega
  have primeSize : 2^128 < p := by decide
  let τ : Assignment := fun w => if w < 579 then σ w else match w with
    | 1028 => σ 8
    | 1035 => σ 13
    | 1041 => 1
    | 1042 => ⟨diff, Nat.lt_trans hd primeSize⟩
    | 1043 => ⟨complement, Nat.lt_trans hc primeSize⟩
    | i => σ i
  refine ⟨τ,fun _ h => ite_eq_left h,rfl,rfl,rfl,?_⟩
  intro jk mem
  simp only [List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨_,rfl, trivial⟩
  · exact ⟨.blackBox (.range (.wit 1042) 128),rfl,(Sem.bitLength_le_iff _ _).mpr hd⟩
  · refine ⟨.assertZero ⟨[],[(p-1,1042),(p-1,1043)],2^128-1⟩,rfl,?_⟩
    change (0 + ((p-1)*diff + ((p-1)*complement + 0)) + (2^128-1)) % p = 0
    have sd := sub_mul_add diff (Nat.le_of_lt one_lt_p)
    have sc := sub_mul_add complement (Nat.le_of_lt one_lt_p)
    simp only [Nat.one_mul] at sd sc
    have balance : diff + complement = 2^128 - 1 := by dsimp [complement]; omega
    rw [show 0 + ((p-1)*diff + ((p-1)*complement+0)) + (2^128-1) = p*(diff+complement) by
      rw [Nat.mul_add]; omega, Nat.mul_mod_right]
  · exact ⟨.blackBox (.range (.wit 1043) 128),rfl,(Sem.bitLength_le_iff _ _).mpr hc⟩
  · refine ⟨.assertZero ⟨[],[(1,1028),(p-1,1035),(p-2^128,1041),(p-1,1042)],2^128⟩,rfl,?_⟩
    change (0 + (1*(σ 8).val + ((p-1)*(σ 13).val + ((p-2^128)*1 + ((p-1)*diff+0)))) + 2^128) % p = 0
    have sd := sub_mul_add diff (Nat.le_of_lt one_lt_p)
    have sc := sub_mul_add (σ 13).val (Nat.le_of_lt one_lt_p)
    simp only [Nat.one_mul] at sd sc
    have amount : (σ 8).val = (σ 13).val + diff := by dsimp [diff]; omega
    simp only [Nat.one_mul,Nat.mul_one,Nat.zero_add,Nat.add_zero]
    rw [show (σ 8).val + ((p-1)*(σ 13).val + (p-2^128 + (p-1)*diff)) + 2^128 =
      p * ((σ 13).val + diff + 1) by rw [Nat.mul_add, Nat.mul_add, Nat.mul_one]; omega, Nat.mul_mod_right]
  · exact constantGate τ 4 59 1041 1 rfl rfl

end unprocessed_deposit_refund.properties
