import crates.payout_choice.proofs.property_1.Facts

open Lampe
namespace Ledger.payout_choice

/-- Completeness Q2.1 for payout_choice. First offer.

Target $`S(x,w)\Rightarrow (d=0\Rightarrow c=a+d(b-a))`$.
a and b are the offers, d the selector and c the payout. R uses the extracted entry. S denotes the owner requirements.
Substitute the two bit values. The separate third-payout example uses selector 2. -/
theorem claim6 : ∀ (a b d c : F), S a b d c → d = 0 → c = a + d*(b-a) := fun _ _ _ _ h _ => (run _ _ _ _).mp (pay h)
end Ledger.payout_choice
