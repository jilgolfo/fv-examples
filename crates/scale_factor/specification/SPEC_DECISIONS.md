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

The [sample and owner clause](../../../docs/specification.md#L67-L73) agree in [honest](../proofs/property_1/Facts.lean#L11). [formula](../proofs/property_1/Facts.lean#L18) gives the exact output. [zeroScale](../proofs/property_1/Facts.lean#L13) proves that input `21888242871839275217838484774961031246007050428528088939761107053157389710902` produces zero. The field squares this value to minus one. Every pair meeting the equation and the nonzero requirement can succeed.

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W1 | [P2.1](PROPOSITIONS.md) | [Nonzero divisor](SPECIFICATION.md#p-2) $`R(x,w)\Rightarrow (y\ne 0)`$ | The formula holds without a nonzero guarantee. | The return lacks a nonzero check. A square root of minus one gives scale zero. | refuted | [claim2](../proofs/property_2/theorem_2.lean#L11) · [formula](../proofs/property_1/Facts.lean#L18) |
| W2 | [P-shared.1](PROPOSITIONS.md) | [Joint guarantee](SPECIFICATION.md#p-2) $`R(x,w)\Rightarrow S(x,w)`$ | The formula holds without a nonzero guarantee. | The return lacks a nonzero check. A square root of minus one gives scale zero. | refuted | [claim3](../proofs/property_3/theorem_3.lean#L11) · [formula](../proofs/property_1/Facts.lean#L18) |
| W-all | [P-shared.1](PROPOSITIONS.md) | $`R\Rightarrow S`$ | Disproven. The square-plus-one formula holds and can return zero. | The return lacks a nonzero check. A square root of minus one gives scale zero. | refuted | [claim3](../proofs/property_3/theorem_3.lean#L11) · [formula](../proofs/property_1/Facts.lean#L18) |

## 4. Corrections of this specification

None.
