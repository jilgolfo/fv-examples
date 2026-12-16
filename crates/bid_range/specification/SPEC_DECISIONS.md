# Specification Decisions for bid_range

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending:** 1 of 1 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| [§6](SPECIFICATION.md#6-public-inputs) | `floor` unsigned 64 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L16) |
| [§6](SPECIFICATION.md#6-public-inputs) | `cap` unsigned 64 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L16) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | `bid` unsigned 64 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L17) |
| [Bid interval (P_1)](SPECIFICATION.md#p-1) | Strict floor $`R(x,w)\Rightarrow f\lt a`$ | [Owner](../../../docs/specification.md#L21) and [D1](#d1) |
| [Bid interval (P_1)](SPECIFICATION.md#p-1) | Strict cap $`R(x,w)\Rightarrow a\lt c`$ | [Owner](../../../docs/specification.md#L21) and [D1](#d1) |
| [Bid interval (P_1)](SPECIFICATION.md#p-1) | Full soundness $`R(x,w)\Rightarrow S(x,w)`$ | [Owner](../../../docs/specification.md#L10) |
| [Bid interval (Q_1)](SPECIFICATION.md#q-1) | Realize both comparisons $`S(x,w)\Rightarrow f\le a\land a\lt c`$ | [Owner](../../../docs/specification.md#L21) and [D1](#d1) |
| [Bid interval (Q_1)](SPECIFICATION.md#q-1) | Full completeness $`S(x,w)\Rightarrow R(x,w)`$ | [Owner](../../../docs/specification.md#L10) |

## 2. Gap decisions

| ID | Gap | Readings considered | Decision | Attack that the decision excludes | Cost for completeness | Review |
| --- | --- | --- | --- | --- | --- | --- |
| <a name="d1"></a>D1 | Does “between” include either endpoint? [Owner](../../../docs/specification.md#L21) | (a) Open, (b) closed, (c) include only floor as implemented, (d) include only cap | (a) Exclude both because neither equality is expressly authorized. | Submitting the floor or the cap as the bid. | Endpoint bids lose coverage. | decided by the agent, human review pending |

The [honest sample](../proofs/property_1/Model.lean#L10) meets all ideal clauses by Lean evaluation. No correction was needed.

**Readings compared**

These results concern the clauses affected by each decision. Values appear in ABI order. 

| Decision | Reading | Soundness under this reading | Completeness under this reading | Evidence |
| --- | --- | --- | --- | --- |
| D1 (a) | Open, adopted | Fails at (100,200,100) | Holds | [`floorCase`](../proofs/property_1/theorem_1.lean#L6) · [`completeness`](../proofs/property_5/theorem_5.lean#L11) |
| D1 (b) | Closed | Holds | Fails at (100,200,200) | [`closed`](../proofs/property_1/Readings.lean#L5) · [`capRejected`](../proofs/property_1/Readings.lean#L9) |
| D1 (c) | Floor only, as implemented | Holds | Holds | [`characterize`](../proofs/property_1/Model.lean#L37) |
| D1 (d) | Cap only | Fails at (100,200,100) | Fails at (100,200,200) | [`floorCase`](../proofs/property_1/theorem_1.lean#L6) · [`capRejected`](../proofs/property_1/Readings.lean#L9) |

## 3. Left out of the ideal specification

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W1 | [P1.1](PROPOSITIONS.md#soundness-propositions) | $`f\lt a`$ · [Bid interval (P_1)](SPECIFICATION.md#p-1) | $`f\le a`$ · [`Bid.floorBound`](../proofs/property_1/theorem_1.lean#L21) | The bid may equal the floor. | refuted | [`Bid.floorStrict`](../proofs/property_1/theorem_1.lean#L15) · [`Bid.floorCase`](../proofs/property_1/theorem_1.lean#L6) `(100, 200, 100)` |
| W-all | [P-shared.1](PROPOSITIONS.md#soundness-propositions) | $`R\Rightarrow S`$ | $`R\Rightarrow S^{*}`$, all unchanged clauses with the replacements above | The bid may equal the floor. | refuted | [`Bid.soundness`](../proofs/property_3/theorem_3.lean#L12) · [`Bid.retained`](../proofs/property_3/theorem_3.lean#L16) |

## 4. Corrections of this specification

None.
