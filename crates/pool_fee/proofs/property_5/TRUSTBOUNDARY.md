# Trust boundary for pool_fee Q1.1

## Claim

For all [specified assignments](../../specification/SPECIFICATION.md#10-circuit-statement), $`S(x,w)\Rightarrow (b\le 10000)`$.

## Checked declaration

Pending.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Rate cap | proof open | none | [pool_fee main](../../src/main.nr#L2-L6) | none found |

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
