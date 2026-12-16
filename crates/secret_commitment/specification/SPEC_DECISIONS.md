# Specification Decisions for secret_commitment

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending** covers 0 of 0 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| ABI | `secret` (a) has domain `[u8; 32]` and is private. | [Owner §9](../../../docs/specification.md#L75-L81) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `commitment` (y) has domain `[u8; 32]` and is public. | [Owner §9](../../../docs/specification.md#L75-L81) and [conventions](../../../docs/specification.md#L7-L10) |
| [Digest binding (P_1)](SPECIFICATION.md#p-1) | Each returned byte vector is the BLAKE3 digest. | [Owner §9](../../../docs/specification.md#L75-L81) |
| [Unique opening (P_2)](SPECIFICATION.md#p-2) | Two distinct 32-byte inputs have different commitments. | [Owner §9](../../../docs/specification.md#L75-L81) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Gap decisions

None.

## 3. Left out of the ideal specification

Pending.

## 4. Corrections of this specification

Pending.
