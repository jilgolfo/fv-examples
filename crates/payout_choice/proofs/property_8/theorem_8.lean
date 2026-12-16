import crates.payout_choice.proofs.property_1.Facts

open Lampe
namespace Ledger.payout_choice

/-- Completeness Q-shared.1 for payout_choice. Joint execution.

Target $`S(x,w)\Rightarrow R(x,w)`$.
a and b are the offers, d the selector and c the payout. R uses the extracted entry. S denotes the owner requirements.
Substitute the two bit values. The separate third-payout example uses selector 2. -/
theorem claim8 : ∀ (a b d c : F), S a b d c → R a b d c := fun _ _ _ _ => pay
end Ledger.payout_choice
