# Trust boundary for withdraw ACIR translation and ABI

[Proposition index](../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../specification/SPECIFICATION.md#9-formal-relation)

## Claim

The `v001` [configuration](../../../build-parameters.json) covers the pinned local build.

The entry returns the identity commitment for the secret. The address travels in a public slot and enters no hash. The field is the BN254 scalar field. The [build parameters](../specification/SPECIFICATION.md#5-build-parameters) and [input staging](../../../shared_proof_support/helper/global/stage.py#L50-L83) specify this local artifact.

The [Lean program](Cert.lean#L362) uniquely represents the 53,417 decoded ACIR bytes of this local Noir 1.0.0 build among wire-well-formed programs. The ABI readers bind the public and private arguments of R(x,w). The secret occupies private wire 0, the address public wire 1 and the commitment return wire 2.

## Case analysis

**Certificate and ABI checks passed.** The encoding and recorded wire order are checked for the local bytes. A separately built executable, proving system or deployment needs its own correspondence evidence.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Encoding and uniqueness | proved | [Certificate](Cert.lean#L465-L478) | [withdraw main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) | [Byte extraction](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/scripts/extract-inner.sh#L1-L14) |
| Function and wire order | proved | [Layouts](ABI.lean#L23-L29) | [withdraw main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) | [Named ABI](abi.json) compared with `names --layout` |
| Source and deployed artifact correspondence | not in the circuit | none | [withdraw main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) | No deployed artifact supplied |

[Replay](../../../shared_proof_support/helper/global/replay.py#L107-L151) checks the source ABI, inner digest, opcode inventory, public layout and regenerated Lean files. The [certificate checker](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/scripts/verify-certificate.sh#L1-L18) validates the certificate against the bytecode. The [independent sample](../proofs/satisfiability/TRUSTBOUNDARY.md) checks one accepted assignment. The property proofs bind [all 330 opcodes](../proofs/property_2/Block.lean#L42-L52) to the same program. Reproduction of the inner bytes does not prove that the compiler preserved the original Noir source or that any deployed artifact matches them.

### Checked evidence

The checked namespace is `crates.withdraw.transpile_acir_lean.Cert`. [`wire_wf`](Cert.lean#L465), [`encodes`](Cert.lean#L469), [`unique`](Cert.lean#L473) and [`structure_ok`](Cert.lean#L478) passed the pinned [certificate checker](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/scripts/verify-certificate.sh#L1-L18). Uniqueness quantifies over programs satisfying wire well-formedness with the same encoding. The other three results have no hypotheses. The [ABI readers, entry and layout lemmas](ABI.lean#L15-L32) are in `RLN.Withdraw`. The [build record](../../../build-parameters.json) gives the checks and digests. The SHA-256 of the inner bytes is `05f8afdc8c15bdee1f0ee1f5dbcfc6133ea3bb7a58654dc8eedc687aba28993d`.

The source path is [withdraw main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8). The calls resolve to [hash_1](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) through the [compatibility changes](../patches/). All 330 opcodes are field equalities. There is no memory or hint call. The single constrained function has no recursive verification, data bus or range wider than 253 bits. This falls within the documented backend comparison scope.

## Circuit trust boundary

- **Source transfer** · [unresolved]

  The project pins no historical compiler. The original import fails on 1.0.0. See the [staged entry](../patches/src/main_patch.nr#L4-L13). Compare [legacy initialization](https://github.com/noir-lang/noir/blob/ceaa1986628197bd1170147f6a07f0f98d21030a/noir_stdlib/src/hash/poseidon/bn254.nr#L13-L43) with [the pinned library](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40). Each prepends zero and returns lane zero of the x5 permutation of width one greater than the arity. The [old tables](https://github.com/noir-lang/noir/blob/ceaa1986628197bd1170147f6a07f0f98d21030a/noir_stdlib/src/hash/poseidon/bn254/consts.nr#L1-L14) and [new tables](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254/consts.nr#L1-L14) differ only in import paths. The [old rounds](https://github.com/noir-lang/noir/blob/ceaa1986628197bd1170147f6a07f0f98d21030a/noir_stdlib/src/hash/poseidon/mod.nr#L49-L124) and [new rounds](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/mod.nr#L49-L122) use the same arithmetic. This source comparison provides evidence for using the patch. No Lean theorem transfers the result to an earlier build.

- **Deployment** · [unresolved]

  The integrator must match the inner bytes, field, ABI and verifier parameters to the deployed instance. No deployed artifact was supplied. The [external verification requirements](../specification/SPECIFICATION.md#12-external-verification-requirements) identify the parties responsible for using the exact public vector.

- **Poseidon parameter choice** · [unresolved]

  The [D1 convention](../specification/SPEC_DECISIONS.md#2-final-interpretations) is an agent modeling assumption. For interoperability the integrator must use the same hash profile in the circuit and registry. Both entries use the same [parameter tables](../../../shared_proof_support/poseidon/Parameters.lean). [Replay](../../../shared_proof_support/helper/global/replay.py#L50-L67) compares all coefficients with the pinned dependency. Separate [agreement proofs for the unary hash](../../../shared_proof_support/poseidon/Agreement.lean#L51-L57) equate the [symbolic definitions](../../../shared_proof_support/poseidon/Reference.lean#L108-L110) with the [field permutation](../../../shared_proof_support/poseidon/Direct.lean#L14-L47) for arbitrary inputs. These checks cover arithmetic. Cryptographic strength and equivalence to an unpinned historical release remain outside the result.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING` · [unresolved]

  [`encodes`](Cert.lean#L469) uses [stream composition](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/Certificate.lean#L14-L30). The [extractor](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/scripts/ExtractBytecode.lean#L1-L16) and [wire format](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Wire/Encode.lean#L1-L18) must agree with the consumer. [Tool evidence](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L80-L85) is empirical.
- `A-ABI`, `A-BACKEND` · [unresolved]

  [`RLN.Withdraw.R`](ABI.lean#L31-L32) uses [main acceptance](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L224-L236). Compiler numbering, Noir semantics and the lower and upper bounds on backend acceptance require correspondence beyond the kernel. See [the scope and assumptions](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L80-L89). There are no compiler-generated axioms in the checked declarations.

</details>

<details>
<summary>Lean standard assumptions</summary>

The agent review accepts the three standard Lean axioms for kernel results. Kernel correctness (`A-KERNEL`) remains a foundational assumption. [Trusted files](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/trusted.lock) matched all 55 entries and a separate build reproduced all 45 compiled trusted library files. The [replay](../../../AGENTS.md#replay) checks each entry's inventory against `Lean.collectAxioms`. Program data, readers and the layout and vector equalities have empty inventories.

| Exact transitive axioms | Checked declarations |
| --- | --- |
| None | [`crates.withdraw.transpile_acir_lean.Cert.program`](Cert.lean#L362)<br>[`RLN.Withdraw.public_layout`](ABI.lean#L25)<br>[`RLN.Withdraw.private_layout`](ABI.lean#L26)<br>[`RLN.Withdraw.return_layout`](ABI.lean#L27)<br>[`RLN.Withdraw.public_vector`](ABI.lean#L28)<br>[`RLN.Withdraw.readPublic`](ABI.lean#L19)<br>[`RLN.Withdraw.readPrivate`](ABI.lean#L20) |
| `propext`, `Quot.sound` | [`crates.withdraw.transpile_acir_lean.Cert.wire_wf`](Cert.lean#L465) |
| `propext`, `Classical.choice`, `Quot.sound` | [`crates.withdraw.transpile_acir_lean.Cert.encodes`](Cert.lean#L469)<br>[`crates.withdraw.transpile_acir_lean.Cert.unique`](Cert.lean#L473) |
| `propext` | [`crates.withdraw.transpile_acir_lean.Cert.structure_ok`](Cert.lean#L478)<br>[`RLN.Withdraw.entry`](ABI.lean#L24)<br>[`RLN.Withdraw.R`](ABI.lean#L31) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  All four [certificate results](Cert.lean#L465-L478) use propositional rewriting through [well-formedness proof](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/Certificate.lean#L32-L36), the encoding lemmas or program well-formedness. [`entry` and `R`](ABI.lean#L23-L32) use optional list indexing, whose generated implementation reaches `Nat.div_lt_self` and `eq_false`.
- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`wire_wf`](Cert.lean#L465), [`encodes`](Cert.lean#L469) and [`unique`](Cert.lean#L473) use `funext` through the checks and list equalities. The direct structural check uses only `propext`.
- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`encodes`](Cert.lean#L469) uses `Stream.concat_of_cert` and `Stream.eq_take_last`. [`unique`](Cert.lean#L473) uses [`program_injective`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/Injective.lean#L183-L200). These reach `Classical.propDecidable` through arithmetic lemmas. Neither supplies a circuit witness by assumption.

The following separately checked declarations support the arithmetic reference for [arity one](../../../shared_proof_support/poseidon/Agreement.lean#L51-L57). They are independent of certificate uniqueness. The [first round](../../../shared_proof_support/poseidon/Initial.lean#L31) uses propositional rewriting, [function extensionality](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) and [classical reasoning](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L137-L139). The [round lemmas](../../../shared_proof_support/poseidon/Rounds.lean#L58) lift that calculation to the final result through [scalar agreement](../../../shared_proof_support/poseidon/Agreement.lean#L15-L49).

| Exact transitive axioms | Checked declarations |
| --- | --- |
| `propext`, `Classical.choice`, `Quot.sound` | [`RLN.Poseidon.unary_agreement`](../../../shared_proof_support/poseidon/Agreement.lean#L51)<br>[`RLN.Poseidon.scalar_agreement`](../../../shared_proof_support/poseidon/Agreement.lean#L15)<br>[`RLN.Poseidon.first_step`](../../../shared_proof_support/poseidon/Initial.lean#L31)<br>[`RLN.Poseidon.full_step`](../../../shared_proof_support/poseidon/Rounds.lean#L58)<br>[`RLN.Poseidon.sparse_step`](../../../shared_proof_support/poseidon/Rounds.lean#L69)<br>[`RLN.Poseidon.sparse_steps`](../../../shared_proof_support/poseidon/Rounds.lean#L82) |

</details>
