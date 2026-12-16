import crates.withdraw.transpile_acir_lean.ABI
import crates.withdraw.proofs.satisfiability.Witness

namespace RLN.Withdraw.Sample
open crates.withdraw.proofs.satisfiability

local instance : NeZero Acir.p := ⟨by decide⟩

def samplePublic : Public :=
  ⟨1234,
    12326503012965816391338144612242952408728683609716147019497703475006801258307⟩

def samplePrivate : Private :=
  ⟨42⟩

theorem public_fixed : readPublic Witness.assignment = samplePublic := rfl
theorem private_fixed : readPrivate Witness.assignment = samplePrivate := rfl

theorem valid : R .lower samplePublic samplePrivate :=
  ⟨Witness.assignment, Witness.accepted, public_fixed, private_fixed⟩

end RLN.Withdraw.Sample
