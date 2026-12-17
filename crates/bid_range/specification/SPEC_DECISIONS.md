# Specification decisions for bid_range

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

The [owner specification](../../../docs/specification.md) defines the assignment domains and requirements. Decision IDs identify agent modeling assumptions.

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| [§6](SPECIFICATION.md#6-public-inputs) | Unsigned 64-bit floor, cap | [Owner requirement](../../../docs/specification.md#L16) and [Owner requirement](../../../docs/specification.md#L8) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | Unsigned 64-bit bid | [Owner requirement](../../../docs/specification.md#L17) and [Owner requirement](../../../docs/specification.md#L8) |
| [§10.1](SPECIFICATION.md#p-1) | Strict floor | D1 |
| [§10.1](SPECIFICATION.md#p-1) | Strict cap | D1 |

## 2. Final interpretations

| ID | Requirement | Adopted interpretation and basis | Effect on scope |
| --- | --- | --- | --- |
| D1 | Meaning of [between](../../../docs/specification.md#L21) | Require both strict inequalities because neither endpoint is expressly authorized. | Neither endpoint is required to succeed. Equal bounds admit no bid. |

## 3. Results and limits

| Proposition | Requirement | Established result or limit | Case analysis |
| --- | --- | --- | --- |
| P1.1 | $`R\Rightarrow f\lt b`$ | The bid may equal the floor because the lower comparison includes equality. The bid is at least the floor. | [Trust boundary](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | $`R\Rightarrow S`$ | The bid may equal the floor because the lower comparison includes equality. The bid is at least the floor and strictly below the cap. | [Trust boundary](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |

**Soundness.** [P-shared.1](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) · Refuted. The bid is at least the floor and strictly below the cap.

**Completeness.** [Q-shared.1](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) · Verified for all bids strictly between floor and cap.
