import crates.price_band.proofs.property_1.Execution

open Lampe
namespace Price

variable (p : Lampe.Prime) (r a k v d m s : U 32)

/-- price_band P1.1 · soundness · Basis point limit.
For every ABI tuple (reference, basis points, tick, price, width, remainder, steps), the claim is $`R\Rightarrow a\le10000`$.
R is successful unit return and S uses the exact intended bounds.
Project the unsigned comparison from the exact entry rule. -/
theorem limit (h : R p r a k v d m s) : a.toNat ≤ 10000 :=
  ((accepted p r a k v d m s).mp h).1

end Price
