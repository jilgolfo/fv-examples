import frozen_deposits_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundHashes

namespace frozen_deposits_refund.properties
local instance : NeZero Acir.p := ⟨by decide⟩

open Acir AcirLib Oxide.RefundArithmetic frozen_deposits_refund.transpile_acir_lean frozen_deposits_refund.proofs.satisfiability

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Every accepted request specifies a nonzero executor. The 160-bit executor bound is a separate clause. -/
theorem executor_nonzero {x w} (h : R .upper x w) : (x.getD 5 0).val ≠ 0 := by
  obtain ⟨σ, accepted, rfl, rfl⟩ := h
  exact nonzero (pp := Cert.parts) accepted 2 96 5 1005 rfl

/-- Pairs of original ABI witness number and bit width in the initial validation block. -/
def initialWidths : List (Nat × Nat) :=
  ((List.range 1).map (fun i => (4 + i, 128))) ++
  ((List.range 1).map (fun i => (22 + i, 32))) ++
  ((List.range 1).map (fun i => (24 + i, 64))) ++
  ((List.range 2).map (fun i => (27 + i, 128))) ++
  ((List.range 1).map (fun i => (75 + i, 128))) ++
  ((List.range 1).map (fun i => (160 + i, 128))) ++
  ((List.range 1).map (fun i => (245 + i, 128))) ++
  ((List.range 1).map (fun i => (330 + i, 128))) ++
  ((List.range 1).map (fun i => (415 + i, 128))) ++
  ((List.range 1).map (fun i => (500 + i, 1))) ++
  ((List.range 64).map (fun i => (501 + i, 8))) ++
  ((List.range 32).map (fun i => (573 + i, 8))) ++
  ((List.range 323).map (fun i => (606 + i, 8))) ++
  ((List.range 1).map (fun i => (929 + i, 32))) ++
  ((List.range 64).map (fun i => (930 + i, 8)))

/-- These are the actual range opcodes at the start of the certified program. -/
theorem initial_width_gates :
    (List.range 495).map (fun i => mainOp Cert.parts (i / 200) (i % 200)) =
    (initialWidths.map (fun q => Opcode.blackBox (.range (.wit q.1) q.2))).map some := by rfl

/-- Every accepted assignment respects each width listed above, including the credential byte
groups, the signing-mode bit and the typed fields of the header. -/
theorem original_widths (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    ∀ q ∈ initialWidths, (σ q.1).val < 2 ^ q.2 := by
  intro q hq
  have chosen := Oxide.RefundHashes.selected (pp := Cert.parts) h ((List.range 495).map (fun i => (i/200,i%200)))
    (initialWidths.map (fun z => Opcode.blackBox (.range (.wit z.1) z.2))) (by
      simpa only [List.map_map, Function.comp_def] using initial_width_gates)
  exact val_lt_of_range (s := .upper) (AcirLib.Shape.holds_iff_forall.mp chosen _ (List.mem_map_of_mem hq))

end frozen_deposits_refund.properties
