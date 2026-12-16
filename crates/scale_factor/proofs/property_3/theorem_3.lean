import crates.scale_factor.proofs.property_1.Facts

open Lampe
namespace Ledger.scale_factor

/-- Soundness P-shared.1 for scale_factor. Joint guarantee.

Target $`R(x,w)\Rightarrow S(x,w)`$. Refutation by a fixed assignment.
a is the private field input and y the assigned scale. R uses the extracted entry. S denotes the owner requirements.
Use the exact return equation. The constant root squares to minus one. -/
theorem claim3 : ∃ a y : F, R a y ∧ ¬ S a y := ⟨root,0,zeroScale⟩
end Ledger.scale_factor
