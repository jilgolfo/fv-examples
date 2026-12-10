import frozen_deposits_refund.transpile_acir_lean.Cert.P3

/-! Flattened ABI witness numbers in parameter order. A field in an array or structure takes one slot for each scalar leaf. -/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace frozen_deposits_refund.transpile_acir_lean.ABI
open Acir

structure Parameter where
  first : Nat
  width : Nat

def Parameter.witnesses (a : Parameter) : List Nat := List.range' a.first a.width

def Parameter.read (a : Parameter) (σ : Assignment) : List Nat :=
  a.witnesses.map (fun i => (σ i).val)

def chain_id : Parameter := ⟨0, 1⟩
def rollup_version : Parameter := ⟨1, 1⟩
def l1_portal : Parameter := ⟨2, 1⟩
def frozen_archive_root : Parameter := ⟨3, 1⟩
def amount : Parameter := ⟨4, 1⟩
def executor : Parameter := ⟨5, 1⟩
def user_payload_hash : Parameter := ⟨6, 1⟩
def l2_token : Parameter := ⟨7, 1⟩
def frozen_tip : Parameter := ⟨8, 23⟩
def frozen_tip_sibling_path : Parameter := ⟨31, 30⟩
def l2_recipient : Parameter := ⟨61, 1⟩
def l2_recipient_public_keys : Parameter := ⟨62, 7⟩
def l2_recipient_instance : Parameter := ⟨69, 4⟩
def l2_recipient_nhk_m : Parameter := ⟨73, 2⟩
def deposits : Parameter := ⟨75, 425⟩
def migration_signature : Parameter := ⟨500, 500⟩
def return_value : Parameter := ⟨1000, 5⟩

def publicParams : List Nat :=
  [chain_id, rollup_version, l1_portal, frozen_archive_root, amount, executor, user_payload_hash].flatMap Parameter.witnesses

theorem publicParams_eq :
    (Cert.program.functions[0]!).publicParams = publicParams := rfl

def privateParams : List Nat :=
  [l2_token, frozen_tip, frozen_tip_sibling_path, l2_recipient, l2_recipient_public_keys, l2_recipient_instance, l2_recipient_nhk_m, deposits, migration_signature].flatMap Parameter.witnesses

theorem privateParams_eq :
    (Cert.program.functions[0]!).privateParams = privateParams := rfl

def returnValues : List Nat :=
  [return_value].flatMap Parameter.witnesses

theorem returnValues_eq :
    (Cert.program.functions[0]!).returnValues = returnValues := rfl

end frozen_deposits_refund.transpile_acir_lean.ABI
