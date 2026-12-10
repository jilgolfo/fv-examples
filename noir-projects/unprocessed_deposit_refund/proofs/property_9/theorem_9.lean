import unprocessed_deposit_refund.proofs.property_2.theorem_2

namespace unprocessed_deposit_refund.properties
open Acir AcirLib Oxide.RefundArithmetic unprocessed_deposit_refund.transpile_acir_lean

/-- Any ABI assignment respecting the declared widths supplies all of the certified initial
range gates on the lower side and a binary expansion for every one of their operands. -/
theorem realize_original_widths (σ : Assignment)
    (bounds : ∀ q ∈ initialWidths, (σ q.1).val < 2 ^ q.2) :
    (∀ q ∈ initialWidths, ∃ bs : List Bool, bs.length = q.2 ∧ binaryValue bs = (σ q.1).val) ∧
    ∀ i ∈ List.range 490, ∃ b : BlackBox,
      mainOp Cert.parts (i / 200) (i % 200) = some (.blackBox b) ∧ b.holds .lower σ := by
  refine ⟨fun q hq => binary_of_lt _ _ (bounds q hq), ?_⟩
  intro i hi
  have mem := List.mem_map_of_mem (f := fun i : Nat => mainOp Cert.parts (i / 200) (i % 200)) hi
  rw [initial_width_gates] at mem
  obtain ⟨op, hop, he⟩ := List.mem_map.mp mem
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hop
  exact ⟨.range (.wit q.1) q.2, he.symm, (Sem.bitLength_le_iff _ _).mpr (bounds q hq)⟩

end unprocessed_deposit_refund.properties
