import crates.signal.proofs.property_1.Witness
import crates.signal.proofs.property_8.Honest
import Acir.Proofs.SemRun

/-! One input coordinate changes relative to the honest case.
The public outputs are those of this complete execution. -/
namespace RLN.Signal.Direction
open Sample crates.signal.proofs.property_1

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def v : Public :=
  ⟨5,
    9,
    1004306864391681753189263272787262970028195434614698487796012983806861937473,
    4844953359209095823312095360376737924554177132134053638040694060240371698047,
    17612663382449805652968327363833842302880379357985810172542019999683049541031⟩

def w : Private :=
  { samplePrivate with pathIndices := fun i => if i = 0 then 2 else samplePrivate.pathIndices i }

theorem private_fixed : readPrivate Witness.assignment = w := by
  have hs : siblings Witness.assignment = w.siblings :=
    funext (by change ∀ i : Fin 16, siblings Witness.assignment i = w.siblings i
               decide +kernel)
  have hi : path_indices Witness.assignment = w.pathIndices :=
    funext (by change ∀ i : Fin 16, path_indices Witness.assignment i = w.pathIndices i
               decide +kernel)
  unfold readPrivate
  rw [hs, hi]
  rfl

theorem lower : R .lower v w :=
  ⟨Witness.assignment, Witness.accepted, rfl, private_fixed⟩

theorem upper : R .upper v w :=
  ⟨Witness.assignment, Acir.Program.accepts_lower_upper Witness.accepted, rfl, private_fixed⟩

theorem facts :
    ¬ Directions w ∧ w.pathIndices 0 = 2 ∧
    w.messageId.val < B ∧ w.userMessageLimit.val < B ∧
    w.messageId.val < w.userMessageLimit.val ∧ Outputs v w ∧
    v.root = samplePublic.root ∧ v.y = samplePublic.y ∧ v.nullifier = samplePublic.nullifier := by
  unfold Directions Outputs
  decide +kernel

end RLN.Signal.Direction
