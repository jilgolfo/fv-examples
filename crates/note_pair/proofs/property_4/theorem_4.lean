import crates.note_pair.proofs.property_1.Facts

open Lampe
namespace Ledger.note_pair

/-- Completeness Q1.1 for note_pair. Distinct notes.

Target $`S(x,w)\Rightarrow (a\lt b)`$. Refutation by a fixed assignment.
a and b are the ordered ABI arguments and c is the total. R uses the extracted entry. S denotes the owner requirements.
Strict order implies inequality. The reversed pair 5 and 3 fails the order guard. -/
theorem claim4 : ∃ (a b : U 64) (c : F), S a b c ∧ ¬ a < b := ⟨5,3,8,descending.1,by decide⟩
end Ledger.note_pair
