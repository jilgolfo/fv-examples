# Propositions for bid_range

## Proposition index

For v001 main, each row quantifies over the full typed ABI. R means successful return and S means all intended clauses in [§10](SPECIFICATION.md#10-circuit-statement).

**Satisfiability.** The sample bid 150 between 100 and 200 returns unit. [Case analysis](../proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis)

### Soundness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| P1.1 | The bid may equal the floor because the lower comparison includes equality.<br>**Strict floor**<br>$`R\Rightarrow f\lt b`$ | Bid interval (P_1) | main | disproven | [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P1.2 | **Strict cap**<br>$`R\Rightarrow b\lt c`$ | Bid interval (P_1) | main | verified | [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | The bid may equal the floor because the lower comparison includes equality.<br>**Both bid bounds**<br>$`R\Rightarrow S`$ | Bid interval (P_1) | main | disproven | [Case analysis](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |

### Completeness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| Q1.1 | **Both comparison guards**<br>$`S\Rightarrow f\le b\land b\lt c`$ | Bid interval (Q_1) | main | verified | [Case analysis](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | **Accept every valid bid**<br>$`S\Rightarrow R`$ | Bid interval (Q_1) | main | verified | [Case analysis](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
