import crates.signal.proofs.property_3.Cast

/-! Strict comparison of the two residues. The zero high part and the bit
bound on the residual give a small, unwrapped equality of integers. -/
namespace RLN.Signal
open Acir Poseidon AcirLib.Shape AcirLib.Gadgets

def LessData (a b hi lo : F) : Prop :=
  lo.val < B ∧ field B + a = b + field B * hi + lo ∧ hi = 0

def Less (σ : Assignment) := LessData (σ 4430) (σ 4436) (σ 4441) (σ 4442)

theorem less_iff (σ : Assignment) : Holds .lower lessOps σ ↔ Less σ := by
  simp only [lessOps, Holds, OpHolds, BlackBox.holds, Input.eval, Sem.bitLength_le_iff, true_and,
    and_true, zero_iff, products, linear, field_one, field_zero, field_neg, neg_B]
  unfold Less LessData
  refine and_congr Iff.rfl (and_congr ?_ ?_) <;> grind

theorem counters_iff (σ : Assignment) :
    Counters σ ↔ Cast 2 4429 σ ∧ Cast 1 4435 σ ∧ Less σ := by
  rw [Counters, compareOps, holds_append, holds_append, cast_iff, cast_iff, less_iff, and_assoc]

theorem small_eq {a b d : F} (ha : a.val < B) (hb : b.val < B) (hd : d.val < B) :
    field B + a = b + d ↔ B + a.val = b.val + d.val := by
  have bound : 2*B < p := by decide
  have e : (field B).val = B := rfl
  rw [Fin.ext_iff, Fin.val_add, Fin.val_add, e,
    Nat.mod_eq_of_lt (by omega : B + a.val < p), Nat.mod_eq_of_lt (by omega : b.val + d.val < p)]

theorem less_sound {a b hi lo : F} (h : LessData a b hi lo) (ha : a.val < B) (hb : b.val < B) :
    a.val < b.val ∧ hi = 0 ∧ lo.val = B + a.val - b.val := by
  obtain ⟨hl, e, rfl⟩ := h
  have hs : field B + a = b + lo := by grind
  have := (small_eq ha hb hl).mp hs
  exact ⟨by omega, rfl, by omega⟩

structure CounterFacts (σ : Assignment) : Prop where
  idHigh : (σ 4429).val = (σ 2).val / B
  idLow : (σ 4430).val = (σ 2).val % B
  limitHigh : (σ 4435).val = (σ 1).val / B
  limitLow : (σ 4436).val = (σ 1).val % B
  order : (σ 2).val % B < (σ 1).val % B
  high : σ 4441 = 0
  low : (σ 4442).val = B + (σ 2).val % B - (σ 1).val % B

theorem counter_facts {σ : Assignment} (h : Counters σ) : CounterFacts σ := by
  obtain ⟨a,b,c⟩ := (counters_iff _).mp h
  obtain ⟨am,aq⟩ := cast_sound a
  obtain ⟨bm,bq⟩ := cast_sound b
  obtain ⟨ho,hh,hl⟩ := less_sound c a.2.1 b.2.1
  refine ⟨aq,am,bq,bm,?_,hh,?_⟩
  · rw [← am, ← bm]; exact ho
  · rw [← am, ← bm]; exact hl

end RLN.Signal
