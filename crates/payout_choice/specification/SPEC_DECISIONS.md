# Specification Decisions for payout_choice

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending** covers 0 of 0 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| ABI | `first` (a) has domain `Field` and is public. | [Owner §3](../../../docs/specification.md#L27-L33) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `second` (b) has domain `Field` and is public. | [Owner §3](../../../docs/specification.md#L27-L33) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `take_second` (d) has domain `Field` and is private. | [Owner §3](../../../docs/specification.md#L27-L33) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `chosen` (c) has domain `Field` and is public. | [Owner §3](../../../docs/specification.md#L27-L33) and [conventions](../../../docs/specification.md#L7-L10) |
| [Selector domain (P_1)](SPECIFICATION.md#p-1) | The supplied field selector is binary. | [Owner §3](../../../docs/specification.md#L27-L33) |
| [First offer (P_2)](SPECIFICATION.md#p-2) | A zero selector pays the first amount. | [Owner §3](../../../docs/specification.md#L27-L33) |
| [Second offer (P_3)](SPECIFICATION.md#p-3) | A one selector pays the second amount. | [Owner §3](../../../docs/specification.md#L27-L33) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Gap decisions

None.

## 3. Left out of the ideal specification

Pending.

## 4. Corrections of this specification

Pending.
