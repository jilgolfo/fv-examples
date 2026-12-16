import crates.signal.proofs.property_8.Run
import crates.signal.proofs.property_8.Pieces1
import crates.signal.proofs.property_8.Pieces2
import crates.signal.proofs.property_8.Pieces3
import crates.signal.proofs.property_8.Pieces4
import crates.signal.proofs.property_8.Pieces5

namespace RLN.Signal.Binding
open Acir AcirLib.Shape crates.signal.transpile_acir_lean

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def blocks : List (List Opcode) :=
  identityCall.ops :: ((List.range 16).map stage ++
    [front (level 15), compareOps, slopeCall.ops, front nullCall,
     [.assertZero shareExpr] ++ back (level 15) ++ back nullCall])

theorem cons_eq {a b : List Opcode} {as bs : List (List Opcode)}
    (h : a = b) (t : as = bs) : a :: as = b :: bs := by rw [h,t]

theorem built : blocks = cuts.map pieceOps :=
  cons_eq eq0 (
  cons_eq eq1 (
  cons_eq eq2 (
  cons_eq eq3 (
  cons_eq eq4 (
  cons_eq eq5 (
  cons_eq eq6 (
  cons_eq eq7 (
  cons_eq eq8 (
  cons_eq eq9 (
  cons_eq eq10 (
  cons_eq eq11 (
  cons_eq eq12 (
  cons_eq eq13 (
  cons_eq eq14 (
  cons_eq eq15 (
  cons_eq eq16 (
  cons_eq eq17 (
  cons_eq eq18 (
  cons_eq eq19 (
  cons_eq eq20 (
  cons_eq eq21 (rfl))))))))))))))))))))))

theorem order : blocks.flatten = code := by
  simp only [blocks, List.flatten_cons, List.flatten_append, List.flatten_nil,
    List.append_nil, code, levels, List.flatMap_def, finish, List.append_assoc]

end RLN.Signal.Binding

namespace RLN.Signal
open Acir crates.signal.transpile_acir_lean

theorem opcode_binding : main.opcodes = code :=
  Binding.assembled.symm.trans ((congrArg List.flatten Binding.built.symm).trans Binding.order)

theorem accepted_iff (s : Side) (σ : Assignment) :
    Cert.program.accepts s σ ↔ SignalChecks σ := by
  rw [entry_iff entry, opcode_binding, code_run]

end RLN.Signal
