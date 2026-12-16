# Specification decisions for pool_fee

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| ABI | `amount` (a) has domain `u64` and is public. | [Owner §5](../../../docs/specification.md#L43-L49) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `rate_bps` (b) has domain `u64` and is public. | [Owner §5](../../../docs/specification.md#L43-L49) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `fee` (c) has domain `u64` and is public. | [Owner §5](../../../docs/specification.md#L43-L49) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `rest` (d) has domain `u64` and is private. | [Owner §5](../../../docs/specification.md#L43-L49) and [conventions](../../../docs/specification.md#L7-L10) |
| [Rate cap (P_1)](SPECIFICATION.md#p-1) | The basis point rate is at most 10000. | [Owner §5](../../../docs/specification.md#L43-L49) |
| [Whole fee (P_2)](SPECIFICATION.md#p-2) | The fee is the integer quotient. | [Owner §5](../../../docs/specification.md#L43-L49) and D1 |
| [Remainder (P_3)](SPECIFICATION.md#p-3) | The private helper is the unique Euclidean remainder. | [Owner §5](../../../docs/specification.md#L43-L49) and D2 |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Final interpretations

| ID | Requirement | Adopted interpretation and basis | Effect on scope |
| --- | --- | --- | --- |
| D1 | Fee rounding | Use the largest whole amount no greater than the proportional charge. The [example](../Prover.toml) admits fractional accrual. | Agent assumption. Only the floor is valid. |
| D2 | Private helper | Use the exact residual numerator in ten-thousandths to preserve every fractional unit. | Agent assumption. The helper is uniquely determined. |

## 3. Results and limits

Both directions hold over the full specified domain.

**Soundness.** Verified for the rate cap, floor fee and exact remainder under D1 and D2. [P-shared.1](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis)

**Completeness.** Verified for all assignments under the same interpretation. [Q-shared.1](../proofs/property_8/TRUSTBOUNDARY.md#case-analysis)
