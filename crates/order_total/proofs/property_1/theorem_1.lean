import crates.order_total.proofs.property_1.Facts

open Lampe
namespace Ledger.order_total

/-- Soundness P1.1 for order_total. Exact product.

Target $`R(x,w)\Rightarrow (c=ab)`$.
a, b and c denote price, quantity and total. R uses the extracted entry. S denotes the owner requirements.
The widened product is below two to the 64th power. -/
theorem claim1 : ∀ (a b : U 32) (c : U 64), R a b c → S a b c := fun a b c => (exactPrice a b c).mp
end Ledger.order_total
