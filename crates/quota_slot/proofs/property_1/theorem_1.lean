import crates.quota_slot.proofs.property_1.Facts

open Lampe
namespace Ledger.quota_slot

/-- Soundness P1.1 for quota_slot. Slot membership.

Target $`R(x,w)\Rightarrow (b\lt a)`$. Refutation by a fixed assignment.
a is the limit and b is the supplied slot. R uses the extracted entry. S denotes the owner requirements.
Evaluate the closed upper and open lower endpoints of the checked range. -/
theorem claim1 : ∃ a b : U 32, R a b ∧ ¬ S a b := ⟨3,3,endpoint⟩
end Ledger.quota_slot
