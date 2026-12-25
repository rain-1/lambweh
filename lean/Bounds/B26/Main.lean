import Bounds.B26.L0
import Bounds.B26.L1
import Bounds.B26.L2
import Bounds.B26.L3
import Bounds.B26.L4
import Bounds.B26.L5
import Bounds.B26.L6
import Bounds.B26.L7
import Bounds.B26.L8
import Bounds.B26.L9
import Bounds.B26.L10
import Bounds.B26.L11
import Bounds.B26.L12
import Bounds.B26.L13
import Bounds.B26.L14
import Bounds.B26.L15
import Bounds.B26.L16
import Bounds.B26.L17
import Bounds.B26.L18
import Bounds.B26.L19
import Bounds.B26.L20
import Bounds.B26.L21
import Bounds.B26.L22
import Bounds.B26.L23
import Bounds.B26.L24
import Bounds.B26.L25
import Bounds.B26.L26
import Bounds.B26.L27
import Bounds.B26.L28
import Bounds.B26.L29
import Bounds.B26.L30
import Bounds.B26.L31
import Bounds.B26.L32
import Bounds.B26.L33
import Bounds.B26.L34
import Bounds.B26.L35
import Bounds.B26.L36
import Bounds.B26.L37
import Bounds.B26.L38
import Bounds.B26.L39
import Bounds.B26.L40
import Bounds.B26.L41
import Bounds.B26.L42
import Bounds.B26.L43
import Bounds.B26.L44
import Bounds.B26.L45
import Bounds.B26.L46
import Bounds.B26.L47
import Bounds.B26.L48
import Bounds.B26.L49
import Bounds.B26.L50
import Bounds.B26.L51
import Bounds.B26.L52
import Bounds.B26.L53
import Bounds.B26.L54
import Bounds.B26.L55
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s36 : all 21 20 3 (good 200 cert) = true :=
  all_split 20 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s20
  (fun k h => match k, h with
    | 0, _ => s21
    | 1, _ => s22
    | 2, _ => s23
    | 3, _ => s24
    | 4, _ => s25
    | 5, _ => s26
    | 6, _ => s27
    | 7, _ => s28
    | 8, _ => s29
    | 9, _ => s30
    | 10, _ => s31
    | 11, _ => s32
    | 12, _ => s33
    | 13, _ => s34
    | 14, _ => s35
    | j+15, h => absurd h (by omega))
theorem s54 : all 22 21 2 (good 200 cert) = true :=
  all_split 21 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s37
  (fun k h => match k, h with
    | 0, _ => s38
    | 1, _ => s39
    | 2, _ => s40
    | 3, _ => s41
    | 4, _ => s42
    | 5, _ => s43
    | 6, _ => s44
    | 7, _ => s45
    | 8, _ => s46
    | 9, _ => s47
    | 10, _ => s48
    | 11, _ => s49
    | 12, _ => s50
    | 13, _ => s51
    | 14, _ => s52
    | 15, _ => s53
    | j+16, h => absurd h (by omega))
theorem s71 : all 22 20 3 (pl (good 200 cert)) = true :=
  all_split 21 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s55
  (fun k h => match k, h with
    | 0, _ => s56
    | 1, _ => s57
    | 2, _ => s58
    | 3, _ => s59
    | 4, _ => s60
    | 5, _ => s61
    | 6, _ => s62
    | 7, _ => s63
    | 8, _ => s64
    | 9, _ => s65
    | 10, _ => s66
    | 11, _ => s67
    | 12, _ => s68
    | 13, _ => s69
    | 14, _ => s70
    | j+15, h => absurd h (by omega))
theorem s89 : all 23 22 2 (good 200 cert) = true :=
  all_split 22 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s71
  (fun k h => match k, h with
    | 0, _ => s72
    | 1, _ => s73
    | 2, _ => s74
    | 3, _ => s75
    | 4, _ => s76
    | 5, _ => s77
    | 6, _ => s78
    | 7, _ => s79
    | 8, _ => s80
    | 9, _ => s81
    | 10, _ => s82
    | 11, _ => s83
    | 12, _ => s84
    | 13, _ => s85
    | 14, _ => s86
    | 15, _ => s87
    | 16, _ => s88
    | j+17, h => absurd h (by omega))
theorem s107 : all 23 21 2 (pl (good 200 cert)) = true :=
  all_split 22 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s90
  (fun k h => match k, h with
    | 0, _ => s91
    | 1, _ => s92
    | 2, _ => s93
    | 3, _ => s94
    | 4, _ => s95
    | 5, _ => s96
    | 6, _ => s97
    | 7, _ => s98
    | 8, _ => s99
    | 9, _ => s100
    | 10, _ => s101
    | 11, _ => s102
    | 12, _ => s103
    | 13, _ => s104
    | 14, _ => s105
    | 15, _ => s106
    | j+16, h => absurd h (by omega))
theorem s126 : all 24 23 1 (good 200 cert) = true :=
  all_split 23 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s107
  (fun k h => match k, h with
    | 0, _ => s108
    | 1, _ => s109
    | 2, _ => s110
    | 3, _ => s111
    | 4, _ => s112
    | 5, _ => s113
    | 6, _ => s114
    | 7, _ => s115
    | 8, _ => s116
    | 9, _ => s117
    | 10, _ => s118
    | 11, _ => s119
    | 12, _ => s120
    | 13, _ => s121
    | 14, _ => s122
    | 15, _ => s123
    | 16, _ => s124
    | 17, _ => s125
    | j+18, h => absurd h (by omega))
theorem s143 : all 23 20 3 (pl (pl (good 200 cert))) = true :=
  all_split 22 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s127
  (fun k h => match k, h with
    | 0, _ => s128
    | 1, _ => s129
    | 2, _ => s130
    | 3, _ => s131
    | 4, _ => s132
    | 5, _ => s133
    | 6, _ => s134
    | 7, _ => s135
    | 8, _ => s136
    | 9, _ => s137
    | 10, _ => s138
    | 11, _ => s139
    | 12, _ => s140
    | 13, _ => s141
    | 14, _ => s142
    | j+15, h => absurd h (by omega))
theorem s161 : all 24 22 2 (pl (good 200 cert)) = true :=
  all_split 23 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s143
  (fun k h => match k, h with
    | 0, _ => s144
    | 1, _ => s145
    | 2, _ => s146
    | 3, _ => s147
    | 4, _ => s148
    | 5, _ => s149
    | 6, _ => s150
    | 7, _ => s151
    | 8, _ => s152
    | 9, _ => s153
    | 10, _ => s154
    | 11, _ => s155
    | 12, _ => s156
    | 13, _ => s157
    | 14, _ => s158
    | 15, _ => s159
    | 16, _ => s160
    | j+17, h => absurd h (by omega))
theorem s181 : all 25 24 1 (good 200 cert) = true :=
  all_split 24 24 1 _ (by omega)
  (fun h => absurd h (by decide))
  s161
  (fun k h => match k, h with
    | 0, _ => s162
    | 1, _ => s163
    | 2, _ => s164
    | 3, _ => s165
    | 4, _ => s166
    | 5, _ => s167
    | 6, _ => s168
    | 7, _ => s169
    | 8, _ => s170
    | 9, _ => s171
    | 10, _ => s172
    | 11, _ => s173
    | 12, _ => s174
    | 13, _ => s175
    | 14, _ => s176
    | 15, _ => s177
    | 16, _ => s178
    | 17, _ => s179
    | 18, _ => s180
    | j+19, h => absurd h (by omega))
theorem s199 : all 24 21 2 (pl (pl (good 200 cert))) = true :=
  all_split 23 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s182
  (fun k h => match k, h with
    | 0, _ => s183
    | 1, _ => s184
    | 2, _ => s185
    | 3, _ => s186
    | 4, _ => s187
    | 5, _ => s188
    | 6, _ => s189
    | 7, _ => s190
    | 8, _ => s191
    | 9, _ => s192
    | 10, _ => s193
    | 11, _ => s194
    | 12, _ => s195
    | 13, _ => s196
    | 14, _ => s197
    | 15, _ => s198
    | j+16, h => absurd h (by omega))
theorem s218 : all 25 23 1 (pl (good 200 cert)) = true :=
  all_split 24 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s199
  (fun k h => match k, h with
    | 0, _ => s200
    | 1, _ => s201
    | 2, _ => s202
    | 3, _ => s203
    | 4, _ => s204
    | 5, _ => s205
    | 6, _ => s206
    | 7, _ => s207
    | 8, _ => s208
    | 9, _ => s209
    | 10, _ => s210
    | 11, _ => s211
    | 12, _ => s212
    | 13, _ => s213
    | 14, _ => s214
    | 15, _ => s215
    | 16, _ => s216
    | 17, _ => s217
    | j+18, h => absurd h (by omega))
theorem s239 : all 26 25 0 (good 200 cert) = true :=
  all_split 25 25 0 _ (by omega)
  (fun h => absurd h (by decide))
  s218
  (fun k h => match k, h with
    | 0, _ => s219
    | 1, _ => s220
    | 2, _ => s221
    | 3, _ => s222
    | 4, _ => s223
    | 5, _ => s224
    | 6, _ => s225
    | 7, _ => s226
    | 8, _ => s227
    | 9, _ => s228
    | 10, _ => s229
    | 11, _ => s230
    | 12, _ => s231
    | 13, _ => s232
    | 14, _ => s233
    | 15, _ => s234
    | 16, _ => s235
    | 17, _ => s236
    | 18, _ => s237
    | 19, _ => s238
    | j+20, h => absurd h (by omega))
theorem s256 : all 24 20 3 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 23 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s240
  (fun k h => match k, h with
    | 0, _ => s241
    | 1, _ => s242
    | 2, _ => s243
    | 3, _ => s244
    | 4, _ => s245
    | 5, _ => s246
    | 6, _ => s247
    | 7, _ => s248
    | 8, _ => s249
    | 9, _ => s250
    | 10, _ => s251
    | 11, _ => s252
    | 12, _ => s253
    | 13, _ => s254
    | 14, _ => s255
    | j+15, h => absurd h (by omega))
theorem s274 : all 25 22 2 (pl (pl (good 200 cert))) = true :=
  all_split 24 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s256
  (fun k h => match k, h with
    | 0, _ => s257
    | 1, _ => s258
    | 2, _ => s259
    | 3, _ => s260
    | 4, _ => s261
    | 5, _ => s262
    | 6, _ => s263
    | 7, _ => s264
    | 8, _ => s265
    | 9, _ => s266
    | 10, _ => s267
    | 11, _ => s268
    | 12, _ => s269
    | 13, _ => s270
    | 14, _ => s271
    | 15, _ => s272
    | 16, _ => s273
    | j+17, h => absurd h (by omega))
theorem s294 : all 26 24 1 (pl (good 200 cert)) = true :=
  all_split 25 24 1 _ (by omega)
  (fun h => absurd h (by decide))
  s274
  (fun k h => match k, h with
    | 0, _ => s275
    | 1, _ => s276
    | 2, _ => s277
    | 3, _ => s278
    | 4, _ => s279
    | 5, _ => s280
    | 6, _ => s281
    | 7, _ => s282
    | 8, _ => s283
    | 9, _ => s284
    | 10, _ => s285
    | 11, _ => s286
    | 12, _ => s287
    | 13, _ => s288
    | 14, _ => s289
    | 15, _ => s290
    | 16, _ => s291
    | 17, _ => s292
    | 18, _ => s293
    | j+19, h => absurd h (by omega))
theorem s316 : all 27 26 0 (good 200 cert) = true :=
  all_split 26 26 0 _ (by omega)
  (fun h => absurd h (by decide))
  s294
  (fun k h => match k, h with
    | 0, _ => s295
    | 1, _ => s296
    | 2, _ => s297
    | 3, _ => s298
    | 4, _ => s299
    | 5, _ => s300
    | 6, _ => s301
    | 7, _ => s302
    | 8, _ => s303
    | 9, _ => s304
    | 10, _ => s305
    | 11, _ => s306
    | 12, _ => s307
    | 13, _ => s308
    | 14, _ => s309
    | 15, _ => s310
    | 16, _ => s311
    | 17, _ => s312
    | 18, _ => s313
    | 19, _ => s314
    | 20, _ => s315
    | j+21, h => absurd h (by omega))

theorem checked (n : Nat) (h : n ≤ 26) : checkLen 200 cert 26 n = true :=
  match n, h with
  | 0, _ => s0
  | 1, _ => s1
  | 2, _ => s2
  | 3, _ => s3
  | 4, _ => s4
  | 5, _ => s5
  | 6, _ => s6
  | 7, _ => s7
  | 8, _ => s8
  | 9, _ => s9
  | 10, _ => s10
  | 11, _ => s11
  | 12, _ => s12
  | 13, _ => s13
  | 14, _ => s14
  | 15, _ => s15
  | 16, _ => s16
  | 17, _ => s17
  | 18, _ => s18
  | 19, _ => s19
  | 20, _ => s36
  | 21, _ => s54
  | 22, _ => s89
  | 23, _ => s126
  | 24, _ => s181
  | 25, _ => s239
  | 26, _ => s316
  | k+27, h => absurd h (by omega)

/-- Every closed program of at most 26 bits: the verdict is exactly existence of a beta-normal form. -/
theorem closed (t : Term) (hc : fvb t = 0) (h : size t ≤ 26) : diverges 200 t = false ↔ WN t :=
  verdict 200 26 cert (fun _ h => Tree.sound table table_ok _ _ h) checked t (by omega)

#print axioms closed

end BLC.Bound26
