import frozen_notes_refund.transpile_acir_lean.Cert.P3

/-! Flattened ABI witness numbers in parameter order. A field in an array or structure takes one slot for each scalar leaf. -/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace frozen_notes_refund.transpile_acir_lean.ABI
open Acir

structure Parameter where
  first : Nat
  width : Nat

def Parameter.witnesses (a : Parameter) : List Nat := List.range' a.first a.width

def Parameter.read (a : Parameter) (σ : Assignment) : List Nat :=
  a.witnesses.map (fun i => (σ i).val)

def _chain_id : Parameter := ⟨0, 1⟩
def _rollup_version : Parameter := ⟨1, 1⟩
def _l1_portal : Parameter := ⟨2, 1⟩
def l2_token : Parameter := ⟨3, 1⟩
def frozen_archive_root : Parameter := ⟨4, 1⟩
def amount : Parameter := ⟨5, 1⟩
def executor : Parameter := ⟨6, 1⟩
def user_payload_hash : Parameter := ⟨7, 1⟩
def frozen_tip : Parameter := ⟨8, 23⟩
def frozen_tip_sibling_path : Parameter := ⟨31, 30⟩
def notes : Parameter := ⟨61, 1840⟩
def owner : Parameter := ⟨1901, 1⟩
def owner_public_keys : Parameter := ⟨1902, 7⟩
def owner_instance : Parameter := ⟨1909, 4⟩
def owner_nhk_m : Parameter := ⟨1913, 2⟩
def migration_signature : Parameter := ⟨1915, 500⟩
def return_value : Parameter := ⟨2415, 20⟩

def publicParams : List Nat :=
  [_chain_id, _rollup_version, _l1_portal, l2_token, frozen_archive_root, amount, executor, user_payload_hash].flatMap Parameter.witnesses

theorem publicParams_eq :
    (Cert.program.functions[0]!).publicParams = publicParams := rfl

def privateParams : List Nat :=
  [frozen_tip, frozen_tip_sibling_path, notes, owner, owner_public_keys, owner_instance, owner_nhk_m, migration_signature].flatMap Parameter.witnesses

theorem privateParams_eq :
    (Cert.program.functions[0]!).privateParams = privateParams := rfl

def returnValues : List Nat :=
  [return_value].flatMap Parameter.witnesses

theorem returnValues_eq :
    (Cert.program.functions[0]!).returnValues = returnValues := rfl

end frozen_notes_refund.transpile_acir_lean.ABI
