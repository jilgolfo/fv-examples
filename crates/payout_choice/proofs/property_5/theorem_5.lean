import crates.payout_choice.proofs.property_1.Facts

open Lampe
namespace Ledger.payout_choice

/-- Completeness Q1.1 for payout_choice. Selector domain.

Target $`S(x,w)\Rightarrow (d=0\lor d=1)`$.
a and b are the offers, d the selector and c the payout. R uses the extracted entry. S denotes the owner requirements.
Substitute the two bit values. The separate third-payout example uses selector 2. -/
theorem claim5 : ∀ (a b d c : F), S a b d c → d = 0 ∨ d = 1 := fun _ _ _ _ h => h.1
end Ledger.payout_choice
