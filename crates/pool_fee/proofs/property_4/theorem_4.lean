import crates.pool_fee.proofs.property_1.Facts

open Lampe
namespace Ledger.pool_fee

/-- Soundness P-shared.1 for pool_fee. Joint guarantee.

Target $`R(x,w)\Rightarrow S(x,w)`$.
a, b, c and d denote amount, rate, fee and rest. R uses the extracted entry. S denotes the owner requirements.
Bound both products below the field prime and use Euclidean division. -/
theorem claim4 : ∀ (a b c d : U 64), R a b c d → S a b c d := fun a b c d => (exactFee a b c d).mp
end Ledger.pool_fee
