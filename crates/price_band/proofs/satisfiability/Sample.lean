import «price_band-0.0.0»
import shared_proof_support.satisfiability.Steps

open Lampe
namespace Price

def R (p : Lampe.Prime) (reference band_bps tick price width rest steps : U 32) : Prop :=
  ∃ final : State p, Omni p «price_band-0.0.0».env (∅ : State p)
    («price_band-0.0.0::main».call h![] h![reference, band_bps, tick, price, width, rest, steps])
    (fun r => r = some (final, ()))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 4000000 in
theorem sample (p : Lampe.Prime) : R p 10000 100 5 10050 100 0 2010 := by
  refine ⟨∅, ?_⟩
  apply Omni.callDecl («fn» := «price_band-0.0.0::main».fn) rfl (List.Mem.head _) rfl rfl rfl
  apply OrderBand.chain
  · apply Omni.litU; rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := 32)
    · rfl
    · exact True.intro
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := ())
    · rfl
    · rfl
  apply OrderBand.chain
  · apply Omni.litU; rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := 32)
    · rfl
    · exact True.intro
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := ())
    · rfl
    · rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.castOmni.ok; rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.castOmni.ok; rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := 64)
    · rfl
    · exact (by decide : (10000 * 100 : Nat) < 2 ^ 64)
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.castOmni.ok; rfl
  apply OrderBand.chain
  · apply Omni.litU; rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := 64)
    · rfl
    · exact (by decide : (100 * 10000 : Nat) < 2 ^ 64)
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.castOmni.ok; rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := 64)
    · rfl
    · dsimp [Builtin.CastTp.cast]; exact (by decide : (1000000 + 0 : Nat) < 2 ^ 64)
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := 64)
    · rfl
    · exact True.intro
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := ())
    · rfl
    · dsimp [Builtin.CastTp.cast]; rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := 32)
    · rfl
    · exact (by decide : (100 : U 32) ≤ 10000)
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := 32)
    · rfl
    · exact True.intro
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := ())
    · rfl
    · rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.castOmni.ok; rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.castOmni.ok; rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.castOmni.ok; rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := 64)
    · rfl
    · exact (by decide : (10000 + 100 : Nat) < 2 ^ 64)
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := 64)
    · rfl
    · exact True.intro
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := ())
    · rfl
    · rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.castOmni.ok; rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.castOmni.ok; rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.castOmni.ok; rfl
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := 64)
    · rfl
    · exact (by decide : (2010 * 5 : Nat) < 2 ^ 64)
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := 64)
    · rfl
    · exact True.intro
  apply OrderBand.chain
  · apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := ())
    · rfl
    · dsimp [Builtin.CastTp.cast]; rfl
  apply Omni.skip; rfl

end Price
