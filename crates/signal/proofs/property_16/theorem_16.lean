import crates.signal.proofs.property_16.Joint

/-!
Q-shared.1 · Whole-circuit completeness
∀ v w, Ideal v w → R .lower v w.
All seven sets of local requirements hold on one witness with the specified
public vector v and original private vector w. Their opcode intervals cover
the entry. Reassemble the ordered lower run using the memory of each prefix.
-/
namespace RLN.Signal

theorem signal_joint (v : Public) (w : Private) (h : Ideal v w) :
    (∃ σ, Joint v w σ) ∧ (∀ σ, Joint v w σ → Execution v w σ) := by
  obtain ⟨σ, _, both⟩ := realize h
  exact ⟨⟨σ,both⟩, fun _ hj => execute hj⟩

theorem signal_complete (v : Public) (w : Private) (h : Ideal v w) : R .lower v w := by
  obtain ⟨⟨σ,hj⟩,run⟩ := signal_joint v w h
  exact ⟨σ,run σ hj⟩

end RLN.Signal
