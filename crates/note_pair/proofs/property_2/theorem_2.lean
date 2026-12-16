import crates.note_pair.proofs.property_1.Facts

open Lampe
namespace Ledger.note_pair

/-- Soundness P2.1 for note_pair. Merged total.

Target $`R(x,w)\Rightarrow ([a+b]=c)`$.
a and b are the ordered ABI arguments and c is the total. R uses the extracted entry. S denotes the owner requirements.
Strict order implies inequality. The reversed pair 5 and 3 fails the order guard. -/
theorem claim2 : ∀ (a b : U 64) (c : F), R a b c → ((a.toNat+b.toNat : Nat) : F) = c := fun a b c h => ((ordered a b c).mp h).1.2
end Ledger.note_pair
