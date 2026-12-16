import crates.mid_price.proofs.satisfiability.theorem

open Lampe
namespace Ledger.mid_price
set_option maxHeartbeats 1500000

def S (a b c : U 64) (d : Bool) :=
  c.toNat = (a.toNat + b.toNat) / 2 ∧ d.toNat = (a.toNat + b.toNat) % 2

theorem exactMid (a b c : U 64) (d : Bool) :
    R a b c d ↔ S a b c d ∧ a.toNat + b.toNat < 2^64 := by
  rw [run, ← BitVec.toNat_inj]
  have h2 : (2 : U 64).toNat = 2 := rfl
  have hd : (if d then (1 : U 64) else 0).toNat = d.toNat := by cases d <;> rfl
  simp only [BitVec.toNat_add, BitVec.toNat_mul, h2, hd, S]
  constructor
  · rintro ⟨hl,hm,hr,h⟩
    rw [Nat.mod_eq_of_lt hl, Nat.mod_eq_of_lt hr, Nat.mod_eq_of_lt hm] at h
    have hbit : d.toNat ≤ 1 := by cases d <;> decide
    omega
  · rintro ⟨⟨hc,ho⟩,hl⟩
    have hm : 2*c.toNat < 2^64 := by omega
    rw [Nat.mod_eq_of_lt hm]
    omega

theorem validOverflow : S 9223372036854775808 9223372036854775808 9223372036854775808 false ∧
    ¬ R 9223372036854775808 9223372036854775808 9223372036854775808 false := by
  rw [exactMid]
  unfold S
  decide

end Ledger.mid_price
