import shared_proof_support.poseidon.Reference

/-!
Direct field-valued version of §3.2. The state initially has lane zero
equal to zero, followed by the arguments. Coefficient matrices use input
lanes as rows. Each round consumes its constants from the front.
-/
namespace RLN.Poseidon.Direct

structure State where
  lanes : List F
  constants : List Nat

def add (xs : List F) (cs : List Nat) : List F :=
  xs.zipWith (fun x c => x + field c) cs

def initial (cfg : Params) (args : List F) : State :=
  ⟨add (0 :: args) cfg.constants, cfg.constants.drop cfg.width⟩

def inner : List Nat → List F → F
  | c :: cs, x :: xs => x * field c + inner cs xs
  | _, _ => 0

def matrix (m : List (List Nat)) (xs : List F) : List F :=
  (List.range xs.length).map fun i => inner (m.map (fun row => row.getD i 0)) xs

def dense (s : State) (m : List (List Nat)) (last := false) : State :=
  let powers := s.lanes.map fifth
  let v := if last then powers else add powers s.constants
  ⟨matrix m v, s.constants.drop s.lanes.length⟩

def sparse (s : State) (row : List Nat) : State :=
  let t := s.lanes.length
  let u := fifth (s.lanes.headD 0) + field (s.constants.headD 0)
  let first := inner (row.take t) (u :: s.lanes.tail)
  let rest := s.lanes.tail.zipWith (fun x c => x + u * field c) (row.drop t)
  ⟨first :: rest, s.constants.tail⟩

def permutation (cfg : Params) (args : List F) : List F :=
  let s := initial cfg args
  let s := dense (dense (dense s cfg.dense) cfg.dense) cfg.dense
  let s := dense s cfg.pre
  let s := cfg.sparse.foldl sparse s
  let s := dense (dense (dense s cfg.dense) cfg.dense) cfg.dense
  (dense s cfg.dense true).lanes

def hash (cfg : Params) (args : List F) : F := (permutation cfg args).headD 0

end RLN.Poseidon.Direct
