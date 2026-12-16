import shared_proof_support.poseidon.Initial
import shared_proof_support.poseidon.Ordered

/-! The three hashes used in the public statements are the direct, zero-prefixed
field permutations with output lane zero. No assumptions on input values. -/
namespace RLN.Poseidon

theorem evaluate_last {ρ : Env} {P : Plan} {ls : List F}
    (b : Build) (h : P = ⟨b.rows,b.state.headD []⟩) (e : (view ρ b).lanes = ls) :
    value ρ P.result = ls.headD 0 := by
  subst P
  subst ls
  exact (as_head ρ b.state).symm

theorem scalar_agreement (cfg : Params) (ρ : Env) (args : List F)
    (pos : 0 < cfg.width) (count : cfg.width ≤ cfg.constants.length)
    (reads : (List.range (cfg.width-1)).map (fun i => ρ (i+1)) = args)
    (h : Correct (design cfg) ρ) :
    value ρ (design cfg).result = Direct.hash cfg args := by
  let b1 := seed cfg
  let b2 := full b1 cfg.dense
  let b3 := full b2 cfg.dense
  let b4 := full b3 cfg.pre
  let partials := cfg.sparse.foldl sparseRound b4
  let b5 := full partials cfg.dense
  let b6 := full b5 cfg.dense
  let b7 := full b6 cfg.dense
  let b8 := full b7 cfg.dense true
  have fit : Fits ρ (design cfg).rows := by
    intro i hi
    have e := h.power i hi
    rwa [Plan.base, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi] at e
  have unit := h.unit
  obtain ⟨h7,e8⟩ := full_step unit b7 cfg.dense true fit
  obtain ⟨h6,e7⟩ := full_step unit b6 cfg.dense false h7
  obtain ⟨h5,e6⟩ := full_step unit b5 cfg.dense false h6
  obtain ⟨hp,e5⟩ := full_step unit partials cfg.dense false h5
  obtain ⟨h4,ep⟩ := sparse_steps unit b4 cfg.sparse hp
  obtain ⟨h3,e4⟩ := full_step unit b3 cfg.pre false h4
  obtain ⟨h2,e3⟩ := full_step unit b2 cfg.dense false h3
  obtain ⟨h1,e2⟩ := full_step unit b1 cfg.dense false h2
  have e1 := first_step unit cfg args pos count reads h1
  have eq : view ρ b8 = Direct.dense (view ρ b7) cfg.dense true := e8
  rw [e7, e6, e5, ep, e4, e3, e2, e1] at eq
  have shape : design cfg = ⟨b8.rows, b8.state.headD []⟩ := rfl
  unfold Direct.hash
  refine evaluate_last b8 shape ?_
  unfold Direct.permutation
  exact congrArg Direct.State.lanes eq

theorem unary_agreement (x : F) : H1 x = Direct.hash width2 [x] := by
  unfold H1 Plan.eval unary
  refine scalar_agreement width2 (unary.env x 0 0) [x] (by decide) (by decide) ?_
    (Plan.correct unary_ordered x 0 0)
  change [unary.env x 0 0 1] = [x]
  rw [Plan.env_input _ _ _ _ _ (by decide : 1 < 4)]
  rfl

theorem binary_agreement (x y : F) : H2 x y = Direct.hash width3 [x,y] := by
  unfold H2 Plan.eval binary
  refine scalar_agreement width3 (binary.env x y 0) [x,y] (by decide) (by decide) ?_
    (Plan.correct binary_ordered x y 0)
  change [binary.env x y 0 1, binary.env x y 0 2] = [x,y]
  rw [Plan.env_input _ _ _ _ _ (by decide : 1 < 4),
      Plan.env_input _ _ _ _ _ (by decide : 2 < 4)]
  rfl

theorem ternary_agreement (x y z : F) : H3 x y z = Direct.hash width4 [x,y,z] := by
  unfold H3 Plan.eval ternary
  refine scalar_agreement width4 (ternary.env x y z) [x,y,z] (by decide) (by decide) ?_
    (Plan.correct ternary_ordered x y z)
  change [ternary.env x y z 1, ternary.env x y z 2, ternary.env x y z 3] = [x,y,z]
  rw [Plan.env_input _ _ _ _ _ (by decide : 1 < 4),
      Plan.env_input _ _ _ _ _ (by decide : 2 < 4),
      Plan.env_input _ _ _ _ _ (by decide : 3 < 4)]
  rfl

end RLN.Poseidon
