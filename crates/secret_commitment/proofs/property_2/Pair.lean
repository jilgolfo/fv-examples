import crates.secret_commitment.proofs.property_1.Facts
open Lampe
namespace Ledger.secret_commitment
def zeros : Bytes := List.Vector.replicate 32 0
def ones : Bytes := List.Vector.replicate 32 1

theorem separation : hash32 zeros ≠ hash32 ones := by native_decide

theorem honest : R₂ zeros (hash32 zeros) ones (hash32 ones) ∧
    S₂ zeros (hash32 zeros) ones (hash32 ones) := by
  exact ⟨⟨(run _ _).mpr rfl,(run _ _).mpr rfl⟩,rfl,rfl,fun _ => separation⟩

theorem sameDigestRejected : zeros ≠ ones ∧
    ¬ R₂ zeros (hash32 zeros) ones (hash32 zeros) := by
  refine ⟨fun h => separation (congrArg hash32 h),fun h => ?_⟩
  exact separation ((run _ _).mp h.2)
end Ledger.secret_commitment
