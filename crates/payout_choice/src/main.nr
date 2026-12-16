// Pays out one of two offered amounts.
fn main(first: pub Field, second: pub Field, take_second: Field, chosen: pub Field) {
    assert(chosen == first + take_second * (second - first));
}
