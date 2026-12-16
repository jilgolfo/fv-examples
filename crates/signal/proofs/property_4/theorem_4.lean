import crates.signal.proofs.property_4.Counterexample
import crates.signal.proofs.property_5.Residues
/-!
P4.1 · Soundness refutation
¬ ∀ v w, R .upper v w → w.userMessageLimit.val < B.
Here v fixes all public inputs and returns and w fixes the private inputs. For counters, B is 2^32.
The certified lower execution has a limit of B + 4. All other predicates hold.
Lower acceptance implies upper acceptance on this same assignment.
-/
namespace RLN.Signal

theorem limitWidth_refuted :
    ¬ ∀ (v : Public) (w : Private), R .upper v w → w.userMessageLimit.val < B := by
  intro h
  exact LargeLimit.facts.2.2.2.1 (h _ _ LargeLimit.upper)

/-- W3. The effective limit fits and is nonzero. A full limit divisible
by the counter base, including zero itself, is excluded. -/
theorem limit_residue (v : Public) (w : Private) (h : R .upper v w) :
    0 < w.userMessageLimit.val % B ∧ w.userMessageLimit.val % B < B ∧
      0 < w.userMessageLimit.val :=
  ⟨Nat.zero_lt_of_lt (ordered_residues v w h), Nat.mod_lt _ (by decide),
   Nat.zero_lt_of_lt (below_full_limit v w h)⟩

end RLN.Signal
