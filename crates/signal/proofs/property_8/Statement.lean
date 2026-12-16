import crates.signal.transpile_acir_lean.ABI
import shared_proof_support.poseidon.Reference

/-! Assignment-level interpretation of the supplied RLN specification.
All counters and indices remain original fields in the predicates. -/
namespace RLN.Signal
open Poseidon

def B : Nat := 2^32

def leaf (w : Private) : F := H2 (H1 w.identitySecret) w.userMessageLimit

def pathStep (w : Private) (node : F) (i : Fin 16) : F :=
  if w.pathIndices i = 1 then H2 (w.siblings i) node else H2 node (w.siblings i)

def pathRoot (w : Private) : F := (List.finRange 16).foldl (pathStep w) (leaf w)

def slope (v : Public) (w : Private) : F :=
  H3 w.identitySecret v.externalNullifier w.messageId

def Directions (w : Private) : Prop :=
  ∀ i, w.pathIndices i = 0 ∨ w.pathIndices i = 1

def Outputs (v : Public) (w : Private) : Prop :=
  v.root = pathRoot w ∧
  v.y = w.identitySecret + slope v w * v.x ∧
  v.nullifier = H1 (slope v w)

def Ideal (v : Public) (w : Private) : Prop :=
  Directions w ∧ w.messageId.val < B ∧ w.userMessageLimit.val < B ∧
  w.messageId.val < w.userMessageLimit.val ∧ Outputs v w

def ResidueSpec (v : Public) (w : Private) : Prop :=
  w.messageId.val % B < w.userMessageLimit.val % B ∧ Outputs v w

end RLN.Signal

