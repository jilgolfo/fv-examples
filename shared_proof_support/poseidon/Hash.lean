import shared_proof_support.poseidon.Circuit

/-! Interface between a checked block and the assignment of the enclosing circuit. -/
namespace RLN.Poseidon

def Same (n : Nat) (τ υ : Env) := ∀ i, i < n → τ i = υ i

structure Hash where
  arity : Nat
  size : Nat
  es : List Acir.Expr
  result : Env → F
  wires : Env → Env
  bounds : arity < size
  depends : ∀ τ υ, Same arity τ υ → wires τ = wires υ
  init : ∀ τ, Same arity τ (wires τ)
  final : ∀ τ, wires τ (size-1) = result τ
  spec : ∀ τ, Satisfies τ es ↔ Same size τ (wires τ)

theorem Hash.output (b : Hash) (τ : Env) (h : Satisfies τ b.es) :
    τ (b.size-1) = b.result τ :=
  ((b.spec τ).mp h _ (Nat.sub_lt (by have := b.bounds; omega) (by decide))).trans (b.final τ)

abbrev Args := F × F × F
def environment (P : Plan) (a : Args) := P.env a.1 a.2.1 a.2.2
def compute (P : Plan) (a : Args) : F := P.eval a.1 a.2.1 a.2.2
def interpret (P : Plan) (a : Args) (l : Labels) : Env := fun i => (l i).eval P (environment P a)

theorem input_slot (P : Plan) (a : Args) (i : Nat) (hi : i < 4) :
    (Tag.aff (single i)).eval P (environment P a) = inputs a.1 a.2.1 a.2.2 i := by
  change value (P.env _ _ _) (single i) = _
  rw [value_single, Plan.env_input _ _ _ _ _ hi]
  grind

/-- Turn a verified list of equations into an input/output theorem and an assignment. -/
def Hash.fromBlock (n size : Nat) (P : Plan) (b : Block) (a : Env → Args) (k : Nat)
    (out : Env → F) (bounds : n < size) (ord : ordered 4 P.rows) (ok : b.ok P)
    (hs : b.start.length = n) (he : b.size = size)
    (hf : b.labels (size-1) = .result k)
    (dep : ∀ τ υ, Same n τ υ → a τ = a υ)
    (hin : ∀ τ, Same n τ (interpret P (a τ) b.labels))
    (hout : ∀ τ, compute P (a τ) + field k = out τ) : Hash where
  arity := n
  size := size
  es := b.es
  result := out
  wires τ := interpret P (a τ) b.labels
  bounds := bounds
  depends := by intro τ υ h; rw [dep τ υ h]
  init := hin
  final := by
    intro τ
    unfold interpret
    rw [hf]
    change value (environment P (a τ)) (plus P.result (constant k)) = _
    rw [value_plus]
    unfold environment
    rw [value_constant (Plan.correct ord _ _ _)]
    exact hout τ
  spec := by
    intro τ
    have h := hin τ
    rw [← hs] at h
    rw [← he]
    exact Block.iff (Plan.correct ord _ _ _) ok h

end RLN.Poseidon
