# Specification decisions for price_band

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

The [owner specification](../../../docs/specification.md) defines the assignment domains and requirements. Decision IDs identify agent modeling assumptions.

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| [§6](SPECIFICATION.md#6-public-inputs) | Unsigned 32-bit reference, band_bps, tick | [Owner requirement](../../../docs/specification.md#L27) and [Owner requirement](../../../docs/specification.md#L8) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | Unsigned 32-bit price, width, rest, steps | [Owner requirement](../../../docs/specification.md#L28) and [Owner requirement](../../../docs/specification.md#L8) |
| [§10.1](SPECIFICATION.md#p-1) | Basis point bound | [Owner requirement](../../../docs/specification.md#L32) |
| [§10.2](SPECIFICATION.md#p-2) | Exact lower and upper distances | D1 |
| [§10.2](SPECIFICATION.md#p-2) | Euclidean decomposition and remainder range | D2 |
| [§10.3](SPECIFICATION.md#p-3) | Positive tick | [Owner requirement](../../../docs/specification.md#L34) |
| [§10.3](SPECIFICATION.md#p-3) | Price is a multiple | [Owner requirement](../../../docs/specification.md#L34) |
| [§10.3](SPECIFICATION.md#p-3) | Binding of steps | D3 |

## 2. Final interpretations

| ID | Requirement | Adopted interpretation and basis | Effect on scope |
| --- | --- | --- | --- |
| D1 | Meaning of [within](../../../docs/specification.md#L33) | Use strict distance below the exact rational limit. Neither equality nor extra rounding latitude is authorized. | No obligation for equality, zero reference or zero band. Fractional limits still admit interior integers. |
| D2 | [Width and remainder](../../../docs/specification.md#L28) | Require the unique exact decomposition on supplied helpers so each represents its named quantity in basis points. | Incorrect helpers need not succeed even at a valid price. |
| D3 | [Step count](../../../docs/specification.md#L28) | Bind the supplied step count to the price at the required positive tick so the grid coordinate is unique. | A mismatched index need not succeed. |

## 3. Results and limits

| Proposition | Requirement | Established result or limit | Case analysis |
| --- | --- | --- | --- |
| P2.2 | $`R\Rightarrow 10000r\lt10000v+ra`$ | The lower price check admits equality at the exact distance limit. Distance on the lower side is at most the exact basis point limit. | [Trust boundary](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |
| P3.1 | $`R\Rightarrow 0\lt k`$ | The entry omits the positive tick check and accepts zero tick at zero price. A zero tick requires zero price. Every positive price has positive tick. | [Trust boundary](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | $`R\Rightarrow S`$ | The entry omits the positive tick check and accepts zero tick at zero price. The band is at most 10000 with exact division. The lower distance bound is inclusive and the upper strict. The grid product holds, and tick is positive unless price is zero. | [Trust boundary](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) |
| Q2.2 | $`S\Rightarrow v\lt r+d`$ | The strict upper check after rounding down can exclude an interior price. The upper guard holds precisely below reference plus whole width. | [Trust boundary](../proofs/property_10/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | $`S\Rightarrow R`$ | The strict upper check after rounding down can exclude an interior price. A valid assignment succeeds exactly below reference plus whole width. | [Trust boundary](../proofs/property_12/TRUSTBOUNDARY.md#case-analysis) |

**Soundness.** [P-shared.1](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) · Refuted. The band is at most 10000 with exact division. The lower distance bound is inclusive and the upper strict. The grid product holds, and tick is positive unless price is zero.

**Completeness.** [Q-shared.1](../proofs/property_12/TRUSTBOUNDARY.md#case-analysis) · Refuted. A valid assignment succeeds exactly below reference plus whole width.
