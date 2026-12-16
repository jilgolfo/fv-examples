import crates.signal.proofs.property_9.Path
import crates.signal.proofs.property_13.Counters
import crates.signal.proofs.property_2.Merkle
import crates.signal.proofs.property_6.Share

/-! Composition for the actual admissible domain. The witness is assembled in
dependency order and checked against the certified physical order. -/
namespace RLN.Signal
open Acir Poseidon

theorem share_build :
    Builds rank Admissible 37 38 (fun σ => shareExpr.eval σ = 0) := by
  constructor
  · decide
  · intro σ τ fixed h
    rw [share_iff, fixed 37 (by decide), fixed 0 (by decide), fixed 4704 (by decide),
        fixed 35 (by decide)]
    exact (share_iff _).mp h
  · intro σ _
    let values : Assignment := fun _ => σ 0 + σ 4704 * σ 35
    have old := retained 37 σ values
    refine ⟨_, old, ?_⟩
    rw [share_iff, old 0 (by decide), old 4704 (by decide), old 35 (by decide)]
    exact assigned _ _ _ _ (by decide : rank 37 = 37+1)

theorem build_all : Builds rank Admissible 0 38 SignalChecks := by
  have n := (nullCall.builds null_located Admissible).join share_build admissible_stable
  have s := (slopeCall.builds slope_located Admissible).join n admissible_stable
  have c := counter_build.join s admissible_stable
  have m := all_path_build.join c admissible_stable
  have l := (leafCall.builds leaf_located Admissible).join m admissible_stable
  exact (identityCall.builds identity_located Admissible).join l admissible_stable

def initial (v : Public) (w : Private) (j : Nat) : F :=
  if j = 0 then w.identitySecret
  else if j = 1 then w.userMessageLimit
  else if j = 2 then w.messageId
  else if h : j < 19 then w.siblings ⟨j-3, by omega⟩
  else if h : j < 35 then w.pathIndices ⟨j-19, by omega⟩
  else if j = 35 then v.x else v.externalNullifier

theorem original {v : Public} {w : Private} {σ : Assignment} (h : Fixed rank 0 (initial v w) σ) :
    readPrivate σ = w ∧ σ 35 = v.x ∧ σ 36 = v.externalNullifier := by
  have input : ∀ j, j < 37 → σ j = initial v w j := by
    intro j hj
    exact h j (by simp [rank,hj])
  have hs : siblings σ = w.siblings := by
    funext i
    rw [siblings, input _ (by omega)]
    simp [initial]
    grind
  have hi : path_indices σ = w.pathIndices := by
    funext i
    rw [path_indices, input _ (by omega)]
    simp [initial]
    grind
  refine ⟨?_,input 35 (by decide),input 36 (by decide)⟩
  unfold readPrivate identity_secret user_message_limit message_id
  rw [hs,hi,input 0 (by decide),input 1 (by decide),input 2 (by decide)]
  rfl

theorem specified_returns {v : Public} {w : Private} (h : Outputs v w)
    {σ : Assignment} (ok : SignalChecks σ)
    (priv : readPrivate σ = w) (coord : σ 35 = v.x) (external : σ 36 = v.externalNullifier) :
    readPublic σ = v := by
  have secret : σ 0 = w.identitySecret := congrArg Private.identitySecret priv
  have mid : σ 2 = w.messageId := congrArg Private.messageId priv
  have hr := root_output ok
  have hy := share_output ok
  have hn := null_output ok
  rw [priv, ← h.1] at hr
  rw [secret, mid, coord, external] at hy
  rw [secret, mid, external] at hn
  have yout : σ 37 = v.y := hy.trans h.2.1.symm
  have nout : σ 39 = v.nullifier := hn.trans h.2.2.symm
  change Public.mk (σ 35) (σ 36) (σ 37) (σ 38) (σ 39) = v
  rw [coord, external, yout, hr, nout]

theorem construct {v : Public} {w : Private} (h : ResidueSpec v w) :
    ∃ σ, SignalChecks σ ∧ readPublic σ = v ∧ readPrivate σ = w := by
  obtain ⟨σ, fixed, ok⟩ := build_all.extend (initial v w) h.1
  obtain ⟨priv,coord,external⟩ := original fixed
  exact ⟨σ, ok, specified_returns h.2 ok priv coord external, priv⟩

theorem realize_residues {v : Public} {w : Private} (h : ResidueSpec v w) : R .lower v w := by
  obtain ⟨σ, ok, pub, priv⟩ := construct h
  exact ⟨σ, (accepted_iff _ _).mpr ok, pub, priv⟩

end RLN.Signal
