import crates.scale_factor.proofs.property_1.Facts

open Lampe
namespace Ledger.scale_factor

/-- Completeness Q-shared.1 for scale_factor. Joint execution.

Target $`S(x,w)\Rightarrow R(x,w)`$.
a is the private field input and y the assigned scale. R uses the extracted entry. S denotes the owner requirements.
Use the exact return equation. The constant root squares to minus one. -/
theorem claim6 : ∀ (a y : F), S a y → R a y := fun a y h => (formula a y).mpr h.1
end Ledger.scale_factor
