import frozen_deposits_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundHashes

namespace frozen_deposits_refund.properties
open Acir AcirLib AcirLib.Shape AcirLib.Gadgets Oxide.RefundHashes frozen_deposits_refund.transpile_acir_lean frozen_deposits_refund.proofs.satisfiability
local instance : NeZero Acir.p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The path selector reconstructs the original header block number from exactly 30 binary limbs.
The bound therefore holds for the original ABI value on every accepted trace. -/
theorem archive_index (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    (σ (ABI.frozen_tip.first + 14)).val < 2 ^ 30 ∧
    (σ (ABI.frozen_tip.first + 14)).val = fromLimbs 1 (lanes σ [1061, 1062, 1063, 1064, 1065, 1066, 1067, 1068, 1069, 1070, 1071, 1072, 1073, 1074, 1075, 1076, 1077, 1078, 1079, 1080, 1081, 1082, 1083, 1084, 1085, 1086, 1087, 1088, 1089, 1090]) ∧
    ∀ w ∈ [1061, 1062, 1063, 1064, 1065, 1066, 1067, 1068, 1069, 1070, 1071, 1072, 1073, 1074, 1075, 1076, 1077, 1078, 1079, 1080, 1081, 1082, 1083, 1084, 1085, 1086, 1087, 1088, 1089, 1090], (σ w).val < 2 := by
  have hr := selected (pp := Cert.parts) h [(2,128), (2,129), (2,130), (2,131), (2,132), (2,133), (2,134), (2,135), (2,136), (2,137), (2,138), (2,139), (2,140), (2,141), (2,142), (2,143), (2,144), (2,145), (2,146), (2,147), (2,148), (2,149), (2,150), (2,151), (2,152), (2,153), (2,154), (2,155), (2,156), (2,157), (2,158), (2,159)]
    (toRadix 11 1 22 [1061, 1062, 1063, 1064, 1065, 1066, 1067, 1068, 1069, 1070, 1071, 1072, 1073, 1074, 1075, 1076, 1077, 1078, 1079, 1080, 1081, 1082, 1083, 1084, 1085, 1086, 1087, 1088, 1089, 1090]) rfl
  obtain ⟨exactBits, boundedBits⟩ := toRadix_spec_exact (by decide) hr
  have bound := fromLimbs_lt 1 (lanes σ [1061, 1062, 1063, 1064, 1065, 1066, 1067, 1068, 1069, 1070, 1071, 1072, 1073, 1074, 1075, 1076, 1077, 1078, 1079, 1080, 1081, 1082, 1083, 1084, 1085, 1086, 1087, 1088, 1089, 1090]) (by
    intro b hb
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hb
    exact boundedBits w hw)
  exact ⟨(by change (σ 22).val < 2 ^ 30; rw [exactBits]; exact bound), exactBits, boundedBits⟩

/-- The leaf at the first archive fold is the Poseidon2 sponge over all 23 original header fields. -/
theorem archive_header (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    (σ 1057).val = headerHash (lanes σ [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30]) := by
  have initial := perm_at (pp := Cert.parts) h 2 99 [1006, 8, 9, 1007] [1008, 1009, 1010, 1011] rfl
  change lanes σ [1008, 1009, 1010, 1011] = BlackBox.Poseidon2.permute [(σ 1006).val, _, _, (σ 1007).val] at initial
  rw [constant_at (pp := Cert.parts) h 2 97 1006 4195546849 (by decide) rfl, constant_at (pp := Cert.parts) h 2 98 1007 442721857769029238784 (by decide) rfl] at initial
  have step0 : lanes σ [1015, 1016, 1017, 1018] = absorb (lanes σ [10, 11, 12]) (lanes σ [1008, 1009, 1010, 1011]) := by
    have hp := perm_at (pp := Cert.parts) h 2 103 [1012, 1013, 1014, 1011] [1015, 1016, 1017, 1018] rfl
    change lanes σ [1015, 1016, 1017, 1018] = BlackBox.Poseidon2.permute [(σ 1012).val, (σ 1013).val, (σ 1014).val, (σ 1011).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 100 10 1008 1012 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 101 11 1009 1013 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 102 12 1010 1014 rfl] at hp
    exact hp
  have step1 : lanes σ [1022, 1023, 1024, 1025] = absorb (lanes σ [13, 14, 15]) (lanes σ [1015, 1016, 1017, 1018]) := by
    have hp := perm_at (pp := Cert.parts) h 2 107 [1019, 1020, 1021, 1018] [1022, 1023, 1024, 1025] rfl
    change lanes σ [1022, 1023, 1024, 1025] = BlackBox.Poseidon2.permute [(σ 1019).val, (σ 1020).val, (σ 1021).val, (σ 1018).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 104 13 1015 1019 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 105 14 1016 1020 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 106 15 1017 1021 rfl] at hp
    exact hp
  have step2 : lanes σ [1029, 1030, 1031, 1032] = absorb (lanes σ [16, 17, 18]) (lanes σ [1022, 1023, 1024, 1025]) := by
    have hp := perm_at (pp := Cert.parts) h 2 111 [1026, 1027, 1028, 1025] [1029, 1030, 1031, 1032] rfl
    change lanes σ [1029, 1030, 1031, 1032] = BlackBox.Poseidon2.permute [(σ 1026).val, (σ 1027).val, (σ 1028).val, (σ 1025).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 108 16 1022 1026 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 109 17 1023 1027 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 110 18 1024 1028 rfl] at hp
    exact hp
  have step3 : lanes σ [1036, 1037, 1038, 1039] = absorb (lanes σ [19, 20, 21]) (lanes σ [1029, 1030, 1031, 1032]) := by
    have hp := perm_at (pp := Cert.parts) h 2 115 [1033, 1034, 1035, 1032] [1036, 1037, 1038, 1039] rfl
    change lanes σ [1036, 1037, 1038, 1039] = BlackBox.Poseidon2.permute [(σ 1033).val, (σ 1034).val, (σ 1035).val, (σ 1032).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 112 19 1029 1033 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 113 20 1030 1034 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 114 21 1031 1035 rfl] at hp
    exact hp
  have step4 : lanes σ [1043, 1044, 1045, 1046] = absorb (lanes σ [22, 23, 24]) (lanes σ [1036, 1037, 1038, 1039]) := by
    have hp := perm_at (pp := Cert.parts) h 2 119 [1040, 1041, 1042, 1039] [1043, 1044, 1045, 1046] rfl
    change lanes σ [1043, 1044, 1045, 1046] = BlackBox.Poseidon2.permute [(σ 1040).val, (σ 1041).val, (σ 1042).val, (σ 1039).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 116 22 1036 1040 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 117 23 1037 1041 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 118 24 1038 1042 rfl] at hp
    exact hp
  have step5 : lanes σ [1050, 1051, 1052, 1053] = absorb (lanes σ [25, 26, 27]) (lanes σ [1043, 1044, 1045, 1046]) := by
    have hp := perm_at (pp := Cert.parts) h 2 123 [1047, 1048, 1049, 1046] [1050, 1051, 1052, 1053] rfl
    change lanes σ [1050, 1051, 1052, 1053] = BlackBox.Poseidon2.permute [(σ 1047).val, (σ 1048).val, (σ 1049).val, (σ 1046).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 120 25 1043 1047 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 121 26 1044 1048 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 122 27 1045 1049 rfl] at hp
    exact hp
  have step6 : lanes σ [1057, 1058, 1059, 1060] = absorb (lanes σ [28, 29, 30]) (lanes σ [1050, 1051, 1052, 1053]) := by
    have hp := perm_at (pp := Cert.parts) h 2 127 [1054, 1055, 1056, 1053] [1057, 1058, 1059, 1060] rfl
    change lanes σ [1057, 1058, 1059, 1060] = BlackBox.Poseidon2.permute [(σ 1054).val, (σ 1055).val, (σ 1056).val, (σ 1053).val] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 124 28 1050 1054 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 125 29 1051 1055 rfl] at hp
    rw [add_mod_at (pp := Cert.parts) h 2 126 30 1052 1056 rfl] at hp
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
  refine ⟨width, lanes σ [1061, 1062, 1063, 1064, 1065, 1066, 1067, 1068, 1069, 1070, 1071, 1072, 1073, 1074, 1075, 1076, 1077, 1078, 1079, 1080, 1081, 1082, 1083, 1084, 1085, 1086, 1087, 1088, 1089, 1090], rfl, ?_, reconstruct, ?_, ?_⟩
  · intro v hv
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hv
    exact limbs b hb
  · change Opening (headerHash (lanes σ [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30])) ((lanes σ [1061, 1062, 1063, 1064, 1065, 1066, 1067, 1068, 1069, 1070, 1071, 1072, 1073, 1074, 1075, 1076, 1077, 1078, 1079, 1080, 1081, 1082, 1083, 1084, 1085, 1086, 1087, 1088, 1089, 1090]).zip (lanes σ [31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60])) (σ 3).val
    have finalRoot := congrArg Fin.val (eq_of_neg_add (x := 3) (y := 1269) (assertZero_at (PP := Cert.parts) h 3 112 rfl))
    rw [finalRoot, ← archive_header σ h]
    have tag := constant_at (pp := Cert.parts) h 2 160 1091 2982624097 (by decide) rfl
    have iv := constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,161), (2,162), (2,163), (2,164)] 1061 1057 31 18680 18681 1092 1093 2 166 1091 1094 1095 1096 1097 1098 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 129 1061 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,167), (2,168), (2,169), (2,170)] 1062 1095 32 18682 18683 1099 1100 2 171 1091 1094 1101 1102 1103 1104 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 130 1062 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,172), (2,173), (2,174), (2,175)] 1063 1101 33 18684 18685 1105 1106 2 176 1091 1094 1107 1108 1109 1110 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 131 1063 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,177), (2,178), (2,179), (2,180)] 1064 1107 34 18686 18687 1111 1112 2 181 1091 1094 1113 1114 1115 1116 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 132 1064 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,182), (2,183), (2,184), (2,185)] 1065 1113 35 18688 18689 1117 1118 2 186 1091 1094 1119 1120 1121 1122 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 133 1065 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,187), (2,188), (2,189), (2,190)] 1066 1119 36 18690 18691 1123 1124 2 191 1091 1094 1125 1126 1127 1128 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 134 1066 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,192), (2,193), (2,194), (2,195)] 1067 1125 37 18692 18693 1129 1130 2 196 1091 1094 1131 1132 1133 1134 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 135 1067 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,197), (2,198), (2,199), (3,0)] 1068 1131 38 18694 18695 1135 1136 3 1 1091 1094 1137 1138 1139 1140 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 136 1068 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,2), (3,3), (3,4), (3,5)] 1069 1137 39 18696 18697 1141 1142 3 6 1091 1094 1143 1144 1145 1146 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 137 1069 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,7), (3,8), (3,9), (3,10)] 1070 1143 40 18698 18699 1147 1148 3 11 1091 1094 1149 1150 1151 1152 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 138 1070 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,12), (3,13), (3,14), (3,15)] 1071 1149 41 18700 18701 1153 1154 3 16 1091 1094 1155 1156 1157 1158 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 139 1071 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,17), (3,18), (3,19), (3,20)] 1072 1155 42 18702 18703 1159 1160 3 21 1091 1094 1161 1162 1163 1164 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 140 1072 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,22), (3,23), (3,24), (3,25)] 1073 1161 43 18704 18705 1165 1166 3 26 1091 1094 1167 1168 1169 1170 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 141 1073 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,27), (3,28), (3,29), (3,30)] 1074 1167 44 18706 18707 1171 1172 3 31 1091 1094 1173 1174 1175 1176 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 142 1074 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,32), (3,33), (3,34), (3,35)] 1075 1173 45 18708 18709 1177 1178 3 36 1091 1094 1179 1180 1181 1182 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 143 1075 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,37), (3,38), (3,39), (3,40)] 1076 1179 46 18710 18711 1183 1184 3 41 1091 1094 1185 1186 1187 1188 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 144 1076 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,42), (3,43), (3,44), (3,45)] 1077 1185 47 18712 18713 1189 1190 3 46 1091 1094 1191 1192 1193 1194 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 145 1077 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,47), (3,48), (3,49), (3,50)] 1078 1191 48 18714 18715 1195 1196 3 51 1091 1094 1197 1198 1199 1200 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 146 1078 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,52), (3,53), (3,54), (3,55)] 1079 1197 49 18716 18717 1201 1202 3 56 1091 1094 1203 1204 1205 1206 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 147 1079 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,57), (3,58), (3,59), (3,60)] 1080 1203 50 18718 18719 1207 1208 3 61 1091 1094 1209 1210 1211 1212 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 148 1080 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,62), (3,63), (3,64), (3,65)] 1081 1209 51 18720 18721 1213 1214 3 66 1091 1094 1215 1216 1217 1218 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 149 1081 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,67), (3,68), (3,69), (3,70)] 1082 1215 52 18722 18723 1219 1220 3 71 1091 1094 1221 1222 1223 1224 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 150 1082 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,72), (3,73), (3,74), (3,75)] 1083 1221 53 18724 18725 1225 1226 3 76 1091 1094 1227 1228 1229 1230 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 151 1083 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,77), (3,78), (3,79), (3,80)] 1084 1227 54 18726 18727 1231 1232 3 81 1091 1094 1233 1234 1235 1236 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 152 1084 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,82), (3,83), (3,84), (3,85)] 1085 1233 55 18728 18729 1237 1238 3 86 1091 1094 1239 1240 1241 1242 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 153 1085 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,87), (3,88), (3,89), (3,90)] 1086 1239 56 18730 18731 1243 1244 3 91 1091 1094 1245 1246 1247 1248 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 154 1086 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,92), (3,93), (3,94), (3,95)] 1087 1245 57 18732 18733 1249 1250 3 96 1091 1094 1251 1252 1253 1254 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 155 1087 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,97), (3,98), (3,99), (3,100)] 1088 1251 58 18734 18735 1255 1256 3 101 1091 1094 1257 1258 1259 1260 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 156 1088 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,102), (3,103), (3,104), (3,105)] 1089 1257 59 18736 18737 1261 1262 3 106 1091 1094 1263 1264 1265 1266 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 157 1089 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,107), (3,108), (3,109), (3,110)] 1090 1263 60 18738 18739 1267 1268 3 111 1091 1094 1269 1270 1271 1272 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 158 1090 1 rfl) rfl rfl) ?_
    exact Opening.root _
  · change Opening 0 ((lanes σ [1061, 1062, 1063, 1064, 1065, 1066, 1067, 1068, 1069, 1070, 1071, 1072, 1073, 1074, 1075, 1076, 1077, 1078, 1079, 1080, 1081, 1082, 1083, 1084, 1085, 1086, 1087, 1088, 1089, 1090]).zip (lanes σ [31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60])) (σ 8).val
    have finalRoot := congrArg Fin.val (eq_of_neg_add (x := 8) (y := 1449) (assertZero_at (PP := Cert.parts) h 4 32 rfl))
    rw [finalRoot]
    have tag := constant_at (pp := Cert.parts) h 2 160 1091 2982624097 (by decide) rfl
    have iv := constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl
    refine Opening.branch (zeroParent (pp := Cert.parts) h 1061 31 1273 1274 3 113 3 114 3 115 1091 1094 1275 1276 1277 1278 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 129 1061 1 rfl) rfl rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,167), (3,116), (3,117), (3,118)] 1062 1275 32 18682 18740 1279 1280 3 119 1091 1094 1281 1282 1283 1284 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 130 1062 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,172), (3,120), (3,121), (3,122)] 1063 1281 33 18684 18741 1285 1286 3 123 1091 1094 1287 1288 1289 1290 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 131 1063 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,177), (3,124), (3,125), (3,126)] 1064 1287 34 18686 18742 1291 1292 3 127 1091 1094 1293 1294 1295 1296 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 132 1064 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,182), (3,128), (3,129), (3,130)] 1065 1293 35 18688 18743 1297 1298 3 131 1091 1094 1299 1300 1301 1302 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 133 1065 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,187), (3,132), (3,133), (3,134)] 1066 1299 36 18690 18744 1303 1304 3 135 1091 1094 1305 1306 1307 1308 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 134 1066 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,192), (3,136), (3,137), (3,138)] 1067 1305 37 18692 18745 1309 1310 3 139 1091 1094 1311 1312 1313 1314 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 135 1067 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(2,197), (3,140), (3,141), (3,142)] 1068 1311 38 18694 18746 1315 1316 3 143 1091 1094 1317 1318 1319 1320 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 136 1068 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,2), (3,144), (3,145), (3,146)] 1069 1317 39 18696 18747 1321 1322 3 147 1091 1094 1323 1324 1325 1326 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 137 1069 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,7), (3,148), (3,149), (3,150)] 1070 1323 40 18698 18748 1327 1328 3 151 1091 1094 1329 1330 1331 1332 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 138 1070 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,12), (3,152), (3,153), (3,154)] 1071 1329 41 18700 18749 1333 1334 3 155 1091 1094 1335 1336 1337 1338 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 139 1071 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,17), (3,156), (3,157), (3,158)] 1072 1335 42 18702 18750 1339 1340 3 159 1091 1094 1341 1342 1343 1344 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 140 1072 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,22), (3,160), (3,161), (3,162)] 1073 1341 43 18704 18751 1345 1346 3 163 1091 1094 1347 1348 1349 1350 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 141 1073 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,27), (3,164), (3,165), (3,166)] 1074 1347 44 18706 18752 1351 1352 3 167 1091 1094 1353 1354 1355 1356 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 142 1074 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,32), (3,168), (3,169), (3,170)] 1075 1353 45 18708 18753 1357 1358 3 171 1091 1094 1359 1360 1361 1362 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 143 1075 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,37), (3,172), (3,173), (3,174)] 1076 1359 46 18710 18754 1363 1364 3 175 1091 1094 1365 1366 1367 1368 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 144 1076 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,42), (3,176), (3,177), (3,178)] 1077 1365 47 18712 18755 1369 1370 3 179 1091 1094 1371 1372 1373 1374 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 145 1077 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,47), (3,180), (3,181), (3,182)] 1078 1371 48 18714 18756 1375 1376 3 183 1091 1094 1377 1378 1379 1380 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 146 1078 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,52), (3,184), (3,185), (3,186)] 1079 1377 49 18716 18757 1381 1382 3 187 1091 1094 1383 1384 1385 1386 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 147 1079 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,57), (3,188), (3,189), (3,190)] 1080 1383 50 18718 18758 1387 1388 3 191 1091 1094 1389 1390 1391 1392 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 148 1080 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,62), (3,192), (3,193), (3,194)] 1081 1389 51 18720 18759 1393 1394 3 195 1091 1094 1395 1396 1397 1398 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 149 1081 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,67), (3,196), (3,197), (3,198)] 1082 1395 52 18722 18760 1399 1400 3 199 1091 1094 1401 1402 1403 1404 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 150 1082 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,72), (4,0), (4,1), (4,2)] 1083 1401 53 18724 18761 1405 1406 4 3 1091 1094 1407 1408 1409 1410 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 151 1083 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,77), (4,4), (4,5), (4,6)] 1084 1407 54 18726 18762 1411 1412 4 7 1091 1094 1413 1414 1415 1416 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 152 1084 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,82), (4,8), (4,9), (4,10)] 1085 1413 55 18728 18763 1417 1418 4 11 1091 1094 1419 1420 1421 1422 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 153 1085 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,87), (4,12), (4,13), (4,14)] 1086 1419 56 18730 18764 1423 1424 4 15 1091 1094 1425 1426 1427 1428 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 154 1086 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,92), (4,16), (4,17), (4,18)] 1087 1425 57 18732 18765 1429 1430 4 19 1091 1094 1431 1432 1433 1434 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 155 1087 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,97), (4,20), (4,21), (4,22)] 1088 1431 58 18734 18766 1435 1436 4 23 1091 1094 1437 1438 1439 1440 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 156 1088 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,102), (4,24), (4,25), (4,26)] 1089 1437 59 18736 18767 1441 1442 4 27 1091 1094 1443 1444 1445 1446 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 157 1089 1 rfl) rfl rfl) ?_
    refine Opening.branch (swapParent (pp := Cert.parts) h [(3,107), (4,28), (4,29), (4,30)] 1090 1443 60 18738 18768 1447 1448 4 31 1091 1094 1449 1450 1451 1452 tag iv (Oxide.RefundArithmetic.bounded (pp := Cert.parts) h 2 158 1090 1 rfl) rfl rfl) ?_
    exact Opening.root _

end frozen_deposits_refund.properties
