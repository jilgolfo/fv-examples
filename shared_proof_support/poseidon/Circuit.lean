import shared_proof_support.poseidon.Symbols

/-!
A checkable description of the arithmetic at a hash call. Each step describes
one ACIR equation, including the output coefficient and the order of terms.
The checker verifies its proposed symbolic result using only earlier wires.
-/
namespace RLN.Poseidon

open Acir

inductive Gate
  | first (i x k : Nat)
  | sq (i x : Nat)
  | four (i x : Nat)
  | sum (out : Tag) (m : Products) (l : Terms) (c : Nat) (last pos : Bool)

def Gate.tag : Gate → Tag
  | .first i _ _ | .sq i _ => .sq i
  | .four i _ => .four i
  | .sum out .. => out

def Gate.expr (q : Nat) : Gate → Expr
  | .first _ x k => equation q [(1,x,x)] [((2*k)%p,x)] ((k*k)%p) true false
  | .sq _ x | .four _ x => equation q [(1,x,x)] [] 0 false false
  | .sum _ m l c last pos => equation q m l c last pos

def Gate.ok (P : Plan) (T : Labels) (q : Nat) : Gate → Bool
  | .first i x k =>
    decide (x < q) && decide (T x = .aff (single (i+1))) &&
    decide (P.base i = plus (single (i+1)) (constant k))
  | .sq i x => decide (x < q) && decide (T x = .base i)
  | .four i x => decide (x < q) && decide (T x = .sq i)
  | .sum out m l c _ pos =>
    out.isLinear && productsOk P T q m && termsOk T q l &&
    decide (normalized P T m l c pos = out.form P)

theorem Gate.correct {P : Plan} {T : Labels} {q : Nat} {ρ τ : Env}
    (hρ : Correct P ρ) (prior : Matches τ P ρ T q) {g : Gate} (h : g.ok P T q) :
    (g.expr q).eval τ = 0 ↔ τ q = g.tag.eval P ρ := by
  cases g with
  | first i x k =>
    simp only [ok, Bool.and_eq_true, decide_eq_true_eq] at h
    rw [expr, equation_iff]
    have hx := prior x h.1.1
    rw [h.1.2] at hx
    simp only [solve, Bool.false_eq_true, ↓reduceIte, products, linear, field_mod, field_one,
      field_mul, hx, tag, Tag.eval, Tag.form, h.2, value_plus, value_single, value_constant hρ]
    have h2 : field 2 = 1 + 1 := rfl
    rw [h2]
    grind
  | sq i x =>
    simp only [ok, Bool.and_eq_true, decide_eq_true_eq] at h
    rw [expr, equation_iff]
    simp only [solve, Bool.false_eq_true, ↓reduceIte, products, linear, field_zero, field_one,
      prior x h.1, h.2, tag, Tag.eval, Tag.form]
    grind
  | four i x =>
    simp only [ok, Bool.and_eq_true, decide_eq_true_eq] at h
    rw [expr, equation_iff]
    simp only [solve, Bool.false_eq_true, ↓reduceIte, products, linear, field_zero, field_one,
      prior x h.1, h.2, tag, Tag.eval]
    grind
  | sum out m l c last pos =>
    simp only [ok, Bool.and_eq_true, decide_eq_true_eq] at h
    rw [expr, equation_iff, normalized_correct hρ prior h.1.1.2 h.1.2, h.2, tag,
        Tag.eval_linear _ _ h.1.1.1]

def equations (q : Nat) : List Gate → List Expr
  | [] => []
  | g :: gs => g.expr q :: equations (q+1) gs

def check (P : Plan) (T : Labels) (q : Nat) : List Gate → Bool
  | [] => true
  | g :: gs => decide (T q = g.tag) && g.ok P T q && check P T (q+1) gs

def Satisfies (τ : Env) (es : List Expr) := ∀ e ∈ es, e.eval τ = 0

theorem checked_iff {P : Plan} {T : Labels} {ρ τ : Env} (hρ : Correct P ρ)
    {q : Nat} {gs : List Gate} (h : check P T q gs) (prior : Matches τ P ρ T q) :
    Satisfies τ (equations q gs) ↔ Matches τ P ρ T (q + gs.length) := by
  induction gs generalizing q with
  | nil => simp [Satisfies, equations, prior]
  | cons g gs ih =>
    simp only [check, Bool.and_eq_true, decide_eq_true_eq] at h
    have e : Satisfies τ (equations q (g :: gs)) ↔
        (g.expr q).eval τ = 0 ∧ Satisfies τ (equations (q+1) gs) := by
      simp [equations, Satisfies]
    rw [e, Gate.correct hρ prior h.1.2, ← h.1.1, List.length_cons,
      show q+(gs.length+1) = q+1+gs.length by omega]
    constructor
    · rintro ⟨eq,rest⟩
      apply (ih h.2 _).mp rest
      intro i hi
      by_cases hq : i = q
      · exact hq ▸ eq
      · exact prior i (by omega)
    · intro all
      exact ⟨all q (by omega), (ih h.2 (fun i hi => all i (by omega))).mpr all⟩

structure Block where
  start : List Tag
  gates : List Gate

def Block.labels (b : Block) : Labels :=
  fun i => (b.start ++ b.gates.map Gate.tag).getD i (.aff [])
def Block.size (b : Block) := b.start.length + b.gates.length
def Block.es (b : Block) := equations b.start.length b.gates

def Block.ok (b : Block) (P : Plan) := check P b.labels b.start.length b.gates

theorem Block.iff {P : Plan} {b : Block} {ρ τ : Env} (hρ : Correct P ρ) (h : b.ok P)
    (start : Matches τ P ρ b.labels b.start.length) :
    Satisfies τ b.es ↔ Matches τ P ρ b.labels b.size :=
  checked_iff hρ h start

end RLN.Poseidon
