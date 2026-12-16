# Propositions for bid_range

## Proposition index

For `main` in v001, every row quantifies over all typed public x and private w in ABI order. R means a successful unit return and S means all intended clauses hold. The symbols and predicate numbers follow [§10 of the specification](SPECIFICATION.md#10-circuit-statement).

**Satisfiability.** Lean proved one successful assignment independently of the directional totals. [Case analysis](../proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis)

### Soundness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| P1.1 | **Strict floor**<br>$`R(x,w)\Rightarrow f\lt a`$ | Bid interval (P_1) | `main` | disproven | [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P1.2 | **Strict cap**<br>$`R(x,w)\Rightarrow a\lt c`$ | Bid interval (P_1) | `main` | verified | [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | **Full soundness**<br>$`R(x,w)\Rightarrow S(x,w)`$ | Bid interval (P_1) | `main` | disproven | [Case analysis](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |

### Completeness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| Q1.1 | **Realize both comparisons**<br>$`S(x,w)\Rightarrow f\le a\land a\lt c`$ | Bid interval (Q_1) | `main` | verified | [Case analysis](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | **Full completeness**<br>$`S(x,w)\Rightarrow R(x,w)`$ | Bid interval (Q_1) | `main` | verified | [Case analysis](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
