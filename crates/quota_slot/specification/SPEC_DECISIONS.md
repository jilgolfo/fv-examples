# Specification Decisions for quota_slot

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending** covers 0 of 0 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| ABI | `limit` (a) has domain `u32` and is public. | [Owner §4](../../../docs/specification.md#L35-L41) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `slot` (b) has domain `u32` and is private. | [Owner §4](../../../docs/specification.md#L35-L41) and [conventions](../../../docs/specification.md#L7-L10) |
| [Slot membership (P_1)](SPECIFICATION.md#p-1) | The slot is strictly below the count, including slot zero for any positive count. | [Owner §4](../../../docs/specification.md#L35-L41) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Gap decisions

None.

## 3. Left out of the ideal specification

The [sample and owner clause](../../../docs/specification.md#L35-L41) agree in [honest](../proofs/property_1/Facts.lean#L9). [endpoint](../proofs/property_1/Facts.lean#L11) and [first](../proofs/property_1/Facts.lean#L13) check both endpoints at limit 3. [inclusive](../proofs/property_1/Facts.lean#L15) proves only an inclusive upper bound. On valid inputs, [commonRange](../proofs/property_1/Facts.lean#L18) proves success exactly for nonzero slots. At limit zero the two circuit guards cannot both hold.

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W1 | [P1.1](PROPOSITIONS.md) | [Slot membership](SPECIFICATION.md#p-1) $`R(x,w)\Rightarrow (b\lt a)`$ | The upper bound is inclusive. | The upper bound includes the limit. Slot 3 succeeds for limit 3. | refuted | [claim1](../proofs/property_1/theorem_1.lean#L11) · [inclusive](../proofs/property_1/Facts.lean#L15) |
| W2 | [Q1.1](PROPOSITIONS.md) | [Slot membership](SPECIFICATION.md#q-1) $`S(x,w)\Rightarrow (R(x,w))`$ | Valid nonzero slots succeed. | The lower bound excludes slot zero even for limit 3. | refuted | [claim2](../proofs/property_2/theorem_2.lean#L11) · [commonRange](../proofs/property_1/Facts.lean#L18) |
| W-all | [P1.1](PROPOSITIONS.md) | $`R\Rightarrow S`$ | Disproven. The circuit accepts slots 1 through the limit inclusive. | The upper bound includes the limit. Slot 3 succeeds for limit 3. | refuted | [claim1](../proofs/property_1/theorem_1.lean#L11) · [inclusive](../proofs/property_1/Facts.lean#L15) |

## 4. Corrections of this specification

None.
