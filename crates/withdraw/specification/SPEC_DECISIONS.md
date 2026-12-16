# Specification Decisions for withdraw

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending:** 3 of 3 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| [Public domain](SPECIFICATION.md#6-public-inputs) | A field address followed by the public identity commitment. | [Withdrawal public interface](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L106-L110) and D3 |
| [Private domain](SPECIFICATION.md#7-user-provided-private-inputs) | Every field secret is an ABI value. Random generation concerns key creation. | [Withdrawal private input](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L103-L104) and [registration](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/what_is_rln.md#L20-L26) |
| [Recipient encoding (P_1, Q_1)](SPECIFICATION.md#p-1) | Use the supplied recipient as the first public element and require a canonical 160-bit representative. | [Withdrawal address](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L106-L107), D2 and D3 |
| [Identity commitment (P_2, Q_2)](SPECIFICATION.md#p-2) | The return is the unary Poseidon hash of the same secret for every permitted recipient. | [Withdrawal output](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L109-L110), D1 and D3 |
| [Composition](SPECIFICATION.md#combined) | Use one secret and public pair throughout one successful execution. | [Withdrawal](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) and D2–D3 |

## 2. Gap decisions

| ID | Gap | Readings considered | Decision | Attack that the decision excludes | Cost for completeness | Review |
| --- | --- | --- | --- | --- | --- | --- |
| D1 | The [formal specification](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L37-L39) names Poseidon without pinning a release. | Use any Poseidon parameters, or one exact BN254 x5 profile. The patched code uses the latter. | Use the fixed-arity zero-prefixed state, lane zero and [pinned tables](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254/consts.nr#L1-L18). The reference points to the Circom convention. Interoperability requires a single hash. | Switch parameter sets or lane order while claiming a compatible commitment. | Other hash conventions have no completeness claim. | decided by the agent, human review pending |
| D2 | The [address](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) is a field element denoting an ETH recipient. No conversion or truncation rule is given. | Permit every field element as the code does, truncate to 160 bits, or require a canonical unsigned 160-bit encoding. | Require the unique 160-bit integer for an address, including zero as an encoding. This agent interpretation excludes aliases. It is additional to the explicit field-valued interface. | Supply multiple field encodings of one recipient if a consumer narrows silently. | Field values at or above the 160-bit bound are excluded. The exact field-only reading is also tracked. | decided by the agent, human review pending |
| D3 | The [withdrawal purpose](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) mentions front-running without specifying an address-dependent hash or a recipient authorization relation. | Make the recipient unique per secret, include it in the commitment, or preserve the exact public recipient and compute the unary commitment for it. The code simply exposes the field and hashes the secret. | Preserve the exact public field. Retain the specified unary commitment. The [registry distinguishes withdrawal and slashing](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L44-L56), so knowledge of the same secret must allow different recipients. Require proof-instance binding and payout checks for downstream use. | Substitute a different payout recipient after verification. This requires enforcement at the verifier and registry. | No further exclusion of valid recipients. The circuit theorem cannot establish transaction authorization. | decided by the agent, human review pending |

## 3. Left out of the ideal specification

**Check of the ideal clauses.** Lean checked the recipient bound and the unary commitment equation on secret 42 and recipient 1234. This exercises the canonical case of D2. The address replacement claim concerns every recipient field and needs a separate proof. The [honest assignment theorem](../proofs/property_4/Honest.lean#L11) checks one accepted example of the [whole assignment predicate](../proofs/property_4/Statement.lean). It gives no universal guarantee.

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W1 | [P1.1](PROPOSITIONS.md#soundness-propositions) | [$`[a]\lt 2^{160}`$](SPECIFICATION.md#p-1) | The first public slot equals the full recipient field. No additional range restriction holds. Every field can replace it in a new accepted pair. | Supply a noncanonical recipient field along with a correct commitment. | refuted | [`recipient_public`](../proofs/property_1/theorem_1.lean#L19) · [`replace_address`](../proofs/property_3/theorem_3.lean#L13) · [Negation](../proofs/property_1/theorem_1.lean#L12) · [accepted assignment](../proofs/property_1/Counterexample.lean#L21) · [input](../proofs/property_1/helper/global/Prover.toml) |
| W-all | [P-shared.2](PROPOSITIONS.md#soundness-propositions) | [$`R^{\mathrm{upper}}(x,w)\Rightarrow S(x,w)`$](SPECIFICATION.md#combined) | $`R^{\mathrm{upper}}(x,w)\Leftrightarrow S_F(x,w)\Leftrightarrow R^{\mathrm{lower}}(x,w)`$. The same pair has its exact public fields and commitment. Every replacement field has a new extension. | Use a recipient outside the canonical interval. | refuted | [`withdrawal_sound`](../proofs/property_4/theorem_4.lean#L19) · [`withdrawal_exact`](../proofs/property_4/theorem_4.lean#L28) · [Negation](../proofs/property_4/theorem_4.lean#L12) · [case](../proofs/property_1/Counterexample.lean) |

**Scope of the case.** The [witness](../proofs/property_1/Counterexample.lean#L21-L30) changes only the public address. Its commitment still satisfies P2. The discrepancy concerns the strict D2 decision. The [withdrawal description](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) supplies no explicit 160-bit circuit bound. The two addresses define two distinct public instances.

**Completeness.** The [joint construction](../proofs/property_7/theorem_7.lean#L12-L18) succeeds on every ideal pair. The [wider construction](../proofs/property_7/Extension.lean#L39-L47) also works for every recipient field. No completeness exclusions remain.

## 4. Corrections of this specification

None.
