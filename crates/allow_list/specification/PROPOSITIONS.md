# Propositions for allow_list

## Proposition index

The [entry](../src/main.nr#L2) uses v001. Quantifiers cover all [specified assignments](SPECIFICATION.md#10-circuit-statement).

**Satisfiability.** A successful assignment exists. [Case analysis](../proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis)

### Soundness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| P1.1 | **Membership**<br>$`R(x,w)\Rightarrow (\exists i\in\{0,1,2,3\},\ a_i=b)`$ | Membership (P_1) | main | verified | [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |

### Completeness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| Q1.1 | **Membership**<br>$`S(x,w)\Rightarrow (R(x,w))`$ | Membership (Q_1) | main | verified | [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
