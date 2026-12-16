# Trust boundary for secret_commitment P2.1

## Claim

For all [specified assignments](../../specification/SPECIFICATION.md#10-circuit-statement), $`R(x,w)\land R(x^{\prime},w^{\prime})\Rightarrow (a\ne a^{\prime}\Rightarrow y\ne y^{\prime})`$.

## Checked declaration

Pending.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Unique opening | proof open | none | [secret_commitment main](../../src/main.nr#L2-L4) | none found |

Check this obligation against [run](../satisfiability/Execution.lean#L12).

## Circuit trust boundary

No external check credited.

<details>
<summary>Compiler assumptions</summary>

Kernel dependencies await a checked theorem.

</details>

<details>
<summary>Lean standard assumptions</summary>

Kernel dependencies await a checked theorem.

</details>
