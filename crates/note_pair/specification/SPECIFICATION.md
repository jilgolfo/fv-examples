# Circuit specification for note_pair

- [Proposition list](PROPOSITIONS.md)
- [Specification decisions](SPEC_DECISIONS.md)
- [Build parameters](#5-build-parameters)
- [Public inputs](#6-public-inputs)
- [User-provided private inputs](#7-user-provided-private-inputs)
- [Circuit statement](#10-circuit-statement)
- [External verification requirements](#12-external-verification-requirements)
- [Original specification](../../../docs/specification.md#L59-L65)

## 1. Scope and provenance

This agent review translates the [owner requirements](../../../docs/specification.md#L59-L65) for [note_pair main](../src/main.nr#L2-L5) at main `035ae05`.

## 2. Abstract

Two distinct private unsigned notes in either order must add to the public field total. Verified for distinctness and the field sum. Disproven. Valid assignments succeed exactly when first is less than second.

## 3. Notation and definitions

### 3.1 Arithmetic and representation

The BN254 scalar field has modulus 21888242871839275222246405745257275088548364400416034343698204186575808495617. Brackets embed a natural number into this field. Unsigned words denote natural numbers below two to the stated width. Boolean false and true denote zero and one. Integer expressions in requirements do not wrap. Field operations reduce modulo the prime. Indices start at zero and arrays use increasing index order.

## 4. Circuit constants

| Constant | Value and meaning | Source |
| --- | --- | --- |
| 64 bits per note | Fixed for all assignments | [Owner §7](../../../docs/specification.md#L59-L65) |

## 5. Build parameters

There are no variable build parameters. The [build record](../../../build-parameters.json) fixes the toolchain for [note_pair main](../src/main.nr#L2-L5) at local main `035ae05`.

<a name="compatibility-patches"></a>

**Compatibility patches.** None required.

## 6. Public inputs

The verifier uses the public vector x. There are 1 scalar coordinates. Argument positions start at one and offsets at zero.

| Argument position | Offsets in $x$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 3 | 0 | `total` as `Field` | c denotes merged value |

## 7. User-provided private inputs

The header y denotes the private vector w. Internal choices extend it. There are 2 scalar coordinates. Argument positions start at one and offsets at zero.

| Argument position | Offsets in $y$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 1 | 0 | `first` as `u64` | a denotes first note |
| 2 | 1 | `second` as `u64` | b denotes second note |

## 8. Auxiliary variables

| Quantity | Definition and domain | Used in |
| --- | --- | --- |
| Embedded note sum | [a]+[b] | [note_pair main](../src/main.nr#L2-L5) |

## 9. Formal relation

The intended relation S is the conjunction of the requirements below for the same supplied values. [R](../proofs/satisfiability/Execution.lean#L9) holds exactly when some internal execution t of the extracted main in its generated environment returns successfully from empty state with the assigned output. Unit adds no coordinate. The [execution semantics](../../shared_proof_support/satisfiability/Core.lean#L14) allow any final state and quantify over internal choices. Every field and word of the specified type is in scope. No additional caller restrictions apply.

## 10. Circuit statement

Let x = (c) and w = (a,b) in the domains above. Use [Owner §7](../../../docs/specification.md#L59-L65) and the [clause map](SPEC_DECISIONS.md#1-coverage). In each Q predicate, R denotes a successful run on these values with the shared trace t.

### 10.1 Distinct notes

The notes must differ, with no restriction on order.

<a name="p-1"></a>

**Soundness predicate** $`P_1`$ requires $`a\ne b`$.

<a name="q-1"></a>

**Completeness predicate** $`Q_1`$ requires $`a\lt b`$ on the valid assignment. Strict order rejects distinct notes 5 and 3 with total 8. [Case analysis](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis)

### 10.2 Merged total

The public field total is the sum of the unsigned notes.

<a name="p-2"></a>

**Soundness predicate** $`P_2`$ requires $`[a+b]=c`$.

<a name="q-2"></a>

**Completeness predicate** $`Q_2`$ requires $`[a]+[b]=c`$ on the valid assignment.

### 10.3 Combined circuit predicate

| Predicate | Definition |
| --- | --- |
| $`P_1`$ | [Distinct notes · soundness](#p-1) |
| $`Q_1`$ | [Distinct notes · completeness](#q-1) |
| $`P_2`$ | [Merged total · soundness](#p-2) |
| $`Q_2`$ | [Merged total · completeness](#q-2) |

**Soundness.** Derive each P from acceptance. Together they give S.

**Completeness.** Realize all Q predicates with the same inputs and a compatible execution. In particular, discharge all checks in main. Check strict increasing order and the field sum of the two u64 notes. Each direction is an obligation in the [proposition list](PROPOSITIONS.md).

```math
\forall x\in X,\ \forall w\in W,\qquad R(x,w)\Rightarrow S(x,w),\qquad S(x,w)\Rightarrow R(x,w).
```

| Direction | Requirement | Established result and limits |
| --- | --- | --- |
| Soundness | $`R\Rightarrow S`$ | Verified for distinctness and the field sum. [P-shared.1](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |
| Completeness | $`S\Rightarrow R`$ | Disproven. Valid assignments succeed exactly when first is less than second. [Q-shared.1](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |

[Results and limits](SPEC_DECISIONS.md#3-results-and-limits)

## 11. Subcircuits and gadget contracts

The entry uses only primitive operations.

## 12. External verification requirements

| Responsible component | Check and point of enforcement | Source |
| --- | --- | --- |
| Verifier contract | Check the proof with the public tuple before settlement. Its implementation was unavailable. | [Conventions](../../../docs/specification.md#L3-L10) |
