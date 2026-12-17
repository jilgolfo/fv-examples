# Derived Circuit Specification for bid_range

- [Derived Proposition List for bid_range](PROPOSITIONS.md)
- [Specification decisions](SPEC_DECISIONS.md)
- [Build parameters](#5-build-parameters)
- [Public inputs](#6-public-inputs)
- [User-provided private inputs](#7-user-provided-private-inputs)
- [Circuit statement](#10-circuit-statement)
- [External verification requirements](#12-external-verification-requirements)
- [Original specification](../../../docs/specification.md)

## 1. Disclaimer

This circuit specification was automatically derived from the [official specification](../../../docs/specification.md).

Where the sources leave a requirement open, this specification takes the strictest reading. The [specification decisions](SPEC_DECISIONS.md) list each such decision and each clause that the circuit does not meet.

## 2. Abstract

A bid should succeed exactly when strictly above the public floor and strictly below the public cap. The verifier must check the proof with the intended public inputs. Success returns unit and reveals no price through a return value.

## 3. Notation and definitions

### 3.1 Arithmetic and representation

The BN254 scalar modulus is 21888242871839275222246405745257275088548364400416034343698204186575808495617. Use natural representatives in $`U_n=\{0,\ldots,2^n-1\}`$ and ordinary integer comparisons. Checked arithmetic must fit its output width. The [owner conventions](../../../docs/specification.md#L7-L10) apply to the [ABI and checks](../src/main.nr#L3-L6) at `5b6bf5abf33226d656a7b412a06995fd51d428ba`.

### 3.2 Order

Strict order excludes equality. Reversed or equal bounds give an empty interval.

## 4. Circuit constants

No additional constants.

## 5. Build parameters

There are no build parameters.

<a name="compatibility-patches"></a>

**Compatibility patches.** None required.

## 6. Public inputs

The verifier reads x in ABI order, 128 bits in total. Positions and scalar offsets start at zero. Unit adds no coordinate.

| Argument position | Offsets in $x$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 0 | 0 | `floor: u64` (f) | Auction floor |
| 1 | 1 | `cap: u64` (c) | Auction cap |

## 7. User-provided private inputs

The prover supplies w (called y in the heading) in ABI order, 64 bits in total. Positions and scalar offsets start at zero. Unit adds no coordinate.

| Argument position | Offsets in $y$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 2 | 0 | `bid: u64` (b) | Sealed bid |

## 8. Auxiliary variables

No extra witness values.

## 9. Formal relation

S requires all P predicates in §10 for the same supplied public and private values. R requires one successful execution of [the generated entry](../transpile_lampe/bid_range-0.0.0/Extracted/Main.lean#L10) with no generics, in its [combined environment](../transpile_lampe/bid_range-0.0.0/Extracted.lean#L9), from empty state to some final state and unit. The internal trace t includes that state. Failure is excluded by [the Lean definition](../proofs/satisfiability/Sample.lean#L7-L10). Only internal execution choices are existential.

```math
R(x,w)\iff\exists t,\;\mathrm{Run}(x,w,t).
```

## 10. Circuit statement

```math
x=(f,c)\in X=U_{64}^2,\qquad w=(b)\in W=U_{64}^1.
```

### 10.1 Bid interval

D1. See [clause coverage](SPEC_DECISIONS.md#1-coverage-of-the-specification).

<a name="p-1"></a>

**Soundness predicate $`P_1`$.** Acceptance must establish this condition on the original arguments.

```math
P_1(x,w)\iff f\lt b\land b\lt c.
```

<a name="q-1"></a>

**Completeness predicate $`Q_1`$.** These local guards must hold on each valid assignment, with their checked operations defined on the same inputs.

```math
Q_1(x,w)\iff f\le b\land b\lt c.
```

### 10.2 Combined circuit predicate

| Predicate | Definition |
| --- | --- |
| $`P_1(x,w)`$ | [Bid interval · soundness](#p-1) |
| $`Q_1(x,w)`$ | [Bid interval · completeness](#q-1) |

**Soundness.** For every assignment show acceptance implies all intended clauses.

```math
\forall x\in X,\;\forall w\in W,\quad R(x,w)\Rightarrow S(x,w),\qquad S(x,w)\iff \bigwedge_{i=1}^{1} P_i(x,w).
```

**Completeness.** Establish all Q guards and overflow bounds together, bind every operation to the supplied values and construct one successful unit return. The [propositions](PROPOSITIONS.md#proposition-index) track each obligation and the joint result.

```math
\forall x\in X,\;\forall w\in W,\quad S(x,w)\Rightarrow \bigwedge_{i=1}^{1} Q_i(x,w)\Rightarrow R(x,w).
```

## 11. Subcircuits and gadget contracts

No named subcircuits. [ABI and checks](../src/main.nr#L3-L6) uses only deterministic builtins. The Q conditions provide the truth of the assertions. Comparisons use unsigned order.

## 12. External verification requirements

| Responsible component | Check and point of enforcement | Source |
| --- | --- | --- |
| Exchange verifier | At acceptance check the proof against the intended public vector and circuit. No implementation supplied. | [Owner requirement](../../../docs/specification.md#L3) |
