import crates.scale_factor.proofs.property_1.Facts

open Lampe
namespace Ledger.scale_factor

/-- Soundness P1.1 for scale_factor. Scale formula.

Target $`R(x,w)\Rightarrow (y=a^2+1)`$.
a is the private field input and y the assigned scale. R uses the extracted entry. S denotes the owner requirements.
Use the exact return equation. The constant root squares to minus one. -/
theorem claim1 : ∀ (a y : F), R a y → y = a^2+1 := fun a y => (formula a y).mp
end Ledger.scale_factor
