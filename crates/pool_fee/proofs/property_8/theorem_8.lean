import crates.pool_fee.proofs.property_1.Facts

open Lampe
namespace Ledger.pool_fee

/-- Completeness Q-shared.1 for pool_fee. Joint execution.

Target $`S(x,w)\Rightarrow R(x,w)`$.
a, b, c and d denote amount, rate, fee and rest. R uses the extracted entry. S denotes the owner requirements.
Bound both products below the field prime and use Euclidean division. -/
theorem claim8 : ∀ (a b c d : U 64), S a b c d → R a b c d := fun a b c d => (exactFee a b c d).mpr
end Ledger.pool_fee
