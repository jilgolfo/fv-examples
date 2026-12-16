import crates.pool_fee.proofs.property_1.Facts

open Lampe
namespace Ledger.pool_fee

/-- Completeness Q2.1 for pool_fee. Whole fee.

Target $`S(x,w)\Rightarrow ([a][b]=[c][10000]+[d])`$.
a, b, c and d denote amount, rate, fee and rest. R uses the extracted entry. S denotes the owner requirements.
Bound both products below the field prime and use Euclidean division. -/
theorem claim6 : ∀ (a b c d : U 64), S a b c d → (a.toNat : F)*b.toNat = (c.toNat : F)*10000 + d.toNat := fun a b c d h => ((run a b c d).mp ((exactFee a b c d).mpr h)).2.2
end Ledger.pool_fee
