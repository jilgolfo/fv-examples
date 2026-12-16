# rln.nr · Rate-Limiting Nullifier circuits formal verification

[Scope](#scope) · [Results](#results) · [Circuits](#circuits) · [Regeneration](#regeneration)

## Scope

Rate-Limiting Nullifier (RLN) lets a group set message limits while members keep their identities private. This agent review covers both Noir binaries in [rln.nr](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/README.md#L9-L13), their helpers and the Poseidon computations they use. Soundness asks whether every accepted assignment satisfies the requirements for those same public and private values. Completeness asks whether every permitted combination of inputs and outputs has an accepting assignment.

The requirements come from the [selected RLN documentation](https://rate-limiting-nullifier.github.io/rln-docs/rln.html) and its [formal specification](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L25-L110). The agent mapped the Circom description to these Noir interfaces. The model fixes a depth of 16, a 32-bit counter width and the pinned BN254 Poseidon parameters. It uses the [registered rate commitment](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L51-L62) as the leaf. The 160-bit recipient restriction is an additional modeling assumption. Application code, deployed verifiers, registry state and payments are outside the review.

- **Source** — [rln.nr on `main` at `f48fc4455a64`](https://github.com/jilgolfo/rln.nr-jilgolfo/tree/f48fc4455a643ec4772fa8e41ae99582e41110cb)
- **Verified configuration** — [v001, both compiled entries](build-parameters.json)
- **Dependencies** — [Noir and Nargo 1.0.0](https://github.com/noir-lang/noir/tree/275d3ab1a5c916c6ea73e8d6b943f685f574500c) · [acir-lean](https://github.com/jilgolfo/acir-lean/tree/9d9d4c69bcb58d050d2348526a6c6f3774320397) · [Lean 4.35.0 and Lake](https://github.com/leanprover/lean4/tree/eb6cafb7290e8bd5f2937522d8d804f58f02bafc) · [Poseidon v0.4.0](https://github.com/noir-lang/poseidon/tree/e105cdd5c79c222860d53c5dfdb8fa8012b291c0)

Noir 1.0.0 could not resolve the original Poseidon import and requires 32-bit array indices. Both staged packages use the pinned fixed-arity Poseidon library. The signal helper also widens the two Boolean array indices to `u32`. The proofs cover the resulting local ACIR. Transferring them to the original source or a deployment requires separate evidence of equivalence.

## Results

**[SIG-01](crates/signal/proofs/property_3/TRUSTBOUNDARY.md#case-analysis) · `signal` accepts a message ID greater than the user limit.** The [RLN range check](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L57) requires the original ID to fit the chosen width and be strictly below the limit. [`less_than`](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) compares only the low 32 bits of `message_id` and `user_message_limit`. The [caller](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L24-L39) hashes the full ID. At limit 4, ID 4,294,967,299 passes as 3. Compared with ID 3, the [checked assignment](crates/signal/proofs/property_3/Counterexample.lean#L20-L46) keeps the same secret, Merkle path, root, message coordinate and external nullifier while producing a different share and internal nullifier.

This example disproves both the ID width requirement and [strict order on the original counters](crates/signal/proofs/property_5/TRUSTBOUNDARY.md#case-analysis). It establishes an extra nullifier for the same root and context. It leaves open whether the same public values have a different, valid private witness and whether a service would accept them.

**Recommended change.** Constrain both original counters to the 32-bit domain before comparison and use those same values in the hashes. An application that sees only the five public fields cannot check the private ID directly.

- **[SIG-02](crates/signal/proofs/property_4/TRUSTBOUNDARY.md#case-analysis)** · The original limit can also exceed 32 bits. Limit 2³² + 4 passes at ID 3. The full limit enters the rate leaf and changes the root in this example.
- **[SIG-03](crates/signal/proofs/property_1/TRUSTBOUNDARY.md#case-analysis)** · A direction of 2 can replace zero without changing any public field. The [binary path requirement](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L28-L32) fails on the supplied path. Every accepted path has a binary equivalent with the same root.
- **[WDR-01](crates/withdraw/proofs/property_1/TRUSTBOUNDARY.md#case-analysis)** · `withdraw` accepts 2¹⁶⁰ + 1234 as a public recipient with the same secret and commitment as 1234. This refutes the additional 160-bit bound. The [reference](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) specifies a field element. The two values yield distinct public statements. This result does not establish that an existing proof can redirect a payout.

**The clean build passed.** Lean refuted both whole-entry soundness claims under the strict specifications and proved both completeness claims. The seven disproven rows include overlapping requirements and their conjunctions. The four examples above account for all seven. Lean also checked a separate satisfiability example for each entry, outside the row counts.

The results concern the upper and lower acceptance relations in acir-lean. Upper acceptance is the premise for soundness. Completeness constructs a lower execution for each specified pair. Both relations were characterized exactly, without extra logical assumptions. The [signal](crates/signal/transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and [withdraw](crates/withdraw/transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) reports detail the kernel, artifact, ABI and backend assumptions. Cryptographic strength and end-to-end protocol enforcement remain outside these statements.

| Proposition status | Soundness rows | Completeness rows |
| --- | ---: | ---: |
| Verified | 5 | 11 |
| Verified under logical assumptions | 0 | 0 |
| Partially verified | 0 | 0 |
| Pending without a checked result | 0 | 0 |
| Disproven | 7 | 0 |
| **Total** | **12** | **11** |

## Circuits

### signal

#### main

[`signal::main`](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [Satisfiability](crates/signal/proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis) is verified for one lower assignment with freely chosen inputs.

**Soundness.** [P-shared.1](crates/signal/proofs/property_8/TRUSTBOUNDARY.md#case-analysis) is disproven for the original public and private values of an accepted assignment. Acceptance is equivalent to strict order of the low 32 bits and the root, share and internal nullifier equations. The hashes use the full counters. Only a direction equal to one selects the right branch.

**Completeness.** [Q-shared.1](crates/signal/proofs/property_16/TRUSTBOUNDARY.md#case-analysis) is verified for every pair in the ideal domain. For each such pair, one assignment realizes the specified values and all 6,549 opcodes. The construction also works whenever the low bits are ordered and the three output equations hold.

The [application](crates/signal/specification/SPECIFICATION.md#12-external-verification-requirements) must authenticate the root, message and context and enforce its nullifier policy.

- [Specification](crates/signal/specification/SPECIFICATION.md)
- [Specification decisions](crates/signal/specification/SPEC_DECISIONS.md)
- [Patches](crates/signal/patches/)
- [Proposition list](crates/signal/specification/PROPOSITIONS.md)
- [Trust boundary](crates/signal/TRUSTBOUNDARY_INDEX.md)

### withdraw

#### main

[`withdraw::main`](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) · [Satisfiability](crates/withdraw/proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis) is verified for one lower assignment with freely chosen inputs.

**Soundness.** [P-shared.2](crates/withdraw/proofs/property_4/TRUSTBOUNDARY.md#case-analysis) is disproven under the strict 160-bit requirement in D2. For the field-valued interface in the reference, both acceptance relations hold exactly when the commitment equals the unary hash of the supplied secret. The complete address is public.

**Completeness.** [Q-shared.1](crates/withdraw/proofs/property_7/TRUSTBOUNDARY.md#case-analysis) is verified for every canonical pair satisfying the commitment equation. One assignment realizes both local conditions and all 330 opcodes. The construction works for any field recipient.

The [verifier and registry](crates/withdraw/specification/SPECIFICATION.md#12-external-verification-requirements) must validate the recipient encoding and bind the actual payment to the verified public recipient.

- [Specification](crates/withdraw/specification/SPECIFICATION.md)
- [Specification decisions](crates/withdraw/specification/SPEC_DECISIONS.md)
- [Patches](crates/withdraw/patches/)
- [Proposition list](crates/withdraw/specification/PROPOSITIONS.md)
- [Trust boundary](crates/withdraw/TRUSTBOUNDARY_INDEX.md)

## Regeneration

Follow the [replay instructions](AGENTS.md#replay) in a clean checkout. Check the [prerequisites](AGENTS.md#prerequisites) and [build parameters](build-parameters.json) first.

The verified run used a supplied acir-lean checkout at the pinned revision. For that setup, set `ACIR_LEAN` as described in the [prerequisites](AGENTS.md#prerequisites). Access to the tool repository may require authentication.

To check one result, run

```sh
python3 shared_proof_support/helper/global/replay.py --entry signal --target P3.1
```

To regenerate the translations and check the release, run

```sh
python3 shared_proof_support/helper/global/replay.py --target all --clean
```

Expect `PASS` for 37 declarations on the selected refutation. A clean replay prints two `certificate ok` results followed by `PASS: 176 declarations checked, 98 modules built, 0 modules reused.` Each proposition links to the case analysis with its exact theorem and kernel dependencies. Match the declaration in `checked.json` with the entry and row ID in the [build record](build-parameters.json). For a disproven claim, success means Lean checked its negation.
