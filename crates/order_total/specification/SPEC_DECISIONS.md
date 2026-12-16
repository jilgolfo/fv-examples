# Specification decisions for order_total

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| ABI | `price` (a) has domain `u32` and is public. | [Owner §1](../../../docs/specification.md#L12-L17) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `quantity` (b) has domain `u32` and is public. | [Owner §1](../../../docs/specification.md#L12-L17) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `total` (c) has domain `u64` and is public. | [Owner §1](../../../docs/specification.md#L12-L17) and [conventions](../../../docs/specification.md#L7-L10) |
| [Exact product (P_1)](SPECIFICATION.md#p-1) | Multiply the two 32-bit values exactly and bind the 64-bit total. | [Owner §1](../../../docs/specification.md#L12-L17) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Final interpretations

The cited sources specify every requirement. No additional interpretation was needed.

## 3. Results and limits

Both directions hold over the full specified domain.

**Soundness.** Verified for the exact 64-bit total. [P1.1](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis)

**Completeness.** Verified for every 32-bit price and quantity with their correct total. [Q1.1](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis)
