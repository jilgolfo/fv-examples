import crates.quota_slot.proofs.property_1.Facts

open Lampe
namespace Ledger.quota_slot

/-- Completeness Q1.1 for quota_slot. Slot membership.

Target $`S(x,w)\Rightarrow (R(x,w))`$. Refutation by a fixed assignment.
a is the limit and b is the supplied slot. R uses the extracted entry. S denotes the owner requirements.
Evaluate the closed upper and open lower endpoints of the checked range. -/
theorem claim2 : ∃ a b : U 32, S a b ∧ ¬ R a b := ⟨3,0,first⟩
end Ledger.quota_slot
