# Specification Decisions for mid_price

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending** covers 0 of 0 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| ABI | `bid` (a) has domain `u64` and is public. | [Owner §2](../../../docs/specification.md#L19-L25) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `ask` (b) has domain `u64` and is public. | [Owner §2](../../../docs/specification.md#L19-L25) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `mid` (c) has domain `u64` and is public. | [Owner §2](../../../docs/specification.md#L19-L25) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `odd` (d) has domain `bool` and is private. | [Owner §2](../../../docs/specification.md#L19-L25) and [conventions](../../../docs/specification.md#L7-L10) |
| [Rounded midpoint (P_1)](SPECIFICATION.md#p-1) | The public midpoint is the floor of the mathematical average. | [Owner §2](../../../docs/specification.md#L19-L25) |
| [Parity (P_2)](SPECIFICATION.md#p-2) | The private bit equals the parity of the mathematical sum. | [Owner §2](../../../docs/specification.md#L19-L25) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Gap decisions

None.

## 3. Left out of the ideal specification

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W1 | [Q1.1](PROPOSITIONS.md) | [Rounded midpoint](SPECIFICATION.md#q-1) $`S(x,w)\Rightarrow (a+b\lt 2^{64})`$ | For valid values, exactly sums below 2⁶⁴ succeed. | The u64 addition rejects a valid midpoint when bid and ask are both 2⁶³. | refuted | [claim4](../proofs/property_4/theorem_4.lean#L11) · [exactMid](../proofs/property_1/Facts.lean#L10) |
| W2 | [Q-shared.1](PROPOSITIONS.md) | [Joint execution](SPECIFICATION.md#q-2) $`S(x,w)\Rightarrow R(x,w)`$ | For valid values, exactly sums below 2⁶⁴ succeed. | The u64 addition rejects a valid midpoint when bid and ask are both 2⁶³. | refuted | [claim6](../proofs/property_6/theorem_6.lean#L11) · [exactMid](../proofs/property_1/Facts.lean#L10) |
| W-all | [P-shared.1](PROPOSITIONS.md) | $`R\Rightarrow S`$ | Verified for the floor and parity. | nothing | nothing left out | [claim3](../proofs/property_3/theorem_3.lean#L11) |

## 4. Corrections of this specification

None.
