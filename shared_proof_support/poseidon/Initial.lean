import shared_proof_support.poseidon.Rounds

/-! Initial lane convention and the constant fifth power of the zero lane. -/
namespace RLN.Poseidon

def firstRows (cfg : Params) : List Form :=
  addConstants ((List.range (cfg.width-1)).map fun i => single (i+1))
    (cfg.constants.tail.take (cfg.width-1))

def seed (cfg : Params) : Build :=
  let n := cfg.width
  let rc := cfg.constants
  let a := firstRows cfg
  let p0 := single 0 (fifth (field (rc.headD 0)))
  let rest := (List.range (n-1)).map fun i => single (4+i)
  let v := addConstants (p0 :: rest) (rc.drop n)
  ⟨a, mix cfg.dense v, rc.drop (2*n)⟩

theorem take_constants (args : List F) (cs : List Nat) :
    Direct.add args (cs.take args.length) = Direct.add args cs := by
  induction args generalizing cs with
  | nil => rfl
  | cons a xs ih =>
    cases cs with
    | nil => rfl
    | cons c cs =>
      change (a+field c) :: Direct.add xs (cs.take xs.length) =
        (a+field c) :: Direct.add xs cs
      rw [ih]

theorem first_step {ρ : Env} (unit : ρ 0 = 1) (cfg : Params) (args : List F)
    (pos : 0 < cfg.width) (count : cfg.width ≤ cfg.constants.length)
    (reads : (List.range (cfg.width-1)).map (fun i => ρ (i+1)) = args)
    (fit : Fits ρ (seed cfg).rows) :
    view ρ (seed cfg) = Direct.dense (Direct.initial cfg args) cfg.dense := by
  have n : args.length = cfg.width-1 := by rw [← reads]; simp
  have length : (firstRows cfg).length = cfg.width-1 := by
    simp only [firstRows, addConstants, List.length_zipWith, List.length_map, List.length_range,
      List.length_take, List.length_tail]
    omega
  have one (x : F) : 1*x = x := by grind
  have state : (firstRows cfg).map (value ρ) = Direct.add args cfg.constants.tail := by
    simp only [firstRows, as_add unit, List.map_map, Function.comp_def, value_single, one, reads]
    rw [← n, take_constants]
  have fit' : Fits ρ ([] ++ firstRows cfg) := fit
  have powers := fit'.powers
  simp only [List.length_nil, Nat.add_zero, length, state] at powers
  have zero (x : F) : 0+x = x := by grind
  have hd : Direct.add (0 :: args) cfg.constants =
      field (cfg.constants.headD 0) :: Direct.add args cfg.constants.tail := by
    cases e : cfg.constants with
    | nil => rw [e] at count; simp at count; omega
    | cons c cs =>
      change (0 + field c) :: Direct.add args cs = field c :: Direct.add args cs
      rw [zero]
  have l : (Direct.add (0 :: args) cfg.constants).length = cfg.width := by
    simp only [Direct.add, List.length_zipWith, List.length_cons]
    omega
  rw [hd] at l
  simp only [view, seed, as_mix, as_add unit, List.map_cons, value_single, unit_value unit,
    powers, Direct.dense, Direct.initial, Bool.false_eq_true, ↓reduceIte, l, List.drop_drop,
    Nat.two_mul, hd]

end RLN.Poseidon
