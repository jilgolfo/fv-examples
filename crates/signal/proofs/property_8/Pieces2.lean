import crates.signal.proofs.property_8.Slices

namespace RLN.Signal.Binding
open Acir AcirLib.Shape crates.signal.transpile_acir_lean

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Opcodes 979 through 1303. -/
theorem eq3 : stage 2 = pieceOps part3 := by decide +kernel

/-- Opcodes 1304 through 1628. -/
theorem eq4 : stage 3 = pieceOps part4 := by decide +kernel

/-- Opcodes 1629 through 1953. -/
theorem eq5 : stage 4 = pieceOps part5 := by decide +kernel

/-- Opcodes 1954 through 2278. -/
theorem eq6 : stage 5 = pieceOps part6 := by decide +kernel

/-- Opcodes 2279 through 2603. -/
theorem eq7 : stage 6 = pieceOps part7 := by decide +kernel

end RLN.Signal.Binding
