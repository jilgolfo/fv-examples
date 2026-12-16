// Fee that a transfer pays to the pool.
fn main(amount: pub u64, rate_bps: pub u64, fee: pub u64, rest: u64) {
    assert(rate_bps <= 10_000);
    assert(rest < 10_000);
    assert(amount as Field * rate_bps as Field == fee as Field * 10_000 + rest as Field);
}
