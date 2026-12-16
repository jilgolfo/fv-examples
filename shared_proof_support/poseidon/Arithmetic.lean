import shared_proof_support.poseidon.Equations
import Acir.Semantics

/-! Arithmetic of an ACIR constraint with one output wire. -/
namespace RLN.Poseidon

open Acir

theorem field_add (a b : Nat) : field (a + b) = field a + field b := by
  apply Fin.ext
  exact Nat.add_mod a b p

theorem field_mul (a b : Nat) : field (a * b) = field a * field b := by
  apply Fin.ext
  exact Nat.mul_mod a b p

@[simp] theorem field_val (a : F) : field a.val = a := by
  apply Fin.ext
  exact Nat.mod_eq_of_lt a.isLt

@[simp] theorem field_zero : field 0 = 0 := rfl
@[simp] theorem field_one : field 1 = 1 := rfl
@[simp] theorem field_neg : field (p-1) = -1 := by decide +kernel
@[simp] theorem field_mod (n : Nat) : field (n % p) = field n := by
  apply Fin.ext
  exact Nat.mod_mod _ _

abbrev Products := List (Nat × Nat × Nat)
abbrev Terms := List (Nat × Nat)

def products (τ : Env) : Products → F
  | [] => 0
  | (c,i,j) :: ts => field c * τ i * τ j + products τ ts

def linear (τ : Env) : Terms → F
  | [] => 0
  | (c,i) :: ts => field c * τ i + linear τ ts

theorem products_eval (τ : Env) (ts : Products) :
    field (ts.map (fun t => t.1 * (τ t.2.1).val * (τ t.2.2).val)).sum = products τ ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    rcases t with ⟨c,i,j⟩
    rw [List.map_cons, List.sum_cons, field_add, ih]
    simp only [field_mul, field_val, products]

theorem linear_eval (τ : Env) (ts : Terms) :
    field (ts.map (fun t => t.1 * (τ t.2).val)).sum = linear τ ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    rcases t with ⟨c,i⟩
    rw [List.map_cons, List.sum_cons, field_add, ih]
    simp only [field_mul, field_val, linear]

theorem zero_iff (τ : Env) (m : Products) (l : Terms) (c : Nat) :
    Expr.eval τ ⟨m,l,c⟩ = 0 ↔ products τ m + linear τ l + field c = 0 := by
  have E : field (Expr.eval τ ⟨m,l,c⟩) = products τ m + linear τ l + field c := by
    simp only [Expr.eval, field_mod, field_add, products_eval, linear_eval]
  rw [← E]
  have h : Expr.eval τ ⟨m,l,c⟩ < p := Nat.mod_lt _ (by decide)
  constructor
  · intro h0; rw [h0]; rfl
  · intro h0
    have e := congrArg Fin.val h0
    change Expr.eval τ ⟨m,l,c⟩ % p = 0 at e
    rwa [Nat.mod_eq_of_lt h] at e

theorem linear_append (τ : Env) (l r : Terms) :
    linear τ (l ++ r) = linear τ l + linear τ r := by
  induction l with
  | nil => simp [linear]
  | cons t l ih =>
    rcases t with ⟨a,i⟩
    simp only [List.cons_append, linear, ih]
    grind

/-- Some constraints put the output before all other linear terms.
A positive output coefficient means the other terms must be negated. -/
def equation (q : Nat) (m : Products) (l : Terms) (c : Nat) (last pos : Bool) : Expr :=
  let dst := (if pos then 1 else p-1, q)
  ⟨m, if last then l ++ [dst] else dst :: l, c⟩

def solve (τ : Env) (m : Products) (l : Terms) (c : Nat) (pos : Bool) : F :=
  let v := products τ m + linear τ l + field c
  if pos then -v else v

theorem equation_iff (τ : Env) (q : Nat) (m : Products) (l : Terms) (c : Nat) (last pos : Bool) :
    (equation q m l c last pos).eval τ = 0 ↔ τ q = solve τ m l c pos := by
  cases last <;> cases pos <;>
    simp only [equation, Bool.false_eq_true, ↓reduceIte, zero_iff, linear_append, linear,
      field_one, field_neg, solve] <;> grind

end RLN.Poseidon
