import crates.allow_list.proofs.property_1.Facts

open Lampe
namespace Ledger.allow_list

/-- Soundness P1.1 for allow_list. Membership.

Target $`R(x,w)\Rightarrow (\exists i\in\{0,1,2,3\},\ a_i=b)`$.
a is the list and b is the private item. R uses the extracted entry. S denotes the owner requirements.
The exact execution rule makes the fresh index an internal choice in range. -/
theorem claim1 : ∀ (a : Words) (b : F), R a b → S a b := fun a b => (run a b).mp
end Ledger.allow_list
