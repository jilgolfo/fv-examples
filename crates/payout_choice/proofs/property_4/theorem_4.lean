import crates.payout_choice.proofs.property_1.Facts

open Lampe
namespace Ledger.payout_choice

/-- Soundness P-shared.1 for payout_choice. Joint guarantee.

Target $`R(x,w)\Rightarrow S(x,w)`$. Refutation by a fixed assignment.
a and b are the offers, d the selector and c the payout. R uses the extracted entry. S denotes the owner requirements.
Substitute the two bit values. The separate third-payout example uses selector 2. -/
theorem claim4 : ∃ a b d c : F, R a b d c ∧ ¬ S a b d c := ⟨5,9,2,13,third.1,fun h => third.2.2.2.2.2 ⟨2,h⟩⟩
end Ledger.payout_choice
