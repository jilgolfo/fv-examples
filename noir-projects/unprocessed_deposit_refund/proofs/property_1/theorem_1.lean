import unprocessed_deposit_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundArithmetic

namespace unprocessed_deposit_refund.properties
local instance : NeZero Acir.p := ⟨by decide⟩

open Acir AcirLib Oxide.RefundArithmetic unprocessed_deposit_refund.transpile_acir_lean unprocessed_deposit_refund.proofs.satisfiability

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Every accepted upper-side public vector carries a refund amount below 2^128. -/
theorem amount_width {x w} (h : R .upper x w) : (x.getD 4 0).val < 2 ^ 128 := by
  obtain ⟨σ, accepted, rfl, rfl⟩ := h
  exact bounded (pp := Cert.parts) accepted 0 0 4 128 rfl

end unprocessed_deposit_refund.properties
