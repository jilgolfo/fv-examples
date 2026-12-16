import crates.price_band.proofs.satisfiability.Witness

namespace Price

/-- price_band · ∃ x ∈ X, w ∈ W. R(x,w)

The public x contains reference, band_bps, tick. The private w contains price, width, rest, steps.
All components have type U 32. The call to «price_band-0.0.0::main» in «price_band-0.0.0».Main.env
uses no generics, takes the public then private inputs in that order, starts
empty and returns unit in some final state. The proof holds for every Lampe
prime, including BN254. No input was fixed in advance. The candidate comes
from [Prover.toml](../../Prover.toml). Lean checks each operation and assertion. -/
theorem satisfiable (p : Lampe.Prime) : ∃ x : X, ∃ w : W, R p x w :=
  ⟨(10000, 100, 5), (10050, 100, 0, 2010), sample p⟩

end Price
