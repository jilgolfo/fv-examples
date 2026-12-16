import crates.note_pair.proofs.property_1.Facts

open Lampe
namespace Ledger.note_pair

/-- Completeness Q2.1 for note_pair. Merged total.

Target $`S(x,w)\Rightarrow ([a]+[b]=c)`$.
a and b are the ordered ABI arguments and c is the total. R uses the extracted entry. S denotes the owner requirements.
Strict order implies inequality. The reversed pair 5 and 3 fails the order guard. -/
theorem claim5 : ∀ (a b : U 64) (c : F), S a b c → (a.toNat : F)+b.toNat = c := fun _ _ _ h => by simpa only [Nat.cast_add] using h.2
end Ledger.note_pair
