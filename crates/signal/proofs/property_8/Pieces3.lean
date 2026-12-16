import crates.signal.proofs.property_8.Slices

namespace RLN.Signal.Binding
open Acir AcirLib.Shape crates.signal.transpile_acir_lean

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Opcodes 2604 through 2928. -/
theorem eq8 : stage 7 = pieceOps part8 := by decide +kernel

/-- Opcodes 2929 through 3253. -/
theorem eq9 : stage 8 = pieceOps part9 := by decide +kernel

/-- Opcodes 3254 through 3578. -/
theorem eq10 : stage 9 = pieceOps part10 := by decide +kernel

/-- Opcodes 3579 through 3903. -/
theorem eq11 : stage 10 = pieceOps part11 := by decide +kernel

/-- Opcodes 3904 through 4228. -/
theorem eq12 : stage 11 = pieceOps part12 := by decide +kernel

end RLN.Signal.Binding
