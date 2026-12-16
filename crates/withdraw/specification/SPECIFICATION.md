# Circuit specification for withdraw

- [Proposition list](PROPOSITIONS.md)
- [Specification decisions](SPEC_DECISIONS.md)
- [Build parameters](#5-build-parameters)
- [Public inputs](#6-public-inputs)
- [User-provided private inputs](#7-user-provided-private-inputs)
- [Circuit statement](#10-circuit-statement)
- [External verification requirements](#12-external-verification-requirements)
- [Original specification](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md)

## 1. Scope and provenance

This agent review translates the [user-selected RLN specification](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) to [`withdraw::main`](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8). It checks the locally compiled ACIR with both the public and private ABI vectors fixed. The [interpretations D1–D3](SPEC_DECISIONS.md#2-final-interpretations) are agent modeling assumptions. They fix the hash profile, add a strict 160-bit encoding requirement and separate public-field binding from payout authorization.

## 2. Abstract

A withdrawal exposes the recipient and returns the unary Poseidon commitment to the supplied secret. The entry accepts exactly the pairs with that commitment, for every recipient field. The strict interpretation also requires a canonical address. That additional bound is disproven.

Every canonical pair with the right commitment has an execution. A fresh execution also exists for every other field recipient. Changing an existing proof or authorizing a payment is outside these results.

## 3. Notation and definitions

### 3.1 Arithmetic and representation

Let $`F=\mathbb F_p`$ use the [BN254 scalar modulus](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Field.lean#L7-L11).

```math
p=21888242871839275222246405745257275088548364400416034343698204186575808495617.
```

Write $`[z]`$ for the representative in $`\{0,\ldots,p-1\}`$. Inequalities compare integers. Sums and products of field elements reduce modulo $`p`$. All positions, array indices, wire numbers and opcode offsets start at zero. Arrays flatten in ascending order, records in declaration order. The public vector lists public parameters before public returns.

### 3.2 Poseidon

Use [decision D1](SPEC_DECISIONS.md#2-final-interpretations). For each used arity $`k`$, let $`H_k:F^k\to F`$ prepend a zero field element to the arguments, apply the width $`k+1`$ BN254 Poseidon x5 permutation and take lane zero. There is no byte encoding, additional tag or sponge padding. Arity selects the parameters. The exact [tables](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254/consts.nr#L13-L1245), [round order](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/mod.nr#L49-L122) and [input convention](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) fix the primitive.

Add the initial constants, use three full fifth-power rounds with round constants and the dense matrix, then one with the pre-sparse matrix. In a partial round raise lane zero to the fifth power, add its round constant and mix with that round's sparse coefficients. Finish with three full rounds with constants and one without a constant, using the dense matrix. For a dense mix, output lane $`i`$ is $`\sum_j v_j M_{ji}`$. For a sparse mix of width $`t`$ and block $`b`$, output lane zero is $`\sum_j b_j v_j`$ and lane $`i\gt0`$ is $`v_i+b_{t+i-1}v_0`$, using the updated input lane zero.

For any input of one field element, the [agreement proof](../../../shared_proof_support/poseidon/Agreement.lean#L51-L57) identifies the symbolic hash used in the proofs with this [field permutation](../../../shared_proof_support/poseidon/Direct.lean#L14-L47). The [parameter tables](../../../shared_proof_support/poseidon/Parameters.lean) are checked against the pinned Noir dependency during replay.

## 4. Circuit constants

| Constant | Value and meaning | Source |
| --- | --- | --- |
| Hash width | 2 field lanes, 8 full and 56 partial rounds | [Parameters](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254/consts.nr#L13-L18) |
| Recipient bound $`A`$ | $`2^{160}`$, the strict interpretation of the encoding, independent of the compiler | [D2](SPEC_DECISIONS.md#2-final-interpretations) |

## 5. Build parameters

There are no selectable build parameters. The [build record](../../../build-parameters.json) selects the `withdraw` binary explicitly. Use the fixed Noir 1.0.0 build, the BN254 scalar field and the profile in §3.2. The proofs concern these specific bytes and do not rely on a separately supplied artifact.

<a name="compatibility-patches"></a>

**Compatibility patches.** [The manifest](../patches/Nargo.toml.diff) adds the pinned Poseidon dependency. [The entry](../patches/src/main.diff) imports its unary hash from that library. The public recipient and the hash inputs are unchanged. See [source correspondence](../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary).

## 6. Public inputs

The instance is $`x=(a,c)\in X=F^2`$, the recipient and returned commitment on wires 1 and 2. See the [entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) and [ABI binding](../transpile_acir_lean/ABI.lean#L15-L29).

| Argument position | Offsets in $x$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 1 | 0 | `_address: Field` | $`a`$, entire public recipient field |
| return | 1 | `Field` | $`c`$, identity commitment |

## 7. User-provided private inputs

Let $`w=(s)\in W=F`$. The table labels the private ABI vector $`y`$. The secret is one field, on wire 0, with no restriction on its value. Its generation is a separate process.

| Argument position | Offsets in $y$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 0 | 0 | `identity_secret: Field` | $`s`$, secret opening the commitment |

## 8. Auxiliary variables

The trace $`t`$ is a full field assignment. Write $`t_j`$ for wire $`j`$. There are no hint calls. The [certified entry](../transpile_acir_lean/Cert.lean#L345-L362) contains field equalities only.

| Quantity | Definition and domain | Used in |
| --- | --- | --- |
| Hash state | [Poseidon](#32-poseidon) starting from $`(0,s)`$ with two field lanes | [Identity commitment](#p-2) |
| Intermediate field wires | Each [polynomial](../transpile_acir_lean/Cert.lean#L15-L349) must evaluate to zero. The result is bound to $`t_2`$. | [Return construction](#q-2) |

## 9. Formal relation

The [withdrawal specification](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) supplies the field address and unary commitment. The agent's [D2](SPEC_DECISIONS.md#2-final-interpretations) adds canonicality for the stricter interpretation. We retain the original field-only relation $`S_F`$ to make the distinction testable.

```math
S_F(x,w)\iff c=H_1(s),\qquad S(x,w)\iff [a]\lt A\land S_F(x,w).
```

The address is public in both relations. Neither claims a unique payee per secret. The [slashing policy](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L44-L56) allows a different recipient to prove knowledge of the same secret.

Independently, let $`\mathrm{Run}^{z}(x,w,t)`$ require that the assignment $`t:\mathbb N\to F`$ is accepted by [`crates.withdraw.transpile_acir_lean.Cert.program`](../transpile_acir_lean/Cert.lean) with side $`z`$ and that [both ABI readers](../transpile_acir_lean/ABI.lean) return exactly $`x,w`$. A run starts with empty memory, processes every opcode and binds the public return. Use the [upper and lower semantics](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L38).

```math
R^{z}(x,w)\iff\exists t,\ \mathrm{Run}^{z}(x,w,t),\qquad
z\in\{\mathrm{upper},\mathrm{lower}\}.
```

Soundness asks whether every upper-side assignment satisfies the intended relation on those very inputs. Completeness asks for a lower-side extension of each valid pair, preserving every specified output. The general notation $`R(x,w)`$ takes the corresponding side in each direction.

## 10. Circuit statement

```math
x=(a,c)\in F^2,\qquad w=(s)\in F.
```

For completeness write $`C_J(t)`$ for satisfaction of the lower-side [opcode rules](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L182-L226) at the positions in $`J`$. Use inclusive intervals, the single assignment $`t`$ and memory obtained from the preceding initializations. A hint call adds no constraint. All indices below refer to the certified main function.

### 10.1 Recipient encoding

The [recipient field](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L106-L107) is subject to the strict [D2 encoding interpretation](SPEC_DECISIONS.md#2-final-interpretations).

<a name="p-1"></a>

**Soundness predicate $`P_1`$.** The original recipient fits the selected representation.

```math
P_1(x,w)\iff [a]\lt A.
```

**Disproven under D2.** The checked public slot contains the complete address field and has no additional width restriction. In particular $`2^{160}+1234`$ passes. [P1.1 evidence](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis)

<a name="q-1"></a>

**Completeness predicate $`Q_1`$.** Supply the exact public address. This local assignment works even for the full field-only reading.

```math
Q_1(x,w,t)\iff t_1=a.
```

### 10.2 Identity commitment

The [commitment](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L109-L110) depends only on the secret.

<a name="p-2"></a>

**Soundness predicate $`P_2`$.** The return equals the unary hash.

```math
P_2(x,w)\iff c=H_1(s).
```

**Verified.** The equation holds independently of the address. [P-shared.1](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) also constructs a new lower execution for every replacement address at the same secret and commitment. [P2.1 evidence](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis)

<a name="q-2"></a>

**Completeness predicate $`Q_2`$.** Realize every field equality with the same secret and the given return.

```math
Q_2(x,w,t)\iff C_{[0,329]}(t)\land t_0=s\land t_2=c.
```

<a name="combined"></a>

### 10.3 Combined circuit predicate

| Predicate | Definition |
| --- | --- |
| $`P_1(x,w)`$ | [Recipient encoding · soundness](#p-1) |
| $`Q_1(x,w,t)`$ | [Recipient encoding · completeness](#q-1) |
| $`P_2(x,w)`$ | [Identity commitment · soundness](#p-2) |
| $`Q_2(x,w,t)`$ | [Identity commitment · completeness](#q-2) |

**Soundness.** Use the same public and private vectors for every conjunct. These are the two intended implications. Expanding §9 gives the second. The first is disproven for the full input domain.

```math
\begin{aligned}
R^{\mathrm{upper}}(x,w)&\Rightarrow\bigwedge_{i=1}^{2}P_i(x,w),\\
\bigwedge_{i=1}^{2}P_i(x,w)&\Rightarrow S(x,w).
\end{aligned}
```

The soundness goal is

```math
\forall x\in X,\ \forall w\in W,\quad R^{\mathrm{upper}}(x,w)\Rightarrow S(x,w).
```

**Completeness.** Let $`G(x,w,t)`$ require the exact [ABI binding](../transpile_acir_lean/ABI.lean), entry zero and empty initial memory. The address stays in public slot zero even though the hash has no address input. The listed positions cover the entire opcode list. The checked construction realizes them all on the same assignment. Their conjunction with the ABI binding gives one successful execution.

```math
\begin{aligned}
Q(x,w,t)&\iff G(x,w,t)\land\bigwedge_{i=1}^{2}Q_i(x,w,t),\\
S(x,w)&\Rightarrow\exists t,\ Q(x,w,t),\\
\forall t,\quad Q(x,w,t)&\Rightarrow\mathrm{Run}^{\mathrm{lower}}(x,w,t).
\end{aligned}
```

The completeness goal is

```math
\forall x\in X,\ \forall w\in W,\quad S(x,w)\Rightarrow R^{\mathrm{lower}}(x,w).
```

**Exact characterization.** For all $`x\in X`$ and $`w\in W`$ the following equivalence was proved without an additional premise.

```math
R^{\mathrm{upper}}(x,w)\iff S_F(x,w)\iff R^{\mathrm{lower}}(x,w).
```

For a replacement field $`a^\prime`$, [P-shared.1](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) establishes the following statement for a new public pair.

```math
R^{\mathrm{upper}}((a,c),s)\Rightarrow
\forall a^\prime\in F,\ R^{\mathrm{lower}}((a^\prime,c),s).
```

| Direction | Requirement | Established result and limits |
| --- | --- | --- |
| Soundness | $`R^{\mathrm{upper}}\Rightarrow S`$ | [P-shared.2](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) is disproven. Acceptance proves the unary commitment equation and full public-field placement. Canonical encoding under D2 is the missing condition. |
| Completeness | $`S\Rightarrow R^{\mathrm{lower}}`$ | [Q-shared.1](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) is verified. Every ideal pair admits a joint extension. The two local predicates also hold on an extension for every pair in the field relation. |

See the [results and limits](SPEC_DECISIONS.md#3-results-and-limits) and the [proposition index](PROPOSITIONS.md#proposition-index).

## 11. Subcircuits and gadget contracts

| Callable | Inputs and caller hypotheses | Guarantee on success |
| --- | --- | --- |
| [`hash_1`](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L30) | One field secret, no recipient input. Evaluate every round to extend the secret. | [Unary commitment](#p-2) with the [required state initialization](#32-poseidon) |
| [`main`](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) | One secret and one public field. Carry the original address unchanged into the public vector. | Exact address placement and [commitment](#p-2). There is no [160-bit bound](#p-1). |

## 12. External verification requirements

These obligations concern protocol use. The selected tree contains no registry or verifier implementation.

| Responsible component | Check and point of enforcement | Source |
| --- | --- | --- |
| User and registrar | Generate a random secret and register the resulting commitment against a real stake. | [Registration](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/what_is_rln.md#L20-L30) |
| Proof verifier and payout code | Verify the correct key and the exact public pair, compare the canonical address with the actual recipient and the commitment with a live record. | [Withdrawal purpose](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) and [D2–D3](SPEC_DECISIONS.md#2-final-interpretations) |
| Registry and clients | Apply the correct withdrawal or slashing path, timing, fee and removal rules before settling or updating the membership set. | [Registry policy](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L44-L56) |
