import crates.price_band.proofs.satisfiability.Sample

namespace Price

/-- price_band **`∃ x ∈ X, w ∈ W. R(x,w)`**.
The public x = (reference, band_bps, tick) and private w = (price, width, rest, steps)
use u32 values in ABI order. No assignments are fixed. For every Lampe field,
including BN254, `«price_band-0.0.0::main».call` runs without generics in
`«price_band-0.0.0».env` from empty state to some final state and unit.
[Sample.lean](Sample.lean) checks every operation on the [sample inputs](../../Prover.toml)
by constructing a successful execution. -/
theorem satisfiable (p : Lampe.Prime) :
    ∃ reference band_bps tick price width rest steps : Lampe.U 32, R p reference band_bps tick price width rest steps :=
  ⟨10000, 100, 5, 10050, 100, 0, 2010, sample p⟩

end Price
