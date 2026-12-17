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

None.

## 4. Corrections of this specification

None.
