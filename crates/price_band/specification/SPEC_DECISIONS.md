# Specification Decisions for price_band

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending:** 2 of 2 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| [§6](SPECIFICATION.md#6-public-inputs) | `reference` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L27) |
| [§6](SPECIFICATION.md#6-public-inputs) | `band_bps` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L27) |
| [§6](SPECIFICATION.md#6-public-inputs) | `tick` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L27) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | `price` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L28) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | `width` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L28) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | `rest` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L28) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | `steps` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L28) |
| [Rate limit (P_1)](SPECIFICATION.md#p-1) | Rate limit $`R(x,w)\Rightarrow b\le B`$ | [Owner](../../../docs/specification.md#L32) |
| [Band and helpers (P_2)](SPECIFICATION.md#p-2) | Canonical division $`R(x,w)\Rightarrow d\lt B\land rb=mB+d`$ | [Owner](../../../docs/specification.md#L28) and [D2](#d2) |
| [Band and helpers (P_2)](SPECIFICATION.md#p-2) | Strict lower edge $`R(x,w)\Rightarrow r\lt a+m`$ | [Owner](../../../docs/specification.md#L33) and [D1](#d1) |
| [Band and helpers (P_2)](SPECIFICATION.md#p-2) | Strict upper edge $`R(x,w)\Rightarrow a\lt r+m`$ | [Owner](../../../docs/specification.md#L33) and [D1](#d1) |
| [Tick grid (P_3)](SPECIFICATION.md#p-3) | Positive tick $`R(x,w)\Rightarrow 0\lt h`$ | [Owner](../../../docs/specification.md#L34) |
| [Tick grid (P_3)](SPECIFICATION.md#p-3) | Tick count and divisibility $`R(x,w)\Rightarrow a=sh`$ | [Owner](../../../docs/specification.md#L34) and [D2](#d2) |
| [Rate limit (P_1)](SPECIFICATION.md#p-1) · [Band and helpers (P_2)](SPECIFICATION.md#p-2) · [Tick grid (P_3)](SPECIFICATION.md#p-3) | Full soundness $`R(x,w)\Rightarrow S(x,w)`$ | [Owner](../../../docs/specification.md#L10) |
| [Rate limit (Q_1)](SPECIFICATION.md#q-1) | Pass rate check $`S(x,w)\Rightarrow b\le B`$ | [Owner](../../../docs/specification.md#L32) |
| [Band and helpers (Q_2)](SPECIFICATION.md#q-2) | Realize division $`S(x,w)\Rightarrow d\lt B\land rb=mB+d`$ | [Owner](../../../docs/specification.md#L28) and [D2](#d2) |
| [Band and helpers (Q_2)](SPECIFICATION.md#q-2) | Safe band comparisons $`S(x,w)\Rightarrow m\le r\land r\le a+m\land a\lt r+m`$ | [Owner](../../../docs/specification.md#L33) and [D1](#d1) |
| [Tick grid (Q_3)](SPECIFICATION.md#q-3) | Realize tick product $`S(x,w)\Rightarrow a=sh`$ | [Owner](../../../docs/specification.md#L34) and [D2](#d2) |
| [Rate limit (Q_1)](SPECIFICATION.md#q-1) · [Band and helpers (Q_2)](SPECIFICATION.md#q-2) · [Tick grid (Q_3)](SPECIFICATION.md#q-3) | Full completeness $`S(x,w)\Rightarrow R(x,w)`$ | [Owner](../../../docs/specification.md#L10) |

## 2. Gap decisions

| ID | Gap | Readings considered | Decision | Attack that the decision excludes | Cost for completeness | Review |
| --- | --- | --- | --- | --- | --- | --- |
| <a name="d1"></a>D1 | How does “within” treat endpoint equality and fractions? [Owner](../../../docs/specification.md#L33) | (a) Strict whole units, (b) inclusive whole units or exact inclusive, (c) exact strict, (d) whole units including only the lower edge as implemented, (e) whole units including only the upper edge | (a) Use the open interval after rounding the radius down. This is the smallest of these sets and keeps the band symmetric in executable price units. | Claiming a boundary price, including one at the last whole unit of a fractional radius. | Both edges lose coverage. A radius below one unit admits no price. | decided by the agent, human review pending |
| <a name="d2"></a>D2 | Which helper assignments represent a price? [Owner](../../../docs/specification.md#L28) | (a) Canonical quotient, remainder and tick count as implemented for positive ticks, (b) arbitrary helpers for a valid price | (a) Require the unique Euclidean decomposition and exact tick count. The helpers are private inputs. Only the canonical representation rules out unrelated assignments. | Substituting unrelated helper values for an otherwise valid price. | Only the canonical encoding requires acceptance. | decided by the agent, human review pending |

The [honest sample](../proofs/property_1/Model.lean#L23) meets all ideal clauses by Lean evaluation. No correction was needed.

**Readings compared**

These results concern the clauses affected by each decision. Values appear in ABI order. D1 compares the price interval alone, holding the helper policy fixed. Every reading still has the separate zero-tick finding. D2 compares only helper constraints. Failure of completeness means rejection for every execution on that assignment.

| Decision | Reading | Soundness under this reading | Completeness under this reading | Evidence |
| --- | --- | --- | --- | --- |
| D1 (a) | Open whole units, adopted | Fails at (10000,100,5,9900,100,0,1980) | Holds | [`edgeCase`](../proofs/property_3/theorem_3.lean#L6) · [`completeness`](../proofs/property_12/theorem_12.lean#L14) |
| D1 (b) | Closed whole units or closed exact | Holds | Fails at (10000,100,5,10100,100,0,2020) | [`closed`](../proofs/property_3/Readings.lean#L14) · [`exactInclusive`](../proofs/property_3/Readings.lean#L18) · [`upperRejected`](../proofs/property_3/Readings.lean#L31) |
| D1 (c) | Open exact | Fails at (10000,100,5,9900,100,0,1980) | Fails at (10001,100,1,10101,100,100,10101) | [`exactLower`](../proofs/property_3/Readings.lean#L40) · [`fractionalRejected`](../proofs/property_3/Readings.lean#L44) |
| D1 (d) | Lower only, as implemented | Holds | Holds | [`lowerBound`](../proofs/property_3/theorem_3.lean#L22) · [`upperStrict`](../proofs/property_4/theorem_4.lean#L10) · [`halfOpen`](../proofs/property_3/Readings.lean#L25) |
| D1 (e) | Upper only | Fails at (10000,100,5,9900,100,0,1980) | Fails at (10000,100,5,10100,100,0,2020) | [`edgeCase`](../proofs/property_3/theorem_3.lean#L6) · [`upperRejected`](../proofs/property_3/Readings.lean#L31) |
| D2 (a) | Canonical, adopted and implemented for positive ticks | Holds | Holds | [`encoding`](../proofs/property_2/Readings.lean#L14) · [`completeness`](../proofs/property_12/theorem_12.lean#L14) |
| D2 (b) | Arbitrary helper values for an admissible price | Holds for the helper clause, which imposes no restrictions | Fails at (10000,100,5,10050,99,0,2010) | [`unrelatedRejected`](../proofs/property_2/Readings.lean#L7) · [`encoding`](../proofs/property_2/Readings.lean#L14) |

## 3. Left out of the ideal specification

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W1 | [P2.2](PROPOSITIONS.md#soundness-propositions) | $`r\lt a+m`$ · [Band and helpers (P_2)](SPECIFICATION.md#p-2) | $`r\le a+m`$ · [`Price.lowerBound`](../proofs/property_3/theorem_3.lean#L22) | The price may equal the lower band edge. | refuted | [`Price.lowerStrict`](../proofs/property_3/theorem_3.lean#L15) · [`Price.edgeCase`](../proofs/property_3/theorem_3.lean#L6) `(10000, 100, 5, 9900, 100, 0, 1980)` |
| W2 | [P3.1](PROPOSITIONS.md#soundness-propositions) | $`0\lt h`$ · [Tick grid (P_3)](SPECIFICATION.md#p-3) | $`h\gt 0\lor (a=0\land m=r\gt 0\land b=B\land d=0)`$ · [`Price.tickBoundary`](../proofs/property_5/theorem_5.lean#L23) | A zero tick passes when the price is zero and the band reaches zero. | refuted | [`Price.positiveTick`](../proofs/property_5/theorem_5.lean#L15) · [`Price.zeroCase`](../proofs/property_5/theorem_5.lean#L6) `(1, 10000, 0, 0, 1, 0, 0)` |
| W-all | [P-shared.1](PROPOSITIONS.md#soundness-propositions) | $`R\Rightarrow S`$ | $`R\Rightarrow S^{*}`$, all unchanged clauses with the replacements above | The price may equal the lower band edge. A zero tick passes when the price is zero and the band reaches zero. | refuted | [`Price.soundness`](../proofs/property_7/theorem_7.lean#L16) · [`Price.retained`](../proofs/property_7/theorem_7.lean#L20) |

## 4. Corrections of this specification

None.
