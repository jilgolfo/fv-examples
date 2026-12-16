# Order band

Two Noir circuits of an exchange with sealed bids and sealed orders.

| Circuit | Purpose |
| --- | --- |
| `bid_range` | A sealed bid lies between the floor price and the cap of the auction |
| `price_band` | A sealed limit order has a price inside the price band and on the tick grid |

The requirements are in [docs/specification.md](docs/specification.md). Each crate under `crates/` is one circuit.

## Build

```sh
nargo execute --workspace
```

Each crate has a `Prover.toml` with sample inputs.
