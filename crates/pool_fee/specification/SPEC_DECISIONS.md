# Specification Decisions for pool_fee

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending** covers 2 of 2 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| ABI | `amount` (a) has domain `u64` and is public. | [Owner §5](../../../docs/specification.md#L43-L49) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `rate_bps` (b) has domain `u64` and is public. | [Owner §5](../../../docs/specification.md#L43-L49) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `fee` (c) has domain `u64` and is public. | [Owner §5](../../../docs/specification.md#L43-L49) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `rest` (d) has domain `u64` and is private. | [Owner §5](../../../docs/specification.md#L43-L49) and [conventions](../../../docs/specification.md#L7-L10) |
| [Rate cap (P_1)](SPECIFICATION.md#p-1) | The basis point rate is at most 10000. | [Owner §5](../../../docs/specification.md#L43-L49) |
| [Whole fee (P_2)](SPECIFICATION.md#p-2) | The fee is the integer quotient. | [Owner §5](../../../docs/specification.md#L43-L49) and D1 |
| [Remainder (P_3)](SPECIFICATION.md#p-3) | The private helper is the unique Euclidean remainder. | [Owner §5](../../../docs/specification.md#L43-L49) and D2 |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Gap decisions

| ID | Gap | Readings considered | Decision | Attack that the decision excludes | Cost for completeness | Review |
| --- | --- | --- | --- | --- | --- | --- |
| D1 | [Whole units](../../../docs/specification.md#L47-L49) leave rounding implicit. | Floor as implemented, nearest, ceiling or only integral charges. | Take the largest whole charge at or below the exact rate. The [example](../Prover.toml) admits a fractional charge so exact divisibility would exclude a supplied use. | Rounding up can collect more than the stated proportion. | Other rounding results are excluded. | decided by the agent, human review pending |
| D2 | [Helper meaning](../../../docs/specification.md#L48) | Arbitrary u64 or exact residual numerator as implemented. | Require the unique residual in ten-thousandths to preserve every fractional unit. | A prover cannot misstate the uncharged fraction. | Excludes other helper values for the same public fee. | decided by the agent, human review pending |

## 3. Left out of the ideal specification

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W-all | [P-shared.1](PROPOSITIONS.md) | $`R\Rightarrow S`$ | Verified for the rate cap, floor fee and exact remainder under D1 and D2. | nothing | nothing left out | [claim4](../proofs/property_4/theorem_4.lean#L11) |

## 4. Corrections of this specification

None.
