import crates.signal.proofs.property_3.Witness
import crates.signal.proofs.property_8.Honest
import Acir.Proofs.SemRun

/-! One input coordinate changes relative to the honest case.
The public outputs are those of this complete execution. -/
namespace RLN.Signal.LargeId
open Sample crates.signal.proofs.property_3

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def v : Public :=
  ⟨5,
    9,
    198146406851425154073981657287283854349427676583459156602161502455777249440,
    4844953359209095823312095360376737924554177132134053638040694060240371698047,
    21107959248889373023850636984609321130537403055796557447241129799939534012722⟩

def w : Private :=
  { samplePrivate with messageId := 4294967299 }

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
    Directions w ∧ w.messageId.val = B + 3 ∧ ¬ w.messageId.val < B ∧
    w.userMessageLimit.val < B ∧ ¬ w.messageId.val < w.userMessageLimit.val ∧
    Outputs v w ∧ v.root = samplePublic.root ∧ v.y ≠ samplePublic.y ∧
    v.nullifier ≠ samplePublic.nullifier := by
  unfold Directions Outputs
  decide +kernel

end RLN.Signal.LargeId
