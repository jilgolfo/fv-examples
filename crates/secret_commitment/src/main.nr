// Commitment to a secret.
fn main(secret: [u8; 32]) -> pub [u8; 32] {
    std::hash::blake3(secret)
}
