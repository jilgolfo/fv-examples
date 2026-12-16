import crates.signal.proofs.property_16.Construct
import crates.signal.proofs.property_16.Intervals

/-! On an ideal pair both original counters fit. Pin the extra wires from
the same successful execution on which we read all seven local intervals. -/
namespace RLN.Signal
open Acir Poseidon crates.signal.transpile_acir_lean

theorem ideal_residues {v : Public} {w : Private} (h : Ideal v w) : ResidueSpec v w := by
  obtain ⟨_,m,l,order,out⟩ := h
  refine ⟨?_, out⟩
  rwa [Nat.mod_eq_of_lt m, Nat.mod_eq_of_lt l]

theorem joint_of_execution {v : Public} {w : Private} {σ : Assignment}
    (h : Ideal v w) (ex : Execution v w σ) : Joint v w σ := by
  obtain ⟨ac,rfl,rfl⟩ := ex
  have all := (accepted_iff _ _).mp ac
  have facts := counter_facts all.2.2.2.1
  have m : (σ 2).val < B := h.2.1
  have l : (σ 1).val < B := h.2.2.1
  have him : σ 4429 = 0 := Fin.ext (facts.idHigh.trans (Nat.div_eq_of_lt m))
  have hil : σ 4435 = 0 := Fin.ext (facts.limitHigh.trans (Nat.div_eq_of_lt l))
  have lom : σ 4430 = σ 2 := Fin.ext (facts.idLow.trans (Nat.mod_eq_of_lt m))
  have lol : σ 4436 = σ 1 := Fin.ext (facts.limitLow.trans (Nat.mod_eq_of_lt l))
  have diff := facts.low
  rw [Nat.mod_eq_of_lt m, Nat.mod_eq_of_lt l] at diff
  have slope_wire : σ 4704 = slope (readPublic σ) (readPrivate σ) := slope_output all
  have segment := segment_of_run ac
  exact ⟨rfl,rfl,
    fun i => segment _ _ (by omega),
    ⟨segment _ _ (by decide),fun i => segment _ _ (by omega),segment _ _ (by decide),rfl⟩,
    ⟨segment _ _ (by decide),him,lom⟩,
    ⟨segment _ _ (by decide),hil,lol⟩,
    ⟨segment _ _ (by decide),facts.high,diff⟩,
    ⟨segment _ _ (by decide),segment _ _ (by decide),slope_wire,rfl⟩,
    ⟨segment _ _ (by decide),segment _ _ (by decide),slope_wire,rfl⟩⟩

theorem realize {v : Public} {w : Private} (h : Ideal v w) :
    ∃ σ, Execution v w σ ∧ Joint v w σ := by
  obtain ⟨σ, ex⟩ := realize_residues (ideal_residues h)
  exact ⟨σ, ex, joint_of_execution h ex⟩

end RLN.Signal
