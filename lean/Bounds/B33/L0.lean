import Bounds.B33.Table
namespace BLC.Bound33
open Term
set_option maxRecDepth 100000
theorem s0 : all 1 0 16 (good 500 cert) = true := by decide +kernel
theorem s1 : all 2 1 16 (good 500 cert) = true := by decide +kernel
theorem s2 : all 3 2 15 (good 500 cert) = true := by decide +kernel
theorem s3 : all 4 3 15 (good 500 cert) = true := by decide +kernel
theorem s4 : all 5 4 14 (good 500 cert) = true := by decide +kernel
theorem s5 : all 6 5 14 (good 500 cert) = true := by decide +kernel
theorem s6 : all 7 6 13 (good 500 cert) = true := by decide +kernel
theorem s7 : all 8 7 13 (good 500 cert) = true := by decide +kernel
theorem s8 : all 9 8 12 (good 500 cert) = true := by decide +kernel
theorem s9 : all 10 9 12 (good 500 cert) = true := by decide +kernel
theorem s10 : all 11 10 11 (good 500 cert) = true := by decide +kernel
theorem s11 : all 12 11 11 (good 500 cert) = true := by decide +kernel
theorem s12 : all 13 12 10 (good 500 cert) = true := by decide +kernel
theorem s13 : all 14 13 10 (good 500 cert) = true := by decide +kernel
theorem s14 : all 15 14 9 (good 500 cert) = true := by decide +kernel
theorem s15 : all 16 15 9 (good 500 cert) = true := by decide +kernel
theorem s16 : all 17 16 8 (good 500 cert) = true := by decide +kernel
theorem s17 : all 18 17 8 (good 500 cert) = true := by decide +kernel
theorem s18 : all 19 18 7 (good 500 cert) = true := by decide +kernel
theorem s19 : all 19 17 8 (pl (good 500 cert)) = true := by decide +kernel
theorem s20 : all 19 2 7 (pf 19 15 7 (good 500 cert)) = true := by decide +kernel
theorem s21 : all 19 3 7 (pf 19 14 7 (good 500 cert)) = true := by decide +kernel
theorem s22 : all 19 4 7 (pf 19 13 7 (good 500 cert)) = true := by decide +kernel
theorem s23 : all 19 5 7 (pf 19 12 7 (good 500 cert)) = true := by decide +kernel
theorem s24 : all 19 6 7 (pf 19 11 7 (good 500 cert)) = true := by decide +kernel
theorem s25 : all 19 7 7 (pf 19 10 7 (good 500 cert)) = true := by decide +kernel
theorem s26 : all 19 8 7 (pf 19 9 7 (good 500 cert)) = true := by decide +kernel
theorem s27 : all 19 9 7 (pf 19 8 7 (good 500 cert)) = true := by decide +kernel
theorem s28 : all 19 10 7 (pf 19 7 7 (good 500 cert)) = true := by decide +kernel
theorem s29 : all 19 11 7 (pf 19 6 7 (good 500 cert)) = true := by decide +kernel
theorem s30 : all 19 12 7 (pf 19 5 7 (good 500 cert)) = true := by decide +kernel
theorem s31 : all 19 13 7 (pf 19 4 7 (good 500 cert)) = true := by decide +kernel
theorem s32 : all 19 14 7 (pf 19 3 7 (good 500 cert)) = true := by decide +kernel
theorem s33 : all 19 15 7 (pf 19 2 7 (good 500 cert)) = true := by decide +kernel
theorem s35 : all 20 18 7 (pl (good 500 cert)) = true := by decide +kernel
theorem s36 : all 20 2 6 (pf 20 16 6 (good 500 cert)) = true := by decide +kernel
theorem s37 : all 20 3 6 (pf 20 15 6 (good 500 cert)) = true := by decide +kernel
theorem s38 : all 20 4 6 (pf 20 14 6 (good 500 cert)) = true := by decide +kernel
theorem s39 : all 20 5 6 (pf 20 13 6 (good 500 cert)) = true := by decide +kernel
theorem s40 : all 20 6 6 (pf 20 12 6 (good 500 cert)) = true := by decide +kernel
theorem s41 : all 20 7 6 (pf 20 11 6 (good 500 cert)) = true := by decide +kernel
theorem s42 : all 20 8 6 (pf 20 10 6 (good 500 cert)) = true := by decide +kernel
theorem s43 : all 20 9 6 (pf 20 9 6 (good 500 cert)) = true := by decide +kernel
theorem s44 : all 20 10 6 (pf 20 8 6 (good 500 cert)) = true := by decide +kernel
theorem s45 : all 20 11 6 (pf 20 7 6 (good 500 cert)) = true := by decide +kernel
theorem s46 : all 20 12 6 (pf 20 6 6 (good 500 cert)) = true := by decide +kernel
theorem s47 : all 20 13 6 (pf 20 5 6 (good 500 cert)) = true := by decide +kernel
theorem s48 : all 20 14 6 (pf 20 4 6 (good 500 cert)) = true := by decide +kernel
theorem s49 : all 20 15 6 (pf 20 3 6 (good 500 cert)) = true := by decide +kernel
theorem s50 : all 20 16 6 (pf 20 2 6 (good 500 cert)) = true := by decide +kernel
theorem s52 : all 20 17 8 (pl (pl (good 500 cert))) = true := by decide +kernel
theorem s53 : all 20 2 7 (pf 20 15 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s54 : all 20 3 7 (pf 20 14 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s55 : all 20 4 7 (pf 20 13 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s56 : all 20 5 7 (pf 20 12 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s57 : all 20 6 7 (pf 20 11 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s58 : all 20 7 7 (pf 20 10 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s59 : all 20 8 7 (pf 20 9 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s60 : all 20 9 7 (pf 20 8 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s61 : all 20 10 7 (pf 20 7 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s62 : all 20 11 7 (pf 20 6 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s63 : all 20 12 7 (pf 20 5 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s64 : all 20 13 7 (pf 20 4 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s65 : all 20 14 7 (pf 20 3 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s66 : all 20 15 7 (pf 20 2 7 (pl (good 500 cert))) = true := by decide +kernel
theorem s68 : all 21 2 6 (pf 21 17 6 (good 500 cert)) = true := by decide +kernel
theorem s69 : all 21 3 6 (pf 21 16 6 (good 500 cert)) = true := by decide +kernel
theorem s70 : all 21 4 6 (pf 21 15 6 (good 500 cert)) = true := by decide +kernel
theorem s71 : all 21 5 6 (pf 21 14 6 (good 500 cert)) = true := by decide +kernel
theorem s72 : all 21 6 6 (pf 21 13 6 (good 500 cert)) = true := by decide +kernel
theorem s73 : all 21 7 6 (pf 21 12 6 (good 500 cert)) = true := by decide +kernel
theorem s74 : all 21 8 6 (pf 21 11 6 (good 500 cert)) = true := by decide +kernel
theorem s75 : all 21 9 6 (pf 21 10 6 (good 500 cert)) = true := by decide +kernel
theorem s76 : all 21 10 6 (pf 21 9 6 (good 500 cert)) = true := by decide +kernel
theorem s77 : all 21 11 6 (pf 21 8 6 (good 500 cert)) = true := by decide +kernel
theorem s78 : all 21 12 6 (pf 21 7 6 (good 500 cert)) = true := by decide +kernel
theorem s79 : all 21 13 6 (pf 21 6 6 (good 500 cert)) = true := by decide +kernel
theorem s80 : all 21 14 6 (pf 21 5 6 (good 500 cert)) = true := by decide +kernel
theorem s81 : all 21 15 6 (pf 21 4 6 (good 500 cert)) = true := by decide +kernel
theorem s82 : all 21 16 6 (pf 21 3 6 (good 500 cert)) = true := by decide +kernel
theorem s83 : all 21 17 6 (pf 21 2 6 (good 500 cert)) = true := by decide +kernel
theorem s85 : all 21 18 7 (pl (pl (good 500 cert))) = true := by decide +kernel
theorem s86 : all 21 2 6 (pf 21 16 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s87 : all 21 3 6 (pf 21 15 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s88 : all 21 4 6 (pf 21 14 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s89 : all 21 5 6 (pf 21 13 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s90 : all 21 6 6 (pf 21 12 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s91 : all 21 7 6 (pf 21 11 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s92 : all 21 8 6 (pf 21 10 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s93 : all 21 9 6 (pf 21 9 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s94 : all 21 10 6 (pf 21 8 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s95 : all 21 11 6 (pf 21 7 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s96 : all 21 12 6 (pf 21 6 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s97 : all 21 13 6 (pf 21 5 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s98 : all 21 14 6 (pf 21 4 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s99 : all 21 15 6 (pf 21 3 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s100 : all 21 16 6 (pf 21 2 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s102 : all 22 2 5 (pf 22 18 5 (good 500 cert)) = true := by decide +kernel
theorem s103 : all 22 3 5 (pf 22 17 5 (good 500 cert)) = true := by decide +kernel
theorem s104 : all 22 4 5 (pf 22 16 5 (good 500 cert)) = true := by decide +kernel
theorem s105 : all 22 5 5 (pf 22 15 5 (good 500 cert)) = true := by decide +kernel
theorem s106 : all 22 6 5 (pf 22 14 5 (good 500 cert)) = true := by decide +kernel
theorem s107 : all 22 7 5 (pf 22 13 5 (good 500 cert)) = true := by decide +kernel
theorem s108 : all 22 8 5 (pf 22 12 5 (good 500 cert)) = true := by decide +kernel
theorem s109 : all 22 9 5 (pf 22 11 5 (good 500 cert)) = true := by decide +kernel
theorem s110 : all 22 10 5 (pf 22 10 5 (good 500 cert)) = true := by decide +kernel
theorem s111 : all 22 11 5 (pf 22 9 5 (good 500 cert)) = true := by decide +kernel
theorem s112 : all 22 12 5 (pf 22 8 5 (good 500 cert)) = true := by decide +kernel
theorem s113 : all 22 13 5 (pf 22 7 5 (good 500 cert)) = true := by decide +kernel
theorem s114 : all 22 14 5 (pf 22 6 5 (good 500 cert)) = true := by decide +kernel
theorem s115 : all 22 15 5 (pf 22 5 5 (good 500 cert)) = true := by decide +kernel
theorem s116 : all 22 16 5 (pf 22 4 5 (good 500 cert)) = true := by decide +kernel
theorem s117 : all 22 17 5 (pf 22 3 5 (good 500 cert)) = true := by decide +kernel
theorem s118 : all 22 18 5 (pf 22 2 5 (good 500 cert)) = true := by decide +kernel
theorem s120 : all 21 17 8 (pl (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s121 : all 21 2 7 (pf 21 15 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s122 : all 21 3 7 (pf 21 14 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s123 : all 21 4 7 (pf 21 13 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s124 : all 21 5 7 (pf 21 12 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s125 : all 21 6 7 (pf 21 11 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s126 : all 21 7 7 (pf 21 10 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s127 : all 21 8 7 (pf 21 9 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s128 : all 21 9 7 (pf 21 8 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s129 : all 21 10 7 (pf 21 7 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s130 : all 21 11 7 (pf 21 6 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s131 : all 21 12 7 (pf 21 5 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s132 : all 21 13 7 (pf 21 4 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s133 : all 21 14 7 (pf 21 3 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s134 : all 21 15 7 (pf 21 2 7 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s136 : all 22 2 6 (pf 22 17 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s137 : all 22 3 6 (pf 22 16 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s138 : all 22 4 6 (pf 22 15 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s139 : all 22 5 6 (pf 22 14 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s140 : all 22 6 6 (pf 22 13 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s141 : all 22 7 6 (pf 22 12 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s142 : all 22 8 6 (pf 22 11 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s143 : all 22 9 6 (pf 22 10 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s144 : all 22 10 6 (pf 22 9 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s145 : all 22 11 6 (pf 22 8 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s146 : all 22 12 6 (pf 22 7 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s147 : all 22 13 6 (pf 22 6 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s148 : all 22 14 6 (pf 22 5 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s149 : all 22 15 6 (pf 22 4 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s150 : all 22 16 6 (pf 22 3 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s151 : all 22 17 6 (pf 22 2 6 (pl (good 500 cert))) = true := by decide +kernel
theorem s153 : all 23 2 5 (pf 23 19 5 (good 500 cert)) = true := by decide +kernel
theorem s154 : all 23 3 5 (pf 23 18 5 (good 500 cert)) = true := by decide +kernel
theorem s155 : all 23 4 5 (pf 23 17 5 (good 500 cert)) = true := by decide +kernel
theorem s156 : all 23 5 5 (pf 23 16 5 (good 500 cert)) = true := by decide +kernel
theorem s157 : all 23 6 5 (pf 23 15 5 (good 500 cert)) = true := by decide +kernel
theorem s158 : all 23 7 5 (pf 23 14 5 (good 500 cert)) = true := by decide +kernel
theorem s159 : all 23 8 5 (pf 23 13 5 (good 500 cert)) = true := by decide +kernel
theorem s160 : all 23 9 5 (pf 23 12 5 (good 500 cert)) = true := by decide +kernel
theorem s161 : all 23 10 5 (pf 23 11 5 (good 500 cert)) = true := by decide +kernel
theorem s162 : all 23 11 5 (pf 23 10 5 (good 500 cert)) = true := by decide +kernel
theorem s163 : all 23 12 5 (pf 23 9 5 (good 500 cert)) = true := by decide +kernel
theorem s164 : all 23 13 5 (pf 23 8 5 (good 500 cert)) = true := by decide +kernel
theorem s165 : all 23 14 5 (pf 23 7 5 (good 500 cert)) = true := by decide +kernel
theorem s166 : all 23 15 5 (pf 23 6 5 (good 500 cert)) = true := by decide +kernel
theorem s167 : all 23 16 5 (pf 23 5 5 (good 500 cert)) = true := by decide +kernel
theorem s168 : all 23 17 5 (pf 23 4 5 (good 500 cert)) = true := by decide +kernel
theorem s169 : all 23 18 5 (pf 23 3 5 (good 500 cert)) = true := by decide +kernel
theorem s170 : all 23 19 5 (pf 23 2 5 (good 500 cert)) = true := by decide +kernel
theorem s172 : all 22 18 7 (pl (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s173 : all 22 2 6 (pf 22 16 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s174 : all 22 3 6 (pf 22 15 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s175 : all 22 4 6 (pf 22 14 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s176 : all 22 5 6 (pf 22 13 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s177 : all 22 6 6 (pf 22 12 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s178 : all 22 7 6 (pf 22 11 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s179 : all 22 8 6 (pf 22 10 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s180 : all 22 9 6 (pf 22 9 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s181 : all 22 10 6 (pf 22 8 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s182 : all 22 11 6 (pf 22 7 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s183 : all 22 12 6 (pf 22 6 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s184 : all 22 13 6 (pf 22 5 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s185 : all 22 14 6 (pf 22 4 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s186 : all 22 15 6 (pf 22 3 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s187 : all 22 16 6 (pf 22 2 6 (pl (pl (good 500 cert)))) = true := by decide +kernel
theorem s189 : all 23 2 5 (pf 23 18 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s190 : all 23 3 5 (pf 23 17 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s191 : all 23 4 5 (pf 23 16 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s192 : all 23 5 5 (pf 23 15 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s193 : all 23 6 5 (pf 23 14 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s194 : all 23 7 5 (pf 23 13 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s195 : all 23 8 5 (pf 23 12 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s196 : all 23 9 5 (pf 23 11 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s197 : all 23 10 5 (pf 23 10 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s198 : all 23 11 5 (pf 23 9 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s199 : all 23 12 5 (pf 23 8 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s200 : all 23 13 5 (pf 23 7 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s201 : all 23 14 5 (pf 23 6 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s202 : all 23 15 5 (pf 23 5 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s203 : all 23 16 5 (pf 23 4 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s204 : all 23 17 5 (pf 23 3 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s205 : all 23 18 5 (pf 23 2 5 (pl (good 500 cert))) = true := by decide +kernel
theorem s207 : all 24 2 4 (pf 24 20 4 (good 500 cert)) = true := by decide +kernel
theorem s208 : all 24 3 4 (pf 24 19 4 (good 500 cert)) = true := by decide +kernel
theorem s209 : all 24 18 4 (pa (.var 2) (good 500 cert)) = true := by decide +kernel
theorem s210 : all 23 2 5 (pl (pf 24 18 4 (good 500 cert))) = true := by decide +kernel
theorem s212 : all 24 5 4 (pf 24 17 4 (good 500 cert)) = true := by decide +kernel
theorem s213 : all 24 6 4 (pf 24 16 4 (good 500 cert)) = true := by decide +kernel
theorem s214 : all 24 7 4 (pf 24 15 4 (good 500 cert)) = true := by decide +kernel
theorem s215 : all 24 8 4 (pf 24 14 4 (good 500 cert)) = true := by decide +kernel
theorem s216 : all 24 9 4 (pf 24 13 4 (good 500 cert)) = true := by decide +kernel
theorem s217 : all 24 10 4 (pf 24 12 4 (good 500 cert)) = true := by decide +kernel
theorem s218 : all 24 11 4 (pf 24 11 4 (good 500 cert)) = true := by decide +kernel
theorem s219 : all 24 12 4 (pf 24 10 4 (good 500 cert)) = true := by decide +kernel
theorem s220 : all 24 13 4 (pf 24 9 4 (good 500 cert)) = true := by decide +kernel
theorem s221 : all 24 14 4 (pf 24 8 4 (good 500 cert)) = true := by decide +kernel
end BLC.Bound33
