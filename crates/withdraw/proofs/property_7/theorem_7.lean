import crates.withdraw.proofs.property_7.Extension

/-!
Q-shared.1 · Whole-circuit completeness
∀ v w, Ideal v w → R .lower v w.
Build a single assignment for Q1 and Q2, then derive lower acceptance and
the required ABI equalities from that assignment. The stronger construction
needs only the reference commitment equation, so D2 excludes no valid case.
-/
namespace RLN.Withdraw

theorem withdrawal_joint (v : Public) (w : Private) (h : Ideal v w) :
    (∃ σ, Joint v w σ) ∧ (∀ σ, Joint v w σ → Execution v w σ) :=
  ⟨construct h.2, fun _ hj => execute hj⟩

theorem withdrawal_complete (v : Public) (w : Private) (h : Ideal v w) : R .lower v w := by
  obtain ⟨⟨σ, hj⟩, run⟩ := withdrawal_joint v w h
  exact ⟨σ, run σ hj⟩

end RLN.Withdraw
