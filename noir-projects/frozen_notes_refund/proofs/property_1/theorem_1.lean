import frozen_notes_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundArithmetic

namespace frozen_notes_refund.properties
local instance : NeZero Acir.p := ⟨by decide⟩

open Acir AcirLib Oxide.RefundArithmetic frozen_notes_refund.transpile_acir_lean frozen_notes_refund.proofs.satisfiability

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Every accepted upper-side public vector carries a refund amount below 2^128. -/
theorem amount_width {x w} (h : R .upper x w) : (x.getD 5 0).val < 2 ^ 128 := by
  obtain ⟨σ, accepted, rfl, rfl⟩ := h
  exact bounded (pp := Cert.parts) accepted 0 0 5 128 rfl

end frozen_notes_refund.properties
