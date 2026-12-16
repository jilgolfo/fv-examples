# Trust boundary for mid_price Q1.1

## Claim

For all [specified assignments](../../specification/SPECIFICATION.md#10-circuit-statement), $`S(x,w)\Rightarrow (a+b\lt 2^{64})`$.

## Checked declaration

Pending.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Rounded midpoint | proof open | none | [mid_price main](../../src/main.nr#L2-L4) | none found |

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
