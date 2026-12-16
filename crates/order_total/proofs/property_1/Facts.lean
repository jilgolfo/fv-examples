import crates.order_total.proofs.satisfiability.theorem

open Lampe
namespace Ledger.order_total
set_option maxHeartbeats 1500000

def S (a b : U 32) (c : U 64) := c.toNat = a.toNat * b.toNat

theorem exactPrice (a b : U 32) (c : U 64) : R a b c ↔ S a b c := by
  have ha : a.toNat < 2^64 := by omega
  have hb : b.toNat < 2^64 := by omega
  have hab : a.toNat * b.toNat < 2^64 := by
    have h := Nat.mul_lt_mul_of_lt_of_lt a.isLt b.isLt
    exact h
  rw [run, ← BitVec.toNat_inj, BitVec.toNat_mul]
  simp only [BitVec.zeroExtend, BitVec.toNat_setWidth, Nat.mod_eq_of_lt ha,
    Nat.mod_eq_of_lt hb, Nat.mod_eq_of_lt hab, hab, true_and, S]

end Ledger.order_total
