# Circuit specification for bid_range

- [Proposition list](PROPOSITIONS.md)
- [Specification decisions](SPEC_DECISIONS.md)
- [Build parameters](#5-build-parameters)
- [Public inputs](#6-public-inputs)
- [User-provided private inputs](#7-user-provided-private-inputs)
- [Circuit statement](#10-circuit-statement)
- [External verification requirements](#12-external-verification-requirements)
- [Original specification](../../../docs/specification.md)

## 1. Scope and provenance

The agent derived these requirements from the [owner specification](../../../docs/specification.md) for [bid_range](../src/main.nr#L3) at `5b6bf5abf33226d656a7b412a06995fd51d428ba`. [D1](SPEC_DECISIONS.md#d1) records the modeling assumption on endpoints.

## 2. Abstract

The bid must strictly exceed the auction floor and fall strictly below the cap. Every such bid should pass. Equal or reversed limits admit no bid. The verifier checks the proof with the public inputs. There is no output value to disclose.

[P-shared.1](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) is refuted. The [floor is inclusive](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) and the cap is exclusive. [Q-shared.1](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) holds over the full specified domain with the same private inputs and no additional hypothesis.

## 3. Notation and definitions

### 3.1 Arithmetic and representation

The [conventions](../../../docs/specification.md#L7-L10) use the BN254 scalar field of modulus 21888242871839275222246405745257275088548364400416034343698204186575808495617. Write $`U_n=\{0,\ldots,2^n-1\}`$ for unsigned representatives. All formulas compare mathematical integers, with juxtaposition denoting multiplication. No wraparound is allowed. Positions and scalar offsets start at zero.

### 3.2 Assignments

The [entry](../src/main.nr#L3-L6) takes `floor` (f), `cap` (c), `bid` (a) in order. All inputs vary over their full types, including any public value the verifier leaves free.

## 4. Circuit constants

No additional constants.

## 5. Build parameters

There are no compile-time choices. See the [build record](../../../build-parameters.json).

<a name="compatibility-patches"></a>

**Compatibility patches.** None required.

## 6. Public inputs

The verifier receives x in ABI order (2 scalars, 128 bits).

| Argument position | Offsets in $x$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 0 | 0 | `floor: u64` | Auction floor |
| 1 | 1 | `cap: u64` | Auction cap |

## 7. User-provided private inputs

The table uses y for w, the full private assignment. Unit adds no component. The prover supplies w in ABI order (1 scalars, 64 bits).

| Argument position | Offsets in $y$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 2 | 0 | `bid: u64` | Sealed bid |

## 8. Auxiliary variables

No helper values or hints.

## 9. Formal relation

S is the conjunction of the intended conditions below. Independently, [R(x,w)](../proofs/satisfiability/Witness.lean#L10-L12) requires the [generated entry](../transpile_lampe/bid_range-0.0.0/Extracted/Main.lean#L10) in its own Main.env to return unit from the empty state using these inputs without generics. Let t contain the intermediate values and final state. Failure is excluded.

```math
R(x,w)\iff\exists t,\;\mathrm{Run}(x,w,t).
```

## 10. Circuit statement

```math
x=(f,c)\in X=U_{64}^2,\quad w=a\in W=U_{64}.
```

### 10.1 Bid interval

[Owner](../../../docs/specification.md#L21) and [D1](SPEC_DECISIONS.md#d1). Both comparisons must succeed on the original bid.

<a name="p-1"></a>

**Soundness predicate $`P_1`$.**

```math
P_1(x,w)\iff f\lt a\land a\lt c.
```

The [floor check](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) permits equality.

<a name="q-1"></a>

**Completeness predicate $`Q_1`$.**

```math
Q_1(x,w)\iff f\le a\land a\lt c.
```

### 10.2 Combined circuit predicate

| Predicate | Definition |
| --- | --- |
| $`P_1(x,w)`$ | [Bid interval · soundness](#p-1) |
| $`Q_1(x,w)`$ | [Bid interval · completeness](#q-1) |

**Soundness.** Derive all stated guarantees from one accepted assignment.

```math
S(x,w)\iff\bigwedge_{i=1}^{1} P_i(x,w),\qquad
\forall x\in X,\;\forall w\in W,\quad R(x,w)\Rightarrow S(x,w).
```

**Completeness.** Establish all local guards on the same inputs and compose them into one successful trace. G requires correct call binding, evaluation of each intermediate with no overflow or underflow, and a final unit return by skip.  The local Q predicates are independent of trace choices. The [proposition list](PROPOSITIONS.md) tracks all obligations.

```math
\begin{aligned}
S(x,w)&\Rightarrow\exists t,\;G(x,w,t)\land\bigwedge_{i=1}^{1}Q_i(x,w),\\
G(x,w,t)\land\bigwedge_{i=1}^{1}Q_i(x,w)&\Rightarrow\mathrm{Run}(x,w,t),\\
\forall x\in X,\;\forall w\in W,\quad S(x,w)&\Rightarrow R(x,w).
\end{aligned}
```

| Direction | Requirement | Established result and limits |
| --- | --- | --- |
| Soundness | $`R\Rightarrow S`$ | [P-shared.1](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) is refuted. The [floor is inclusive](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) and the cap is exclusive. |
| Completeness | $`S\Rightarrow R`$ | [Q-shared.1](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) holds over the full specified domain with the same private inputs and no additional hypothesis. |

See [results and limits](SPEC_DECISIONS.md#3-results-and-limits).

## 11. Subcircuits and gadget contracts

Only builtins occur. The [extraction inventory](../transpile_lampe/TRUSTBOUNDARY.md) gives their semantics.

## 12. External verification requirements

| Responsible component | Check and point of enforcement | Source |
| --- | --- | --- |
| Verifier contract | Check the proof against x in ABI order before acceptance. No implementation was provided. | [Owner](../../../docs/specification.md#L3) |
