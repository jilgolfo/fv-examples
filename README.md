# Oxide refund circuit verification

**The shipped ACIR has been certified for all three refund circuits. Full refund soundness and completeness remain open for all three.** Each entry has a kernel-checked accepting assignment for a ten-unit refund. The batched examples exercise one active item in fallback signing mode. Lean also checked that every unused private slot and public return in those examples is zero.

| Circuit | Specification and decisions | Satisfiability | Soundness and completeness | Extraction |
| --- | --- | --- | --- | --- |
| Unprocessed deposit | [Specification](noir-projects/unprocessed_deposit_refund/specification/SPECIFICATION.md) · [Decisions](noir-projects/unprocessed_deposit_refund/specification/SPEC_DECISIONS.md) | [Acceptance proof](noir-projects/unprocessed_deposit_refund/proofs/satisfiability/theorem.lean) | [Property index](noir-projects/unprocessed_deposit_refund/specification/PROPOSITIONS.md) | [Certificate and assumptions](noir-projects/unprocessed_deposit_refund/transpile_acir_lean/TRUSTBOUNDARY.md) |
| Frozen deposits | [Specification](noir-projects/frozen_deposits_refund/specification/SPECIFICATION.md) · [Decisions](noir-projects/frozen_deposits_refund/specification/SPEC_DECISIONS.md) | [Acceptance proof](noir-projects/frozen_deposits_refund/proofs/satisfiability/theorem.lean) | [Property index](noir-projects/frozen_deposits_refund/specification/PROPOSITIONS.md) | [Certificate and assumptions](noir-projects/frozen_deposits_refund/transpile_acir_lean/TRUSTBOUNDARY.md) |
| Frozen notes | [Specification](noir-projects/frozen_notes_refund/specification/SPECIFICATION.md) · [Decisions](noir-projects/frozen_notes_refund/specification/SPEC_DECISIONS.md) | [Acceptance proof](noir-projects/frozen_notes_refund/proofs/satisfiability/theorem.lean) | [Property index](noir-projects/frozen_notes_refund/specification/PROPOSITIONS.md) | [Certificate and assumptions](noir-projects/frozen_notes_refund/transpile_acir_lean/TRUSTBOUNDARY.md) |

## What Lean established

- Every accepted refund has a 128-bit public amount and a nonzero executor. The original operands of the initial range checks meet their declared bounds. Both 30-level archive openings use the same path and the position in the original serialized header. One opens the header hash to the public frozen root. The other opens zero to the header’s previous archive root.
- The migration digest binds the public executor and payload. The master public-key commitment matches the scalar multiplication when both original scalar limbs fit in 128 bits. The complete account and signature checks remain open.
- In the single-deposit entry, the comparison holds on the original inbox position and cursor under their specified bounds. The single public return is the token-siloed nullifier derived from the message and both key limbs. For every prescribed return of that form, Lean constructs the entire lower-side hash-and-return fragment with the ABI fixed.
- In both batch entries, the public amount equals the ordinary integer sum of all original slots. Each summand and each prefix sum fits in 128 bits. For any valid total, Lean constructs all subtotal witnesses while preserving the original ABI. A slot of amount zero returns zero. The canonical prefix claim is disproven by an accepted sparse assignment with slot 0 empty and slot 1 active. The claims about every item’s provenance, non-spend and distinct active returns remain open.

## Coverage by direction

“Verified” means the full listed obligation has a checked declaration in the pinned model. Partial credit requires a checked proper part or a result with an explicit input restriction. “Pending” means the listed claim has no credited proof. Each index counts the whole-circuit implication as its own row. Entry satisfiability is counted separately.

| Circuit | Direction | Verified | Partially verified | Disproven | Pending |
| --- | --- | ---: | ---: | ---: | ---: |
| Unprocessed deposit | Soundness | 2 | 5 | 0 | 0 |
| Unprocessed deposit | Completeness | 2 | 5 | 0 | 0 |
| Frozen deposits | Soundness | 2 | 7 | 1 | 0 |
| Frozen deposits | Completeness | 2 | 8 | 0 | 0 |
| Frozen notes | Soundness | 2 | 7 | 1 | 0 |
| Frozen notes | Completeness | 2 | 8 | 0 | 0 |
| **All entries** | **Both directions** | **12** | **40** | **2** | **0** |

## Shipped bytes and trust

The checked artifacts are the exact JSON programs in the archived Oxide distribution at `71a9b78c6e3f76a0cf3033ea104d07c59abf01bc`. The importer certificate binds each Lean program to every byte of its extracted ACIR. The specifications use the design, caller, SDK and test sources identified by the supplied refund specification guide. The build record includes its SHA-256 digest and the three artifact identities. [Pinned artifact archive](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/pinned-noir-artifacts.tar.gz) · [Oxide refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md) · [Build record](build-parameters.json)

**Approved open assumption.** The shipped programs identify Noir `1.0.0-rc.3+5a7ee9bf5ed8973076df7bb0d2b723024db09ae7`. The pinned acir-lean model targets Noir `1.0.0+275d3ab1a5c916c6ea73e8d6b943f685f574500c`. Production interpretation assumes agreement on the used opcodes and ABI bindings, and that the backend implements the modeled constraints. The shipped bytes were used directly. [Tool revision](https://github.com/jilgolfo/acir-lean/tree/7c69f219ae69c395865fd2a0ed731f877591306f) · [Compatibility decision](build-parameters.json)

Soundness starts with an arbitrary assignment accepted on the model’s upper side. Completeness constructs an assignment on its lower side. The two sides capture uncertainty in backend behavior for operations with preconditions. Some partial slot theorems also take the BN254 no-zero-divisors law as an explicit hypothesis. The per-row trust reports list the hypotheses and transitive Lean axioms for each credited declaration. External state authentication, acceptance by the deployed verifier, portal nullifier consumption and actual payment remain outside the circuit proofs. [Portal implementation](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol)

## Agent review status and replay

The property review is incomplete. The two canonical-layout rows are disproven at the circuit boundary. Each shipped batch program accepts a sparse assignment with the first slot empty and the second slot active. This is exploitable through the raw verifier if an integration accepts the circuit public vector directly and pays from that result. The pinned portal is not exploitable by this checked construction even when the SDK is malicious. It independently rejects empty and zero nullifiers, constructs a contiguous nonzero prefix with a zero suffix, requires a registered TEE signature over that vector, and verifies the proof against it. Arbitrary ignored private fields in zero-amount slots remain informational witness malleability without a payout effect in the current portal. The defect is potentially high impact for a direct verifier integration that omits those checks. Universal completeness still requires a single compatible witness for every valid refund, including both signature modes.

The property modules were replayed in fresh module directories against the verified translation and ABI dependencies. Release-wide trust reconciliation and the final clean release build are pending. Markdown file targets and local fragments were checked locally. Live GitHub math rendering remains unverified. [Reproduction commands](AGENTS.md) · [Verification record](build-parameters.json)
