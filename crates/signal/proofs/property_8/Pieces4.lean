import crates.signal.proofs.property_8.Slices

namespace RLN.Signal.Binding
open Acir AcirLib.Shape crates.signal.transpile_acir_lean

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Opcodes 4229 through 4553. -/
theorem eq13 : stage 12 = pieceOps part13 := by decide +kernel

/-- Opcodes 4554 through 4878. -/
theorem eq14 : stage 13 = pieceOps part14 := by decide +kernel

/-- Opcodes 4879 through 5203. -/
theorem eq15 : stage 14 = pieceOps part15 := by decide +kernel

/-- Opcodes 5204 through 5528. -/
theorem eq16 : stage 15 = pieceOps part16 := by decide +kernel

end RLN.Signal.Binding
