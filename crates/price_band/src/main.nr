// A sealed limit order shows that its hidden price is admissible:
// inside the price band around the reference price, and on the tick grid.
fn main(
    reference: pub u32,
    band_bps: pub u32,
    tick: pub u32,
    price: u32,
    width: u32,
    rest: u32,
    steps: u32,
) {
    // width of the band: band_bps basis points of the reference price
    assert(band_bps <= 10_000);
    assert(rest < 10_000);
    assert(reference as u64 * band_bps as u64 == width as u64 * 10_000 + rest as u64);

    // the price is inside the band
    assert(reference - width <= price);
    assert((price as u64) < reference as u64 + width as u64);

    // the price is on the tick grid
    assert(price as u64 == steps as u64 * tick as u64);
}
