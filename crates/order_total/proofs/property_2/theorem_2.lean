import crates.order_total.proofs.property_1.Facts

open Lampe
namespace Ledger.order_total

/-- Completeness Q1.1 for order_total. Exact product.

Target $`S(x,w)\Rightarrow (R(x,w))`$.
a, b and c denote price, quantity and total. R uses the extracted entry. S denotes the owner requirements.
The widened product is below two to the 64th power. -/
theorem claim2 : ∀ (a b : U 32) (c : U 64), S a b c → R a b c := fun a b c => (exactPrice a b c).mpr
end Ledger.order_total
