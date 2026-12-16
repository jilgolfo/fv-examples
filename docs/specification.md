# Ledger circuits: specification

These nine circuits belong to a small settlement ledger. Each circuit is proved on its own. A verifier contract checks the proof together with the public values.

## Conventions

- All circuits are over the BN254 scalar field. A field element is an element of that field.
- An N-bit value is an unsigned integer below 2^N.
- The verifier knows the public values. Only the prover knows the private values.
- A prover whose values meet the requirements of a circuit must be able to produce a proof. No proof must exist for values that do not meet them.

## 1. order_total

The total price of an order line.

- Public: `price` (32-bit), `quantity` (32-bit), `total` (64-bit).
- Requirement: `total` = `price` × `quantity`.

## 2. mid_price

The mid price between the best bid and the best ask, rounded down.

- Public: `bid`, `ask`, `mid` (64-bit each).
- Private: `odd`, one bit that tells whether `bid` + `ask` is odd.
- Requirement: `mid` = (`bid` + `ask`) / 2, rounded down.

## 3. payout_choice

A payout takes one of two offered amounts. The proof does not reveal which one.

- Public: `first`, `second`, `chosen` (field elements).
- Private: `take_second`.
- Requirements: `take_second` is 0 or 1. `chosen` = `first` if `take_second` = 0. `chosen` = `second` if `take_second` = 1.

## 4. quota_slot

A member uses one of the slots of its quota. The proof does not reveal which one.

- Public: `limit` (32-bit).
- Private: `slot` (32-bit).
- Requirement: a member with limit L owns the slots 0, 1, …, L − 1. `slot` is one of them.

## 5. pool_fee

The fee that a transfer pays to the pool.

- Public: `amount`, `rate_bps`, `fee` (64-bit each).
- Private: `rest` (64-bit), a helper value of the fee computation.
- Requirements: `rate_bps` is at most 10000. The pool charges `rate_bps` basis points of `amount`. One basis point is one ten-thousandth. Amounts and fees are whole units.

## 6. allow_list

A hidden item is on a public allow list.

- Public: `list` (four field elements).
- Private: `item` (field element).
- Requirement: `item` equals one of the four entries of `list`.

## 7. note_pair

Two different notes are merged into one total.

- Public: `total` (field element).
- Private: `first`, `second` (64-bit each).
- Requirements: `first` and `second` are different. `first` + `second` = `total`.

## 8. scale_factor

The scale factor that the settlement contract divides by.

- Private: `x` (field element).
- Public output: `scale` (field element).
- Requirements: `scale` = `x`² + 1. `scale` is never zero.

## 9. secret_commitment

A commitment to a 32-byte secret.

- Private: `secret` (32 bytes).
- Public output: `commitment` (32 bytes).
- Requirements: `commitment` = BLAKE3(`secret`). Two different secrets never have the same commitment.
