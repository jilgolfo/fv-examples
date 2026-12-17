# Specification Decisions for bid_range

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending:** 1 of 1 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| [§6](SPECIFICATION.md#6-public-inputs) | Unsigned 64-bit floor, cap | [Owner requirement](../../../docs/specification.md#L16) and [Owner requirement](../../../docs/specification.md#L8) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | Unsigned 64-bit bid | [Owner requirement](../../../docs/specification.md#L17) and [Owner requirement](../../../docs/specification.md#L8) |
| [§10.1](SPECIFICATION.md#p-1) | Strict floor | D1 |
| [§10.1](SPECIFICATION.md#p-1) | Strict cap | D1 |

## 2. Gap decisions

| ID | Gap | Readings considered | Decision | Attack that the decision excludes | Cost for completeness | Review |
| --- | --- | --- | --- | --- | --- | --- |
| D1 | Meaning of [between](../../../docs/specification.md#L21) | Strict, inclusive, or either half-open interval. Code includes only the floor. | Require both strict inequalities because neither endpoint is expressly authorized. | Submitting either exact boundary value. | Neither endpoint is required to succeed. Equal bounds admit no bid. | decided by the agent, human review pending |

## 3. Left out of the ideal specification

The [accepted sample](../proofs/satisfiability/Sample.lean) satisfies [all intended clauses](../proofs/property_1/Execution.lean#L19) in Lean. All guards are reached. The assignment uses the documented widths and exact integer arithmetic. No transcription change was needed.

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W1 | [P1.1](PROPOSITIONS.md#proposition-index) | $`R\Rightarrow f\lt b`$ | The bid is at least the floor. | The bid may equal the floor because the lower comparison includes equality. F2 · With (floor, cap, bid) = (100, 200, 100), the cap check passes. The strict floor in decision D1 fails. The owner says “between” without resolving equality. | refuted | [Bid.atFloor](../proofs/property_1/theorem_1.lean#L8) · [Bid.above](../proofs/property_1/theorem_1.lean#L16) · [Bid.floorBound](../proofs/property_1/theorem_1.lean#L21) |
| W-all | [P-shared.1](PROPOSITIONS.md#proposition-index) | $`R\Rightarrow S`$ | The bid is at least the floor and strictly below the cap. | The bid may equal the floor because the lower comparison includes equality. F2 · The conjunction fails on (100, 200, 100). The strict cap still holds. | refuted | [Bid.sound](../proofs/property_3/theorem_3.lean#L14) · [Bid.enforced](../proofs/property_3/theorem_3.lean#L19) |

## 4. Corrections of this specification

None.
