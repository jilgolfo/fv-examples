# Circuit specification for secret_commitment

- [Proposition list](PROPOSITIONS.md)
- [Specification decisions](SPEC_DECISIONS.md)
- [Build parameters](#5-build-parameters)
- [Public inputs](#6-public-inputs)
- [User-provided private inputs](#7-user-provided-private-inputs)
- [Circuit statement](#10-circuit-statement)
- [External verification requirements](#12-external-verification-requirements)
- [Original specification](../../../docs/specification.md#L75-L81)

## 1. Scope and provenance

This agent review translates the [owner requirements](../../../docs/specification.md#L75-L81) for [secret_commitment main](../src/main.nr#L2-L4) at main `035ae05`.

## 2. Abstract

The public digest must be the plain BLAKE3 hash of the private bytes. Distinct secrets must yield different commitments across executions. Partially verified. The digest equation holds. Universal injectivity remains open. Verified for each correct digest and for every valid pair.

## 3. Notation and definitions

### 3.1 Arithmetic and representation

The BN254 scalar field has modulus 21888242871839275222246405745257275088548364400416034343698204186575808495617. Brackets embed a natural number into this field. Unsigned words denote natural numbers below two to the stated width. Boolean false and true denote zero and one. Integer expressions in requirements do not wrap. Field operations reduce modulo the prime. Indices start at zero and arrays use increasing index order.

### 3.2 BLAKE3

H maps 32 input bytes to the first 32 output bytes of unkeyed BLAKE3 in order, without an extra prefix. The model uses [Lampe's reference function](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Crypto/Blake3.lean#L211-L226). Its agreement with a deployed implementation is external.

## 4. Circuit constants

| Constant | Value and meaning | Source |
| --- | --- | --- |
| 32 bytes per vector | Fixed for all assignments | [Owner §9](../../../docs/specification.md#L75-L81) |

## 5. Build parameters

There are no variable build parameters. The [build record](../../../build-parameters.json) fixes the toolchain for [secret_commitment main](../src/main.nr#L2-L4) at local main `035ae05`.

<a name="compatibility-patches"></a>

**Compatibility patches.** None required.

## 6. Public inputs

The verifier uses the public vector x. There are 32 scalar coordinates. Argument positions start at one and offsets at zero.

| Argument position | Offsets in $x$ | Name and type | Meaning |
| --- | --- | --- | --- |
| Return | 0–31 | `commitment` as `[u8; 32]` | y denotes digest bytes |

## 7. User-provided private inputs

The header y denotes the private vector w. Internal choices extend it. There are 32 scalar coordinates. Argument positions start at one and offsets at zero.

| Argument position | Offsets in $y$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 1 | 0–31 | `secret` as `[u8; 32]` | a denotes secret bytes |

## 8. Auxiliary variables

| Quantity | Definition and domain | Used in |
| --- | --- | --- |
| Plain hash | H(a) | [secret_commitment main](../src/main.nr#L2-L4) |

## 9. Formal relation

The intended relation S is the conjunction of the requirements below for the same supplied values. [R](../proofs/satisfiability/Execution.lean#L9) holds exactly when some internal execution t of the extracted main in its generated environment returns successfully from empty state with the assigned output. Unit adds no coordinate. The [execution semantics](../../shared_proof_support/satisfiability/Core.lean#L14) allow any final state and quantify over internal choices. Every field and word of the specified type is in scope. No additional caller restrictions apply.

## 10. Circuit statement

Let x = (y) and w = (a) in the domains above. Use [Owner §9](../../../docs/specification.md#L75-L81) and the [clause map](SPEC_DECISIONS.md#1-coverage). In each Q predicate, R denotes a successful run on these values with the shared trace t.

S for one call requires the digest equation. For two independent calls, R₂ means both succeed and S₂ requires both digest equations and the distinctness implication P₂. Primes denote the second assignment. The pair goal retains the absolute uniqueness requirement.

### 10.1 Digest binding

Each returned byte vector is the BLAKE3 digest.

<a name="p-1"></a>

**Soundness predicate** $`P_1`$ requires $`y=H(a)`$.

<a name="q-1"></a>

**Completeness predicate** $`Q_1`$ requires $`R(x,w)`$ on the valid assignment.

### 10.2 Unique opening

Two distinct 32-byte inputs have different commitments.

<a name="p-2"></a>

**Soundness predicate** $`P_2`$ requires $`a\ne a^{\prime}\Rightarrow y\ne y^{\prime}`$. Two test inputs have distinct digests. Injectivity over all 32-byte inputs remains open. [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis)

<a name="q-2"></a>

**Completeness predicate** $`Q_2`$ requires $`a\ne a^{\prime}\Rightarrow H(a)\ne H(a^{\prime})`$ for every pair satisfying $`S_2`$. Equal secrets impose no separation requirement. This step uses the assigned digests in the valid pair. Universal separation from acceptance is the separate soundness obligation P₂.

### 10.3 Combined circuit predicate

| Predicate | Definition |
| --- | --- |
| $`P_1`$ | [Digest binding · soundness](#p-1) |
| $`Q_1`$ | [Digest binding · completeness](#q-1) |
| $`P_2`$ | [Unique opening · soundness](#p-2) |
| $`Q_2`$ | [Unique opening · completeness](#q-2) |

**Soundness.** Derive each P from acceptance. Together they give S.

**Completeness.** Realize all Q predicates with the same inputs and a compatible execution. In particular, discharge all checks in main. Call the standard BLAKE3 wrapper at length 32 and return its 32 bytes. Each direction is an obligation in the [proposition list](PROPOSITIONS.md).

```math
\forall x\in X,\ \forall w\in W,\qquad R(x,w)\Rightarrow S(x,w),\qquad S(x,w)\Rightarrow R(x,w).
```

Also require $`R_2\Rightarrow S_2`$ and $`S_2\Rightarrow R_2`$ over every pair.

| Direction | Requirement | Established result and limits |
| --- | --- | --- |
| Soundness | $`R_2\Rightarrow S_2`$ | Partially verified. The digest equation holds. Universal injectivity remains open. [P-shared.1](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |
| Completeness | $`S_2\Rightarrow R_2`$ | Verified for each correct digest and for every valid pair. [Q-shared.1](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |

[Results and limits](SPEC_DECISIONS.md#3-results-and-limits)

## 11. Subcircuits and gadget contracts

| Callable | Inputs and caller hypotheses | Guarantee on success |
| --- | --- | --- |
| [BLAKE3](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/stdlib/lampe/std-1.0.0-beta.14/Extracted/Hash/Mod.lean#L15-L21) | 32 bytes, constrained mode | H of the same bytes. No uniqueness premise. |

## 12. External verification requirements

| Responsible component | Check and point of enforcement | Source |
| --- | --- | --- |
| Verifier contract | Check the proof with the public tuple before settlement. Its implementation was unavailable. | [Conventions](../../../docs/specification.md#L3-L10) |

Privacy refers to ABI visibility. This model does not prove zero knowledge or prevent inference from public data.
