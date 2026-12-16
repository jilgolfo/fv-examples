import crates.secret_commitment.proofs.property_1.Facts

open Lampe
namespace Ledger.secret_commitment

/-- Completeness Q-shared.1 for secret_commitment. Joint execution.

Target $`S_2\Rightarrow R_2`$.
a and b are secrets, y and z their assigned digests. R uses the extracted entry. S denotes the owner requirements.
Reduce the wrapper to plain BLAKE3. Distinctness across all input pairs requires injectivity. -/
theorem claim6 : ∀ a y b z : Bytes, S₂ a y b z → R₂ a y b z := fun _ _ _ _ h => ⟨(run _ _).mpr h.1,(run _ _).mpr h.2.1⟩
end Ledger.secret_commitment
