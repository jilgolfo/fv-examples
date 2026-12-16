import crates.scale_factor.proofs.property_1.Facts

open Lampe
namespace Ledger.scale_factor

/-- Completeness Q2.1 for scale_factor. Nonzero divisor.

Target $`S(x,w)\Rightarrow (a^2+1\ne 0)`$.
a is the private field input and y the assigned scale. R uses the extracted entry. S denotes the owner requirements.
Use the exact return equation. The constant root squares to minus one. -/
theorem claim5 : ∀ (a y : F), S a y → a^2+1 ≠ 0 := fun _ _ h => h.1 ▸ h.2
end Ledger.scale_factor
