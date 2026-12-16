# Propositions for quota_slot

## Proposition index

The [entry](../src/main.nr#L2) uses v001. Quantifiers cover all [specified assignments](SPECIFICATION.md#10-circuit-statement).

**Satisfiability.** A successful assignment exists. [Case analysis](../proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis)

### Soundness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| P1.1 | **Slot membership**<br>$`R(x,w)\Rightarrow (b\lt a)`$ | Slot membership (P_1) | main | disproven | [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |

### Completeness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| Q1.1 | **Slot membership**<br>$`S(x,w)\Rightarrow (R(x,w))`$ | Slot membership (Q_1) | main | disproven | [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
