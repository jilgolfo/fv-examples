# Specification Decisions for payout_choice

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending** covers 0 of 0 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| ABI | `first` (a) has domain `Field` and is public. | [Owner §3](../../../docs/specification.md#L27-L33) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `second` (b) has domain `Field` and is public. | [Owner §3](../../../docs/specification.md#L27-L33) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `take_second` (d) has domain `Field` and is private. | [Owner §3](../../../docs/specification.md#L27-L33) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `chosen` (c) has domain `Field` and is public. | [Owner §3](../../../docs/specification.md#L27-L33) and [conventions](../../../docs/specification.md#L7-L10) |
| [Selector domain (P_1)](SPECIFICATION.md#p-1) | The supplied field selector is binary. | [Owner §3](../../../docs/specification.md#L27-L33) |
| [First offer (P_2)](SPECIFICATION.md#p-2) | A zero selector pays the first amount. | [Owner §3](../../../docs/specification.md#L27-L33) |
| [Second offer (P_3)](SPECIFICATION.md#p-3) | A one selector pays the second amount. | [Owner §3](../../../docs/specification.md#L27-L33) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Gap decisions

None.

## 3. Left out of the ideal specification

The [sample and owner clause](../../../docs/specification.md#L27-L33) agree in [honest](../proofs/property_1/Facts.lean#L10). [branches](../proofs/property_1/Facts.lean#L15) proves both guarded payouts. The field expression leaves the original selector unrestricted. [third](../proofs/property_1/Facts.lean#L20) establishes acceptance of (5, 9, 2, 13) and excludes every binary opening for this public payout. [pay](../proofs/property_1/Facts.lean#L28) covers all valid selectors.

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W1 | [P1.1](PROPOSITIONS.md) | [Selector domain](SPECIFICATION.md#p-1) $`R(x,w)\Rightarrow (d\in\{0,1\})`$ | No selector-domain guarantee. Both conditional payouts still hold. | The selector lacks a bit check. Selector 2 pays 13 from offers 5 and 9. | refuted | [claim1](../proofs/property_1/theorem_1.lean#L11) · [branches](../proofs/property_1/Facts.lean#L15) |
| W2 | [P-shared.1](PROPOSITIONS.md) | [Joint guarantee](SPECIFICATION.md#p-3) $`R(x,w)\Rightarrow S(x,w)`$ | No selector-domain guarantee. Both conditional payouts still hold. | The selector lacks a bit check. Selector 2 pays 13 from offers 5 and 9. | refuted | [claim4](../proofs/property_4/theorem_4.lean#L11) · [branches](../proofs/property_1/Facts.lean#L15) |
| W-all | [P-shared.1](PROPOSITIONS.md) | $`R\Rightarrow S`$ | Disproven. Both selector branches hold, but a third payout is possible. | The selector lacks a bit check. Selector 2 pays 13 from offers 5 and 9. | refuted | [claim4](../proofs/property_4/theorem_4.lean#L11) · [branches](../proofs/property_1/Facts.lean#L15) |

## 4. Corrections of this specification

None.
