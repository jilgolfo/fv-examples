import crates.secret_commitment.proofs.property_1.Facts

open Lampe
namespace Ledger.secret_commitment

/-- Soundness P-shared.1 for secret_commitment. Joint guarantee.

Target $`R_2\Rightarrow S_2`$. Partial result. Universal uniqueness remains open.
a and b are secrets, y and z their assigned digests. R uses the extracted entry. S denotes the owner requirements.
Reduce the wrapper to plain BLAKE3. Distinctness across all input pairs requires injectivity. -/
theorem claim3 : ∀ a y b z : Bytes, R₂ a y b z → S a y ∧ S b z := binding
end Ledger.secret_commitment
