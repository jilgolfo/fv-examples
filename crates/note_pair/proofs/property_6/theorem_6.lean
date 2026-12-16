import crates.note_pair.proofs.property_1.Facts

open Lampe
namespace Ledger.note_pair

/-- Completeness Q-shared.1 for note_pair. Joint execution.

Target $`S(x,w)\Rightarrow R(x,w)`$. Refutation by a fixed assignment.
a and b are the ordered ABI arguments and c is the total. R uses the extracted entry. S denotes the owner requirements.
Strict order implies inequality. The reversed pair 5 and 3 fails the order guard. -/
theorem claim6 : ∃ (a b : U 64) (c : F), S a b c ∧ ¬ R a b c := ⟨5,3,8,descending⟩
end Ledger.note_pair
