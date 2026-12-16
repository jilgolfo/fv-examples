import shared_proof_support.poseidon.Arithmetic

/-!
Symbolic annotations for local hash wires. A linear term can use a reference
row, a computed affine form, or the result shifted by a public constant.
A product can contribute a fifth power only if its operands are the row and
the fourth power of that very same row.
-/
namespace RLN.Poseidon

def constant (n : Nat) : Form := if n = 0 then [] else single 0 (field n)

theorem value_constant {P : Plan} {ρ : Env} (h : Correct P ρ) (n : Nat) :
    value ρ (constant n) = field n := by
  unfold constant
  split
  · subst n; rfl
  · rw [value_single, h.unit]; grind

inductive Tag
  | aff (a : Form)
  | base (i : Nat)
  | sq (i : Nat)
  | four (i : Nat)
  | result (offset : Nat)
  deriving DecidableEq

def Tag.form (P : Plan) : Tag → Form
  | .aff a => a
  | .base i => P.base i
  | .result k => plus P.result (constant k)
  | _ => []

def Tag.isLinear : Tag → Bool
  | .sq _ | .four _ => false
  | _ => true

def Tag.eval (P : Plan) (ρ : Env) : Tag → F
  | .sq i => let x := value ρ (P.base i); x*x
  | .four i => let x := value ρ (P.base i); (x*x)*(x*x)
  | t => value ρ (t.form P)

theorem Tag.eval_linear (P : Plan) (ρ : Env) {t : Tag} (h : t.isLinear) :
    t.eval P ρ = value ρ (t.form P) := by
  cases t <;> first | rfl | contradiction

abbrev Labels := Nat → Tag
def Matches (τ : Env) (P : Plan) (ρ : Env) (T : Labels) (q : Nat) : Prop :=
  ∀ i, i < q → τ i = (T i).eval P ρ

def termsOk (T : Labels) (q : Nat) (l : Terms) := l.all fun t => t.2 < q && (T t.2).isLinear

def symTerms (P : Plan) (T : Labels) : Terms → Form
  | [] => []
  | (a,i) :: l => plus (scale (field a) ((T i).form P)) (symTerms P T l)

theorem terms_correct {τ ρ : Env} {T : Labels} {q : Nat} {P : Plan}
    (prior : Matches τ P ρ T q) {l : Terms} (h : termsOk T q l) :
    linear τ l = value ρ (symTerms P T l) := by
  induction l with
  | nil => rfl
  | cons t l ih =>
    rcases t with ⟨a,i⟩
    simp only [termsOk, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at h
    rw [linear, symTerms, value_plus, value_scale, prior i h.1.1, Tag.eval_linear _ _ h.1.2,
        ih h.2]

def Tag.powerOk (P : Plan) : Tag → Tag → Bool
  | .base i, .four j => (i == j) && i < P.rows.length
  | _, _ => false

def Tag.slot : Tag → Nat
  | .base i => 4 + i
  | _ => 0

theorem Tag.power_correct {P : Plan} {ρ : Env} {a b : Tag} (hρ : Correct P ρ)
    (h : a.powerOk P b) :
    a.eval P ρ * b.eval P ρ = ρ a.slot := by
  cases a <;> cases b <;> try contradiction
  simp only [powerOk, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at h
  rcases h with ⟨rfl, hi⟩
  exact (hρ.power _ hi).symm

def productsOk (P : Plan) (T : Labels) (q : Nat) (m : Products) :=
  m.all fun t => t.2.1 < q && t.2.2 < q && (T t.2.1).powerOk P (T t.2.2)

def symProducts (T : Labels) : Products → Form
  | [] => []
  | (a,i,_) :: m => insert (T i).slot (field a) (symProducts T m)

theorem products_correct {τ ρ : Env} {T : Labels} {q : Nat} {P : Plan}
    (hρ : Correct P ρ) (prior : Matches τ P ρ T q) {m : Products} (h : productsOk P T q m) :
    products τ m = value ρ (symProducts T m) := by
  induction m with
  | nil => rfl
  | cons t m ih =>
    rcases t with ⟨a,i,j⟩
    simp only [productsOk, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at h
    rw [products, symProducts, value_insert, prior i h.1.1.1, prior j h.1.1.2, ih h.2]
    have hp := Tag.power_correct hρ h.1.2
    rw [← hp]
    grind

def normalized (P : Plan) (T : Labels) (m : Products) (l : Terms) (c : Nat)
    (pos : Bool) : Form :=
  let v := plus (symProducts T m) (plus (symTerms P T l) (constant c))
  if pos then scale (-1) v else v

theorem normalized_correct {τ ρ : Env} {T : Labels} {q : Nat} {P : Plan}
    (hρ : Correct P ρ) (prior : Matches τ P ρ T q) {m : Products} {l : Terms}
    (hm : productsOk P T q m) (hl : termsOk T q l) (c : Nat) (pos : Bool) :
    solve τ m l c pos = value ρ (normalized P T m l c pos) := by
  cases pos <;>
    simp only [solve, normalized, Bool.false_eq_true, ↓reduceIte, value_scale, value_plus,
      value_constant hρ, products_correct hρ prior hm, terms_correct prior hl] <;> grind

end RLN.Poseidon
