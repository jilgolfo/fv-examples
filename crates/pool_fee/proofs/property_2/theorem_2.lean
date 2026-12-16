import crates.pool_fee.proofs.property_1.Facts

open Lampe
namespace Ledger.pool_fee

/-- Soundness P2.1 for pool_fee. Whole fee.

Target $`R(x,w)\Rightarrow (c=\lfloor ab/10000\rfloor)`$.
a, b, c and d denote amount, rate, fee and rest. R uses the extracted entry. S denotes the owner requirements.
Bound both products below the field prime and use Euclidean division. -/
theorem claim2 : ∀ (a b c d : U 64), R a b c d → c.toNat = a.toNat*b.toNat/10000 := fun a b c d h => ((exactFee a b c d).mp h).2.1
end Ledger.pool_fee
