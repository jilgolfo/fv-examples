# Circuit specification for price_band

- [Proposition list](PROPOSITIONS.md)
- [Specification decisions](SPEC_DECISIONS.md)
- [Build parameters](#5-build-parameters)
- [Public inputs](#6-public-inputs)
- [User-provided private inputs](#7-user-provided-private-inputs)
- [Circuit statement](#10-circuit-statement)
- [External verification requirements](#12-external-verification-requirements)
- [Original specification](../../../docs/specification.md)

## 1. Scope and provenance

This agent review translates the [owner requirements](../../../docs/specification.md#L23) for [main](../src/main.nr#L3). D1 specifies strict exact distance. D2 and D3 bind all three helper values. These are [agent modeling assumptions](SPEC_DECISIONS.md#2-final-interpretations).

## 2. Abstract

A price should succeed exactly when the band is at most 10000 basis points, the price is strictly within that exact distance of the reference and the price is on a positive tick grid. The supplied width, remainder and step count must describe that same calculation. The verifier must check the proof with the intended public inputs. Success returns unit and reveals no price through a return value.

[P-shared.1](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) · Refuted. The band is at most 10000 with exact division. The lower distance bound is inclusive and the upper strict. The grid product holds, and tick is positive unless price is zero. [Q-shared.1](../proofs/property_12/TRUSTBOUNDARY.md#case-analysis) · Refuted. A valid assignment succeeds exactly below reference plus whole width.

## 3. Notation and definitions

### 3.1 Arithmetic and representation

The BN254 scalar modulus is 21888242871839275222246405745257275088548364400416034343698204186575808495617. Use natural representatives in $`U_n=\{0,\ldots,2^n-1\}`$ and ordinary integer comparisons. Checked arithmetic must fit its output width. The [owner conventions](../../../docs/specification.md#L7-L10) apply to the [ABI and checks](../src/main.nr#L3-L23) at `5b6bf5abf33226d656a7b412a06995fd51d428ba`.

### 3.2 Distance

Compare the absolute price difference multiplied by 10000 with the reference multiplied by the band. Cross multiplication avoids fractional rounding and division by zero. The whole-unit width and remainder describe Euclidean division independently.

## 4. Circuit constants

| Constant | Value and meaning | Source |
| --- | --- | --- |
| 10000 | Basis points per unit, u32 bound and u64 divisor | [Owner requirement](../../../docs/specification.md#L32) |

## 5. Build parameters

There are no build parameters.

<a name="compatibility-patches"></a>

**Compatibility patches.** None required.

## 6. Public inputs

The verifier reads x in ABI order, 96 bits in total. Positions and scalar offsets start at zero. Unit adds no coordinate.

| Argument position | Offsets in $x$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 0 | 0 | `reference: u32` (r) | Reference price |
| 1 | 1 | `band_bps: u32` (a) | Band in basis points |
| 2 | 2 | `tick: u32` (k) | Tick size |

## 7. User-provided private inputs

The prover supplies w (called y in the heading) in ABI order, 128 bits in total. Positions and scalar offsets start at zero. Unit adds no coordinate.

| Argument position | Offsets in $y$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 3 | 0 | `price: u32` (v) | Sealed price |
| 4 | 1 | `width: u32` (d) | Whole price units |
| 5 | 2 | `rest: u32` (m) | Division remainder |
| 6 | 3 | `steps: u32` (s) | Grid index |

## 8. Auxiliary variables

| Quantity | Definition and domain | Used in |
| --- | --- | --- |
| D | $`D\iff ra=10000d+m\land m\lt10000`$ over naturals | Band and division |
| Products and sums | Use u64 after zero extension. The lower subtraction uses u32 and requires width at most reference. | Division, price bounds and grid |

## 9. Formal relation

S requires all P predicates in §10 for the same supplied public and private values. R requires one successful execution of [the generated entry](../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10) with no generics, in its [combined environment](../transpile_lampe/price_band-0.0.0/Extracted.lean#L9), from empty state to some final state and unit. The internal trace t includes that state. Failure is excluded by [the Lean definition](../proofs/satisfiability/Sample.lean#L7-L10). Only internal execution choices are existential.

```math
R(x,w)\iff\exists t,\;\mathrm{Run}(x,w,t).
```

## 10. Circuit statement

```math
x=(r,a,k)\in X=U_{32}^3,\qquad w=(v,d,m,s)\in W=U_{32}^4.
```

### 10.1 Basis points

[Owner requirement](../../../docs/specification.md#L32). See [clause coverage](SPEC_DECISIONS.md#1-coverage).

<a name="p-1"></a>

**Soundness predicate $`P_1`$.** Acceptance must establish this condition on the original arguments.

```math
P_1(x,w)\iff a\le 10000.
```

<a name="q-1"></a>

**Completeness predicate $`Q_1`$.** These local guards must hold on each valid assignment, with their checked operations defined on the same inputs.

```math
Q_1(x,w)\iff a\le 10000.
```

### 10.2 Band and division

D1 and D2. See [clause coverage](SPEC_DECISIONS.md#1-coverage).

The lower price check admits equality at the exact distance limit. [P2.2](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) The strict upper check after rounding down can exclude an interior price. [Q2.2](../proofs/property_10/TRUSTBOUNDARY.md#case-analysis)

<a name="p-2"></a>

**Soundness predicate $`P_2`$.** Acceptance must establish this condition on the original arguments.

```math
P_2(x,w)\iff D\land 10000r\lt10000v+ra\land10000v\lt10000r+ra.
```

<a name="q-2"></a>

**Completeness predicate $`Q_2`$.** These local guards must hold on each valid assignment, with their checked operations defined on the same inputs.

```math
Q_2(x,w)\iff D\land d\le r\land r-d\le v\land v\lt r+d.
```

### 10.3 Tick grid

[Owner requirement](../../../docs/specification.md#L34) and D3. See [clause coverage](SPEC_DECISIONS.md#1-coverage).

The entry omits the positive tick check and accepts zero tick at zero price. [P3.1](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis)

<a name="p-3"></a>

**Soundness predicate $`P_3`$.** Acceptance must establish this condition on the original arguments.

```math
P_3(x,w)\iff 0\lt k\land v=sk.
```

<a name="q-3"></a>

**Completeness predicate $`Q_3`$.** These local guards must hold on each valid assignment, with their checked operations defined on the same inputs.

```math
Q_3(x,w)\iff v=sk.
```

### 10.4 Combined circuit predicate

**Soundness goal.** Every accepted assignment must meet all intended clauses.

```math
\forall x\in X,\;\forall w\in W,\quad R(x,w)\Rightarrow S(x,w),\qquad S(x,w)\iff \bigwedge_{i=1}^{3} P_i(x,w).
```

**Completeness goal.** Every intended assignment must satisfy all Q guards and overflow bounds in a single execution returning unit. The [propositions](PROPOSITIONS.md#proposition-index) track each obligation and the joint result.

```math
\forall x\in X,\;\forall w\in W,\quad S(x,w)\Rightarrow \bigwedge_{i=1}^{3} Q_i(x,w)\Rightarrow R(x,w).
```

| Direction | Requirement | Established result and limits |
| --- | --- | --- |
| Soundness | $`R\Rightarrow S`$ | [P-shared.1](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) · Refuted. The band is at most 10000 with exact division. The lower distance bound is inclusive and the upper strict. The grid product holds, and tick is positive unless price is zero. |
| Completeness | $`S\Rightarrow R`$ | [Q-shared.1](../proofs/property_12/TRUSTBOUNDARY.md#case-analysis) · Refuted. A valid assignment succeeds exactly below reference plus whole width. |

See [results and limits](SPEC_DECISIONS.md#3-results-and-limits).

## 11. Subcircuits and gadget contracts

There are no named subcircuits. The [entry](../src/main.nr#L3-L23) uses only deterministic builtins. The Q conditions provide the truth of the assertions. Two u32 factors fit in u64, as do the scaled width plus remainder and the sum of two u32 values. Q2 guards subtraction.

## 12. External verification requirements

| Responsible component | Check and point of enforcement | Source |
| --- | --- | --- |
| Exchange verifier | At acceptance check the proof against the intended public vector and circuit. No implementation supplied. | [Owner requirement](../../../docs/specification.md#L3) |
