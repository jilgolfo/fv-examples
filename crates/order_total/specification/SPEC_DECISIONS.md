# Specification Decisions for order_total

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending** covers 0 of 0 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| ABI | `price` (a) has domain `u32` and is public. | [Owner §1](../../../docs/specification.md#L12-L17) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `quantity` (b) has domain `u32` and is public. | [Owner §1](../../../docs/specification.md#L12-L17) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `total` (c) has domain `u64` and is public. | [Owner §1](../../../docs/specification.md#L12-L17) and [conventions](../../../docs/specification.md#L7-L10) |
| [Exact product (P_1)](SPECIFICATION.md#p-1) | Multiply the two 32-bit values exactly and bind the 64-bit total. | [Owner §1](../../../docs/specification.md#L12-L17) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Gap decisions

None.

## 3. Left out of the ideal specification

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W-all | [P1.1](PROPOSITIONS.md) | $`R\Rightarrow S`$ | Verified for the exact 64-bit total. | nothing | nothing left out | [claim1](../proofs/property_1/theorem_1.lean#L11) |

## 4. Corrections of this specification

None.
