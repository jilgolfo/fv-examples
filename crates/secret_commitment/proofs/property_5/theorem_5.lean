import crates.secret_commitment.proofs.property_1.Facts

open Lampe
namespace Ledger.secret_commitment

/-- Completeness Q2.1 for secret_commitment. Unique opening.

Target $`S_2\Rightarrow (a\ne a^{\prime}\Rightarrow H(a)\ne H(a^{\prime}))`$.
Here a and b are the two secrets, y and z their assigned digests.
For distinct secrets, transfer the valid pair's digest inequality through both digest equations. -/
theorem claim5 : ∀ a y b z : Bytes, S₂ a y b z → a ≠ b → hash32 a ≠ hash32 b := by
  intro a y b z h hn he
  exact h.2.2 hn (h.1.trans (he.trans h.2.1.symm))
end Ledger.secret_commitment
