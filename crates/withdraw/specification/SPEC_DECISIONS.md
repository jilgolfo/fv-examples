# Specification decisions for withdraw

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

This agent review maps the [user-selected RLN specification](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) to the [Noir entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8). The numbered interpretations are modeling assumptions made by the agent. They define the scope of the statements below.

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| [Public domain](SPECIFICATION.md#6-public-inputs) | A field address followed by the public identity commitment. | [Withdrawal public interface](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L106-L110) and D3 |
| [Private domain](SPECIFICATION.md#7-user-provided-private-inputs) | Every field secret is an ABI value. Random generation concerns key creation. | [Withdrawal private input](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L103-L104) and [registration](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/what_is_rln.md#L20-L26) |
| [Recipient encoding](SPECIFICATION.md#p-1) · [P_1](SPECIFICATION.md#p-1) · [Q_1](SPECIFICATION.md#q-1) | Use the supplied recipient as the first public element and require a canonical 160-bit representative. | [Withdrawal address](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L106-L107), D2 and D3 |
| [Identity commitment](SPECIFICATION.md#p-2) · [P_2](SPECIFICATION.md#p-2) · [Q_2](SPECIFICATION.md#q-2) | The return is the unary Poseidon hash of the same secret for every permitted recipient. | [Withdrawal output](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L109-L110), D1 and D3 |
| [Composition](SPECIFICATION.md#combined) | Use one secret and public pair throughout one successful execution. | [Withdrawal](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) and D2–D3 |

## 2. Final interpretations

| ID | Requirement | Adopted interpretation and basis | Effect on scope |
| --- | --- | --- | --- |
| D1 | Poseidon parameters | Use the fixed BN254 x5 profile with a zero prefix and output lane zero. The [reference](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L37-L39) points to the Circom convention. The [pinned library](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) and [round tables](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254/consts.nr#L13-L1245) make it precise. | The equations concern these exact fixed arities. Cryptographic strength is separate. |
| D2 | Recipient representation | Require the [public recipient](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L106-L110) to have a canonical unsigned 160-bit encoding, including zero as an encoding. The width is an agent modeling assumption. The cited circuit description specifies a field element. | The ideal excludes representatives at or above 2¹⁶⁰. The field relation itself has no such exclusion. |
| D3 | Recipient binding | Keep the stated [unary commitment and public address](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110). The [registry rules](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L44-L56) distinguish withdrawal from slashing. In either case the verifier must bind the payout to the actual verified public address. | No uniqueness of the payee per secret follows. Choosing a different recipient gives a new public statement. |

## 3. Results and limits

| Proposition | Requirement | Established result or limit | Case analysis |
| --- | --- | --- | --- |
| P1.1 | For every upper-accepted ABI pair, the original public recipient is a canonical 160-bit address under decision D2. | **Disproven under D2.** The field 2¹⁶⁰ + 1234 is accepted in the first public slot. The entire field is preserved. | [Trust boundary](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P2.1 | For every upper-accepted ABI pair, the returned identity commitment is the unary Poseidon hash of the supplied secret, independent of the address. | The unary commitment equation holds for every accepted pair and uses only the secret. | [Trust boundary](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | For every upper-accepted pair, any replacement field address admits a lower-accepted assignment with the same secret and commitment. This is a new public instance. | Every other field recipient gives a fresh accepted assignment with the same secret and commitment. This does not change an existing proof. | [Trust boundary](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.2 | Every upper-accepted pair meets the entire ideal relation on the same public and private values. | **Disproven under D2.** On either side, acceptance is equivalent to the commitment equation with the address unrestricted. | [Trust boundary](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| Q1.1 | For every specification-valid ABI pair, construct a lower-accepted extension. Carry the recipient unchanged into the first public slot of an accepted extension. | The address occupies the first public slot in the constructed assignment. | [Trust boundary](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
| Q2.1 | For every specification-valid ABI pair, construct a lower-accepted extension. Execute the unary hash on the secret and return the specified commitment for any permitted address. | The same assignment realizes all 330 equations for the specified commitment and secret. | [Trust boundary](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | Every specification-valid pair has one compatible lower-side execution meeting every local obligation and returning the specified outputs. | One compatible assignment exists for every ideal pair. The construction extends to every field recipient. | [Trust boundary](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) |

**Soundness.** [P-shared.2](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) is disproven under the strict 160-bit requirement in D2. For the field-valued interface in the reference, both acceptance relations hold exactly when the commitment equals the unary hash of the supplied secret. The complete address is public.

**Completeness.** [Q-shared.1](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) is verified for every canonical pair satisfying the commitment equation. One assignment realizes both local conditions and all 330 opcodes. The construction works for any field recipient.
