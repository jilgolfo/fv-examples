# Specification Decisions for scale_factor

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending** covers 0 of 0 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| ABI | `x` (a) has domain `Field` and is private. | [Owner §8](../../../docs/specification.md#L67-L73) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `scale` (y) has domain `Field` and is public. | [Owner §8](../../../docs/specification.md#L67-L73) and [conventions](../../../docs/specification.md#L7-L10) |
| [Scale formula (P_1)](SPECIFICATION.md#p-1) | The returned scale is the square plus one. | [Owner §8](../../../docs/specification.md#L67-L73) |
| [Nonzero divisor (P_2)](SPECIFICATION.md#p-2) | The returned divisor cannot vanish. | [Owner §8](../../../docs/specification.md#L67-L73) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Gap decisions

None.

## 3. Left out of the ideal specification

Pending.

## 4. Corrections of this specification

Pending.
