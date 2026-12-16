// Mid price between the best bid and the best ask.
fn main(bid: pub u64, ask: pub u64, mid: pub u64, odd: bool) {
    assert(bid + ask == 2 * mid + odd as u64);
}
