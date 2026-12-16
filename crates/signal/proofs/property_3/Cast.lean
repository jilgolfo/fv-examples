import crates.signal.proofs.property_8.Run

/-! The two identical casts. Separate the integer range checks from the
field identities. The truncation theorem also handles the last, partial
interval of representatives modulo the field modulus. -/
namespace RLN.Signal
open Acir Poseidon AcirLib.Shape AcirLib.Gadgets

theorem neg_B : field (p-B) = -field B := by decide +kernel

theorem az_iff {s : Side} {σ : Assignment} {m : Products} {l : Terms} {c : Nat} :
    OpHolds s σ (az m l c) ↔ products σ m + linear σ l + field c = 0 :=
  opHolds_az.trans (zero_iff σ m l c)

def CastData (x q r t z f w : F) : Prop :=
  q.val < 2 ^ 222 ∧ r.val < B ∧ x = field B * q + r ∧ q + t = field K ∧
  t.val < 2 ^ 222 ∧ (field K-q)*z + f = 1 ∧ (field K-q)*f = 0 ∧
  w = (r + field C) * f ∧ w.val < B

def Cast (x q : Nat) (σ : Assignment) : Prop :=
  CastData (σ x) (σ q) (σ (q+1)) (σ (q+2)) (σ (q+3)) (σ (q+4)) (σ (q+5))

theorem cast_iff (x q : Nat) (σ : Assignment) :
    Holds .lower (castOps x q) σ ↔ Cast x q σ := by
  have ne : K ≠ 0 := by decide
  simp only [castOps, truncFieldWide, truncFieldCore, trunc, AcirLib.Gadgets.isZero, nz, ite_eq_right ne,
    List.cons_append, List.nil_append, Holds, opHolds_brillig, opHolds_rng, az_iff,
    products, linear, field_one, field_zero, field_neg, true_and, and_true]
  change ((σ q).val < 2^222 ∧ (σ (q+1)).val < B ∧
    0 + (1 * σ x + (field (p-B) * σ q + (-1 * σ (q+1) + 0))) + 0 = 0 ∧
    0 + (-1 * σ q + (-1 * σ (q+2) + 0)) + field K = 0 ∧
    (σ (q+2)).val < 2^222 ∧ _) ↔ _
  rw [neg_B]
  unfold Cast CastData
  refine and_congr Iff.rfl (and_congr Iff.rfl (and_congr ?_ (and_congr ?_
    (and_congr Iff.rfl (and_congr ?_ (and_congr ?_ (and_congr ?_ Iff.rfl)))))))
  all_goals grind

theorem cast_sound {x q : Nat} {σ : Assignment} (h : Cast x q σ) :
    (σ (q+1)).val = (σ x).val % B ∧ (σ q).val = (σ x).val / B := by
  have g := (cast_iff x q σ).mpr h
  unfold castOps at g
  exact truncFieldWide_spec (by decide +kernel) (by decide +kernel) (by decide)
    (by decide +kernel) (by decide +kernel) g

end RLN.Signal
