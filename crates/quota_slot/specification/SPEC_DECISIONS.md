# Specification decisions for quota_slot

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| ABI | `limit` (a) has domain `u32` and is public. | [Owner §4](../../../docs/specification.md#L35-L41) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `slot` (b) has domain `u32` and is private. | [Owner §4](../../../docs/specification.md#L35-L41) and [conventions](../../../docs/specification.md#L7-L10) |
| [Slot membership (P_1)](SPECIFICATION.md#p-1) | The slot is strictly below the count, including slot zero for any positive count. | [Owner §4](../../../docs/specification.md#L35-L41) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Final interpretations

The cited sources specify every requirement. No additional interpretation was needed.

## 3. Results and limits

| Proposition | Requirement | Established result or limit | Case analysis |
| --- | --- | --- | --- |
| P1.1 | $`R(x,w)\Rightarrow (b\lt a)`$ | The upper bound includes the limit. Slot 3 succeeds for limit 3. | [Trust boundary](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| Q1.1 | $`S(x,w)\Rightarrow (R(x,w))`$ | The lower bound excludes slot zero even for limit 3. | [Trust boundary](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |

**Soundness.** Disproven. The circuit accepts slots 1 through the limit inclusive. [P1.1](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis)

**Completeness.** Disproven. Of the valid slots, only zero is refused. [Q1.1](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis)
