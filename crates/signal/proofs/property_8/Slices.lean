import crates.signal.proofs.property_8.Program
import AcirLib.ShapeCheck

/-! Contiguous slices of the certificate groups. Each triple gives the group,
inclusive start and exclusive end. The tile proof checks coverage and order. -/
namespace RLN.Signal.Binding
open Acir AcirLib.Shape crates.signal.transpile_acir_lean

set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Slice := Nat × Nat × Nat
noncomputable def pieceOps (ss : List Slice) := (ss.map (piece Cert.f0.opcodes)).flatten

def part0 : List Slice := [(0, 0, 200), (1, 0, 130)]
def part1 : List Slice := [(1, 130, 200), (2, 0, 200), (3, 0, 54)]
def part2 : List Slice := [(3, 54, 200), (4, 0, 179)]
def part3 : List Slice := [(4, 179, 200), (5, 0, 200), (6, 0, 104)]
def part4 : List Slice := [(6, 104, 200), (7, 0, 200), (8, 0, 29)]
def part5 : List Slice := [(8, 29, 200), (9, 0, 154)]
def part6 : List Slice := [(9, 154, 200), (10, 0, 200), (11, 0, 79)]
def part7 : List Slice := [(11, 79, 200), (12, 0, 200), (13, 0, 4)]
def part8 : List Slice := [(13, 4, 200), (14, 0, 129)]
def part9 : List Slice := [(14, 129, 200), (15, 0, 200), (16, 0, 54)]
def part10 : List Slice := [(16, 54, 200), (17, 0, 179)]
def part11 : List Slice := [(17, 179, 200), (18, 0, 200), (19, 0, 104)]
def part12 : List Slice := [(19, 104, 200), (20, 0, 200), (21, 0, 29)]
def part13 : List Slice := [(21, 29, 200), (22, 0, 154)]
def part14 : List Slice := [(22, 154, 200), (23, 0, 200), (24, 0, 79)]
def part15 : List Slice := [(24, 79, 200), (25, 0, 200), (26, 0, 4)]
def part16 : List Slice := [(26, 4, 200), (27, 0, 129)]
def part17 : List Slice := [(27, 129, 200), (28, 0, 200), (29, 0, 46)]
def part18 : List Slice := [(29, 46, 72)]
def part19 : List Slice := [(29, 72, 200), (30, 0, 200), (31, 0, 17)]
def part20 : List Slice := [(31, 17, 200), (32, 0, 146)]
def part21 : List Slice := [(32, 146, 149)]

def cuts := [part0, part1, part2, part3, part4, part5, part6, part7, part8, part9, part10, part11, part12, part13, part14, part15, part16, part17, part18, part19, part20, part21]

theorem covered : tiles Cert.f0.opcodes cuts.flatten = true := by decide +kernel

theorem assembled : (cuts.map pieceOps).flatten = main.opcodes := by
  have h := flatten_of_tiles _ _ covered
  rw [List.map_flatten, List.flatten_flatten, List.map_map] at h
  exact h

end RLN.Signal.Binding
