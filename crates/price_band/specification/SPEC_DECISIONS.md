# Specification Decisions for price_band

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending:** 3 of 3 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| [§6](SPECIFICATION.md#6-public-inputs) | Unsigned 32-bit reference, band_bps, tick | [Owner requirement](../../../docs/specification.md#L27) and [Owner requirement](../../../docs/specification.md#L8) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | Unsigned 32-bit price, width, rest, steps | [Owner requirement](../../../docs/specification.md#L28) and [Owner requirement](../../../docs/specification.md#L8) |
| [§10.1](SPECIFICATION.md#p-1) | Basis point bound | [Owner requirement](../../../docs/specification.md#L32) |
| [§10.2](SPECIFICATION.md#p-2) | Exact lower and upper distances | D1 |
| [§10.2](SPECIFICATION.md#p-2) | Euclidean decomposition and remainder range | D2 |
| [§10.3](SPECIFICATION.md#p-3) | Positive tick | [Owner requirement](../../../docs/specification.md#L34) |
| [§10.3](SPECIFICATION.md#p-3) | Price is a multiple | [Owner requirement](../../../docs/specification.md#L34) |
| [§10.3](SPECIFICATION.md#p-3) | Binding of steps | D3 |

## 2. Gap decisions

| ID | Gap | Readings considered | Decision | Attack that the decision excludes | Cost for completeness | Review |
| --- | --- | --- | --- | --- | --- | --- |
| D1 | Meaning of [within](../../../docs/specification.md#L33) | Exact open or closed band, or rounded widths. Code includes the lower integer endpoint and excludes the upper after flooring. | Use strict distance below the exact rational limit. Neither equality nor extra rounding latitude is authorized. | Quoting exactly at a distance limit or beyond it. | No obligation for equality, zero reference or zero band. Fractional limits still admit interior integers. | decided by the agent, human review pending |
| D2 | [Width and remainder](../../../docs/specification.md#L28) | Free helpers, existential intermediates, or fixed Euclidean quotient and remainder (code). | Require the unique exact decomposition on supplied helpers so each represents its named quantity in basis points. | Changing the width or padding the remainder. | Incorrect helpers need not succeed even at a valid price. | decided by the agent, human review pending |
| D3 | [Step count](../../../docs/specification.md#L28) | Existence of a multiple alone or exact supplied index (code checks the product only). | Bind the supplied step count to the price at the required positive tick so the grid coordinate is unique. | Claiming a different grid index. | A mismatched index need not succeed. | decided by the agent, human review pending |

## 3. Left out of the ideal specification

The [accepted sample](../proofs/satisfiability/Sample.lean) satisfies [all intended clauses](../proofs/property_1/Execution.lean#L55) in Lean. All guards are reached. The assignment uses the documented widths and exact integer arithmetic. No transcription change was needed.

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W3 | [P2.2](PROPOSITIONS.md#proposition-index) | $`R\Rightarrow 10000r\lt10000v+ra`$ | Distance on the lower side is at most the exact basis point limit. | The lower price check admits equality at the exact distance limit. F3 · The order (10000, 100, 5, 9900, 100, 0, 1980) in ABI order lies exactly 100 units below the reference. Every other intended clause holds. This finding depends on the strict reading in D1. | refuted | [Price.atLower](../proofs/property_3/theorem_3.lean#L8) · [Price.lower](../proofs/property_3/theorem_3.lean#L16) · [Price.lowerBound](../proofs/property_3/theorem_3.lean#L23) |
| W5 | [P3.1](PROPOSITIONS.md#proposition-index) | $`R\Rightarrow 0\lt k`$ | A zero tick requires zero price. Every positive price has positive tick. | The entry omits the positive tick check and accepts zero tick at zero price. F1 · In ABI order (1, 10000, 0, 0, 1, 0, 0) passes every assertion. Tick occurs only as a public u32 and in the final product. No caller filters it in this repository. A zero tick forces zero price and lower equality by the checked isolation lemma, so a witness violating only tick positivity is impossible under D1. With tick 1 the same order still passes. The owner independently requires a positive tick. | refuted | [Price.zeroTick](../proofs/property_5/theorem_5.lean#L8) · [Price.zeroForcesEndpoint](../proofs/property_5/theorem_5.lean#L12) · [Price.positive](../proofs/property_5/theorem_5.lean#L24) · [Price.tickBound](../proofs/property_5/theorem_5.lean#L29) |
| W10 | [Q2.2](PROPOSITIONS.md#proposition-index) | $`S\Rightarrow v\lt r+d`$ | The upper guard holds precisely below reference plus whole width. | The strict upper check after rounding down can exclude an interior price. F4 · At (101, 100, 1, 102, 1, 100, 102), the allowed distance is 1.01. Distance 1 is strictly inside, but the upper guard demands 102 < 102. This exclusion persists under an inclusive exact distance rule. | refuted | [Price.fractional](../proofs/property_10/theorem_10.lean#L8) · [Price.upperGuard](../proofs/property_10/theorem_10.lean#L17) |
| W12 | [Q-shared.1](PROPOSITIONS.md#proposition-index) | $`S\Rightarrow R`$ | A valid assignment succeeds exactly below reference plus whole width. | The strict upper check after rounding down can exclude an interior price. F4 · No successful execution exists at (101, 100, 1, 102, 1, 100, 102). Among valid assignments exactly those below reference plus whole width are accepted. Width zero makes the implemented interval empty, even when the exact positive radius admits the reference. | refuted | [Price.refused](../proofs/property_12/theorem_12.lean#L12) · [Price.exactDomain](../proofs/property_12/theorem_12.lean#L16) · [Price.complete](../proofs/property_12/theorem_12.lean#L30) |
| W-all | [P-shared.1](PROPOSITIONS.md#proposition-index) | $`R\Rightarrow S`$ | The band is at most 10000 with exact division. The lower distance bound is inclusive and the upper strict. The grid product holds, and tick is positive unless price is zero. | The entry omits the positive tick check and accepts zero tick at zero price. F1 and F3 · The zero-tick order (1, 10000, 0, 0, 1, 0, 0) violates positivity. The positive-tick order (10000, 100, 5, 9900, 100, 0, 1980) independently violates the strict lower endpoint. | refuted | [Price.sound](../proofs/property_7/theorem_7.lean#L18) · [Price.enforced](../proofs/property_7/theorem_7.lean#L24) |

## 4. Corrections of this specification

None.
