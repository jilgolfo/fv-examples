import crates.pool_fee.proofs.satisfiability.theorem

open Lampe
namespace Ledger.pool_fee
set_option maxHeartbeats 1500000

def S (a b c d : U 64) :=
  b.toNat ≤ 10000 ∧ c.toNat = a.toNat*b.toNat / 10000 ∧ d.toNat = a.toNat*b.toNat % 10000

theorem noWrap (a b c d : U 64) :
    (a.toNat : F) * b.toNat = (c.toNat : F) * 10000 + d.toNat ↔
    a.toNat*b.toNat = c.toNat*10000 + d.toNat := by
  have big : 2^128 < p.natVal := by decide
  have hl : a.toNat*b.toNat < p.natVal :=
    lt_trans (Nat.mul_lt_mul_of_lt_of_lt a.isLt b.isLt) big
  have hr : c.toNat*10000 + d.toNat < p.natVal := by omega
  have h : ((10000 : Nat) : F) = 10000 := by decide
  rw [← h, ← Nat.cast_mul, ← Nat.cast_mul, ← Nat.cast_add]
  rw [ZMod.natCast_eq_natCast_iff]
  unfold Nat.ModEq
  rw [Nat.mod_eq_of_lt hl, Nat.mod_eq_of_lt hr]

theorem exactFee (a b c d : U 64) : R a b c d ↔ S a b c d := by
  rw [run, noWrap, BitVec.le_def, BitVec.lt_def]
  change (b.toNat ≤ 10000 ∧ d.toNat < 10000 ∧ _) ↔ _
  unfold S
  omega

end Ledger.pool_fee
