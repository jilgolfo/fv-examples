# Order band

One Noir circuit of an exchange. A sealed limit order shows that its hidden price is admissible: inside the price band around the reference price, and on the tick grid.

The requirements are in [docs/specification.md](docs/specification.md). The circuit is `crates/price_band`.

## Build

```sh
nargo execute --package price_band
```

`crates/price_band/Prover.toml` has sample inputs.
