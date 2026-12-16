import crates.signal.proofs.property_8.Bounds

/-! Rank zero holds all original ABI inputs. Each subsequent update leaves
every lower rank intact, including the values read by earlier blocks. -/
namespace RLN.Signal
open Acir Poseidon

def Admissible (σ : Assignment) : Prop := (σ 2).val % B < (σ 1).val % B

theorem admissible_stable : Stable rank 0 Admissible := by
  intro σ τ h ok
  unfold Admissible
  rw [h 2 (by decide), h 1 (by decide)]
  exact ok

def assign (k : Nat) (σ values : Assignment) : Assignment :=
  fun i => if rank i = k+1 then values i else σ i

theorem assigned (k : Nat) (σ values : Assignment) (i : Nat) (h : rank i = k+1) :
    assign k σ values i = values i := by
  simp [assign,h]

theorem retained (k : Nat) (σ values : Assignment) : Fixed rank k σ (assign k σ values) := by
  intro j hj
  simp [assign, show rank j ≠ k+1 by omega]

theorem path_ranks (i : Fin 16) :
    rank (19+i.val) = 0 ∧ rank (3+i.val) = 0 ∧ rank (node i.val) = 2+2*i.val ∧
    rank (invWire i.val) = 3+2*i.val ∧ rank (flag i.val) = 3+2*i.val ∧
    rank (left i.val) = 3+2*i.val ∧ rank (other i.val) = 3+2*i.val ∧
    rank (right i.val) = 3+2*i.val := by
  revert i
  decide +kernel

end RLN.Signal
