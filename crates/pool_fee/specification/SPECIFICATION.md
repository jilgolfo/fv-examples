# Circuit specification for pool_fee

- [Proposition list](PROPOSITIONS.md)
- [Specification decisions](SPEC_DECISIONS.md)
- [Build parameters](#5-build-parameters)
- [Public inputs](#6-public-inputs)
- [User-provided private inputs](#7-user-provided-private-inputs)
- [Circuit statement](#10-circuit-statement)
- [External verification requirements](#12-external-verification-requirements)
- [Original specification](../../../docs/specification.md#L43-L49)

## 1. Scope and provenance

This agent review translates the [owner requirements](../../../docs/specification.md#L43-L49) for [pool_fee main](../src/main.nr#L2-L6) at main `035ae05`. D1 and D2 are agent assumptions on rounding and the private helper.

## 2. Abstract

The public rate may reach one hundred percent. The fee must equal the whole units of the charge rounded down, with the private remainder accounting for the fraction. Verified for the rate cap, floor fee and exact remainder under D1 and D2. Verified for all assignments under the same interpretation.

## 3. Notation and definitions

### 3.1 Arithmetic and representation

The BN254 scalar field has modulus 21888242871839275222246405745257275088548364400416034343698204186575808495617. Brackets embed a natural number into this field. Unsigned words denote natural numbers below two to the stated width. Boolean false and true denote zero and one. Integer expressions in requirements do not wrap. Field operations reduce modulo the prime. Indices start at zero and arrays use increasing index order.

## 4. Circuit constants

| Constant | Value and meaning | Source |
| --- | --- | --- |
| 10000 basis points per unit | Fixed for all assignments | [Owner §5](../../../docs/specification.md#L43-L49) |

## 5. Build parameters

There are no variable build parameters. The [build record](../../../build-parameters.json) fixes the toolchain for [pool_fee main](../src/main.nr#L2-L6) at local main `035ae05`.

<a name="compatibility-patches"></a>

**Compatibility patches.** None required.

## 6. Public inputs

The verifier uses the public vector x. There are 3 scalar coordinates. Argument positions start at one and offsets at zero.

| Argument position | Offsets in $x$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 1 | 0 | `amount` as `u64` | a denotes transfer amount |
| 2 | 1 | `rate_bps` as `u64` | b denotes basis points |
| 3 | 2 | `fee` as `u64` | c denotes pool charge |

## 7. User-provided private inputs

The header y denotes the private vector w. Internal choices extend it. There are 1 scalar coordinates. Argument positions start at one and offsets at zero.

| Argument position | Offsets in $y$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 4 | 0 | `rest` as `u64` | d denotes fractional numerator |

## 8. Auxiliary variables

| Quantity | Definition and domain | Used in |
| --- | --- | --- |
| Scaled numerator | ab in the field | [pool_fee main](../src/main.nr#L2-L6) |

## 9. Formal relation

The intended relation S is the conjunction of the requirements below for the same supplied values. [R](../proofs/satisfiability/Execution.lean#L9) holds exactly when some internal execution t of the extracted main in its generated environment returns successfully from empty state with the assigned output. Unit adds no coordinate. The [execution semantics](../../shared_proof_support/satisfiability/Core.lean#L14) allow any final state and quantify over internal choices. Every field and word of the specified type is in scope. No additional caller restrictions apply.

## 10. Circuit statement

Let x = (a,b,c) and w = (d) in the domains above. Use [Owner §5](../../../docs/specification.md#L43-L49) and the [clause map](SPEC_DECISIONS.md#1-coverage). In each Q predicate, R denotes a successful run on these values with the shared trace t.

Decisions D1 and D2 fix rounding and the residual.

### 10.1 Rate cap

The basis point rate is at most 10000.

<a name="p-1"></a>

**Soundness predicate** $`P_1`$ requires $`b\le 10000`$.

<a name="q-1"></a>

**Completeness predicate** $`Q_1`$ requires $`b\le 10000`$ on the valid assignment.

### 10.2 Whole fee

The fee is the integer quotient.

<a name="p-2"></a>

**Soundness predicate** $`P_2`$ requires $`c=\lfloor ab/10000\rfloor`$.

<a name="q-2"></a>

**Completeness predicate** $`Q_2`$ requires $`[a][b]=[c][10000]+[d]`$ on the valid assignment.

### 10.3 Remainder

The private helper is the unique Euclidean remainder.

<a name="p-3"></a>

**Soundness predicate** $`P_3`$ requires $`d=ab\bmod 10000`$.

<a name="q-3"></a>

**Completeness predicate** $`Q_3`$ requires $`d\lt 10000`$ on the valid assignment.

### 10.4 Combined circuit predicate

| Predicate | Definition |
| --- | --- |
| $`P_1`$ | [Rate cap · soundness](#p-1) |
| $`Q_1`$ | [Rate cap · completeness](#q-1) |
| $`P_2`$ | [Whole fee · soundness](#p-2) |
| $`Q_2`$ | [Whole fee · completeness](#q-2) |
| $`P_3`$ | [Remainder · soundness](#p-3) |
| $`Q_3`$ | [Remainder · completeness](#q-3) |

**Soundness.** Derive each P from acceptance. Together they give S.

**Completeness.** Realize all Q predicates with the same inputs and a compatible execution. In particular, discharge all checks in main. Check the rate cap and remainder range, then compare products and the sum in the field. Each direction is an obligation in the [proposition list](PROPOSITIONS.md).

```math
\forall x\in X,\ \forall w\in W,\qquad R(x,w)\Rightarrow S(x,w),\qquad S(x,w)\Rightarrow R(x,w).
```

| Direction | Requirement | Established result and limits |
| --- | --- | --- |
| Soundness | $`R\Rightarrow S`$ | Verified for the rate cap, floor fee and exact remainder under D1 and D2. [P-shared.1](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| Completeness | $`S\Rightarrow R`$ | Verified for all assignments under the same interpretation. [Q-shared.1](../proofs/property_8/TRUSTBOUNDARY.md#case-analysis) |

[Results and limits](SPEC_DECISIONS.md#3-results-and-limits)

## 11. Subcircuits and gadget contracts

The entry uses only primitive operations.

## 12. External verification requirements

| Responsible component | Check and point of enforcement | Source |
| --- | --- | --- |
| Verifier contract | Check the proof with the public tuple before settlement. Its implementation was unavailable. | [Conventions](../../../docs/specification.md#L3-L10) |
