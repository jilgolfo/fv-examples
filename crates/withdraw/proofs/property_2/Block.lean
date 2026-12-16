import crates.withdraw.proofs.property_4.Statement
import shared_proof_support.Construction
import shared_proof_support.poseidon.Instances

/-! Binding of the entire withdrawal entry to the verified unary block. -/
namespace RLN.Withdraw
open Acir Poseidon crates.withdraw.transpile_acir_lean

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def commit : Call :=
  ⟨commitHash, [
    0, 3, 4, 5, 6, 7, 8, 9, 10, 11, 216, 217, 12, 13, 14,
    15, 16, 17, 218, 219, 18, 19, 20, 21, 22, 23, 220, 221, 24, 25,
    26, 222, 27, 28, 29, 223, 224, 30, 31, 32, 225, 33, 34, 35, 226,
    36, 37, 38, 228, 229, 39, 40, 41, 230, 424, 42, 43, 44, 232, 45,
    46, 47, 234, 235, 48, 49, 50, 237, 51, 52, 53, 239, 241, 54, 55,
    56, 242, 243, 57, 58, 59, 245, 247, 60, 61, 62, 248, 63, 64, 65,
    250, 251, 253, 66, 67, 68, 254, 69, 70, 71, 256, 72, 73, 74, 259,
    260, 435, 75, 76, 77, 262, 78, 79, 80, 265, 267, 81, 82, 83, 268,
    269, 84, 85, 86, 272, 274, 87, 88, 89, 275, 90, 91, 92, 278, 279,
    281, 93, 94, 95, 282, 443, 96, 97, 98, 285, 99, 100, 101, 288, 289,
    102, 103, 104, 292, 105, 106, 107, 295, 297, 108, 109, 110, 299, 300, 111,
    112, 113, 303, 305, 114, 115, 116, 307, 453, 117, 118, 119, 310, 311, 313,
    120, 121, 122, 315, 123, 124, 125, 318, 321, 126, 127, 128, 322, 323, 129,
    130, 131, 326, 329, 132, 133, 134, 330, 332, 135, 136, 137, 334, 335, 338,
    138, 139, 140, 339, 341, 141, 142, 143, 343, 346, 144, 145, 146, 347, 348,
    350, 147, 148, 149, 352, 355, 150, 151, 152, 356, 153, 154, 155, 359, 360,
    363, 156, 157, 158, 364, 474, 159, 160, 161, 367, 369, 371, 162, 163, 164,
    372, 373, 478, 165, 166, 167, 376, 378, 168, 169, 170, 381, 171, 172, 173,
    384, 385, 387, 174, 175, 176, 390, 177, 178, 179, 393, 180, 181, 182, 397,
    398, 183, 184, 185, 401, 186, 187, 188, 405, 189, 190, 191, 409, 410, 497,
    192, 193, 194, 195, 196, 197, 417, 418, 198, 199, 200, 201, 202, 203, 419,
    420, 204, 205, 206, 207, 208, 209, 421, 422, 210, 211, 212, 213, 214, 215,
    2]⟩

def rank (i : Nat) := if i < 2 then 0 else 1

theorem commit_located : commit.located rank 0 = true := by decide +kernel

theorem commit_ops : main.opcodes = commit.ops := by decide +kernel

theorem accepted_iff (s : Side) (σ : Assignment) :
    Cert.program.accepts s σ ↔ commit.holds σ := by
  rw [entry_iff entry, commit_ops]
  have h := commit.run (s := s) (P := Cert.program) (σ := σ) (mem := []) []
  rw [List.append_nil] at h
  exact h.trans ⟨And.left, fun hc => ⟨hc, .nil⟩⟩

theorem commit_output {σ : Assignment} (h : commit.holds σ) : σ 2 = H1 (σ 0) :=
  commit.output h

end RLN.Withdraw
