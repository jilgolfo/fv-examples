import crates.signal.proofs.property_16.Units
import crates.signal.proofs.property_5.Comparison

/-! Construct a valid wide decomposition even in the final, incomplete
interval of the scalar field. All high parts and remainders are canonical. -/
namespace RLN.Signal
open Acir Poseidon

theorem field_repr {x : Nat} (h : x < p) : (field x).val = x := Nat.mod_eq_of_lt h

theorem top_guard (t r : F) (last : t = 0 → r.val + C < B) :
    ∃ z f w : F, t*z + f = 1 ∧ t*f = 0 ∧ w = (r+field C)*f ∧ w.val < B := by
  by_cases zero : t = 0
  · have limit := last zero
    subst t
    refine ⟨0, 1, r + field C, rfl, rfl, ?_, ?_⟩
    · grind
    · rw [Fin.val_add, field_repr (by decide : C < p)]
      exact Nat.lt_of_le_of_lt (Nat.mod_le _ _) limit
  · obtain ⟨z,hz⟩ := inverse_exists t zero
    refine ⟨z, 0, 0, ?_, ?_, ?_, by decide⟩
    · rw [hz]; rfl
    · grind
    · grind

theorem last_remainder (x : F) (h : x.val / B = K) : x.val % B + C < B := by
  have div := Nat.mod_add_div x.val B
  rw [h] at div
  have hi := x.isLt
  have e : B * K + (B-C) = p := by decide +kernel
  have c : C < B := by decide
  omega

theorem decompose (x : F) :
    ∃ q r t z f w, CastData x q r t z f w ∧ r.val = x.val % B := by
  let q := x.val / B
  let r := x.val % B
  have klt : K < 2 ^ 222 := by decide
  have small : 2 ^ 222 < p := by decide
  have bp : B < p := by decide
  have qk : q ≤ K := Nat.div_le_div_right (Nat.le_of_lt x.isLt)
  have rb : r < B := Nat.mod_lt _ (by decide)
  have fq : (field q).val = q := field_repr (by omega)
  have fr : (field r).val = r := field_repr (by omega)
  have ft : (field (K-q)).val = K-q := field_repr (by omega)
  have sum : field q + field (K-q) = field K := by
    rw [← field_add, Nat.add_sub_of_le qk]
  have original : x = field B * field q + field r := by
    rw [← field_mul, ← field_add, Nat.add_comm, Nat.mod_add_div, field_val]
  have last : field K - field q = 0 → (field r).val + C < B := by
    intro ht
    have eq : field K = field q := by grind
    have e := congrArg Fin.val eq
    rw [field_repr (by omega : K < p), fq] at e
    rw [fr]
    exact last_remainder x e.symm
  obtain ⟨z,f,w,guard⟩ := top_guard _ _ last
  refine ⟨field q, field r, field (K-q), z, f, w, ?_, fr⟩
  exact ⟨by omega, by omega, original, sum, by omega, guard⟩

theorem small_comparison (a b : F) (ha : a.val < B) (hb : b.val < B) (ho : a.val < b.val) :
    LessData a b 0 (field (B + a.val - b.val)) := by
  have h : B + a.val - b.val < B := by omega
  have d := field_repr (Nat.lt_trans h (by decide : B < p))
  have dl : (field (B+a.val-b.val)).val < B := by rw [d]; exact h
  have eq := (small_eq ha hb dl).mpr (by omega)
  exact ⟨dl, by grind, rfl⟩

end RLN.Signal
