# Circuit specification for payout_choice

- [Proposition list](PROPOSITIONS.md)
- [Specification decisions](SPEC_DECISIONS.md)
- [Build parameters](#5-build-parameters)
- [Public inputs](#6-public-inputs)
- [User-provided private inputs](#7-user-provided-private-inputs)
- [Circuit statement](#10-circuit-statement)
- [External verification requirements](#12-external-verification-requirements)
- [Original specification](../../../docs/specification.md#L27-L33)

## 1. Scope and provenance

This agent review translates the [owner requirements](../../../docs/specification.md#L27-L33) for [payout_choice main](../src/main.nr#L2-L4) at main `035ae05`.

## 2. Abstract

The private field selector must be a bit. Zero selects the first public offer and one selects the second. With distinct offers, the public payout itself identifies the choice. Disproven. Both selector branches hold, but a third payout is possible. Verified for both selector values, including equal offers.

## 3. Notation and definitions

### 3.1 Arithmetic and representation

The BN254 scalar field has modulus 21888242871839275222246405745257275088548364400416034343698204186575808495617. Brackets embed a natural number into this field. Unsigned words denote natural numbers below two to the stated width. Boolean false and true denote zero and one. Integer expressions in requirements do not wrap. Field operations reduce modulo the prime. Indices start at zero and arrays use increasing index order.

## 4. Circuit constants

| Constant | Value and meaning | Source |
| --- | --- | --- |
| 0 and 1 as selector values | Fixed for all assignments | [Owner §3](../../../docs/specification.md#L27-L33) |

## 5. Build parameters

There are no variable build parameters. The [build record](../../../build-parameters.json) fixes the toolchain for [payout_choice main](../src/main.nr#L2-L4) at local main `035ae05`.

<a name="compatibility-patches"></a>

**Compatibility patches.** None required.

## 6. Public inputs

The verifier uses the public vector x. There are 3 scalar coordinates. Argument positions start at one and offsets at zero.

| Argument position | Offsets in $x$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 1 | 0 | `first` as `Field` | a denotes first offer |
| 2 | 1 | `second` as `Field` | b denotes second offer |
| 4 | 2 | `chosen` as `Field` | c denotes payout |

## 7. User-provided private inputs

The header y denotes the private vector w. Internal choices extend it. There are 1 scalar coordinates. Argument positions start at one and offsets at zero.

| Argument position | Offsets in $y$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 3 | 0 | `take_second` as `Field` | d denotes selection bit supplied as a field |

## 8. Auxiliary variables

| Quantity | Definition and domain | Used in |
| --- | --- | --- |
| Field interpolation | a + d(b − a) in the field | [payout_choice main](../src/main.nr#L2-L4) |

## 9. Formal relation

The intended relation S is the conjunction of the requirements below for the same supplied values. [R](../proofs/satisfiability/Execution.lean#L9) holds exactly when some internal execution t of the extracted main in its generated environment returns successfully from empty state with the assigned output. Unit adds no coordinate. The [execution semantics](../../shared_proof_support/satisfiability/Core.lean#L14) allow any final state and quantify over internal choices. Every field and word of the specified type is in scope. No additional caller restrictions apply.

## 10. Circuit statement

Let x = (a,b,c) and w = (d) in the domains above. Use [Owner §3](../../../docs/specification.md#L27-L33) and the [clause map](SPEC_DECISIONS.md#1-coverage). In each Q predicate, R denotes a successful run on these values with the shared trace t.

### 10.1 Selector domain

The supplied field selector is binary.

<a name="p-1"></a>

**Soundness predicate** $`P_1`$ requires $`d\in\{0,1\}`$. The selector lacks a bit check. Selector 2 pays 13 from offers 5 and 9. [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis)

<a name="q-1"></a>

**Completeness predicate** $`Q_1`$ requires $`d=0\lor d=1`$ on the valid assignment.

### 10.2 First offer

A zero selector pays the first amount.

<a name="p-2"></a>

**Soundness predicate** $`P_2`$ requires $`d=0\Rightarrow c=a`$.

<a name="q-2"></a>

**Completeness predicate** $`Q_2`$ requires $`d=0\Rightarrow c=a+d(b-a)`$ on the valid assignment.

### 10.3 Second offer

A one selector pays the second amount.

<a name="p-3"></a>

**Soundness predicate** $`P_3`$ requires $`d=1\Rightarrow c=b`$.

<a name="q-3"></a>

**Completeness predicate** $`Q_3`$ requires $`d=1\Rightarrow c=a+d(b-a)`$ on the valid assignment.

### 10.4 Combined circuit predicate

| Predicate | Definition |
| --- | --- |
| $`P_1`$ | [Selector domain · soundness](#p-1) |
| $`Q_1`$ | [Selector domain · completeness](#q-1) |
| $`P_2`$ | [First offer · soundness](#p-2) |
| $`Q_2`$ | [First offer · completeness](#q-2) |
| $`P_3`$ | [Second offer · soundness](#p-3) |
| $`Q_3`$ | [Second offer · completeness](#q-3) |

**Soundness.** Derive each P from acceptance. Together they give S.

**Completeness.** Realize all Q predicates with the same inputs and a compatible execution. In particular, discharge all checks in main. Interpolate in the field with the supplied field selector and check chosen. Each direction is an obligation in the [proposition list](PROPOSITIONS.md).

```math
\forall x\in X,\ \forall w\in W,\qquad R(x,w)\Rightarrow S(x,w),\qquad S(x,w)\Rightarrow R(x,w).
```

| Direction | Requirement | Established result and limits |
| --- | --- | --- |
| Soundness | $`R\Rightarrow S`$ | Disproven. Both selector branches hold, but a third payout is possible. [P-shared.1](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| Completeness | $`S\Rightarrow R`$ | Verified for both selector values, including equal offers. [Q-shared.1](../proofs/property_8/TRUSTBOUNDARY.md#case-analysis) |

[Results and limits](SPEC_DECISIONS.md#3-results-and-limits)

## 11. Subcircuits and gadget contracts

The entry uses only primitive operations.

## 12. External verification requirements

| Responsible component | Check and point of enforcement | Source |
| --- | --- | --- |
| Verifier contract | Check the proof with the public tuple before settlement. Its implementation was unavailable. | [Conventions](../../../docs/specification.md#L3-L10) |

Privacy refers to ABI visibility. This model does not prove zero knowledge or prevent inference from public data.
