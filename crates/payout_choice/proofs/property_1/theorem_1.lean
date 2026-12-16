import crates.payout_choice.proofs.property_1.Facts

open Lampe
namespace Ledger.payout_choice

/-- Soundness P1.1 for payout_choice. Selector domain.

Target $`R(x,w)\Rightarrow (d\in\{0,1\})`$. Refutation by a fixed assignment.
a and b are the offers, d the selector and c the payout. R uses the extracted entry. S denotes the owner requirements.
Substitute the two bit values. The separate third-payout example uses selector 2. -/
theorem claim1 : ∃ a b d c : F, R a b d c ∧ ¬ (d = 0 ∨ d = 1) := ⟨5,9,2,13,third.1,fun h => h.elim third.2.1 third.2.2.1⟩
end Ledger.payout_choice
