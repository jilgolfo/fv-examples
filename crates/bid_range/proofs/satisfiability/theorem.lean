import crates.bid_range.proofs.satisfiability.Sample

namespace Bid

/-- bid_range **`∃ x ∈ X, w ∈ W. R(x,w)`**.
The public x = (floor, cap) and private w = (bid)
use u64 values in ABI order. No assignments are fixed. For every Lampe field,
including BN254, `«bid_range-0.0.0::main».call` runs without generics in
`«bid_range-0.0.0».env` from empty state to some final state and unit.
[Sample.lean](Sample.lean) checks every operation on the [sample inputs](../../Prover.toml)
by constructing a successful execution. -/
theorem satisfiable (p : Lampe.Prime) :
    ∃ floor cap bid : Lampe.U 64, R p floor cap bid :=
  ⟨100, 200, 150, sample p⟩

end Bid
