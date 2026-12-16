import crates.signal.proofs.property_11.Wide
import crates.signal.proofs.property_16.Stages

/-! The two decompositions and the strict comparison coexist in rank 35. -/
namespace RLN.Signal
open Acir Poseidon

def counterValues (q r t z f w Q R T Z G W : F) (i : Nat) : F :=
  match i - 4429 with
  | 0 => q
  | 1 => r
  | 2 => t
  | 3 => z
  | 4 => f
  | 5 => w
  | 6 => Q
  | 7 => R
  | 8 => T
  | 9 => Z
  | 10 => G
  | 11 => W
  | 12 => 0
  | _ => field (B + r.val - R.val)

theorem counter_build : Builds rank Admissible 34 35 Counters := by
  constructor
  · decide
  · intro σ τ fixed h
    rw [counters_iff] at h ⊢
    unfold Cast Less at h ⊢
    unfold Fixed at fixed
    simp (disch := decide) only [fixed]
    exact h
  · intro σ h
    obtain ⟨q,r,t,z,f,w,first,hr⟩ := decompose (σ 2)
    obtain ⟨Q,R,T,Z,G,W,second,hR⟩ := decompose (σ 1)
    have ho : r.val < R.val := by rw [hr,hR]; exact h
    have result := small_comparison r R first.2.1 second.2.1 ho
    let vals := counterValues q r t z f w Q R T Z G W
    have orig := retained 34 σ vals
    refine ⟨assign 34 σ vals, orig, ?_⟩
    rw [counters_iff, Cast, Cast, Less, orig 2 (by decide), orig 1 (by decide)]
    exact ⟨first,second,result⟩

end RLN.Signal
