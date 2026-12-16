import crates.signal.transpile_acir_lean.ABI
import crates.signal.proofs.satisfiability.Witness

namespace RLN.Signal.Sample
open crates.signal.proofs.satisfiability

local instance : NeZero Acir.p := ⟨by decide⟩

def samplePublic : Public :=
  ⟨5,
    9,
    1004306864391681753189263272787262970028195434614698487796012983806861937473,
    4844953359209095823312095360376737924554177132134053638040694060240371698047,
    17612663382449805652968327363833842302880379357985810172542019999683049541031⟩

def samplePrivate : Private :=
  ⟨42, 4, 3, fun i => ⟨i.val + 1, by have := i.isLt; unfold Acir.p; omega⟩,
    fun i => ⟨i.val % 2, by unfold Acir.p; omega⟩⟩

theorem public_fixed : readPublic Witness.assignment = samplePublic := rfl
theorem private_fixed : readPrivate Witness.assignment = samplePrivate := by
  have hs : siblings Witness.assignment = samplePrivate.siblings :=
    funext (by change ∀ i : Fin 16, siblings Witness.assignment i = samplePrivate.siblings i
               decide +kernel)
  have hi : path_indices Witness.assignment = samplePrivate.pathIndices :=
    funext (by change ∀ i : Fin 16, path_indices Witness.assignment i = samplePrivate.pathIndices i
               decide +kernel)
  unfold readPrivate
  rw [hs, hi]
  rfl

theorem valid : R .lower samplePublic samplePrivate :=
  ⟨Witness.assignment, Witness.accepted, public_fixed, private_fixed⟩

end RLN.Signal.Sample
