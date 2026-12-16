import crates.withdraw.proofs.property_2.theorem_2
import crates.withdraw.proofs.property_7.Extension

/-!
P-shared.1 · Soundness and address independence
∀ v w, R .upper v w → ∀ a : F, R .lower ⟨a, v.commitment⟩ w.
Replacing the recipient field gives a new public instance with the same
secret and commitment. The unary output theorem and the joint constructor
work for every address. No proof object is reused.
-/
namespace RLN.Withdraw

theorem replace_address (v : Public) (w : Private) (h : R .upper v w) (a : F) :
    R .lower { v with address := a } w :=
  field_complete (v := { v with address := a }) (w := w) (commitment v w h)

end RLN.Withdraw
