import crates.signal.proofs.property_8.Slices

namespace RLN.Signal.Binding
open Acir AcirLib.Shape crates.signal.transpile_acir_lean

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Opcodes 0 through 329. -/
theorem eq0 : identityCall.ops = pieceOps part0 := by decide +kernel

/-- Opcodes 330 through 653. -/
theorem eq1 : stage 0 = pieceOps part1 := by decide +kernel

/-- Opcodes 654 through 978. -/
theorem eq2 : stage 1 = pieceOps part2 := by decide +kernel

end RLN.Signal.Binding
