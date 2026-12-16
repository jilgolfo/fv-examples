# Checking the Lean proofs

## Source and scope

This agent review covers [rln.nr on main](https://github.com/jilgolfo/rln.nr-jilgolfo/tree/f48fc4455a643ec4772fa8e41ae99582e41110cb) at `f48fc4455a643ec4772fa8e41ae99582e41110cb`. The [signal](crates/signal/src/main.nr) and [withdraw](crates/withdraw/src/main.nr) binaries share the unmodified workspace. The signal program also loads [utils.nr](crates/signal/src/utils.nr).

The [build record](build-parameters.json) identifies the source revision, package roots and version-specific build inputs.

## Prerequisites

Use the [recorded pins](build-parameters.json) and [Lean toolchain](lean-toolchain). The agent review used these versions on Linux.

| Tool | Pin | Check |
| --- | --- | --- |
| [Nargo](https://github.com/noir-lang/noir/tree/275d3ab1a5c916c6ea73e8d6b943f685f574500c) | 1.0.0, clean noirc `275d3ab1a5c916c6ea73e8d6b943f685f574500c` | `nargo --version` |
| [Lean](https://github.com/leanprover/lean4/tree/eb6cafb7290e8bd5f2937522d8d804f58f02bafc) | 4.35.0 via Elan, Lake 5.0.0-src+eb6cafb | `lean --version` and `lake --version` |
| [acir-lean](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/README.md) | `9d9d4c69bcb58d050d2348526a6c6f3774320397` | `git -C "$ACIR_LEAN" rev-parse HEAD` for a supplied checkout |
| [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr) | `e105cdd5c79c222860d53c5dfdb8fa8012b291c0` | Staging checks the Git tree in the build record. |
| Host utilities | Python 3.12.16, Git 2.54.0, GNU patch 2.8 | `python3 --version`, `git --version`, `patch --version` |

Provide a POSIX host with `/tmp`, standard shell utilities, gzip, base64, sha256sum and Git HTTPS access. Select the Lean toolchain with `elan toolchain install leanprover/lean4:v4.35.0`. Check the pins before replay. Use a clean binary from the pinned Noir release and place `nargo` on `PATH`.

The verified run used a supplied clean acir-lean checkout. Set `ACIR_LEAN` to its absolute path. With the checkout alongside this repository, run

```sh
export ACIR_LEAN="$(git -C ../acir-lean rev-parse --show-toplevel)"
git -C "$ACIR_LEAN" rev-parse HEAD
git -C "$ACIR_LEAN" status --porcelain
```

Expect the exact acir-lean commit above and an empty status. The script fetches Poseidon into `.agent/v001/cache`. With `ACIR_LEAN` unset it also tries to fetch the tool, which requires repository access. An anonymous request for the tool returned HTTP 404. Each acir-lean citation gives the file path after the commit in its URL. Read the same pinned source locally, for example with `git -C "$ACIR_LEAN" show HEAD:TRUST.md`.

Prefer working bubblewrap for checking untrusted code. This run used `ACIR_SANDBOX=auto`, which warns and continues if bubblewrap is unavailable. Use that fallback only with trusted files. Set `ACIR_SANDBOX=require` to stop in that case. The [tool assumptions](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#assumptions) concern Barretenberg 6.0.0. The Lean checks do not require a prover backend.

Check availability and compare the installed versions with those pins before replay. If a required tool is missing or mismatched, tell the user which version is needed, give the applicable installation or selection command, and ask them to install or select it before continuing.

## Replay

From the checkout root, check the selected translation and its ABI.

```sh
python3 shared_proof_support/helper/global/replay.py --entry signal --target translation
python3 shared_proof_support/helper/global/replay.py --entry withdraw --target translation
```

The [staging helper](shared_proof_support/helper/global/stage.py) validates pristine files, applies each diff with zero fuzz and compares the results with the patched copies. It exposes the staged workspace through temporary symlinks under `/tmp` to keep Nargo from selecting the parent manifest. Source staging, generated files, compiled modules and receipts live under `.agent/v001/`. The [replay helper](shared_proof_support/helper/global/replay.py) checks inner bytecode and ABI independently of the temporary paths in JSON. It compares regenerated certificates with tracked files, verifies each against the artifact, builds imported modules in order and compares `Lean.collectAxioms` with the build record. A matching receipt allows reuse. A new translation prints `certificate ok`. A completed check ends in `PASS`. A mismatch or failed proof exits nonzero.

Check one satisfiability proof or both, including the selected translations.

```sh
python3 shared_proof_support/helper/global/replay.py --entry signal --target satisfiability
python3 shared_proof_support/helper/global/replay.py --entry withdraw --target satisfiability
python3 shared_proof_support/helper/global/replay.py --target satisfiability
```

Each proof uses its own `helper/global/Prover.toml`. Replay checks the executed bytecode, witness bytes, generated witness module and Lean declarations. With both entries selected, expect 40 checked declarations including the translations.

To check one property use its displayed ID or numeric folder name. The first two commands below select the same refutation. A refutation passes when Lean verifies the negation and the accepted assignment.

```sh
python3 shared_proof_support/helper/global/replay.py --entry signal --target P3.1
python3 shared_proof_support/helper/global/replay.py --entry signal --target property_3
python3 shared_proof_support/helper/global/replay.py --entry withdraw --target P1.1
```

Every property replay checks the three [Lean parameter tables](shared_proof_support/poseidon/Parameters.lean) against the staged Poseidon constants, including their grouping into partial rounds. The [hash agreement theorems](shared_proof_support/poseidon/Agreement.lean) compare the affine representation in the circuit proofs to the [direct field permutation](shared_proof_support/poseidon/Direct.lean) on arbitrary arguments. Run this check alone with `--target poseidon`.

Use `--target all` for both translations, both satisfiability proofs and every property. A checked negation counts as a successful replay of a disproven claim.

For the complete clean replay, run the following command at the checkout root.

```sh
python3 shared_proof_support/helper/global/replay.py --target all --clean
```

This creates a fresh run directory under `.agent/v001/`. It checks the shared imports once, then checks the two entry suites concurrently with separate kernel queries. Nargo commands take turns using the staged workspace. Expect two `certificate ok` results and a final `PASS` with 176 distinct declarations, 98 modules built and zero project modules reused. The printed `checked.json` records the result for each full declaration name.

For every claim, the [build record](build-parameters.json) associates the entry and displayed ID with its file, declaration, result and kernel inventory. The final tables link to the corresponding case analyses. An accepted counterexample proves a negation and does not promote the ideal claim. Regenerated JSON can contain different temporary paths. Its ABI and decoded inner bytes must match.

Use the scoped command for the proof under review. Reserve the clean full replay for final verification. Tracked sources and pinned dependencies must suffice in a new checkout. The replay may create ignored local directories under `.agent/` and `helper/local/`.
