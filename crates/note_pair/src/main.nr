// Two different notes are merged into one total.
fn main(first: u64, second: u64, total: pub Field) {
    assert(first < second);
    assert(first as Field + second as Field == total);
}
