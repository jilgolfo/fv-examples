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

The agent derived these requirements from the [owner specification](../../../docs/specification.md) for [price_band](../src/main.nr#L3) at `5b6bf5abf33226d656a7b412a06995fd51d428ba`. [D1](SPEC_DECISIONS.md#d1) and [D2](SPEC_DECISIONS.md#d2) record the modeling assumptions on rounding, endpoints and helper assignments.

## 2. Abstract

The basis-point rate must be at most 10000. The prover supplies the whole-unit width rounded down and the exact remainder. The order price must lie strictly inside both edges of that band and equal the supplied tick count times a positive tick. Every such assignment should pass. A zero width leaves no interior. The verifier checks the proof with the public inputs. There is no output value to disclose.

[P-shared.1](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) is refuted. The [lower edge is inclusive](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) and the upper edge is exclusive. The rate, decomposition and grid equality hold. A [zero tick](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) is possible only at zero price with a positive reference, full-width band and zero remainder. [Q-shared.1](../proofs/property_12/TRUSTBOUNDARY.md#case-analysis) holds over the full specified domain with the same private inputs and no additional hypothesis.

## 3. Notation and definitions

### 3.1 Arithmetic and representation

The [conventions](../../../docs/specification.md#L7-L10) use the BN254 scalar field of modulus 21888242871839275222246405745257275088548364400416034343698204186575808495617. Write $`U_n=\{0,\ldots,2^n-1\}`$ for unsigned representatives. All formulas compare mathematical integers, with juxtaposition denoting multiplication. No wraparound is allowed. Positions and scalar offsets start at zero.

### 3.2 Assignments

The [entry](../src/main.nr#L3-L11) takes `reference` (r), `band_bps` (b), `tick` (h), `price` (a), `width` (m), `rest` (d), `steps` (s) in order. All inputs vary over their full types, including any public value the verifier leaves free.

## 4. Circuit constants

| Constant | Value and meaning | Source |
| --- | --- | --- |
| B | 10000 basis points per unit, used at 32 and 64 bits | [Owner](../../../docs/specification.md#L32) |

## 5. Build parameters

There are no compile-time choices. See the [build record](../../../build-parameters.json).

<a name="compatibility-patches"></a>

**Compatibility patches.** None required.

## 6. Public inputs

The verifier receives x in ABI order (3 scalars, 96 bits).

| Argument position | Offsets in $x$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 0 | 0 | `reference: u32` | Reference price |
| 1 | 1 | `band_bps: u32` | Width in basis points |
| 2 | 2 | `tick: u32` | Tick size |

## 7. User-provided private inputs

The table uses y for w, the full private assignment. Unit adds no component. The prover supplies w in ABI order (4 scalars, 128 bits).

| Argument position | Offsets in $y$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 3 | 0 | `price: u32` | Order price |
| 4 | 1 | `width: u32` | Whole-unit half-width |
| 5 | 2 | `rest: u32` | Remainder |
| 6 | 3 | `steps: u32` | Tick count |

## 8. Auxiliary variables

| Quantity | Definition and domain | Used in |
| --- | --- | --- |
| Whole radius | $`\lfloor rb/B\rfloor`$ in the natural numbers | [Band](#p-2) |
| Residual | $`rb\bmod B`$ in $`\{0,\ldots,B-1\}`$ | [Band](#p-2) |

Euclidean uniqueness fixes m and d. For positive h, s must be the exact quotient of a by h. All three are supplied and held fixed.

## 9. Formal relation

S is the conjunction of the intended conditions below. Independently, [R(x,w)](../proofs/satisfiability/Witness.lean#L10-L12) requires the [generated entry](../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10) in its own Main.env to return unit from the empty state using these inputs without generics. Let t contain the intermediate values and final state. Failure is excluded.

```math
R(x,w)\iff\exists t,\;\mathrm{Run}(x,w,t).
```

## 10. Circuit statement

```math
x=(r,b,h)\in X=U_{32}^3,\quad w=(a,m,d,s)\in W=U_{32}^4.
```

### 10.1 Rate limit

[Owner](../../../docs/specification.md#L32). The first assertion must succeed.

<a name="p-1"></a>

**Soundness predicate $`P_1`$.**

```math
P_1(x,w)\iff b\le B.
```

<a name="q-1"></a>

**Completeness predicate $`Q_1`$.**

```math
Q_1(x,w)\iff b\le B.
```

### 10.2 Band and helpers

[Owner](../../../docs/specification.md#L33), [D1](SPEC_DECISIONS.md#d1) and [D2](SPEC_DECISIONS.md#d2). The shared width must allow checked subtraction. Products and sums must fit the indicated widths.

<a name="p-2"></a>

**Soundness predicate $`P_2`$.**

```math
P_2(x,w)\iff d\lt B\land rb=mB+d\land r\lt a+m\land a\lt r+m.
```

The [lower comparison](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) allows equality. Canonical division and the upper bound hold.

<a name="q-2"></a>

**Completeness predicate $`Q_2`$.**

```math
Q_2(x,w)\iff d\lt B\land rb=mB+d\land m\le r\land r\le a+m\land a\lt r+m.
```

### 10.3 Tick grid

[Owner](../../../docs/specification.md#L34) and [D2](SPEC_DECISIONS.md#d2). Use the supplied step count and widen before multiplication. The equality witnesses divisibility.

<a name="p-3"></a>

**Soundness predicate $`P_3`$.**

```math
P_3(x,w)\iff 0\lt h\land a=sh.
```

The [tick product](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) holds. The [positive-tick requirement](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) fails.

<a name="q-3"></a>

**Completeness predicate $`Q_3`$.**

```math
Q_3(x,w)\iff a=sh.
```

### 10.4 Combined circuit predicate

| Predicate | Definition |
| --- | --- |
| $`P_1(x,w)`$ | [Rate limit · soundness](#p-1) |
| $`Q_1(x,w)`$ | [Rate limit · completeness](#q-1) |
| $`P_2(x,w)`$ | [Band and helpers · soundness](#p-2) |
| $`Q_2(x,w)`$ | [Band and helpers · completeness](#q-2) |
| $`P_3(x,w)`$ | [Tick grid · soundness](#p-3) |
| $`Q_3(x,w)`$ | [Tick grid · completeness](#q-3) |

**Soundness.** Derive all stated guarantees from one accepted assignment.

```math
S(x,w)\iff\bigwedge_{i=1}^{3} P_i(x,w),\qquad
\forall x\in X,\;\forall w\in W,\quad R(x,w)\Rightarrow S(x,w).
```

**Completeness.** Establish all local guards on the same inputs and compose them into one successful trace. G requires correct call binding, evaluation of each intermediate with no overflow or underflow, and a final unit return by skip. The widened products, scaled width plus remainder and upper sum must fit u64. The difference must fit u32. The local Q predicates are independent of trace choices. The [proposition list](PROPOSITIONS.md) tracks all obligations.

```math
\begin{aligned}
S(x,w)&\Rightarrow\exists t,\;G(x,w,t)\land\bigwedge_{i=1}^{3}Q_i(x,w),\\
G(x,w,t)\land\bigwedge_{i=1}^{3}Q_i(x,w)&\Rightarrow\mathrm{Run}(x,w,t),\\
\forall x\in X,\;\forall w\in W,\quad S(x,w)&\Rightarrow R(x,w).
\end{aligned}
```

| Direction | Requirement | Established result and limits |
| --- | --- | --- |
| Soundness | $`R\Rightarrow S`$ | [P-shared.1](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) is refuted. The [lower edge is inclusive](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) and the upper edge is exclusive. The rate, decomposition and grid equality hold. A [zero tick](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) is possible only at zero price with a positive reference, full-width band and zero remainder. |
| Completeness | $`S\Rightarrow R`$ | [Q-shared.1](../proofs/property_12/TRUSTBOUNDARY.md#case-analysis) holds over the full specified domain with the same private inputs and no additional hypothesis. |

See [results and limits](SPEC_DECISIONS.md#3-results-and-limits).

## 11. Subcircuits and gadget contracts

Only builtins occur. The [extraction inventory](../transpile_lampe/TRUSTBOUNDARY.md) gives their semantics.

## 12. External verification requirements

| Responsible component | Check and point of enforcement | Source |
| --- | --- | --- |
| Verifier contract | Check the proof against x in ABI order before acceptance. No implementation was provided. | [Owner](../../../docs/specification.md#L3) |
