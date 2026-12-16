# Specification Decisions for note_pair

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending** covers 0 of 0 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| ABI | `first` (a) has domain `u64` and is private. | [Owner §7](../../../docs/specification.md#L59-L65) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `second` (b) has domain `u64` and is private. | [Owner §7](../../../docs/specification.md#L59-L65) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `total` (c) has domain `Field` and is public. | [Owner §7](../../../docs/specification.md#L59-L65) and [conventions](../../../docs/specification.md#L7-L10) |
| [Distinct notes (P_1)](SPECIFICATION.md#p-1) | The notes must differ, with no restriction on order. | [Owner §7](../../../docs/specification.md#L59-L65) |
| [Merged total (P_2)](SPECIFICATION.md#p-2) | The public field total is the sum of the unsigned notes. | [Owner §7](../../../docs/specification.md#L59-L65) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Gap decisions

None.

## 3. Left out of the ideal specification

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W1 | [Q1.1](PROPOSITIONS.md) | [Distinct notes](SPECIFICATION.md#q-1) $`S(x,w)\Rightarrow (a\lt b)`$ | Valid increasing pairs succeed. | Strict order rejects distinct notes 5 and 3 with total 8. | refuted | [claim4](../proofs/property_4/theorem_4.lean#L11) · [ordered](../proofs/property_1/Facts.lean#L9) |
| W2 | [Q-shared.1](PROPOSITIONS.md) | [Joint execution](SPECIFICATION.md#q-2) $`S(x,w)\Rightarrow R(x,w)`$ | Valid increasing pairs succeed. | Strict order rejects distinct notes 5 and 3 with total 8. | refuted | [claim6](../proofs/property_6/theorem_6.lean#L11) · [ordered](../proofs/property_1/Facts.lean#L9) |
| W-all | [P-shared.1](PROPOSITIONS.md) | $`R\Rightarrow S`$ | Verified for distinctness and the field sum. | nothing | nothing left out | [claim3](../proofs/property_3/theorem_3.lean#L11) |

## 4. Corrections of this specification

None.
