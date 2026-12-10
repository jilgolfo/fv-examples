import frozen_notes_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundHashes

namespace frozen_notes_refund.properties
local instance : NeZero Acir.p := ⟨by decide⟩

open Acir AcirLib Oxide.RefundArithmetic frozen_notes_refund.transpile_acir_lean frozen_notes_refund.proofs.satisfiability

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Every accepted request specifies a nonzero executor. The 160-bit executor bound is a separate clause. -/
theorem executor_nonzero {x w} (h : R .upper x w) : (x.getD 6 0).val ≠ 0 := by
  obtain ⟨σ, accepted, rfl, rfl⟩ := h
  exact nonzero (pp := Cert.parts) accepted 2 111 6 2435 rfl

/-- Pairs of original ABI witness number and bit width in the initial validation block. -/
def initialWidths : List (Nat × Nat) :=
  ((List.range 1).map (fun i => (5 + i, 128))) ++
  ((List.range 1).map (fun i => (22 + i, 32))) ++
  ((List.range 1).map (fun i => (24 + i, 64))) ++
  ((List.range 2).map (fun i => (27 + i, 128))) ++
  ((List.range 1).map (fun i => (61 + i, 128))) ++
  ((List.range 1).map (fun i => (153 + i, 128))) ++
  ((List.range 1).map (fun i => (245 + i, 128))) ++
  ((List.range 1).map (fun i => (337 + i, 128))) ++
  ((List.range 1).map (fun i => (429 + i, 128))) ++
  ((List.range 1).map (fun i => (521 + i, 128))) ++
  ((List.range 1).map (fun i => (613 + i, 128))) ++
  ((List.range 1).map (fun i => (705 + i, 128))) ++
  ((List.range 1).map (fun i => (797 + i, 128))) ++
  ((List.range 1).map (fun i => (889 + i, 128))) ++
  ((List.range 1).map (fun i => (981 + i, 128))) ++
  ((List.range 1).map (fun i => (1073 + i, 128))) ++
  ((List.range 1).map (fun i => (1165 + i, 128))) ++
  ((List.range 1).map (fun i => (1257 + i, 128))) ++
  ((List.range 1).map (fun i => (1349 + i, 128))) ++
  ((List.range 1).map (fun i => (1441 + i, 128))) ++
  ((List.range 1).map (fun i => (1533 + i, 128))) ++
  ((List.range 1).map (fun i => (1625 + i, 128))) ++
  ((List.range 1).map (fun i => (1717 + i, 128))) ++
  ((List.range 1).map (fun i => (1809 + i, 128))) ++
  ((List.range 1).map (fun i => (1915 + i, 1))) ++
  ((List.range 64).map (fun i => (1916 + i, 8))) ++
  ((List.range 32).map (fun i => (1988 + i, 8))) ++
  ((List.range 323).map (fun i => (2021 + i, 8))) ++
  ((List.range 1).map (fun i => (2344 + i, 32))) ++
  ((List.range 64).map (fun i => (2345 + i, 8)))

/-- These are the actual range opcodes at the start of the certified program. -/
theorem initial_width_gates :
    (List.range 510).map (fun i => mainOp Cert.parts (i / 200) (i % 200)) =
    (initialWidths.map (fun q => Opcode.blackBox (.range (.wit q.1) q.2))).map some := by rfl

/-- Every accepted assignment respects each width listed above, including the credential byte
groups, the signing-mode bit and the typed fields of the header. -/
theorem original_widths (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    ∀ q ∈ initialWidths, (σ q.1).val < 2 ^ q.2 := by
  intro q hq
  have chosen := Oxide.RefundHashes.selected (pp := Cert.parts) h ((List.range 510).map (fun i => (i/200,i%200)))
    (initialWidths.map (fun z => Opcode.blackBox (.range (.wit z.1) z.2))) (by
      simpa only [List.map_map, Function.comp_def] using initial_width_gates)
  exact val_lt_of_range (s := .upper) (AcirLib.Shape.holds_iff_forall.mp chosen _ (List.mem_map_of_mem hq))

end frozen_notes_refund.properties
