// The hidden item is on the public allow list.
fn main(list: pub [Field; 4], item: Field) {
    // Safety: the assertion below checks the returned position.
    let at = unsafe { position(list, item) };
    assert(list[at] == item);
}

unconstrained fn position(list: [Field; 4], item: Field) -> u32 {
    let mut found = 0;
    for i in 0..3 {
        if list[i] == item {
            found = i;
        }
    }
    found
}
