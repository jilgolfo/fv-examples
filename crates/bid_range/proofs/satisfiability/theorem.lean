import crates.bid_range.proofs.satisfiability.Witness

namespace Bid

/-- bid_range · ∃ x ∈ X, w ∈ W. R(x,w)

The public x contains floor, cap. The private w contains bid.
All components have type U 64. The call to «bid_range-0.0.0::main» in «bid_range-0.0.0».Main.env
uses no generics, takes the public then private inputs in that order, starts
empty and returns unit in some final state. The proof holds for every Lampe
prime, including BN254. No input was fixed in advance. The candidate comes
from [Prover.toml](../../Prover.toml). Lean checks each operation and assertion. -/
theorem satisfiable (p : Lampe.Prime) : ∃ x : X, ∃ w : W, R p x w :=
  ⟨(100, 200), 150, sample p⟩

end Bid
