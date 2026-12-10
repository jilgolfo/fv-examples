import unprocessed_deposit_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundHashes

namespace unprocessed_deposit_refund.properties
open Acir AcirLib AcirLib.Shape AcirLib.Gadgets Oxide.RefundHashes unprocessed_deposit_refund.transpile_acir_lean unprocessed_deposit_refund.proofs.satisfiability
local instance : NeZero Acir.p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The path selector reconstructs the original header block number from exactly 30 binary limbs.
The bound therefore holds for the original ABI value on every accepted trace. -/
theorem archive_index (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    (σ (ABI.frozen_tip.first + 14)).val < 2 ^ 30 ∧
    (σ (ABI.frozen_tip.first + 14)).val = fromLimbs 1 (lanes σ [635, 636, 637, 638, 639, 640, 641, 642, 643, 644, 645, 646, 647, 648, 649, 650, 651, 652, 653, 654, 655, 656, 657, 658, 659, 660, 661, 662, 663, 664]) ∧
    ∀ w ∈ [635, 636, 637, 638, 639, 640, 641, 642, 643, 644, 645, 646, 647, 648, 649, 650, 651, 652, 653, 654, 655, 656, 657, 658, 659, 660, 661, 662, 663, 664], (σ w).val < 2 := by
  have hr := selected (pp := Cert.parts) h [(2,123), (2,124), (2,125), (2,126), (2,127), (2,128), (2,129), (2,130), (2,131), (2,132), (2,133), (2,134), (2,135), (2,136), (2,137), (2,138), (2,139), (2,140), (2,141), (2,142), (2,143), (2,144), (2,145), (2,146), (2,147), (2,148), (2,149), (2,150), (2,151), (2,152), (2,153), (2,154)]
    (toRadix 10 1 24 [635, 636, 637, 638, 639, 640, 641, 642, 643, 644, 645, 646, 647, 648, 649, 650, 651, 652, 653, 654, 655, 656, 657, 658, 659, 660, 661, 662, 663, 664]) rfl
  obtain ⟨exactBits, boundedBits⟩ := toRadix_spec_exact (by decide) hr
  have bound := fromLimbs_lt 1 (lanes σ [635, 636, 637, 638, 639, 640, 641, 642, 643, 644, 645, 646, 647, 648, 649, 650, 651, 652, 653, 654, 655, 656, 657, 658, 659, 660, 661, 662, 663, 664]) (by
    intro b hb
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hb
    exact boundedBits w hw)
  exact ⟨(by change (σ 24).val < 2 ^ 30; rw [exactBits]; exact bound), exactBits, boundedBits⟩

/-- The leaf at the first archive fold is the Poseidon2 sponge over all 23 original header fields. -/
theorem archive_header (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    (σ 631).val = headerHash (lanes σ [10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32]) := by
  have initial := perm_at (pp := Cert.parts) h 2 94 [580, 10, 11, 581] [582, 583, 584, 585] rfl
  change lanes σ [582, 583, 584, 585] = BlackBox.Poseidon2.permute [(σ 580).val, _, _, (σ 581).val] at initial
  rw [constant_at (pp := Cert.parts) h 2 92 580 4195546849 (by decide) rfl, constant_at (pp := Cert.parts) h 2 93 581 442721857769029238784 (by decide) rfl] at initial
  have step0 : lanes σ [589, 590, 591, 592] = absorb (lanes σ [12, 13, 14]) (lanes σ [582, 583, 584, 585]) := by
    have hp := perm_at (pp := Cert.parts) h 2 98 [586, 587, 588, 585] [589, 590, 591, 592] rfl
    change lanes σ [589, 590, 591, 592] = BlackBox.Poseidon2.permute [(σ 586).val, (σ 587).val, (σ 588).val, (σ 585).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 95 12 582 586 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 96 13 583 587 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 97 14 584 588 rfl] at hp
    exact hp
  have step1 : lanes σ [596, 597, 598, 599] = absorb (lanes σ [15, 16, 17]) (lanes σ [589, 590, 591, 592]) := by
    have hp := perm_at (pp := Cert.parts) h 2 102 [593, 594, 595, 592] [596, 597, 598, 599] rfl
    change lanes σ [596, 597, 598, 599] = BlackBox.Poseidon2.permute [(σ 593).val, (σ 594).val, (σ 595).val, (σ 592).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 99 15 589 593 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 100 16 590 594 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 101 17 591 595 rfl] at hp
    exact hp
  have step2 : lanes σ [603, 604, 605, 606] = absorb (lanes σ [18, 19, 20]) (lanes σ [596, 597, 598, 599]) := by
    have hp := perm_at (pp := Cert.parts) h 2 106 [600, 601, 602, 599] [603, 604, 605, 606] rfl
    change lanes σ [603, 604, 605, 606] = BlackBox.Poseidon2.permute [(σ 600).val, (σ 601).val, (σ 602).val, (σ 599).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 103 18 596 600 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 104 19 597 601 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 105 20 598 602 rfl] at hp
    exact hp
  have step3 : lanes σ [610, 611, 612, 613] = absorb (lanes σ [21, 22, 23]) (lanes σ [603, 604, 605, 606]) := by
    have hp := perm_at (pp := Cert.parts) h 2 110 [607, 608, 609, 606] [610, 611, 612, 613] rfl
    change lanes σ [610, 611, 612, 613] = BlackBox.Poseidon2.permute [(σ 607).val, (σ 608).val, (σ 609).val, (σ 606).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 107 21 603 607 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 108 22 604 608 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 109 23 605 609 rfl] at hp
    exact hp
  have step4 : lanes σ [617, 618, 619, 620] = absorb (lanes σ [24, 25, 26]) (lanes σ [610, 611, 612, 613]) := by
    have hp := perm_at (pp := Cert.parts) h 2 114 [614, 615, 616, 613] [617, 618, 619, 620] rfl
    change lanes σ [617, 618, 619, 620] = BlackBox.Poseidon2.permute [(σ 614).val, (σ 615).val, (σ 616).val, (σ 613).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 111 24 610 614 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 112 25 611 615 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 113 26 612 616 rfl] at hp
    exact hp
  have step5 : lanes σ [624, 625, 626, 627] = absorb (lanes σ [27, 28, 29]) (lanes σ [617, 618, 619, 620]) := by
    have hp := perm_at (pp := Cert.parts) h 2 118 [621, 622, 623, 620] [624, 625, 626, 627] rfl
    change lanes σ [624, 625, 626, 627] = BlackBox.Poseidon2.permute [(σ 621).val, (σ 622).val, (σ 623).val, (σ 620).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 115 27 617 621 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 116 28 618 622 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 117 29 619 623 rfl] at hp
    exact hp
  have step6 : lanes σ [631, 632, 633, 634] = absorb (lanes σ [30, 31, 32]) (lanes σ [624, 625, 626, 627]) := by
    have hp := perm_at (pp := Cert.parts) h 2 122 [628, 629, 630, 627] [631, 632, 633, 634] rfl
    change lanes σ [631, 632, 633, 634] = BlackBox.Poseidon2.permute [(σ 628).val, (σ 629).val, (σ 630).val, (σ 627).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 119 30 624 628 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 120 31 625 629 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 121 32 626 630 rfl] at hp
    exact hp
  have folded := step6
  rw [step5, step4, step3, step2, step1, step0, initial] at folded
  exact congrArg (fun st : List Nat => st.headD 0) folded

/-- On every accepted request, both archive roots open at the 30-bit position of the original header.
The first leaf is its serialized hash and the second is zero. Both openings use the same ABI siblings. -/
theorem frozen_tip_openings {x w} (hr : R .upper x w) :
    (w.getD 15 0).val < 2 ^ 30 ∧ ∃ bits : List Nat, bits.length = 30 ∧
    (∀ v ∈ bits, v < 2) ∧ (w.getD 15 0).val = fromLimbs 1 bits ∧
    Opening (headerHash ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23].map (fun i => (w.getD i 0).val))) (bits.zip ([24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53].map (fun i => (w.getD i 0).val))) (x.getD 3 0).val ∧
    Opening 0 (bits.zip ([24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53].map (fun i => (w.getD i 0).val))) (w.getD 1 0).val := by
  obtain ⟨σ, h, rfl, rfl⟩ := hr
  obtain ⟨width, reconstruct, limbs⟩ := archive_index σ h
  refine ⟨width, lanes σ [635, 636, 637, 638, 639, 640, 641, 642, 643, 644, 645, 646, 647, 648, 649, 650, 651, 652, 653, 654, 655, 656, 657, 658, 659, 660, 661, 662, 663, 664], rfl, ?_, reconstruct, ?_, ?_⟩
  · intro v hv
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hv
    exact limbs b hb
  · change Opening (headerHash (lanes σ [10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32])) ((lanes σ [635, 636, 637, 638, 639, 640, 641, 642, 643, 644, 645, 646, 647, 648, 649, 650, 651, 652, 653, 654, 655, 656, 657, 658, 659, 660, 661, 662, 663, 664]).zip (lanes σ [33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62])) (σ 3).val
    have finalRoot := congrArg Fin.val (eq_of_neg_add (x := 3) (y := 843) (assertZero_at (PP := Cert.parts) h 3 107 rfl))
    rw [finalRoot, ← archive_header σ h]
    have tag := constant_at (pp := Cert.parts) h 2 155 665 2982624097 (by decide) rfl
    have iv := constant_at (pp := Cert.parts) h 2 160 668 55340232221128654848 (by decide) rfl
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,156), (2,157), (2,158), (2,159)] 635 631 33 9015 9016 666 667 2 161 665 668 669 670 671 672 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 124 635 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,162), (2,163), (2,164), (2,165)] 636 669 34 9017 9018 673 674 2 166 665 668 675 676 677 678 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 125 636 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,167), (2,168), (2,169), (2,170)] 637 675 35 9019 9020 679 680 2 171 665 668 681 682 683 684 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 126 637 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,172), (2,173), (2,174), (2,175)] 638 681 36 9021 9022 685 686 2 176 665 668 687 688 689 690 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 127 638 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,177), (2,178), (2,179), (2,180)] 639 687 37 9023 9024 691 692 2 181 665 668 693 694 695 696 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 128 639 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,182), (2,183), (2,184), (2,185)] 640 693 38 9025 9026 697 698 2 186 665 668 699 700 701 702 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 129 640 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,187), (2,188), (2,189), (2,190)] 641 699 39 9027 9028 703 704 2 191 665 668 705 706 707 708 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 130 641 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,192), (2,193), (2,194), (2,195)] 642 705 40 9029 9030 709 710 2 196 665 668 711 712 713 714 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 131 642 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,197), (2,198), (2,199), (3,0)] 643 711 41 9031 9032 715 716 3 1 665 668 717 718 719 720 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 132 643 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,2), (3,3), (3,4), (3,5)] 644 717 42 9033 9034 721 722 3 6 665 668 723 724 725 726 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 133 644 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,7), (3,8), (3,9), (3,10)] 645 723 43 9035 9036 727 728 3 11 665 668 729 730 731 732 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 134 645 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,12), (3,13), (3,14), (3,15)] 646 729 44 9037 9038 733 734 3 16 665 668 735 736 737 738 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 135 646 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,17), (3,18), (3,19), (3,20)] 647 735 45 9039 9040 739 740 3 21 665 668 741 742 743 744 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 136 647 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,22), (3,23), (3,24), (3,25)] 648 741 46 9041 9042 745 746 3 26 665 668 747 748 749 750 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 137 648 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,27), (3,28), (3,29), (3,30)] 649 747 47 9043 9044 751 752 3 31 665 668 753 754 755 756 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 138 649 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,32), (3,33), (3,34), (3,35)] 650 753 48 9045 9046 757 758 3 36 665 668 759 760 761 762 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 139 650 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,37), (3,38), (3,39), (3,40)] 651 759 49 9047 9048 763 764 3 41 665 668 765 766 767 768 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 140 651 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,42), (3,43), (3,44), (3,45)] 652 765 50 9049 9050 769 770 3 46 665 668 771 772 773 774 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 141 652 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,47), (3,48), (3,49), (3,50)] 653 771 51 9051 9052 775 776 3 51 665 668 777 778 779 780 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 142 653 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,52), (3,53), (3,54), (3,55)] 654 777 52 9053 9054 781 782 3 56 665 668 783 784 785 786 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 143 654 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,57), (3,58), (3,59), (3,60)] 655 783 53 9055 9056 787 788 3 61 665 668 789 790 791 792 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 144 655 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,62), (3,63), (3,64), (3,65)] 656 789 54 9057 9058 793 794 3 66 665 668 795 796 797 798 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 145 656 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,67), (3,68), (3,69), (3,70)] 657 795 55 9059 9060 799 800 3 71 665 668 801 802 803 804 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 146 657 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,72), (3,73), (3,74), (3,75)] 658 801 56 9061 9062 805 806 3 76 665 668 807 808 809 810 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 147 658 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,77), (3,78), (3,79), (3,80)] 659 807 57 9063 9064 811 812 3 81 665 668 813 814 815 816 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 148 659 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,82), (3,83), (3,84), (3,85)] 660 813 58 9065 9066 817 818 3 86 665 668 819 820 821 822 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 149 660 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,87), (3,88), (3,89), (3,90)] 661 819 59 9067 9068 823 824 3 91 665 668 825 826 827 828 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 150 661 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,92), (3,93), (3,94), (3,95)] 662 825 60 9069 9070 829 830 3 96 665 668 831 832 833 834 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 151 662 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,97), (3,98), (3,99), (3,100)] 663 831 61 9071 9072 835 836 3 101 665 668 837 838 839 840 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 152 663 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,102), (3,103), (3,104), (3,105)] 664 837 62 9073 9074 841 842 3 106 665 668 843 844 845 846 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 153 664 1 rfl) rfl rfl) ?_
    exact Opening.root _
  · change Opening 0 ((lanes σ [635, 636, 637, 638, 639, 640, 641, 642, 643, 644, 645, 646, 647, 648, 649, 650, 651, 652, 653, 654, 655, 656, 657, 658, 659, 660, 661, 662, 663, 664]).zip (lanes σ [33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62])) (σ 10).val
    have finalRoot := congrArg Fin.val (eq_of_neg_add (x := 10) (y := 1023) (assertZero_at (PP := Cert.parts) h 4 27 rfl))
    rw [finalRoot]
    have tag := constant_at (pp := Cert.parts) h 2 155 665 2982624097 (by decide) rfl
    have iv := constant_at (pp := Cert.parts) h 2 160 668 55340232221128654848 (by decide) rfl
    refine Opening.branch (zeroParent (pp := Cert.parts) h 635 33 847 848 3 108 3 109 3 110 665 668 849 850 851 852 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 124 635 1 rfl) rfl rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,162), (3,111), (3,112), (3,113)] 636 849 34 9017 9075 853 854 3 114 665 668 855 856 857 858 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 125 636 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,167), (3,115), (3,116), (3,117)] 637 855 35 9019 9076 859 860 3 118 665 668 861 862 863 864 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 126 637 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,172), (3,119), (3,120), (3,121)] 638 861 36 9021 9077 865 866 3 122 665 668 867 868 869 870 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 127 638 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,177), (3,123), (3,124), (3,125)] 639 867 37 9023 9078 871 872 3 126 665 668 873 874 875 876 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 128 639 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,182), (3,127), (3,128), (3,129)] 640 873 38 9025 9079 877 878 3 130 665 668 879 880 881 882 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 129 640 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,187), (3,131), (3,132), (3,133)] 641 879 39 9027 9080 883 884 3 134 665 668 885 886 887 888 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 130 641 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,192), (3,135), (3,136), (3,137)] 642 885 40 9029 9081 889 890 3 138 665 668 891 892 893 894 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 131 642 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,197), (3,139), (3,140), (3,141)] 643 891 41 9031 9082 895 896 3 142 665 668 897 898 899 900 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 132 643 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,2), (3,143), (3,144), (3,145)] 644 897 42 9033 9083 901 902 3 146 665 668 903 904 905 906 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 133 644 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,7), (3,147), (3,148), (3,149)] 645 903 43 9035 9084 907 908 3 150 665 668 909 910 911 912 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 134 645 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,12), (3,151), (3,152), (3,153)] 646 909 44 9037 9085 913 914 3 154 665 668 915 916 917 918 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 135 646 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,17), (3,155), (3,156), (3,157)] 647 915 45 9039 9086 919 920 3 158 665 668 921 922 923 924 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 136 647 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,22), (3,159), (3,160), (3,161)] 648 921 46 9041 9087 925 926 3 162 665 668 927 928 929 930 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 137 648 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,27), (3,163), (3,164), (3,165)] 649 927 47 9043 9088 931 932 3 166 665 668 933 934 935 936 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 138 649 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,32), (3,167), (3,168), (3,169)] 650 933 48 9045 9089 937 938 3 170 665 668 939 940 941 942 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 139 650 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,37), (3,171), (3,172), (3,173)] 651 939 49 9047 9090 943 944 3 174 665 668 945 946 947 948 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 140 651 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,42), (3,175), (3,176), (3,177)] 652 945 50 9049 9091 949 950 3 178 665 668 951 952 953 954 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 141 652 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,47), (3,179), (3,180), (3,181)] 653 951 51 9051 9092 955 956 3 182 665 668 957 958 959 960 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 142 653 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,52), (3,183), (3,184), (3,185)] 654 957 52 9053 9093 961 962 3 186 665 668 963 964 965 966 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 143 654 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,57), (3,187), (3,188), (3,189)] 655 963 53 9055 9094 967 968 3 190 665 668 969 970 971 972 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 144 655 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,62), (3,191), (3,192), (3,193)] 656 969 54 9057 9095 973 974 3 194 665 668 975 976 977 978 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 145 656 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,67), (3,195), (3,196), (3,197)] 657 975 55 9059 9096 979 980 3 198 665 668 981 982 983 984 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 146 657 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,72), (3,199), (4,0), (4,1)] 658 981 56 9061 9097 985 986 4 2 665 668 987 988 989 990 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 147 658 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,77), (4,3), (4,4), (4,5)] 659 987 57 9063 9098 991 992 4 6 665 668 993 994 995 996 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 148 659 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,82), (4,7), (4,8), (4,9)] 660 993 58 9065 9099 997 998 4 10 665 668 999 1000 1001 1002 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 149 660 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,87), (4,11), (4,12), (4,13)] 661 999 59 9067 9100 1003 1004 4 14 665 668 1005 1006 1007 1008 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 150 661 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,92), (4,15), (4,16), (4,17)] 662 1005 60 9069 9101 1009 1010 4 18 665 668 1011 1012 1013 1014 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 151 662 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,97), (4,19), (4,20), (4,21)] 663 1011 61 9071 9102 1015 1016 4 22 665 668 1017 1018 1019 1020 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 152 663 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,102), (4,23), (4,24), (4,25)] 664 1017 62 9073 9103 1021 1022 4 26 665 668 1023 1024 1025 1026 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 153 664 1 rfl) rfl rfl) ?_
    exact Opening.root _

end unprocessed_deposit_refund.properties
