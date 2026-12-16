import crates.note_pair.proofs.property_1.Facts

open Lampe
namespace Ledger.note_pair

/-- Soundness P-shared.1 for note_pair. Joint guarantee.

Target $`R(x,w)\Rightarrow S(x,w)`$.
a and b are the ordered ABI arguments and c is the total. R uses the extracted entry. S denotes the owner requirements.
Strict order implies inequality. The reversed pair 5 and 3 fails the order guard. -/
theorem claim3 : ∀ (a b : U 64) (c : F), R a b c → S a b c := fun a b c h => ((ordered a b c).mp h).1
end Ledger.note_pair
