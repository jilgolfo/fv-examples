# Circuit specification for signal

- [Proposition list](PROPOSITIONS.md)
- [Specification decisions](SPEC_DECISIONS.md)
- [Build parameters](#5-build-parameters)
- [Public inputs](#6-public-inputs)
- [User-provided private inputs](#7-user-provided-private-inputs)
- [Circuit statement](#10-circuit-statement)
- [External verification requirements](#12-external-verification-requirements)
- [Original specification](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md)

## 1. Scope and provenance

This agent review translates the [user-selected RLN specification](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L25-L95) to [`signal::main`](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42). It checks the locally compiled ACIR with both the public and private ABI vectors fixed. The [interpretations D1–D4](SPEC_DECISIONS.md#2-final-interpretations) are agent modeling assumptions. They fix the hash profile, depth, width, rate leaf and inputs the application must authenticate. The [path and comparison helpers](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L24) are included.

## 2. Abstract

A member supplies a secret, a limit, an ID and a path. The statement requires a binary path, two unsigned 32-bit counters, an ID below the limit and the specified root, share and internal nullifier. The compiled entry computes all three outputs correctly but compares only the low 32 bits and treats any direction other than one as zero. In the checked large-ID example the root stays the same while both the share and nullifier change.

Every specification-valid pair has at least one compatible accepting execution. The proof does not establish that the returned root is authorized, that the supplied context is genuine or that an application enforces its rate policy.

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

For any input of one, two or three field elements, the [agreement proof](../../../shared_proof_support/poseidon/Agreement.lean#L51-L76) identifies the symbolic hash used in the proofs with this [field permutation](../../../shared_proof_support/poseidon/Direct.lean#L14-L47). The [parameter tables](../../../shared_proof_support/poseidon/Parameters.lean) are checked against the pinned Noir dependency during replay.

### 3.3 Rate leaf and path

Write $`s,L,m`$ for secret, limit and ID, $`b_i`$ for siblings, $`d_i`$ for directions, and $`u,e`$ for the public message coordinate and external nullifier. The [registration convention](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L51-L62) gives the leaf. The path is leaf-first. Define

```math
\begin{aligned}
c&=H_1(s), & r_0&=H_2(c,L),\\
r_{i+1}&=\begin{cases}
H_2(b_i,r_i)&d_i=1,\\
H_2(r_i,b_i)&d_i\ne1
\end{cases}
&& (0\le i\lt16).
\end{aligned}
```

This extension of the root formula to every field value lets us state the ordering property separately. [Path validity](#p-1) still requires binary directions.

### 3.4 Share coefficient

Define $`a=H_3(s,e,m)`$. All three inputs are full field elements. The [polynomial](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L41-L49) uses the secret as intercept. Values at zero and repeated coordinates obey the same formula. At $`u=0`$ the share reveals the secret, so applications should avoid that coordinate. Two equal coordinates do not suffice for interpolation.

## 4. Circuit constants

| Constant | Value and meaning | Source |
| --- | --- | --- |
| `DEPTH` | 16 levels and 16 siblings, a fixed `u32` | [Declaration](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L7-L20) |
| Counter bound $`B`$ | $`2^{32}`$ as an integer, the first out-of-width value | [Width](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L23) and [D2](SPEC_DECISIONS.md#2-final-interpretations) |
| Full and partial rounds | 8 full rounds per width and 56, 57, 56 partial rounds for widths 2, 3, 4 respectively, in the order of §3.2 | [Width 2](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254/consts.nr#L13-L18), [3](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254/consts.nr#L287-L292), [4](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254/consts.nr#L701-L706) |

## 5. Build parameters

The [reference templates](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L65-L67) admit several sizes. This entry has one fixed instantiation and no selectable build parameters. The [build record](../../../build-parameters.json) selects the `signal` binary explicitly. Use the fixed Noir 1.0.0 build, the BN254 scalar field and the profile in §3.2. The proofs concern these specific bytes and do not rely on a separately supplied artifact.

<a name="compatibility-patches"></a>

**Compatibility patches.** [The manifest](../patches/Nargo.toml.diff) adds the pinned Poseidon dependency. [The entry](../patches/src/main.diff) and [helpers](../patches/src/utils.diff) import the fixed-arity functions from that library. The helper also widens the two Boolean array indices to `u32`. Its counter casts and direction test are unchanged. See [source correspondence](../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary).

## 6. Public inputs

The five-coordinate instance is $`x=(u,e,y,r,n)\in X=F^5`$. The [entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L9-L23) and [ABI binding](../transpile_acir_lean/ABI.lean#L22-L47) place it on wires 35–39.

| Argument position | Offsets in $x$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 5 | 0 | `x: Field` | $`u`$, signal digest |
| 6 | 1 | `external_nullifier: Field` | $`e`$, epoch and application digest |
| return 0 | 2 | `Output.y: Field` | $`y`$, share |
| return 1 | 3 | `Output.root: Field` | $`r`$, claimed root |
| return 2 | 4 | `Output.nullifier: Field` | $`n`$, internal nullifier |

## 7. User-provided private inputs

Let $`w=(s,L,m,b,d)\in W=F^3\times F^{16}\times F^{16}`$. The table uses $`y`$ as a label for this 35-coordinate ABI vector. Elsewhere $`y`$ is the share. The [private layout](../transpile_acir_lean/ABI.lean#L15-L26) uses wires 0–34. The caller supplies fields. All width and bit obligations stay in the statement.

| Argument position | Offsets in $y$ | Name and type | Meaning |
| --- | --- | --- | --- |
| 0 | 0 | `identity_secret: Field` | $`s`$, private key |
| 1 | 1 | `user_message_limit: Field` | $`L`$, registered limit |
| 2 | 2 | `message_id: Field` | $`m`$, counter |
| 3 | 3–18 | `siblings: [Field; 16]` | $`b`$, sibling at each level |
| 4 | 19–34 | `path_indices: [Field; 16]` | $`d`$, direction at each level |

## 8. Auxiliary variables

The trace $`t`$ extends these inputs with a field for every internal wire, including hint results. Write $`t_j`$ for wire $`j`$. All constraints are those of the [certified entry](../transpile_acir_lean/Cert/P4.lean#L13-L35). The model permits arbitrary hint choices subject to subsequent checks.

| Quantity | Definition and domain | Used in |
| --- | --- | --- |
| $`c,r_i`$ | [Field commitments and path](#33-rate-leaf-and-path), with $`r_0`$ the rate leaf | [Root](#p-2) |
| $`a`$ | [Field slope](#34-share-coefficient), carried on wire 4704 | [Share](#p-6) and [nullifier](#p-7) |
| $`z_i,f_i`$ | Inverse hint and selector on wires $`493+246i,494+246i`$. With $`h=d_i-1`$, require $`hz_i+f_i=1`$ and $`hf_i=0`$. The two [reads](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L9-L13) use $`f_i,1-f_i`$. | [Directions](#q-1) |
| $`q_v,\ell_v`$ | [Cast](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L23) quotient and residue for $`v=m,L`$, at wires 4429–4430 and 4435–4436. Require $`v=Bq_v+\ell_v`$ in the field and the range and boundary checks below. | [ID](#q-3) and [limit](#q-4) |
| $`j,\delta`$ | Comparison hint on wires 4441–4442 with $`B+\ell_m-\ell_L=Bj+\delta`$, $`j=0`$ and $`[\delta]\lt B`$ | [Order](#q-5) |

For each cast let $`K=\lfloor(p-1)/B\rfloor`$, $`c_0=B-1-((p-1)\bmod B)`$. The four wires following the residue carry $`h=K-q_v`$, an inverse hint $`z`$, a flag $`f`$ and $`g=f(\ell_v+c_0)`$. They satisfy $`hz+f=1`$, $`hf=0`$, $`[h],[q_v]\lt2^{222}`$ and $`[g],[\ell_v]\lt B`$. The flag handles the top quotient where wraparound could otherwise change the residue.

## 9. Formal relation

The [RLN clauses](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L69-L95) with [D1–D4](SPEC_DECISIONS.md#2-final-interpretations) define the intended field relation independently of ACIR.

```math
S(x,w)\iff
(\forall i\lt16,\ d_i\in\{0,1\})\land
[m]\lt[L]\lt B\land r=r_{16}\land y=s+au\land n=H_1(a).
```

The quantified indices are natural numbers. The counter inequality implies the ID bound. There are no independent choices of the leaf, coefficient or outputs.

Independently, let $`\mathrm{Run}^{z}(x,w,t)`$ require that the assignment $`t:\mathbb N\to F`$ is accepted by [`crates.signal.transpile_acir_lean.Cert.program`](../transpile_acir_lean/Cert.lean) with side $`z`$ and that [both ABI readers](../transpile_acir_lean/ABI.lean) return exactly $`x,w`$. A run starts with empty memory, processes every opcode and binds the public return. Use the [upper and lower semantics](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L38).

```math
R^{z}(x,w)\iff\exists t,\ \mathrm{Run}^{z}(x,w,t),\qquad
z\in\{\mathrm{upper},\mathrm{lower}\}.
```

Soundness asks whether every upper-side assignment satisfies the intended relation on those very inputs. Completeness asks for a lower-side extension of each valid pair, preserving every specified output. The general notation $`R(x,w)`$ takes the corresponding side in each direction.

For comparison, write $`\bar m=[m]\bmod B`$ and $`\bar L=[L]\bmod B`$. Define the relation established by the compiled entry as

```math
S_{\mathrm{res}}(x,w)\iff
\bar m\lt\bar L\land r=r_{16}\land y=s+au\land n=H_1(a).
```

The path function in §3.3 is total on all 16 direction fields. Neither the leaf input $`L`$ nor the slope input $`m`$ is reduced to a 32-bit counter before hashing.

## 10. Circuit statement

```math
x=(u,e,y,r,n)\in F^5,\qquad w=(s,L,m,b,d)\in F^3\times F^{16}\times F^{16}.
```

For completeness write $`C_J(t)`$ for satisfaction of the lower-side [opcode rules](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L182-L226) at the positions in $`J`$. Use inclusive intervals, the single assignment $`t`$ and memory obtained from the preceding initializations. A hint call adds no constraint. All indices below refer to the certified main function.

### 10.1 Path directions

The [Merkle input](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L28-L32) specifies bits in the original array.

<a name="p-1"></a>

**Soundness predicate $`P_1`$.** Every direction must be a bit.

```math
P_1(x,w)\iff \forall i\lt16,\ d_i\in\{0,1\}.
```

**Disproven.** Equality to one selects the right branch. Replacing each direction by its equality bit gives an accepted binary path at the same public vector. Direction 2 can stand in for zero. [P1.1 evidence](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis)

<a name="q-1"></a>

**Completeness predicate $`Q_1`$.** Realize the equality tests and both reads for every level. The selector and its complement must choose opposite slots.

```math
Q_1(x,w,t)\iff \bigwedge_{i=0}^{15}C_{[646+325i,\,653+325i]}(t).
```

### 10.2 Commitments and Merkle root

Use the [membership statement](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L85-L89) and [D1–D3](SPEC_DECISIONS.md#2-final-interpretations).

<a name="p-2"></a>

**Soundness predicate $`P_2`$.** The full limit enters the rate leaf and the return equals the last path hash.

```math
P_2(x,w)\iff r=r_{16}.
```

**Verified.** The equation holds through every level using the ordering in §3.3, even when the directions fail P1. The root must still be authenticated. [P2.1 evidence](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis)

<a name="q-2"></a>

**Completeness predicate $`Q_2`$.** Realize the initial hashes, all sixteen path hashes and the root return. The selector blocks above include the wire carrying each current node into memory.

```math
Q_2(x,w,t)\iff C_{[0,645]}(t)\land\bigwedge_{i=0}^{15}C_{[654+325i,\,970+325i]}(t)\land C_{\{6547\}}(t)\land t_{38}=r.
```

### 10.3 Message ID width

Apply the [bit width](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L50) and [D2](SPEC_DECISIONS.md#2-final-interpretations) to the ID.

<a name="p-3"></a>

**Soundness predicate $`P_3`$.** The entire ID fits the width.

```math
P_3(x,w)\iff [m]\lt B.
```

**Disproven.** With $`\bar m=[m]\bmod B`$, acceptance gives $`\bar m+1\lt B`$ and $`\bar m\lt[L]`$. For example, $`[m]=B+3`$ passes at limit 4. [P3.1 evidence](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis)

<a name="q-3"></a>

**Completeness predicate $`Q_3`$.** Satisfy the first division, canonical decomposition and range gates. A valid ID has zero high part.

```math
Q_3(x,w,t)\iff C_{[5846,5856]}(t)\land t_{4429}=0\land t_{4430}=m.
```

### 10.4 Limit width

Apply the same [bit width](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L50) and [D2](SPEC_DECISIONS.md#2-final-interpretations) to the limit.

<a name="p-4"></a>

**Soundness predicate $`P_4`$.** The entire limit fits the width.

```math
P_4(x,w)\iff [L]\lt B.
```

**Disproven.** With $`\bar L=[L]\bmod B`$, acceptance gives $`0\lt\bar L\lt B`$ and $`[L]\gt0`$. Limit $`B+4`$ passes at ID 3. [P4.1 evidence](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis)

<a name="q-4"></a>

**Completeness predicate $`Q_4`$.** Satisfy the second cast with no lost bits.

```math
Q_4(x,w,t)\iff C_{[5857,5867]}(t)\land t_{4435}=0\land t_{4436}=L.
```

### 10.5 Strict counter order

The [strict comparison](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L56-L57) uses the [same limit as the leaf](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L59-L62).

<a name="p-5"></a>

**Soundness predicate $`P_5`$.** Equality and a zero limit are forbidden. Counter zero is legal under any positive in-range limit.

```math
P_5(x,w)\iff [m]\lt[L].
```

**Disproven.** The proved comparison is $`\bar m\lt\bar L\le[L]`$. Full order follows on any accepted pair with $`[m]\lt B`$. Acceptance alone permits an ID above the limit. [P5.1 evidence](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis)

<a name="q-5"></a>

**Completeness predicate $`Q_5`$.** Use the same low parts as the two casts. The difference plus the base must have zero high part.

```math
Q_5(x,w,t)\iff C_{[5868,5871]}(t)\land t_{4441}=0\land[t_{4442}]=B+[m]-[L].
```

### 10.6 Share

The [share calculation](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L92-L95) uses the full ID in its original field representation.

<a name="p-6"></a>

**Soundness predicate $`P_6`$.** The returned ordinate uses the same secret and coefficient as the nullifier.

```math
P_6(x,w)\iff y=s+H_3(s,e,m)u.
```

**Verified.** All three original inputs enter the coefficient. At $`u=0`$ the equation gives $`y=s`$. [P6.1 evidence](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis)

<a name="q-6"></a>

**Completeness predicate $`Q_6`$.** Compute the three-input hash, bind its output to the coefficient wire and realize the share return.

```math
Q_6(x,w,t)\iff C_{[5872,6216]}(t)\land C_{\{6546\}}(t)\land t_{4704}=a\land t_{37}=y.
```

### 10.7 Internal nullifier

The [internal nullifier](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L93-L95) uses the slope from the same opening.

<a name="p-7"></a>

**Soundness predicate $`P_7`$.** A unary hash of that exact coefficient appears in the return.

```math
P_7(x,w)\iff n=H_1(H_3(s,e,m)).
```

**Verified.** The same coefficient fixes the internal nullifier for all accepted assignments. No uniqueness of hash preimages follows. [P7.1 evidence](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis)

<a name="q-7"></a>

**Completeness predicate $`Q_7`$.** Use the existing coefficient wire and realize the final hash and return.

```math
Q_7(x,w,t)\iff C_{[6217,6545]}(t)\land C_{\{6548\}}(t)\land t_{4704}=a\land t_{39}=n.
```

<a name="combined"></a>

### 10.8 Combined circuit predicate

| Predicate | Definition |
| --- | --- |
| $`P_1(x,w)`$ | [Path directions · soundness](#p-1) |
| $`Q_1(x,w,t)`$ | [Path directions · completeness](#q-1) |
| $`P_2(x,w)`$ | [Commitments and Merkle root · soundness](#p-2) |
| $`Q_2(x,w,t)`$ | [Commitments and Merkle root · completeness](#q-2) |
| $`P_3(x,w)`$ | [Message ID width · soundness](#p-3) |
| $`Q_3(x,w,t)`$ | [Message ID width · completeness](#q-3) |
| $`P_4(x,w)`$ | [Limit width · soundness](#p-4) |
| $`Q_4(x,w,t)`$ | [Limit width · completeness](#q-4) |
| $`P_5(x,w)`$ | [Strict counter order · soundness](#p-5) |
| $`Q_5(x,w,t)`$ | [Strict counter order · completeness](#q-5) |
| $`P_6(x,w)`$ | [Share · soundness](#p-6) |
| $`Q_6(x,w,t)`$ | [Share · completeness](#q-6) |
| $`P_7(x,w)`$ | [Internal nullifier · soundness](#p-7) |
| $`Q_7(x,w,t)`$ | [Internal nullifier · completeness](#q-7) |

**Soundness.** Use the same public and private vectors for every conjunct. These are the two intended implications. Expanding §9 gives the second. The first is disproven for the full input domain.

```math
\begin{aligned}
R^{\mathrm{upper}}(x,w)&\Rightarrow\bigwedge_{i=1}^{7}P_i(x,w),\\
\bigwedge_{i=1}^{7}P_i(x,w)&\Rightarrow S(x,w).
\end{aligned}
```

The soundness goal is

```math
\forall x\in X,\ \forall w\in W,\quad R^{\mathrm{upper}}(x,w)\Rightarrow S(x,w).
```

**Completeness.** Let $`G(x,w,t)`$ require the exact [ABI binding](../transpile_acir_lean/ABI.lean), entry zero and empty initial memory. All 16 memory blocks use the same persistent trace. In particular, both occurrences of the coefficient wire and all three output wires must agree. The listed positions cover the entire opcode list. The checked construction realizes them all on the same assignment. Their conjunction with the ABI binding gives one successful execution.

```math
\begin{aligned}
Q(x,w,t)&\iff G(x,w,t)\land\bigwedge_{i=1}^{7}Q_i(x,w,t),\\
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
R^{\mathrm{upper}}(x,w)\iff S_{\mathrm{res}}(x,w)\iff R^{\mathrm{lower}}(x,w).
```

| Direction | Requirement | Established result and limits |
| --- | --- | --- |
| Soundness | $`R^{\mathrm{upper}}\Rightarrow S`$ | [P-shared.1](../proofs/property_8/TRUSTBOUNDARY.md#case-analysis) is disproven. On accepted pairs, the ideal holds exactly when every original direction is binary and both full counters fit. This is stronger than the proved acceptance conditions. |
| Completeness | $`S\Rightarrow R^{\mathrm{lower}}`$ | [Q-shared.1](../proofs/property_16/TRUSTBOUNDARY.md#case-analysis) is verified. Every ideal pair has an extension that satisfies all seven local predicates together. The construction also covers all pairs in the displayed residue relation. |

See the [results and limits](SPEC_DECISIONS.md#3-results-and-limits) and the [proposition index](PROPOSITIONS.md#proposition-index).

## 11. Subcircuits and gadget contracts

| Callable | Inputs and caller hypotheses | Guarantee on success |
| --- | --- | --- |
| [`hash_1`, `hash_2`, `hash_3`](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | Exactly one, two or three fields. Evaluate each round for an extension. | The corresponding [fixed Poseidon](#32-poseidon) result, used by [root](#p-2), [share](#p-6) and [nullifier](#p-7) |
| [`compute_merkle_root`](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) | A field leaf and two length-16 arrays. The [caller](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L24-L29) supplies no bit proof. Valid bits give the branch choices for construction. | The [ordered root](#p-2) follows with a swap exactly for one. The [original bit requirement](#p-1) fails. |
| [`less_than`](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) | Two original fields from [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L31-L32). Use zero quotients and the bounded comparison residual on valid inputs. | Strict residue order. The original [ID](#p-3) and [limit](#p-4) bounds and [full order](#p-5) fail in general. |

## 12. External verification requirements

These are conditions for protocol use. The selected repository contains no registry, client or verifier implementation to check them.

| Responsible component | Check and point of enforcement | Source |
| --- | --- | --- |
| Key generator and registrar | Generate a random secret, register the corresponding commitment and derive the correct limit from the stake. | [Registration](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/what_is_rln.md#L20-L30) and [stake rules](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L35-L42) |
| Application verifier | Compare the returned root with a currently accepted tree of rate commitments and remove revoked leaves. | [Interaction](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/what_is_rln.md#L32-L45), [tree](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L51-L62) and [removal](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L54-L56) |
| Message verifier | Match the public coordinate to the message digest and the external nullifier to the current epoch and application identifier. Check the public vector and verification key. | [Signalling](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L25-L35), [nullifiers](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L69-L76) and [D4](SPEC_DECISIONS.md#2-final-interpretations) |
| Application or peers | Track nullifiers, distinguish duplicate messages from distinct coordinates and apply the recovery policy. Do not infer hash collision resistance or a unique identity from the arithmetic alone. | [Recovery](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L37-L49) and [interpolation](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/sss.md#L46-L61) |
