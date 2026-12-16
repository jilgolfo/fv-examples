// A member uses one of the slots of its quota.
fn main(limit: pub u32, slot: u32) {
    assert(slot != 0);
    assert(slot <= limit);
}
