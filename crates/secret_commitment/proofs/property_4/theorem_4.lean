import crates.secret_commitment.proofs.property_1.Facts

open Lampe
namespace Ledger.secret_commitment

/-- Completeness Q1.1 for secret_commitment. Digest binding.

Target $`S(x,w)\Rightarrow (R(x,w))`$.
a and b are secrets, y and z their assigned digests. R uses the extracted entry. S denotes the owner requirements.
Reduce the wrapper to plain BLAKE3. Distinctness across all input pairs requires injectivity. -/
theorem claim4 : ∀ (a y : Bytes), S a y → R a y := fun a y => (run a y).mpr
end Ledger.secret_commitment
