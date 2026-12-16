import shared_proof_support.poseidon.Hash
import shared_proof_support.poseidon.Ordered
import shared_proof_support.poseidon.Unary
import shared_proof_support.poseidon.Pair
import shared_proof_support.poseidon.Leaf
import shared_proof_support.poseidon.Slope

/-!
Input and output conventions for each hash call. At the join between the
identity and rate hashes the compiler has already added the first constant.
-/
namespace RLN.Poseidon

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def offset : Nat := 0xf1445235f2148c5986587169fc1bcd887b08d4d00868df5696fff40956e864

theorem first_operand : binary.base 0 = plus (single 1) (constant offset) := by
  decide +kernel

theorem shifted_input (a b : F) :
    (Tag.base 0).eval binary (environment binary (a - field offset, b, 0)) = a := by
  change value (binary.env (a - field offset) b 0) (binary.base 0) = a
  rw [first_operand, value_plus, value_constant (Plan.correct binary_ordered _ _ _),
      value_single, Plan.env_input _ _ _ _ _ (by decide : 1 < 4)]
  change 1 * (a - field offset) + field offset = a
  grind

theorem init_one (l : Labels) (h : l 0 = .aff (single 1)) (τ : Env) :
    Same 1 τ (interpret unary (τ 0, 0, 0) l) := by
  intro i hi
  have : i = 0 := by omega
  subst i
  unfold interpret
  rw [h, input_slot _ _ _ (by decide)]
  rfl

theorem init_two (l : Labels) (h : l 0 = .aff (single 1)) (g : l 1 = .aff (single 2))
    (τ : Env) : Same 2 τ (interpret binary (τ 0, τ 1, 0) l) := by
  intro i hi
  unfold interpret
  have : i = 0 ∨ i = 1 := by omega
  rcases this with rfl | rfl
  · rw [h, input_slot _ _ _ (by decide)]; rfl
  · rw [g, input_slot _ _ _ (by decide)]; rfl

theorem add_zero_field (x : F) : x + field 0 = x := by rw [field_zero]; grind

def commitHash : Hash := Hash.fromBlock 1 331 unary commitBlock
  (fun τ => (τ 0, 0, 0)) 0 (fun τ => H1 (τ 0))
  (by decide) unary_ordered commitBlock_ok rfl commitBlock_size rfl
  (by intro τ υ h; rw [h 0 (by decide)]) (init_one _ rfl)
  (fun _ => add_zero_field _)

def identityHash : Hash := Hash.fromBlock 1 331 unary identityBlock
  (fun τ => (τ 0, 0, 0)) offset (fun τ => H1 (τ 0) + field offset)
  (by decide) unary_ordered identityBlock_ok rfl identityBlock_size rfl
  (by intro τ υ h; rw [h 0 (by decide)]) (init_one _ rfl) (fun _ => rfl)

def leafHash : Hash := Hash.fromBlock 2 319 binary leafBlock
  (fun τ => (τ 0 - field offset, τ 1, 0)) 0 (fun τ => H2 (τ 0 - field offset) (τ 1))
  (by decide) binary_ordered leafBlock_ok rfl leafBlock_size rfl
  (by intro τ υ h; rw [h 0 (by decide), h 1 (by decide)])
  (by
    intro τ i hi
    have : i = 0 ∨ i = 1 := by omega
    rcases this with rfl | rfl
    · exact (shifted_input _ _).symm
    · exact (input_slot binary (τ 0 - field offset, τ 1, 0) 2 (by decide)).symm)
  (fun _ => add_zero_field _)

def pairHash : Hash := Hash.fromBlock 2 320 binary pairBlock
  (fun τ => (τ 0, τ 1, 0)) 0 (fun τ => H2 (τ 0) (τ 1))
  (by decide) binary_ordered pairBlock_ok rfl pairBlock_size rfl
  (by intro τ υ h; rw [h 0 (by decide), h 1 (by decide)])
  (init_two _ rfl rfl) (fun _ => add_zero_field _)

def rootHash : Hash := Hash.fromBlock 2 320 binary rootBlock
  (fun τ => (τ 0, τ 1, 0)) 0 (fun τ => H2 (τ 0) (τ 1))
  (by decide) binary_ordered rootBlock_ok rfl rootBlock_size rfl
  (by intro τ υ h; rw [h 0 (by decide), h 1 (by decide)])
  (init_two _ rfl rfl) (fun _ => add_zero_field _)

def slopeHash : Hash := Hash.fromBlock 3 348 ternary slopeBlock
  (fun τ => (τ 0, τ 1, τ 2)) 0 (fun τ => H3 (τ 0) (τ 1) (τ 2))
  (by decide) ternary_ordered slopeBlock_ok rfl slopeBlock_size rfl
  (by intro τ υ h; rw [h 0 (by decide), h 1 (by decide), h 2 (by decide)])
  (by
    intro τ i hi
    have : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    rcases this with rfl | rfl | rfl
    · exact (input_slot ternary (τ 0, τ 1, τ 2) 1 (by decide)).symm
    · exact (input_slot ternary (τ 0, τ 1, τ 2) 2 (by decide)).symm
    · exact (input_slot ternary (τ 0, τ 1, τ 2) 3 (by decide)).symm)
  (fun _ => add_zero_field _)

end RLN.Poseidon
