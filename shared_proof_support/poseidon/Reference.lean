import shared_proof_support.poseidon.Parameters

/-!
The fixed-arity BN254 Poseidon x5 hash, independent of the compiled circuits.
We keep affine combinations between fifth powers. In the table of values,
slot 0 denotes one, slots 1–3 are input fields, and slot 4+i stores the i-th
fifth power. The list of rows records its operands in computation order.
-/
namespace RLN.Poseidon

abbrev F := Fin Acir.p
instance : NeZero Acir.p := ⟨by decide⟩
def field (n : Nat) : F := Fin.ofNat Acir.p n
def fifth (x : F) : F := let y := x * x; x * (y * y)

abbrev Env := Nat → F
abbrev Form := List (Nat × F)

def value (ρ : Env) : Form → F
  | [] => 0
  | (i, c) :: xs => c * ρ i + value ρ xs

def single (i : Nat) (c : F := 1) : Form := [(i, c)]

def scale (c : F) (a : Form) : Form := a.map fun (i, v) => (i, c * v)

/-- Accumulate equal indices with the largest index first. -/
def insert (i : Nat) (v : F) : Form → Form
  | [] => [(i, v)]
  | (j, w) :: xs =>
    if i == j then (i, v + w) :: xs
    else if j < i then (i, v) :: (j, w) :: xs
    else (j, w) :: insert i v xs

def plus : Form → Form → Form
  | [], b => b
  | (i, v) :: xs, b => insert i v (plus xs b)

def dot : List Nat → List Form → Form
  | a :: as, b :: bs => plus (scale (field a) b) (dot as bs)
  | _, _ => []

structure Plan where
  rows : List Form
  result : Form

def mix (matrix : List (List Nat)) (state : List Form) : List Form :=
  (List.range state.length).map fun i => dot (matrix.map fun row => row.getD i 0) state

/-- State after some rounds, with a record of each nonlinear operand. -/
structure Build where
  rows : List Form
  state : List Form
  rc : List Nat

def addConstants (v : List Form) (c : List Nat) : List Form :=
  v.zipWith (fun a z => plus a (single 0 (field z))) c

def full (b : Build) (m : List (List Nat)) (last := false) : Build :=
  let n := b.state.length
  let powers := (List.range n).map fun i => single (4 + b.rows.length + i)
  let v := if last then powers else addConstants powers b.rc
  ⟨b.rows ++ b.state, mix m v, b.rc.drop n⟩

def sparseRound (b : Build) (row : List Nat) : Build :=
  let n := b.state.length
  let u := plus (single (4 + b.rows.length)) (single 0 (field (b.rc.headD 0)))
  let first := dot (row.take n) (u :: b.state.tail)
  let rest := b.state.tail.zipWith (fun a z => plus a (scale (field z) u)) (row.drop n)
  ⟨b.rows ++ [b.state.headD []], first :: rest, b.rc.tail⟩

/-- Start at [0, inputs...]. The zero lane of the first round has a constant
fifth power, so it needs no variable slot. Follow the three other initial full
rounds, the sparse partial rounds, then four final full rounds. -/
def design (cfg : Params) : Plan :=
  let n := cfg.width
  let rc := cfg.constants
  let a := addConstants ((List.range (n-1)).map fun i => single (i+1)) (rc.tail.take (n-1))
  let p0 := single 0 (fifth (field (rc.headD 0)))
  let rest := (List.range (n-1)).map fun i => single (4 + i)
  let v := addConstants (p0 :: rest) (rc.drop n)
  let b : Build := ⟨a, mix cfg.dense v, rc.drop (2*n)⟩
  let b := full (full (full b cfg.dense) cfg.dense) cfg.pre
  let b := cfg.sparse.foldl sparseRound b
  let b := full (full (full (full b cfg.dense) cfg.dense) cfg.dense) cfg.dense true
  ⟨b.rows, b.state.headD []⟩

def store (ρ : Env) (i : Nat) (a : F) : Env := fun j => if j == i then a else ρ j

def fill (i : Nat) : List Form → Env → Env
  | [], ρ => ρ
  | a :: rest, ρ => fill (i+1) rest (store ρ i (fifth (value ρ a)))

def inputs (a b c : F) : Env
  | 0 => 1
  | 1 => a
  | 2 => b
  | 3 => c
  | _ => 0

def Plan.eval (P : Plan) (a b c : F) : F :=
  value (fill 4 P.rows (inputs a b c)) P.result

def unary := design width2
def binary := design width3
def ternary := design width4

def H1 (s : F) := unary.eval s 0 0
def H2 (a b : F) := binary.eval a b 0
def H3 (a b c : F) := ternary.eval a b c

end RLN.Poseidon

