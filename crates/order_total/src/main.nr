// Total price of an order line.
fn main(price: pub u32, quantity: pub u32, total: pub u64) {
    assert(total == price as u64 * quantity as u64);
}
