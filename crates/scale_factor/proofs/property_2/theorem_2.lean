import crates.scale_factor.proofs.property_1.Facts

open Lampe
namespace Ledger.scale_factor

/-- Soundness P2.1 for scale_factor. Nonzero divisor.

Target $`R(x,w)\Rightarrow (y\ne 0)`$. Refutation by a fixed assignment.
a is the private field input and y the assigned scale. R uses the extracted entry. S denotes the owner requirements.
Use the exact return equation. The constant root squares to minus one. -/
theorem claim2 : ∃ a y : F, R a y ∧ ¬ y ≠ 0 := ⟨root,0,zeroScale.1,fun h => h rfl⟩
end Ledger.scale_factor
