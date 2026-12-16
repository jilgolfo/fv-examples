import crates.signal.proofs.property_8.Program

/-! Equality to one produces the selector. The two memory operations read
complementary positions of a fresh two-element array. -/
namespace RLN.Signal
open Acir Poseidon

def Test (d z f : F) := (d - 1) * z + f = 1 ∧ (d - 1) * f = 0

def Read (a b i v : F) := (i = 0 ∧ v = a) ∨ (i = 1 ∧ v = b)

def Branch (a b f l g r : F) := Read a b f l ∧ f + g = 1 ∧ Read a b g r

def Hint (i : Nat) (σ : Assignment) := Test (σ (19+i)) (σ (invWire i)) (σ (flag i))

def PairRead (i : Nat) (σ : Assignment) :=
  Branch (σ (node i)) (σ (3+i)) (σ (flag i)) (σ (left i)) (σ (other i)) (σ (right i))

def Choice (i : Nat) (σ : Assignment) := Hint i σ ∧ PairRead i σ

theorem read_iff (a b i v : F) :
    [a.val,b.val][i.val]? = some v.val ↔ Read a b i v := by
  rcases i with ⟨i,hi⟩
  have one : (1 : F).val = 1 := rfl
  have zero : (0 : F).val = 0 := rfl
  simp only [Read, Fin.ext_iff, one, zero]
  cases i with
  | zero => simp [eq_comm]
  | succ i =>
    cases i with
    | zero => simp [eq_comm]
    | succ i => simp

theorem assert_run {s P σ mem e rest} :
    Run s P σ mem (.assertZero e :: rest) ↔ e.eval σ = 0 ∧ Run s P σ mem rest := by
  constructor
  · intro h; cases h with | assertZero a b => exact ⟨a,b⟩
  · exact fun ⟨a,b⟩ => .assertZero a b

theorem hint_run {s P σ mem} (i : Nat) (rest : List Opcode) :
    Run s P σ mem (hints i ++ rest) ↔ Hint i σ ∧ Run s P σ mem rest := by
  simp only [hints, List.cons_append, List.nil_append]
  have drop : ∀ id ins outs pred tail,
      Run s P σ mem (.brilligCall id ins outs pred :: tail) ↔ Run s P σ mem tail := by
    intro id ins outs pred tail
    constructor
    · intro h; cases h; assumption
    · exact Run.brilligCall
  rw [drop, assert_run, assert_run, zero_iff, zero_iff]
  simp only [Hint, Test, products, linear, field_one, field_zero, field_neg]
  grind

def afterRead (mem : Mem) (i : Nat) (σ : Assignment) :=
  mem.set i [(σ (node i)).val, (σ (3+i)).val]

theorem reads_run {s P σ mem} (i : Nat) (rest : List Opcode) :
    Run s P σ mem (reads i ++ rest) ↔ PairRead i σ ∧ Run s P σ (afterRead mem i σ) rest := by
  have get : (afterRead mem i σ).get i = some [(σ (node i)).val, (σ (3+i)).val] := by
    simp [afterRead, Mem.set, Mem.get]
  have init : ∀ tail, Run s P σ mem (.memoryInit i [node i,3+i] .memory :: tail) ↔
      Run s P σ (afterRead mem i σ) tail := by
    intro tail
    constructor
    · intro h; cases h; assumption
    · intro h; apply Run.memoryInit; exact h
  have read : ∀ idx w tail, Run s P σ (afterRead mem i σ) (.memoryOp i false idx w :: tail) ↔
      Read (σ (node i)) (σ (3+i)) (σ idx) (σ w) ∧ Run s P σ (afterRead mem i σ) tail := by
    intro idx w tail
    rw [← read_iff]
    constructor
    · intro h
      cases h with
      | memoryRead m eq h =>
        rw [get] at m
        cases m
        exact ⟨eq,h⟩
    · exact fun ⟨eq,h⟩ => .memoryRead get eq h
  simp only [reads, List.cons_append, List.nil_append, init, read, assert_run, zero_iff,
    products, linear, field_neg, field_one, PairRead, Branch]
  grind

theorem selection {d z f a b l g r : F} (h : Test d z f) (hr : Branch a b f l g r) :
    (d = 1 ∧ f = 1 ∧ g = 0 ∧ l = b ∧ r = a) ∨
    (d ≠ 1 ∧ f = 0 ∧ g = 1 ∧ l = a ∧ r = b) := by
  unfold Test at h
  unfold Branch Read at hr
  have ne : (1 : F) ≠ 0 := by decide
  grind

theorem Choice.selected {σ : Assignment} {i : Nat} (h : Choice i σ) :
    (σ (19+i) = 1 ∧ σ (flag i) = 1 ∧ σ (other i) = 0 ∧
      σ (left i) = σ (3+i) ∧ σ (right i) = σ (node i)) ∨
    (σ (19+i) ≠ 1 ∧ σ (flag i) = 0 ∧ σ (other i) = 1 ∧
      σ (left i) = σ (node i) ∧ σ (right i) = σ (3+i)) :=
  selection h.1 h.2

end RLN.Signal
