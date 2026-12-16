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

Pending.

## 4. Corrections of this specification

Pending.
