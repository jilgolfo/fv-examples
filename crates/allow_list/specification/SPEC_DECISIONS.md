# Specification decisions for allow_list

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| ABI | `list` (a) has domain `[Field; 4]` and is public. | [Owner §6](../../../docs/specification.md#L51-L57) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `item` (b) has domain `Field` and is private. | [Owner §6](../../../docs/specification.md#L51-L57) and [conventions](../../../docs/specification.md#L7-L10) |
| [Membership (P_1)](SPECIFICATION.md#p-1) | Some one of the four entries matches the supplied item. | [Owner §6](../../../docs/specification.md#L51-L57) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Final interpretations

The cited sources specify every requirement. No additional interpretation was needed.

## 3. Results and limits

Both directions hold over the full specified domain.

**Soundness.** Verified for membership among all four entries. [P1.1](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis)

**Completeness.** Verified for the constraints. The supplied search skips the last slot. [Q1.1](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis)
