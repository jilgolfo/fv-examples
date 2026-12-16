import crates.payout_choice.proofs.property_1.Facts

open Lampe
namespace Ledger.payout_choice

/-- Soundness P2.1 for payout_choice. First offer.

Target $`R(x,w)\Rightarrow (d=0\Rightarrow c=a)`$.
a and b are the offers, d the selector and c the payout. R uses the extracted entry. S denotes the owner requirements.
Substitute the two bit values. The separate third-payout example uses selector 2. -/
theorem claim2 : ∀ (a b d c : F), R a b d c → d = 0 → c = a := fun _ _ _ _ h => (branches h).1
end Ledger.payout_choice
