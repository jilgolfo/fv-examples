import crates.price_band.proofs.property_1.Lookup

open Lampe OrderBand
namespace Price

set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
variable (p : Lampe.Prime) (r a k v d m s : U 32)

theorem run (final : State p) :
    Omni p «price_band-0.0.0».env (∅ : State p)
      («price_band-0.0.0::main».call h![] h![r,a,k,v,d,m,s]) (fun z => z = some (final, ())) ↔
    a.toNat ≤ 10000 ∧ m.toNat < 10000 ∧
    r.toNat * a.toNat = d.toNat * 10000 + m.toNat ∧
    d.toNat ≤ r.toNat ∧ r.toNat - d.toNat ≤ v.toNat ∧ v.toNat < r.toNat + d.toNat ∧
    v.toNat = s.toNat * k.toNat ∧ (∅ : State p) = final := by
  rw [lookup]
  reduceBody
  simp only [true_and, decide_eq_true_eq, Option.some.injEq, Prod.mk.injEq, and_true]
  have widen (b : U 32) : (b.zeroExtend 64).toNat = b.toNat :=
    BitVec.toNat_setWidth_of_le (by decide)
  have product (b c : U 32) : b.toNat * c.toNat < 2 ^ 64 :=
    by simpa only [← pow_add] using Nat.mul_lt_mul_of_lt_of_lt b.isLt c.isLt
  have scale : d.toNat * 10000 < 2 ^ 64 := by omega
  have total : d.toNat * 10000 + m.toNat < 2 ^ 64 := by
    clear scale
    omega
  have sum : r.toNat + d.toNat < 2 ^ 64 := by omega
  have small : ((↑(10000 : Int)) : U 32).toNat = 10000 := by decide
  have big : ((↑(10000 : Int)) : U 64).toNat = 10000 := by decide
  simp only [BitVec.le_def, BitVec.lt_def, ← BitVec.toNat_inj, BitVec.toNat_add,
    BitVec.toNat_mul, widen, small, big, Nat.mod_eq_of_lt scale, Nat.mod_eq_of_lt total,
    Nat.mod_eq_of_lt sum, Nat.mod_eq_of_lt (product r a), Nat.mod_eq_of_lt (product s k),
    product, scale, total, sum, true_and]
  by_cases h : d ≤ r
  · rw [BitVec.toNat_sub_of_le h]
  · have hn := mt BitVec.le_def.mpr h
    simp [hn]

theorem accepted : R p r a k v d m s ↔
    a.toNat ≤ 10000 ∧ m.toNat < 10000 ∧
    r.toNat * a.toNat = d.toNat * 10000 + m.toNat ∧
    d.toNat ≤ r.toNat ∧ r.toNat - d.toNat ≤ v.toNat ∧ v.toNat < r.toNat + d.toNat ∧
    v.toNat = s.toNat * k.toNat := by
  simp [R, run]

/-- Intended relation. Helpers are the user-supplied ABI values. -/
def S : Prop :=
  a.toNat ≤ 10000 ∧ m.toNat < 10000 ∧
  r.toNat * a.toNat = d.toNat * 10000 + m.toNat ∧
  10000 * r.toNat < 10000 * v.toNat + r.toNat * a.toNat ∧
  10000 * v.toNat < 10000 * r.toNat + r.toNat * a.toNat ∧
  0 < k.toNat ∧ v.toNat = s.toNat * k.toNat

theorem honest : S 10000 100 5 10050 100 0 2010 := by
  unfold S
  decide

end Price
