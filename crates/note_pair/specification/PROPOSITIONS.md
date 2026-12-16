# Propositions for note_pair

## Proposition index

The [entry](../src/main.nr#L2) uses v001. Quantifiers cover all [specified assignments](SPECIFICATION.md#10-circuit-statement).

**Satisfiability.** A successful assignment exists. [Case analysis](../proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis)

### Soundness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| P1.1 | **Distinct notes**<br>$`R(x,w)\Rightarrow (a\ne b)`$ | Distinct notes (P_1) | main | verified | [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P2.1 | **Merged total**<br>$`R(x,w)\Rightarrow ([a+b]=c)`$ | Merged total (P_2) | main | verified | [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | **Joint guarantee**<br>$`R(x,w)\Rightarrow S(x,w)`$ | Distinct notes (P_1)<br>Merged total (P_2) | main | verified | [Case analysis](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |

### Completeness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| Q1.1 | **Distinct notes**<br>$`S(x,w)\Rightarrow (a\lt b)`$ | Distinct notes (Q_1) | main | disproven | [Case analysis](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| Q2.1 | **Merged total**<br>$`S(x,w)\Rightarrow ([a]+[b]=c)`$ | Merged total (Q_2) | main | verified | [Case analysis](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | **Joint execution**<br>$`S(x,w)\Rightarrow R(x,w)`$ | Distinct notes (Q_1)<br>Merged total (Q_2) | main | disproven | [Case analysis](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |
