# Specification Decisions for allow_list

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending** covers 0 of 0 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| ABI | `list` (a) has domain `[Field; 4]` and is public. | [Owner §6](../../../docs/specification.md#L51-L57) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `item` (b) has domain `Field` and is private. | [Owner §6](../../../docs/specification.md#L51-L57) and [conventions](../../../docs/specification.md#L7-L10) |
| [Membership (P_1)](SPECIFICATION.md#p-1) | Some one of the four entries matches the supplied item. | [Owner §6](../../../docs/specification.md#L51-L57) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Gap decisions

None.

## 3. Left out of the ideal specification

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W-all | [P1.1](PROPOSITIONS.md) | $`R\Rightarrow S`$ | Verified for membership among all four entries. | nothing | nothing left out | [claim1](../proofs/property_1/theorem_1.lean#L11) |

## 4. Corrections of this specification

None.
