# Specification decisions for note_pair

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| ABI | `first` (a) has domain `u64` and is private. | [Owner §7](../../../docs/specification.md#L59-L65) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `second` (b) has domain `u64` and is private. | [Owner §7](../../../docs/specification.md#L59-L65) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `total` (c) has domain `Field` and is public. | [Owner §7](../../../docs/specification.md#L59-L65) and [conventions](../../../docs/specification.md#L7-L10) |
| [Distinct notes (P_1)](SPECIFICATION.md#p-1) | The notes must differ, with no restriction on order. | [Owner §7](../../../docs/specification.md#L59-L65) |
| [Merged total (P_2)](SPECIFICATION.md#p-2) | The public field total is the sum of the unsigned notes. | [Owner §7](../../../docs/specification.md#L59-L65) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Final interpretations

The cited sources specify every requirement. No additional interpretation was needed.

## 3. Results and limits

| Proposition | Requirement | Established result or limit | Case analysis |
| --- | --- | --- | --- |
| Q1.1 | $`S(x,w)\Rightarrow (a\lt b)`$ | Strict order rejects distinct notes 5 and 3 with total 8. | [Trust boundary](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | $`S(x,w)\Rightarrow R(x,w)`$ | Strict order rejects distinct notes 5 and 3 with total 8. | [Trust boundary](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |

**Soundness.** Verified for distinctness and the field sum. [P-shared.1](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis)

**Completeness.** Disproven. Valid assignments succeed exactly when first is less than second. [Q-shared.1](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis)
