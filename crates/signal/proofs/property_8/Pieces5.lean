import crates.signal.proofs.property_8.Slices

namespace RLN.Signal.Binding
open Acir AcirLib.Shape crates.signal.transpile_acir_lean

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Opcodes 5529 through 5845. -/
theorem eq17 : front (level 15) = pieceOps part17 := by decide +kernel

/-- Opcodes 5846 through 5871. -/
theorem eq18 : compareOps = pieceOps part18 := by decide +kernel

/-- Opcodes 5872 through 6216. -/
theorem eq19 : slopeCall.ops = pieceOps part19 := by decide +kernel

/-- Opcodes 6217 through 6545. -/
theorem eq20 : front nullCall = pieceOps part20 := by decide +kernel

/-- Opcodes 6546 through 6548. -/
theorem eq21 : [.assertZero shareExpr] ++ back (level 15) ++ back nullCall = pieceOps part21 := by decide +kernel

end RLN.Signal.Binding
