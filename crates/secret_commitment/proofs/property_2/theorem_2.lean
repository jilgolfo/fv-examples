import crates.secret_commitment.proofs.property_2.Pair

open Lampe
namespace Ledger.secret_commitment

/-- Soundness P2.1 for secret_commitment. Unique opening.

Target $`R(x,w)\land R(x^{\prime},w^{\prime})\Rightarrow (a\ne a^{\prime}\Rightarrow y\ne y^{\prime})`$. Partial result. Universal uniqueness remains open.
a and b are secrets, y and z their assigned digests. R uses the extracted entry. S denotes the owner requirements.
Reduce the wrapper to plain BLAKE3. Distinctness across all input pairs requires injectivity. -/
theorem claim2 : ∀ y z : Bytes, R₂ zeros y ones z → y ≠ z := by
  intro y z h he
  obtain ⟨hy,hz⟩ := binding _ _ _ _ h
  exact separation (hy.symm.trans (he.trans hz))
end Ledger.secret_commitment
