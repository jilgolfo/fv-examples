# Trust boundary for signal ACIR translation and ABI

[Proposition index](../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../specification/SPECIFICATION.md#9-formal-relation)

## Claim

The `v001` [configuration](../../../build-parameters.json) covers the pinned local build.

The entry returns the share, a depth-16 rate tree root and the internal nullifier after checking the low 32 bits of the two counters. The field is the BN254 scalar field. The [build parameters](../specification/SPECIFICATION.md#5-build-parameters) and [input staging](../../../shared_proof_support/helper/global/stage.py#L50-L83) specify this local artifact.

The [Lean program](Cert/P4.lean#L35) uniquely represents the 2,175,455 decoded ACIR bytes of this local Noir 1.0.0 build among wire-well-formed programs. The ABI readers bind the public and private arguments of R(x,w). Secret, limit, ID, 16 siblings and 16 direction fields occupy private wires 0–34. Public wires 35–39 carry x, external nullifier, y, root and internal nullifier.

## Case analysis

**Certificate and ABI checks passed.** The encoding and recorded wire order are checked for the local bytes. A separately built executable, proving system or deployment needs its own correspondence evidence.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Encoding and uniqueness | proved | [Certificate](Cert.lean#L38-L52) | [signal main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) | [Byte extraction](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/scripts/extract-inner.sh#L1-L14) |
| Function and wire order | proved | [Layouts](ABI.lean#L41-L47) | [signal main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) | [Named ABI](abi.json) compared with `names --layout` |
| Source and deployed artifact correspondence | not in the circuit | none | [signal main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42), [compute_merkle_root and less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L24) | No deployed artifact supplied |

[Replay](../../../shared_proof_support/helper/global/replay.py#L107-L151) checks the source ABI, inner digest, opcode inventory, public layout and regenerated Lean files. The [certificate checker](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/scripts/verify-certificate.sh#L1-L18) validates the certificate against the bytecode. The [independent sample](../proofs/satisfiability/TRUSTBOUNDARY.md) checks one accepted assignment. The property proofs bind [all 6,549 opcodes](../proofs/property_8/Binding.lean#L55-L61) to the same program. Reproduction of the inner bytes does not prove that the compiler preserved the original Noir source or that any deployed artifact matches them.

### Checked evidence

The checked namespace is `crates.signal.transpile_acir_lean.Cert`. [`wire_wf`](Cert.lean#L38), [`encodes`](Cert.lean#L42), [`unique`](Cert.lean#L47) and [`structure_ok`](Cert.lean#L52) passed the pinned [certificate checker](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/scripts/verify-certificate.sh#L1-L18). Uniqueness quantifies over programs satisfying wire well-formedness with the same encoding. The other three results have no hypotheses. The [ABI readers, entry and layout lemmas](ABI.lean#L22-L50) are in `RLN.Signal`. The [build record](../../../build-parameters.json) gives the checks and digests. The SHA-256 of the inner bytes is `7a6afad61e54e7bfde64e0f39415cf71a3e8369b15cf862af8ba21aeb18be4e4`.

The source path is [signal main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42), [compute_merkle_root and less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L24). The calls resolve to [hash_1, hash_2 and hash_3](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) through the [compatibility changes](../patches/). There are 6,471 field equalities, 21 unconstrained calls, 16 ordinary block initializations, 32 reads and nine range checks of 32 or 222 bits. The calls constrain no hint outputs by themselves. The single constrained function has no recursive verification, data bus or range wider than 253 bits. This falls within the documented backend comparison scope.

## Circuit trust boundary

- **Source transfer** · [unresolved]

  The project pins no historical compiler. The original imports and `u8` indices fail on 1.0.0. See the [staged entry](../patches/src/main_patch.nr#L6-L47) and [helper](../patches/src/utils_patch.nr#L6-L31). Compare [legacy initialization](https://github.com/noir-lang/noir/blob/ceaa1986628197bd1170147f6a07f0f98d21030a/noir_stdlib/src/hash/poseidon/bn254.nr#L13-L43) with [the pinned library](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40). Each prepends zero and returns lane zero of the x5 permutation of width one greater than the arity. The [old tables](https://github.com/noir-lang/noir/blob/ceaa1986628197bd1170147f6a07f0f98d21030a/noir_stdlib/src/hash/poseidon/bn254/consts.nr#L1-L14) and [new tables](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254/consts.nr#L1-L14) differ only in import paths. The [old rounds](https://github.com/noir-lang/noir/blob/ceaa1986628197bd1170147f6a07f0f98d21030a/noir_stdlib/src/hash/poseidon/mod.nr#L49-L124) and [new rounds](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/mod.nr#L49-L122) use the same arithmetic. The [original selector](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) uses a Boolean derived from a field. The [two index casts](../patches/src/utils.diff) preserve 0 and 1 and their complements. This source comparison provides evidence for using the patch. No Lean theorem transfers the result to an earlier build.

- **Deployment** · [unresolved]

  The integrator must match the inner bytes, field, ABI and verifier parameters to the deployed instance. No deployed artifact was supplied. The [external verification requirements](../specification/SPECIFICATION.md#12-external-verification-requirements) identify the parties responsible for using the exact public vector.

- **Poseidon parameter choice** · [unresolved]

  The [D1 convention](../specification/SPEC_DECISIONS.md#2-final-interpretations) is an agent modeling assumption. For interoperability the integrator must use the same hash profile in the circuit and registry. Both entries use the same [parameter tables](../../../shared_proof_support/poseidon/Parameters.lean). [Replay](../../../shared_proof_support/helper/global/replay.py#L50-L67) compares all coefficients with the pinned dependency. Separate [agreement proofs for all three arities](../../../shared_proof_support/poseidon/Agreement.lean#L51-L76) equate the [symbolic definitions](../../../shared_proof_support/poseidon/Reference.lean#L108-L110) with the [field permutation](../../../shared_proof_support/poseidon/Direct.lean#L14-L47) for arbitrary inputs. These checks cover arithmetic. Cryptographic strength and equivalence to an unpinned historical release remain outside the result.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING` · [unresolved]

  [`encodes`](Cert.lean#L42) uses [segment composition](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SegProofs.lean#L159-L183). The [extractor](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/scripts/ExtractBytecode.lean#L1-L16) and [wire format](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Wire/Encode.lean#L1-L18) must agree with the consumer. [Tool evidence](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L80-L85) is empirical.
- `A-ABI`, `A-BACKEND` · [unresolved]

  [`RLN.Signal.R`](ABI.lean#L49-L50) uses [main acceptance](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L224-L236). Compiler numbering, Noir semantics and the lower and upper bounds on backend acceptance require correspondence beyond the kernel. See [the scope and assumptions](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L80-L89). There are no compiler-generated axioms in the checked declarations.

</details>

<details>
<summary>Lean standard assumptions</summary>

The agent review accepts the three standard Lean axioms for kernel results. Kernel correctness (`A-KERNEL`) remains a foundational assumption. [Trusted files](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/trusted.lock) matched all 55 entries and a separate build reproduced all 45 compiled trusted library files. The [replay](../../../AGENTS.md#replay) checks each entry's inventory against `Lean.collectAxioms`. Program data, readers and the layout and vector equalities have empty inventories.

| Exact transitive axioms | Checked declarations |
| --- | --- |
| None | [`crates.signal.transpile_acir_lean.Cert.program`](Cert/P4.lean#L35)<br>[`RLN.Signal.public_layout`](ABI.lean#L42)<br>[`RLN.Signal.private_layout`](ABI.lean#L43)<br>[`RLN.Signal.return_layout`](ABI.lean#L45)<br>[`RLN.Signal.public_vector`](ABI.lean#L46)<br>[`RLN.Signal.readPublic`](ABI.lean#L33)<br>[`RLN.Signal.readPrivate`](ABI.lean#L35) |
| `propext`, `Quot.sound` | [`crates.signal.transpile_acir_lean.Cert.wire_wf`](Cert.lean#L38)<br>[`crates.signal.transpile_acir_lean.Cert.structure_ok`](Cert.lean#L52) |
| `propext`, `Classical.choice`, `Quot.sound` | [`crates.signal.transpile_acir_lean.Cert.encodes`](Cert.lean#L42)<br>[`crates.signal.transpile_acir_lean.Cert.unique`](Cert.lean#L47) |
| `propext` | [`RLN.Signal.entry`](ABI.lean#L41)<br>[`RLN.Signal.R`](ABI.lean#L49) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  All four [certificate results](Cert.lean#L38-L52) use propositional rewriting through [segmented checks](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SegWF.lean#L34-L69), the encoding lemmas or program well-formedness. [`entry` and `R`](ABI.lean#L41-L50) use optional list indexing, whose generated implementation reaches `Nat.div_lt_self` and `eq_false`.
- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`wire_wf`](Cert.lean#L38), [`encodes`](Cert.lean#L42) and [`unique`](Cert.lean#L47) use `funext` through the checks and list equalities. [`structure_ok`](Cert.lean#L52) also uses it via `SegProgram.wf`.
- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`encodes`](Cert.lean#L42) uses `feeds_of_steps` and `List.take_add`. [`unique`](Cert.lean#L47) uses [`program_injective`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/Injective.lean#L183-L200). These reach `Classical.propDecidable` through arithmetic lemmas. Neither supplies a circuit witness by assumption.

The following separately checked declarations support the arithmetic reference for [arities one through three](../../../shared_proof_support/poseidon/Agreement.lean#L51-L76). They are independent of certificate uniqueness. The [first round](../../../shared_proof_support/poseidon/Initial.lean#L31) uses propositional rewriting, [function extensionality](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) and [classical reasoning](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L137-L139). The [round lemmas](../../../shared_proof_support/poseidon/Rounds.lean#L58) lift that calculation to the final result through [scalar agreement](../../../shared_proof_support/poseidon/Agreement.lean#L15-L49).

| Exact transitive axioms | Checked declarations |
| --- | --- |
| `propext`, `Classical.choice`, `Quot.sound` | [`RLN.Poseidon.unary_agreement`](../../../shared_proof_support/poseidon/Agreement.lean#L51)<br>[`RLN.Poseidon.binary_agreement`](../../../shared_proof_support/poseidon/Agreement.lean#L59)<br>[`RLN.Poseidon.ternary_agreement`](../../../shared_proof_support/poseidon/Agreement.lean#L68)<br>[`RLN.Poseidon.scalar_agreement`](../../../shared_proof_support/poseidon/Agreement.lean#L15)<br>[`RLN.Poseidon.first_step`](../../../shared_proof_support/poseidon/Initial.lean#L31)<br>[`RLN.Poseidon.full_step`](../../../shared_proof_support/poseidon/Rounds.lean#L58)<br>[`RLN.Poseidon.sparse_step`](../../../shared_proof_support/poseidon/Rounds.lean#L69)<br>[`RLN.Poseidon.sparse_steps`](../../../shared_proof_support/poseidon/Rounds.lean#L82) |

</details>
