// A sealed bid shows that it is admissible:
// between the floor price and the cap of the auction.
fn main(floor: pub u64, cap: pub u64, bid: u64) {
    assert(floor <= bid);
    assert(bid < cap);
}
