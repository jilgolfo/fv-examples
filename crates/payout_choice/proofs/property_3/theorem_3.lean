import crates.payout_choice.proofs.property_1.Facts

open Lampe
namespace Ledger.payout_choice

/-- Soundness P3.1 for payout_choice. Second offer.

Target $`R(x,w)\Rightarrow (d=1\Rightarrow c=b)`$.
a and b are the offers, d the selector and c the payout. R uses the extracted entry. S denotes the owner requirements.
Substitute the two bit values. The separate third-payout example uses selector 2. -/
theorem claim3 : ∀ (a b d c : F), R a b d c → d = 1 → c = b := fun _ _ _ _ h => (branches h).2
end Ledger.payout_choice
