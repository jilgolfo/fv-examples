import crates.withdraw.proofs.property_2.Block

/-! A single extension preserving the address, the secret and the required return.
Q1 and Q2 expose the local requirements of §10 before the final acceptance step. -/
namespace RLN.Withdraw
open Acir Poseidon crates.withdraw.transpile_acir_lean

def Q1 (v : Public) (σ : Assignment) : Prop := σ 1 = v.address

def Q2 (v : Public) (w : Private) (σ : Assignment) : Prop :=
  commit.holds σ ∧ σ 0 = w.identitySecret ∧ σ 2 = v.commitment

def Joint (v : Public) (w : Private) (σ : Assignment) : Prop :=
  Q1 v σ ∧ Q2 v w σ

def Execution (v : Public) (w : Private) (σ : Assignment) : Prop :=
  Cert.program.accepts .lower σ ∧ readPublic σ = v ∧ readPrivate σ = w

theorem construct {v : Public} {w : Private} (h : FieldSpec v w) : ∃ σ, Joint v w σ := by
  let input : Env := fun i => if i = 0 then w.identitySecret else v.address
  obtain ⟨σ, fixed, holds⟩ :=
    (commit.builds commit_located (fun _ => True)).extend input trivial
  have hs : σ 0 = w.identitySecret := fixed 0 (by decide)
  have ha : σ 1 = v.address := fixed 1 (by decide)
  have hc : σ 2 = v.commitment := by
    rw [commit_output holds, hs]
    exact h.symm
  exact ⟨σ, ha, holds, hs, hc⟩

theorem execute {v : Public} {w : Private} {σ : Assignment} (h : Joint v w σ) : Execution v w σ := by
  rcases h with ⟨ha,holds,hs,hc⟩
  refine ⟨(accepted_iff _ _).mpr holds, ?_, ?_⟩
  · change Public.mk (σ 1) (σ 2) = v
    unfold Q1 at ha
    rw [ha,hc]
  · change Private.mk (σ 0) = w
    rw [hs]

theorem realize {v : Public} {w : Private} (h : FieldSpec v w) :
    ∃ σ, Execution v w σ ∧ Joint v w σ := by
  obtain ⟨σ, joint⟩ := construct h
  exact ⟨σ, execute joint, joint⟩

theorem field_complete {v : Public} {w : Private} (h : FieldSpec v w) : R .lower v w := by
  obtain ⟨σ, run, _⟩ := realize h
  exact ⟨σ, run⟩

end RLN.Withdraw
