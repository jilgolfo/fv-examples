import frozen_deposits_refund.proofs.property_1.theorem_1
import frozen_deposits_refund.proofs.property_2.theorem_2
import frozen_deposits_refund.proofs.property_3.theorem_3
import frozen_deposits_refund.proofs.property_8.theorem_8

namespace frozen_deposits_refund.properties
open Acir AcirLib.Gadgets Oxide.RefundHashes frozen_deposits_refund.transpile_acir_lean frozen_deposits_refund.proofs.satisfiability
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The following ABI guarantees hold simultaneously for every accepted refund. The full
protocol conjunction also includes the open obligations in the proposition index. -/
theorem checked_together {x w} (h : R .upper x w) :
    ((x.getD 4 0).val < 2 ^ 128) ∧
    ((x.getD 5 0).val ≠ 0) ∧
    ((w.getD 15 0).val < 2 ^ 30 ∧ ∃ bits : List Nat, bits.length = 30 ∧
    (∀ v ∈ bits, v < 2) ∧ (w.getD 15 0).val = fromLimbs 1 bits ∧
    Opening (headerHash ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23].map (fun i => (w.getD i 0).val))) (bits.zip ([24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53].map (fun i => (w.getD i 0).val))) (x.getD 3 0).val ∧
    Opening 0 (bits.zip ([24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53].map (fun i => (w.getD i 0).val))) (w.getD 1 0).val) ∧
    ((x.getD 4 0).val = (itemAmounts w).sum ∧
    (∀ v ∈ itemAmounts w, v < 2 ^ 128) ∧
    ∀ n, ((itemAmounts w).take n).sum < 2 ^ 128) :=
  ⟨amount_width h, executor_nonzero h, frozen_tip_openings h, value_conservation h⟩

end frozen_deposits_refund.properties
