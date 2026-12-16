# Circuit specification for mid_price

- [Proposition list](PROPOSITIONS.md)
- [Specification decisions](SPEC_DECISIONS.md)
- [Build parameters](#5-build-parameters)
- [Public inputs](#6-public-inputs)
- [User-provided private inputs](#7-user-provided-private-inputs)
- [Circuit statement](#10-circuit-statement)
- [External verification requirements](#12-external-verification-requirements)
- [Original specification](../../../docs/specification.md#L19-L25)

## 1. Scope and provenance

This agent review translates the [owner requirements](../../../docs/specification.md#L19-L25) for [mid_price main](../src/main.nr#L2-L4) at main `035ae05`.

## 2. Abstract

The public midpoint must round the mathematical sum down after division by two. The private bit must give its parity. Verified for the floor and parity. Disproven. Valid assignments succeed exactly when the sum is below 2⁶⁴.

## 3. Notation and definitions

### 3.1 Arithmetic and representation

The BN254 scalar field has modulus 21888242871839275222246405745257275088548364400416034343698204186575808495617. Brackets embed a natural number into this field. Unsigned words denote natural numbers below two to the stated width. Boolean false and true denote zero and one. Integer expressions in requirements do not wrap. Field operations reduce modulo the prime. Indices start at zero and arrays use increasing index order.

## 4. Circuit constants

| Constant | Value and meaning | Source |
| --- | --- | --- |
| 2 as divisor | Fixed for all assignments | [Owner §2](../../../docs/specification.md#L19-L25) |

## 5. Build parameters

There are no variable build parameters. The [build record](../../../build-parameters.json) fixes the toolchain for [mid_price main](../src/main.nr#L2-L4) at local main `035ae05`.

<a name="compatibility-patches"></a>

**Compatibility patches.** None required.

## 6. Public inputs

The verifier uses the public vector x. There are 3 scalar coordinates. Argument positions start at one and offsets at zero.

| Argument position | Offsets in $x$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 1 | 0 | `bid` as `u64` | a denotes best bid |
| 2 | 1 | `ask` as `u64` | b denotes best ask |
| 3 | 2 | `mid` as `u64` | c denotes rounded midpoint |

## 7. User-provided private inputs

The header y denotes the private vector w. Internal choices extend it. There are 1 scalar coordinates. Argument positions start at one and offsets at zero.

| Argument position | Offsets in $y$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 4 | 0 | `odd` as `bool` | d denotes sum parity |

## 8. Auxiliary variables

| Quantity | Definition and domain | Used in |
| --- | --- | --- |
| Sum and doubled midpoint | a+b and 2c as checked u64 expressions | [mid_price main](../src/main.nr#L2-L4) |

## 9. Formal relation

The intended relation S is the conjunction of the requirements below for the same supplied values. [R](../proofs/satisfiability/Execution.lean#L9) holds exactly when some internal execution t of the extracted main in its generated environment returns successfully from empty state with the assigned output. Unit adds no coordinate. The [execution semantics](../../shared_proof_support/satisfiability/Core.lean#L14) allow any final state and quantify over internal choices. Every field and word of the specified type is in scope. No additional caller restrictions apply.

## 10. Circuit statement

Let x = (a,b,c) and w = (d) in the domains above. Use [Owner §2](../../../docs/specification.md#L19-L25) and the [clause map](SPEC_DECISIONS.md#1-coverage). In each Q predicate, R denotes a successful run on these values with the shared trace t.

### 10.1 Rounded midpoint

The public midpoint is the floor of the mathematical average.

<a name="p-1"></a>

**Soundness predicate** $`P_1`$ requires $`c=\lfloor (a+b)/2\rfloor`$.

<a name="q-1"></a>

**Completeness predicate** $`Q_1`$ requires $`a+b\lt 2^{64}`$ on the valid assignment. The u64 addition rejects a valid midpoint when bid and ask are both 2⁶³. [Case analysis](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis)

### 10.2 Parity

The private bit equals the parity of the mathematical sum.

<a name="p-2"></a>

**Soundness predicate** $`P_2`$ requires $`d=(a+b)\bmod 2`$.

<a name="q-2"></a>

**Completeness predicate** $`Q_2`$ requires $`2c+d=a+b`$ on the valid assignment.

### 10.3 Combined circuit predicate

| Predicate | Definition |
| --- | --- |
| $`P_1`$ | [Rounded midpoint · soundness](#p-1) |
| $`Q_1`$ | [Rounded midpoint · completeness](#q-1) |
| $`P_2`$ | [Parity · soundness](#p-2) |
| $`Q_2`$ | [Parity · completeness](#q-2) |

**Soundness.** Derive each P from acceptance. Together they give S.

**Completeness.** Realize all Q predicates with the same inputs and a compatible execution. In particular, discharge all checks in main. Compare a checked u64 sum with twice mid plus the Boolean parity bit, also in u64. Each direction is an obligation in the [proposition list](PROPOSITIONS.md).

```math
\forall x\in X,\ \forall w\in W,\qquad R(x,w)\Rightarrow S(x,w),\qquad S(x,w)\Rightarrow R(x,w).
```

| Direction | Requirement | Established result and limits |
| --- | --- | --- |
| Soundness | $`R\Rightarrow S`$ | Verified for the floor and parity. [P-shared.1](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |
| Completeness | $`S\Rightarrow R`$ | Disproven. Valid assignments succeed exactly when the sum is below 2⁶⁴. [Q-shared.1](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |

[Results and limits](SPEC_DECISIONS.md#3-results-and-limits)

## 11. Subcircuits and gadget contracts

The entry uses only primitive operations.

## 12. External verification requirements

| Responsible component | Check and point of enforcement | Source |
| --- | --- | --- |
| Verifier contract | Check the proof with the public tuple before settlement. Its implementation was unavailable. | [Conventions](../../../docs/specification.md#L3-L10) |
