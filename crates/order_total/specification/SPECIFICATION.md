# Circuit specification for order_total

- [Proposition list](PROPOSITIONS.md)
- [Specification decisions](SPEC_DECISIONS.md)
- [Build parameters](#5-build-parameters)
- [Public inputs](#6-public-inputs)
- [User-provided private inputs](#7-user-provided-private-inputs)
- [Circuit statement](#10-circuit-statement)
- [External verification requirements](#12-external-verification-requirements)
- [Original specification](../../../docs/specification.md#L12-L17)

## 1. Scope and provenance

This agent review translates the [owner requirements](../../../docs/specification.md#L12-L17) for [order_total main](../src/main.nr#L2-L4) at main `035ae05`.

## 2. Abstract

The public total must equal the product of the public unit price and quantity. Verified for the exact 64-bit total. Verified for every 32-bit price and quantity with their correct total.

## 3. Notation and definitions

### 3.1 Arithmetic and representation

The BN254 scalar field has modulus 21888242871839275222246405745257275088548364400416034343698204186575808495617. Brackets embed a natural number into this field. Unsigned words denote natural numbers below two to the stated width. Boolean false and true denote zero and one. Integer expressions in requirements do not wrap. Field operations reduce modulo the prime. Indices start at zero and arrays use increasing index order.

## 4. Circuit constants

| Constant | Value and meaning | Source |
| --- | --- | --- |
| 32-bit factors and 64-bit total | Fixed for all assignments | [Owner §1](../../../docs/specification.md#L12-L17) |

## 5. Build parameters

There are no variable build parameters. The [build record](../../../build-parameters.json) fixes the toolchain for [order_total main](../src/main.nr#L2-L4) at local main `035ae05`.

<a name="compatibility-patches"></a>

**Compatibility patches.** None required.

## 6. Public inputs

The verifier uses the public vector x. There are 3 scalar coordinates. Argument positions start at one and offsets at zero.

| Argument position | Offsets in $x$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 1 | 0 | `price` as `u32` | a denotes unit price |
| 2 | 1 | `quantity` as `u32` | b denotes number of units |
| 3 | 2 | `total` as `u64` | c denotes line total |

## 7. User-provided private inputs

The header y denotes the private vector w. Internal choices extend it. There are 0 scalar coordinates. Argument positions start at one and offsets at zero.

The tuple is empty.

## 8. Auxiliary variables

| Quantity | Definition and domain | Used in |
| --- | --- | --- |
| Widened product | ab below 2^64 | [order_total main](../src/main.nr#L2-L4) |

## 9. Formal relation

The intended relation S is the conjunction of the requirements below for the same supplied values. [R](../proofs/satisfiability/Execution.lean#L9) holds exactly when some internal execution t of the extracted main in its generated environment returns successfully from empty state with the assigned output. Unit adds no coordinate. The [execution semantics](../../shared_proof_support/satisfiability/Core.lean#L14) allow any final state and quantify over internal choices. Every field and word of the specified type is in scope. No additional caller restrictions apply.

## 10. Circuit statement

Let x = (a,b,c) and w = () in the domains above. Use [Owner §1](../../../docs/specification.md#L12-L17) and the [clause map](SPEC_DECISIONS.md#1-coverage). In each Q predicate, R denotes a successful run on these values with the shared trace t.

### 10.1 Exact product

Multiply the two 32-bit values exactly and bind the 64-bit total.

<a name="p-1"></a>

**Soundness predicate** $`P_1`$ requires $`c=ab`$.

<a name="q-1"></a>

**Completeness predicate** $`Q_1`$ requires $`R(x,w)`$ on the valid assignment.

### 10.2 Combined circuit predicate

| Predicate | Definition |
| --- | --- |
| $`P_1`$ | [Exact product · soundness](#p-1) |
| $`Q_1`$ | [Exact product · completeness](#q-1) |

**Soundness.** Derive each P from acceptance. Together they give S.

**Completeness.** Realize all Q predicates with the same inputs and a compatible execution. In particular, discharge all checks in main. Widen both u32 factors to u64 and compare their checked product with total. Each direction is an obligation in the [proposition list](PROPOSITIONS.md).

```math
\forall x\in X,\ \forall w\in W,\qquad R(x,w)\Rightarrow S(x,w),\qquad S(x,w)\Rightarrow R(x,w).
```

| Direction | Requirement | Established result and limits |
| --- | --- | --- |
| Soundness | $`R\Rightarrow S`$ | Verified for the exact 64-bit total. [P1.1](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| Completeness | $`S\Rightarrow R`$ | Verified for every 32-bit price and quantity with their correct total. [Q1.1](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |

[Results and limits](SPEC_DECISIONS.md#3-results-and-limits)

## 11. Subcircuits and gadget contracts

The entry uses only primitive operations.

## 12. External verification requirements

| Responsible component | Check and point of enforcement | Source |
| --- | --- | --- |
| Verifier contract | Check the proof with the public tuple before settlement. Its implementation was unavailable. | [Conventions](../../../docs/specification.md#L3-L10) |
