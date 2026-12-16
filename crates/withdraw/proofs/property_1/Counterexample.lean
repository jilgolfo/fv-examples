import crates.withdraw.proofs.property_1.Witness
import crates.withdraw.proofs.property_4.Honest
import Acir.Proofs.SemRun

/-! One input coordinate changes relative to the honest case.
The public outputs are those of this complete execution. -/
namespace RLN.Withdraw.LargeAddress
open Sample crates.withdraw.proofs.property_1

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def v : Public :=
  { samplePublic with address := 2 ^ 160 + 1234 }

def w : Private :=
  samplePrivate

theorem private_fixed : readPrivate Witness.assignment = w := rfl

theorem lower : R .lower v w :=
  ⟨Witness.assignment, Witness.accepted, rfl, private_fixed⟩

theorem upper : R .upper v w :=
  ⟨Witness.assignment, Acir.Program.accepts_lower_upper Witness.accepted, rfl, private_fixed⟩

theorem facts :
    ¬ Canonical v ∧ FieldSpec v w ∧ v.address.val = 2^160 + 1234 := by
  unfold Canonical FieldSpec
  decide +kernel

end RLN.Withdraw.LargeAddress
