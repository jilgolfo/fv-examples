import crates.allow_list.proofs.property_1.Facts

open Lampe
namespace Ledger.allow_list

/-- Completeness Q1.1 for allow_list. Membership.

Target $`S(x,w)\Rightarrow (R(x,w))`$.
a is the list and b is the private item. R uses the extracted entry. S denotes the owner requirements.
The exact execution rule makes the fresh index an internal choice in range. -/
theorem claim2 : ∀ (a : Words) (b : F), S a b → R a b := fun a b => (run a b).mpr
end Ledger.allow_list
