# Extraction of `unprocessed_deposit_refund`

## Claim

The shipped artifact at Oxide commit `71a9b78c6e3f` encodes exactly one well-formed program in the pinned acir-lean wire model. Its single constrained function, `main`, contains 12,924 opcodes. The ABI has 10 public field elements including the return. [Original entry](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/unprocessed_deposit_refund/src/main.nr#L17) · [Generated certificate declaration](Cert.lean#L552) · [Artifact manifest](../../pinned-noir-artifacts.json)

## Checked declarations

The certificate checker replayed the compiled declarations in the kernel and compared the extracted program with all 1,848,953 bytes of the archived program. The digest of those bytes is `ba7bbe31d7fd3d940af50938a0bfbc4553e40c60e8dc6f220cc8a33bf9b867f6`. The Lean theorems establish wire well-formedness, equality with the artifact bytes, uniqueness among well-formed programs and validity of the memory and call structure. [Certificate](Cert.lean) · [Verification record](../../../build-parameters.json)

Each ABI parameter has a starting witness number, a width and a reader for its flattened values. Three equalities proved by reduction bind the public parameters, private parameters and returns to the witness lists of this program. [ABI bindings](ABI.lean) · [Public layout](Names.lean)

## Case analysis

This artifact contains one constrained function and no calls to another constrained function. Each of its eleven memory blocks uses ordinary memory. All range checks are at most 128 bits. The certificate retains Brillig bytecode as encoded data. Under the ACIR relation a Brillig call supplies witness values and subsequent constrained opcodes determine which values are acceptable. The certificate establishes program identity. Refund behavior requires separate theorems about this program. [Semantics](https://github.com/jilgolfo/acir-lean/blob/7c69f219ae69c395865fd2a0ed731f877591306f/SEMANTICS.md)

## Circuit trust boundary

The portal constructs the public vector used by its verifier. Its input positions agree with the archived ABI layout at the pinned revision. Deployment of the correct verifier, its verification key and the portal's other checks remain external obligations. [Portal](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol#L326) · [Public layout](Names.lean)

<details>
<summary>Compiler and tool assumptions</summary>

- **Release correspondence · open.** Oxide shipped Noir `1.0.0-rc.3+5a7ee9bf`. The pinned semantics cover Noir `1.0.0+275d3ab1`. Applying a theorem about the model to execution by the release candidate assumes agreement on the opcodes and ABI bindings used here. The agent review owner accepted this assumption. [Build record](../../../build-parameters.json)
- **Artifact and encoding · open.** The byte comparison binds the Lean data to the extracted inner bytes. Agreement with the production JSON reader, serializer and interpretation of the encoding relies on A-BYTES and A-ENCODING. The link to the original Noir source also relies on Oxide's compilation and artifact provenance. [Upstream assumptions](https://github.com/jilgolfo/acir-lean/blob/7c69f219ae69c395865fd2a0ed731f877591306f/TRUST.md#assumptions)
- **ABI and backend · open.** Interpreting ABI names and backend acceptance uses A-ABI and A-BACKEND. The certificate checks syntax. The deployed verifier and its key need separate evidence. [Upstream assumptions](https://github.com/jilgolfo/acir-lean/blob/7c69f219ae69c395865fd2a0ed731f877591306f/TRUST.md#assumptions)

</details>

<details>
<summary>Lean standard assumptions</summary>

The checker trusts the Lean 4.35.0 kernel. A separate axiom query over the compiled declarations returned the entries below. Short declaration names are relative to `unprocessed_deposit_refund.transpile_acir_lean`. [Build record](../../../build-parameters.json)

| Declaration | Transitive kernel axioms |
| --- | --- |
| `Cert.program` | None |
| `Cert.wire_wf` | `propext`, `Quot.sound` |
| `Cert.encodes` | `propext`, `Classical.choice`, `Quot.sound` |
| `Cert.unique` | `propext`, `Classical.choice`, `Quot.sound` |
| `Cert.structure_ok` | `propext` |
| `ABI.publicParams_eq` | `propext` |
| `ABI.privateParams_eq` | `propext` |
| `ABI.returnValues_eq` | `propext` |

The well-formedness and encoding theorems use the checked local groups through `wireWF_of_checks` and `encodes_of_cert`. Uniqueness applies wire-format injectivity and the encoding proof. The structure theorem computes the structural checks, and the ABI equalities reduce definitionally. [Generated certificate](Cert.lean#L552) · [Group proofs](https://github.com/jilgolfo/acir-lean/blob/7c69f219ae69c395865fd2a0ed731f877591306f/Acir/Proofs/Certificate.lean#L25) · [Wire-format injectivity](https://github.com/jilgolfo/acir-lean/blob/7c69f219ae69c395865fd2a0ed731f877591306f/Acir/Proofs/Injective.lean#L183)

</details>
