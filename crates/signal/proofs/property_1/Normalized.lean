import crates.signal.proofs.property_8.Statement

/-! Replace each supplied direction by the bit that denotes the same branch. -/
namespace RLN.Signal

def normalize (w : Private) : Private :=
  { w with pathIndices := fun i => if w.pathIndices i = 1 then 1 else 0 }

theorem normalized_bits (w : Private) : Directions (normalize w) := by
  intro i
  simp only [normalize]
  split <;> simp

theorem normalized_order (w : Private) (i : Fin 16) :
    (normalize w).pathIndices i = 1 ↔ w.pathIndices i = 1 := by
  have ne : (0 : F) ≠ 1 := by decide
  simp [normalize, ne]

theorem normalized_root (w : Private) : pathRoot (normalize w) = pathRoot w := by
  have eq : pathStep (normalize w) = pathStep w := by
    funext a i
    unfold pathStep
    simp only [normalized_order]
    rfl
  unfold pathRoot
  rw [eq]
  rfl

end RLN.Signal
