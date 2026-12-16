# Order band: specification

Two circuits of an exchange with sealed bids and sealed orders. A bid or an order hides its price. Before the exchange accepts it, the trader proves that the hidden price is admissible. A verifier contract checks the proof together with the public values.

## Conventions

- The circuits are over the BN254 scalar field. Each circuit is proved on its own.
- An N-bit value is an unsigned integer below 2^N.
- The verifier knows the public values. Only the prover knows the private values.
- A prover whose values meet the requirements must be able to produce a proof. No proof must exist for values that do not meet them.

## bid_range

A sealed bid in an auction.

- Public: `floor` (64-bit), the floor price. `cap` (64-bit), the cap of the auction.
- Private: `bid` (64-bit), the bid.

Requirement:

1. `bid` lies between `floor` and `cap`.

## price_band

A sealed limit order.

- Public: `reference` (32-bit), the reference price. `band_bps` (32-bit), the width of the price band in basis points. `tick` (32-bit), the tick size.
- Private: `price` (32-bit), the price of the order. `width`, `rest` and `steps` (32-bit each), helper values of the computation.

Requirements:

1. `band_bps` is at most 10000. One basis point is one ten-thousandth.
2. `price` lies within `band_bps` basis points of `reference`.
3. `tick` is positive, and `price` is a multiple of `tick`.
