import crates.pool_fee.proofs.property_1.Facts

open Lampe
namespace Ledger.pool_fee

/-- Completeness Q3.1 for pool_fee. Remainder.

Target $`S(x,w)\Rightarrow (d\lt 10000)`$.
a, b, c and d denote amount, rate, fee and rest. R uses the extracted entry. S denotes the owner requirements.
Bound both products below the field prime and use Euclidean division. -/
theorem claim7 : ∀ (a b c d : U 64), S a b c d → d < 10000 := fun a b c d h => ((run a b c d).mp ((exactFee a b c d).mpr h)).2.1
end Ledger.pool_fee
