import Bounds.B32.L0
import Bounds.B32.L1
import Bounds.B32.L2
import Bounds.B32.L3
import Bounds.B32.L4
import Bounds.B32.L5
import Bounds.B32.L6
import Bounds.B32.L7
import Bounds.B32.L8
import Bounds.B32.L9
import Bounds.B32.L10
import Bounds.B32.L11
import Bounds.B32.L12
import Bounds.B32.L13
import Bounds.B32.L14
import Bounds.B32.L15
import Bounds.B32.L16
import Bounds.B32.L17
import Bounds.B32.L18
import Bounds.B32.L19
import Bounds.B32.L20
import Bounds.B32.L21
import Bounds.B32.L22
import Bounds.B32.L23
import Bounds.B32.L24
import Bounds.B32.L25
import Bounds.B32.L26
import Bounds.B32.L27
import Bounds.B32.L28
import Bounds.B32.L29
import Bounds.B32.L30
import Bounds.B32.L31
import Bounds.B32.L32
import Bounds.B32.L33
import Bounds.B32.L34
import Bounds.B32.L35
import Bounds.B32.L36
import Bounds.B32.L37
import Bounds.B32.L38
import Bounds.B32.L39
import Bounds.B32.L40
import Bounds.B32.L41
import Bounds.B32.L42
import Bounds.B32.L43
import Bounds.B32.L44
import Bounds.B32.L45
import Bounds.B32.L46
import Bounds.B32.L47
import Bounds.B32.L48
import Bounds.B32.L49
import Bounds.B32.L50
import Bounds.B32.L51
namespace BLC.Bound32
open Term
set_option maxRecDepth 100000
theorem s34 : all 20 19 6 (good 500 cert) = true :=
  all_split 19 19 6 _ (by omega)
  (fun h => absurd h (by decide))
  s19
  (fun k h => match k, h with
    | 0, _ => s20
    | 1, _ => s21
    | 2, _ => s22
    | 3, _ => s23
    | 4, _ => s24
    | 5, _ => s25
    | 6, _ => s26
    | 7, _ => s27
    | 8, _ => s28
    | 9, _ => s29
    | 10, _ => s30
    | 11, _ => s31
    | 12, _ => s32
    | 13, _ => s33
    | j+14, h => absurd h (by omega))
theorem s51 : all 21 20 6 (good 500 cert) = true :=
  all_split 20 20 6 _ (by omega)
  (fun h => absurd h (by decide))
  s35
  (fun k h => match k, h with
    | 0, _ => s36
    | 1, _ => s37
    | 2, _ => s38
    | 3, _ => s39
    | 4, _ => s40
    | 5, _ => s41
    | 6, _ => s42
    | 7, _ => s43
    | 8, _ => s44
    | 9, _ => s45
    | 10, _ => s46
    | 11, _ => s47
    | 12, _ => s48
    | 13, _ => s49
    | 14, _ => s50
    | j+15, h => absurd h (by omega))
theorem s67 : all 21 19 6 (pl (good 500 cert)) = true :=
  all_split 20 19 6 _ (by omega)
  (fun h => absurd h (by decide))
  s52
  (fun k h => match k, h with
    | 0, _ => s53
    | 1, _ => s54
    | 2, _ => s55
    | 3, _ => s56
    | 4, _ => s57
    | 5, _ => s58
    | 6, _ => s59
    | 7, _ => s60
    | 8, _ => s61
    | 9, _ => s62
    | 10, _ => s63
    | 11, _ => s64
    | 12, _ => s65
    | 13, _ => s66
    | j+14, h => absurd h (by omega))
theorem s84 : all 22 21 5 (good 500 cert) = true :=
  all_split 21 21 5 _ (by omega)
  (fun h => absurd h (by decide))
  s67
  (fun k h => match k, h with
    | 0, _ => s68
    | 1, _ => s69
    | 2, _ => s70
    | 3, _ => s71
    | 4, _ => s72
    | 5, _ => s73
    | 6, _ => s74
    | 7, _ => s75
    | 8, _ => s76
    | 9, _ => s77
    | 10, _ => s78
    | 11, _ => s79
    | 12, _ => s80
    | 13, _ => s81
    | 14, _ => s82
    | 15, _ => s83
    | j+16, h => absurd h (by omega))
theorem s101 : all 22 20 6 (pl (good 500 cert)) = true :=
  all_split 21 20 6 _ (by omega)
  (fun h => absurd h (by decide))
  s85
  (fun k h => match k, h with
    | 0, _ => s86
    | 1, _ => s87
    | 2, _ => s88
    | 3, _ => s89
    | 4, _ => s90
    | 5, _ => s91
    | 6, _ => s92
    | 7, _ => s93
    | 8, _ => s94
    | 9, _ => s95
    | 10, _ => s96
    | 11, _ => s97
    | 12, _ => s98
    | 13, _ => s99
    | 14, _ => s100
    | j+15, h => absurd h (by omega))
theorem s119 : all 23 22 5 (good 500 cert) = true :=
  all_split 22 22 5 _ (by omega)
  (fun h => absurd h (by decide))
  s101
  (fun k h => match k, h with
    | 0, _ => s102
    | 1, _ => s103
    | 2, _ => s104
    | 3, _ => s105
    | 4, _ => s106
    | 5, _ => s107
    | 6, _ => s108
    | 7, _ => s109
    | 8, _ => s110
    | 9, _ => s111
    | 10, _ => s112
    | 11, _ => s113
    | 12, _ => s114
    | 13, _ => s115
    | 14, _ => s116
    | 15, _ => s117
    | 16, _ => s118
    | j+17, h => absurd h (by omega))
theorem s135 : all 22 19 6 (pl (pl (good 500 cert))) = true :=
  all_split 21 19 6 _ (by omega)
  (fun h => absurd h (by decide))
  s120
  (fun k h => match k, h with
    | 0, _ => s121
    | 1, _ => s122
    | 2, _ => s123
    | 3, _ => s124
    | 4, _ => s125
    | 5, _ => s126
    | 6, _ => s127
    | 7, _ => s128
    | 8, _ => s129
    | 9, _ => s130
    | 10, _ => s131
    | 11, _ => s132
    | 12, _ => s133
    | 13, _ => s134
    | j+14, h => absurd h (by omega))
theorem s152 : all 23 21 5 (pl (good 500 cert)) = true :=
  all_split 22 21 5 _ (by omega)
  (fun h => absurd h (by decide))
  s135
  (fun k h => match k, h with
    | 0, _ => s136
    | 1, _ => s137
    | 2, _ => s138
    | 3, _ => s139
    | 4, _ => s140
    | 5, _ => s141
    | 6, _ => s142
    | 7, _ => s143
    | 8, _ => s144
    | 9, _ => s145
    | 10, _ => s146
    | 11, _ => s147
    | 12, _ => s148
    | 13, _ => s149
    | 14, _ => s150
    | 15, _ => s151
    | j+16, h => absurd h (by omega))
theorem s171 : all 24 23 4 (good 500 cert) = true :=
  all_split 23 23 4 _ (by omega)
  (fun h => absurd h (by decide))
  s152
  (fun k h => match k, h with
    | 0, _ => s153
    | 1, _ => s154
    | 2, _ => s155
    | 3, _ => s156
    | 4, _ => s157
    | 5, _ => s158
    | 6, _ => s159
    | 7, _ => s160
    | 8, _ => s161
    | 9, _ => s162
    | 10, _ => s163
    | 11, _ => s164
    | 12, _ => s165
    | 13, _ => s166
    | 14, _ => s167
    | 15, _ => s168
    | 16, _ => s169
    | 17, _ => s170
    | j+18, h => absurd h (by omega))
theorem s188 : all 23 20 6 (pl (pl (good 500 cert))) = true :=
  all_split 22 20 6 _ (by omega)
  (fun h => absurd h (by decide))
  s172
  (fun k h => match k, h with
    | 0, _ => s173
    | 1, _ => s174
    | 2, _ => s175
    | 3, _ => s176
    | 4, _ => s177
    | 5, _ => s178
    | 6, _ => s179
    | 7, _ => s180
    | 8, _ => s181
    | 9, _ => s182
    | 10, _ => s183
    | 11, _ => s184
    | 12, _ => s185
    | 13, _ => s186
    | 14, _ => s187
    | j+15, h => absurd h (by omega))
theorem s206 : all 24 22 5 (pl (good 500 cert)) = true :=
  all_split 23 22 5 _ (by omega)
  (fun h => absurd h (by decide))
  s188
  (fun k h => match k, h with
    | 0, _ => s189
    | 1, _ => s190
    | 2, _ => s191
    | 3, _ => s192
    | 4, _ => s193
    | 5, _ => s194
    | 6, _ => s195
    | 7, _ => s196
    | 8, _ => s197
    | 9, _ => s198
    | 10, _ => s199
    | 11, _ => s200
    | 12, _ => s201
    | 13, _ => s202
    | 14, _ => s203
    | 15, _ => s204
    | 16, _ => s205
    | j+17, h => absurd h (by omega))
theorem s211 : all 24 4 4 (pf 24 18 4 (good 500 cert)) = true :=
  all_split 23 4 4 _ (by omega)
  (fun _ => (of_pf s209))
  s210
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s239 : all 24 18 4 (pf 24 4 4 (good 500 cert)) = true :=
  all_split 23 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s225
  (fun k h => match k, h with
    | 0, _ => s226
    | 1, _ => s227
    | 2, _ => s228
    | 3, _ => s229
    | 4, _ => s230
    | 5, _ => s231
    | 6, _ => s232
    | 7, _ => s233
    | 8, _ => s234
    | 9, _ => s235
    | 10, _ => s236
    | 11, _ => s237
    | 12, _ => s238
    | j+13, h => absurd h (by omega))
theorem s257 : all 24 20 4 (pf 24 2 4 (good 500 cert)) = true :=
  all_split 23 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s241
  (fun k h => match k, h with
    | 0, _ => s242
    | 1, _ => s243
    | 2, _ => s244
    | 3, _ => s245
    | 4, _ => s246
    | 5, _ => s247
    | 6, _ => s248
    | 7, _ => s249
    | 8, _ => s250
    | 9, _ => s251
    | 10, _ => s252
    | 11, _ => s253
    | 12, _ => s254
    | 13, _ => s255
    | 14, _ => s256
    | j+15, h => absurd h (by omega))
theorem s258 : all 25 24 4 (good 500 cert) = true :=
  all_split 24 24 4 _ (by omega)
  (fun h => absurd h (by decide))
  s206
  (fun k h => match k, h with
    | 0, _ => s207
    | 1, _ => s208
    | 2, _ => s211
    | 3, _ => s212
    | 4, _ => s213
    | 5, _ => s214
    | 6, _ => s215
    | 7, _ => s216
    | 8, _ => s217
    | 9, _ => s218
    | 10, _ => s219
    | 11, _ => s220
    | 12, _ => s221
    | 13, _ => s222
    | 14, _ => s223
    | 15, _ => s224
    | 16, _ => s239
    | 17, _ => s240
    | 18, _ => s257
    | j+19, h => absurd h (by omega))
theorem s274 : all 23 19 6 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 22 19 6 _ (by omega)
  (fun h => absurd h (by decide))
  s259
  (fun k h => match k, h with
    | 0, _ => s260
    | 1, _ => s261
    | 2, _ => s262
    | 3, _ => s263
    | 4, _ => s264
    | 5, _ => s265
    | 6, _ => s266
    | 7, _ => s267
    | 8, _ => s268
    | 9, _ => s269
    | 10, _ => s270
    | 11, _ => s271
    | 12, _ => s272
    | 13, _ => s273
    | j+14, h => absurd h (by omega))
theorem s291 : all 24 21 5 (pl (pl (good 500 cert))) = true :=
  all_split 23 21 5 _ (by omega)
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
    | j+16, h => absurd h (by omega))
theorem s310 : all 25 23 4 (pl (good 500 cert)) = true :=
  all_split 24 23 4 _ (by omega)
  (fun h => absurd h (by decide))
  s291
  (fun k h => match k, h with
    | 0, _ => s292
    | 1, _ => s293
    | 2, _ => s294
    | 3, _ => s295
    | 4, _ => s296
    | 5, _ => s297
    | 6, _ => s298
    | 7, _ => s299
    | 8, _ => s300
    | 9, _ => s301
    | 10, _ => s302
    | 11, _ => s303
    | 12, _ => s304
    | 13, _ => s305
    | 14, _ => s306
    | 15, _ => s307
    | 16, _ => s308
    | 17, _ => s309
    | j+18, h => absurd h (by omega))
theorem s315 : all 25 4 3 (pf 25 19 3 (good 500 cert)) = true :=
  all_split 24 4 3 _ (by omega)
  (fun _ => (of_pf s313))
  s314
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s345 : all 25 19 3 (pf 25 4 3 (good 500 cert)) = true :=
  all_split 24 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s330
  (fun k h => match k, h with
    | 0, _ => s331
    | 1, _ => s332
    | 2, _ => s333
    | 3, _ => s334
    | 4, _ => s335
    | 5, _ => s336
    | 6, _ => s337
    | 7, _ => s338
    | 8, _ => s339
    | 9, _ => s340
    | 10, _ => s341
    | 11, _ => s342
    | 12, _ => s343
    | 13, _ => s344
    | j+14, h => absurd h (by omega))
theorem s362 : all 25 20 3 (pf 25 3 3 (good 500 cert)) = true :=
  all_split 24 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s346
  (fun k h => match k, h with
    | 0, _ => s347
    | 1, _ => s348
    | 2, _ => s349
    | 3, _ => s350
    | 4, _ => s351
    | 5, _ => s352
    | 6, _ => s353
    | 7, _ => s354
    | 8, _ => s355
    | 9, _ => s356
    | 10, _ => s357
    | 11, _ => s358
    | 12, _ => s359
    | 13, _ => s360
    | 14, _ => s361
    | j+15, h => absurd h (by omega))
theorem s380 : all 25 21 3 (pf 25 2 3 (good 500 cert)) = true :=
  all_split 24 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s363
  (fun k h => match k, h with
    | 0, _ => s364
    | 1, _ => s365
    | 2, _ => s366
    | 3, _ => s367
    | 4, _ => s368
    | 5, _ => s369
    | 6, _ => s370
    | 7, _ => s371
    | 8, _ => s372
    | 9, _ => s373
    | 10, _ => s374
    | 11, _ => s375
    | 12, _ => s376
    | 13, _ => s377
    | 14, _ => s378
    | 15, _ => s379
    | j+16, h => absurd h (by omega))
theorem s381 : all 26 25 3 (good 500 cert) = true :=
  all_split 25 25 3 _ (by omega)
  (fun h => absurd h (by decide))
  s310
  (fun k h => match k, h with
    | 0, _ => s311
    | 1, _ => s312
    | 2, _ => s315
    | 3, _ => s316
    | 4, _ => s317
    | 5, _ => s318
    | 6, _ => s319
    | 7, _ => s320
    | 8, _ => s321
    | 9, _ => s322
    | 10, _ => s323
    | 11, _ => s324
    | 12, _ => s325
    | 13, _ => s326
    | 14, _ => s327
    | 15, _ => s328
    | 16, _ => s329
    | 17, _ => s345
    | 18, _ => s362
    | 19, _ => s380
    | j+20, h => absurd h (by omega))
theorem s398 : all 24 20 6 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 23 20 6 _ (by omega)
  (fun h => absurd h (by decide))
  s382
  (fun k h => match k, h with
    | 0, _ => s383
    | 1, _ => s384
    | 2, _ => s385
    | 3, _ => s386
    | 4, _ => s387
    | 5, _ => s388
    | 6, _ => s389
    | 7, _ => s390
    | 8, _ => s391
    | 9, _ => s392
    | 10, _ => s393
    | 11, _ => s394
    | 12, _ => s395
    | 13, _ => s396
    | 14, _ => s397
    | j+15, h => absurd h (by omega))
theorem s416 : all 25 22 5 (pl (pl (good 500 cert))) = true :=
  all_split 24 22 5 _ (by omega)
  (fun h => absurd h (by decide))
  s398
  (fun k h => match k, h with
    | 0, _ => s399
    | 1, _ => s400
    | 2, _ => s401
    | 3, _ => s402
    | 4, _ => s403
    | 5, _ => s404
    | 6, _ => s405
    | 7, _ => s406
    | 8, _ => s407
    | 9, _ => s408
    | 10, _ => s409
    | 11, _ => s410
    | 12, _ => s411
    | 13, _ => s412
    | 14, _ => s413
    | 15, _ => s414
    | 16, _ => s415
    | j+17, h => absurd h (by omega))
theorem s421 : all 25 4 4 (pf 25 18 4 (pl (good 500 cert))) = true :=
  all_split 24 4 4 _ (by omega)
  (fun _ => (of_pf s419))
  s420
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s449 : all 25 18 4 (pf 25 4 4 (pl (good 500 cert))) = true :=
  all_split 24 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s435
  (fun k h => match k, h with
    | 0, _ => s436
    | 1, _ => s437
    | 2, _ => s438
    | 3, _ => s439
    | 4, _ => s440
    | 5, _ => s441
    | 6, _ => s442
    | 7, _ => s443
    | 8, _ => s444
    | 9, _ => s445
    | 10, _ => s446
    | 11, _ => s447
    | 12, _ => s448
    | j+13, h => absurd h (by omega))
theorem s467 : all 25 20 4 (pf 25 2 4 (pl (good 500 cert))) = true :=
  all_split 24 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s451
  (fun k h => match k, h with
    | 0, _ => s452
    | 1, _ => s453
    | 2, _ => s454
    | 3, _ => s455
    | 4, _ => s456
    | 5, _ => s457
    | 6, _ => s458
    | 7, _ => s459
    | 8, _ => s460
    | 9, _ => s461
    | 10, _ => s462
    | 11, _ => s463
    | 12, _ => s464
    | 13, _ => s465
    | 14, _ => s466
    | j+15, h => absurd h (by omega))
theorem s468 : all 26 24 4 (pl (good 500 cert)) = true :=
  all_split 25 24 4 _ (by omega)
  (fun h => absurd h (by decide))
  s416
  (fun k h => match k, h with
    | 0, _ => s417
    | 1, _ => s418
    | 2, _ => s421
    | 3, _ => s422
    | 4, _ => s423
    | 5, _ => s424
    | 6, _ => s425
    | 7, _ => s426
    | 8, _ => s427
    | 9, _ => s428
    | 10, _ => s429
    | 11, _ => s430
    | 12, _ => s431
    | 13, _ => s432
    | 14, _ => s433
    | 15, _ => s434
    | 16, _ => s449
    | 17, _ => s450
    | 18, _ => s467
    | j+19, h => absurd h (by omega))
theorem s487 : all 26 20 3 (pa (.var 2) (good 500 cert)) = true :=
  all_split 25 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s471
  (fun k h => match k, h with
    | 0, _ => s472
    | 1, _ => s473
    | 2, _ => s474
    | 3, _ => s475
    | 4, _ => s476
    | 5, _ => s477
    | 6, _ => s478
    | 7, _ => s479
    | 8, _ => s480
    | 9, _ => s481
    | 10, _ => s482
    | 11, _ => s483
    | 12, _ => s484
    | 13, _ => s485
    | 14, _ => s486
    | j+15, h => absurd h (by omega))
theorem s489 : all 26 4 3 (pf 26 20 3 (good 500 cert)) = true :=
  all_split 25 4 3 _ (by omega)
  (fun _ => (of_pf s487))
  s488
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s493 : all 26 6 3 (pf 26 18 3 (good 500 cert)) = true :=
  all_split 25 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s491
  (fun k h => match k, h with
    | 0, _ => s492
    | j+1, h => absurd h (by omega))
theorem s499 : all 26 8 3 (pf 26 16 3 (good 500 cert)) = true :=
  all_split 25 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s495
  (fun k h => match k, h with
    | 0, _ => s496
    | 1, _ => s497
    | 2, _ => s498
    | j+3, h => absurd h (by omega))
theorem s519 : all 26 16 3 (pf 26 8 3 (good 500 cert)) = true :=
  all_split 25 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s507
  (fun k h => match k, h with
    | 0, _ => s508
    | 1, _ => s509
    | 2, _ => s510
    | 3, _ => s511
    | 4, _ => s512
    | 5, _ => s513
    | 6, _ => s514
    | 7, _ => s515
    | 8, _ => s516
    | 9, _ => s517
    | 10, _ => s518
    | j+11, h => absurd h (by omega))
theorem s535 : all 26 18 3 (pf 26 6 3 (good 500 cert)) = true :=
  all_split 25 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s521
  (fun k h => match k, h with
    | 0, _ => s522
    | 1, _ => s523
    | 2, _ => s524
    | 3, _ => s525
    | 4, _ => s526
    | 5, _ => s527
    | 6, _ => s528
    | 7, _ => s529
    | 8, _ => s530
    | 9, _ => s531
    | 10, _ => s532
    | 11, _ => s533
    | 12, _ => s534
    | j+13, h => absurd h (by omega))
theorem s551 : all 25 18 4 (pl (pf 26 4 3 (good 500 cert))) = true :=
  all_split 24 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s537
  (fun k h => match k, h with
    | 0, _ => s538
    | 1, _ => s539
    | 2, _ => s540
    | 3, _ => s541
    | 4, _ => s542
    | 5, _ => s543
    | 6, _ => s544
    | 7, _ => s545
    | 8, _ => s546
    | 9, _ => s547
    | 10, _ => s548
    | 11, _ => s549
    | 12, _ => s550
    | j+13, h => absurd h (by omega))
theorem s567 : all 26 20 3 (pf 26 4 3 (good 500 cert)) = true :=
  all_split 25 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s551
  (fun k h => match k, h with
    | 0, _ => s552
    | 1, _ => s553
    | 2, _ => s554
    | 3, _ => s555
    | 4, _ => s556
    | 5, _ => s557
    | 6, _ => s558
    | 7, _ => s559
    | 8, _ => s560
    | 9, _ => s561
    | 10, _ => s562
    | 11, _ => s563
    | 12, _ => s564
    | 13, _ => s565
    | 14, _ => s566
    | j+15, h => absurd h (by omega))
theorem s585 : all 26 21 3 (pf 26 3 3 (good 500 cert)) = true :=
  all_split 25 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s568
  (fun k h => match k, h with
    | 0, _ => s569
    | 1, _ => s570
    | 2, _ => s571
    | 3, _ => s572
    | 4, _ => s573
    | 5, _ => s574
    | 6, _ => s575
    | 7, _ => s576
    | 8, _ => s577
    | 9, _ => s578
    | 10, _ => s579
    | 11, _ => s580
    | 12, _ => s581
    | 13, _ => s582
    | 14, _ => s583
    | 15, _ => s584
    | j+16, h => absurd h (by omega))
theorem s602 : all 25 20 4 (pl (pf 26 2 3 (good 500 cert))) = true :=
  all_split 24 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s586
  (fun k h => match k, h with
    | 0, _ => s587
    | 1, _ => s588
    | 2, _ => s589
    | 3, _ => s590
    | 4, _ => s591
    | 5, _ => s592
    | 6, _ => s593
    | 7, _ => s594
    | 8, _ => s595
    | 9, _ => s596
    | 10, _ => s597
    | 11, _ => s598
    | 12, _ => s599
    | 13, _ => s600
    | 14, _ => s601
    | j+15, h => absurd h (by omega))
theorem s620 : all 26 22 3 (pf 26 2 3 (good 500 cert)) = true :=
  all_split 25 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s602
  (fun k h => match k, h with
    | 0, _ => s603
    | 1, _ => s604
    | 2, _ => s605
    | 3, _ => s606
    | 4, _ => s607
    | 5, _ => s608
    | 6, _ => s609
    | 7, _ => s610
    | 8, _ => s611
    | 9, _ => s612
    | 10, _ => s613
    | 11, _ => s614
    | 12, _ => s615
    | 13, _ => s616
    | 14, _ => s617
    | 15, _ => s618
    | 16, _ => s619
    | j+17, h => absurd h (by omega))
theorem s621 : all 27 26 3 (good 500 cert) = true :=
  all_split 26 26 3 _ (by omega)
  (fun h => absurd h (by decide))
  s468
  (fun k h => match k, h with
    | 0, _ => s469
    | 1, _ => s470
    | 2, _ => s489
    | 3, _ => s490
    | 4, _ => s493
    | 5, _ => s494
    | 6, _ => s499
    | 7, _ => s500
    | 8, _ => s501
    | 9, _ => s502
    | 10, _ => s503
    | 11, _ => s504
    | 12, _ => s505
    | 13, _ => s506
    | 14, _ => s519
    | 15, _ => s520
    | 16, _ => s535
    | 17, _ => s536
    | 18, _ => s567
    | 19, _ => s585
    | 20, _ => s620
    | j+21, h => absurd h (by omega))
theorem s637 : all 24 19 6 (pl (pl (pl (pl (good 500 cert))))) = true :=
  all_split 23 19 6 _ (by omega)
  (fun h => absurd h (by decide))
  s622
  (fun k h => match k, h with
    | 0, _ => s623
    | 1, _ => s624
    | 2, _ => s625
    | 3, _ => s626
    | 4, _ => s627
    | 5, _ => s628
    | 6, _ => s629
    | 7, _ => s630
    | 8, _ => s631
    | 9, _ => s632
    | 10, _ => s633
    | 11, _ => s634
    | 12, _ => s635
    | 13, _ => s636
    | j+14, h => absurd h (by omega))
theorem s654 : all 25 21 5 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 24 21 5 _ (by omega)
  (fun h => absurd h (by decide))
  s637
  (fun k h => match k, h with
    | 0, _ => s638
    | 1, _ => s639
    | 2, _ => s640
    | 3, _ => s641
    | 4, _ => s642
    | 5, _ => s643
    | 6, _ => s644
    | 7, _ => s645
    | 8, _ => s646
    | 9, _ => s647
    | 10, _ => s648
    | 11, _ => s649
    | 12, _ => s650
    | 13, _ => s651
    | 14, _ => s652
    | 15, _ => s653
    | j+16, h => absurd h (by omega))
theorem s673 : all 26 23 4 (pl (pl (good 500 cert))) = true :=
  all_split 25 23 4 _ (by omega)
  (fun h => absurd h (by decide))
  s654
  (fun k h => match k, h with
    | 0, _ => s655
    | 1, _ => s656
    | 2, _ => s657
    | 3, _ => s658
    | 4, _ => s659
    | 5, _ => s660
    | 6, _ => s661
    | 7, _ => s662
    | 8, _ => s663
    | 9, _ => s664
    | 10, _ => s665
    | 11, _ => s666
    | 12, _ => s667
    | 13, _ => s668
    | 14, _ => s669
    | 15, _ => s670
    | 16, _ => s671
    | 17, _ => s672
    | j+18, h => absurd h (by omega))
theorem s678 : all 26 4 3 (pf 26 19 3 (pl (good 500 cert))) = true :=
  all_split 25 4 3 _ (by omega)
  (fun _ => (of_pf s676))
  s677
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s708 : all 26 19 3 (pf 26 4 3 (pl (good 500 cert))) = true :=
  all_split 25 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s693
  (fun k h => match k, h with
    | 0, _ => s694
    | 1, _ => s695
    | 2, _ => s696
    | 3, _ => s697
    | 4, _ => s698
    | 5, _ => s699
    | 6, _ => s700
    | 7, _ => s701
    | 8, _ => s702
    | 9, _ => s703
    | 10, _ => s704
    | 11, _ => s705
    | 12, _ => s706
    | 13, _ => s707
    | j+14, h => absurd h (by omega))
theorem s725 : all 26 20 3 (pf 26 3 3 (pl (good 500 cert))) = true :=
  all_split 25 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s709
  (fun k h => match k, h with
    | 0, _ => s710
    | 1, _ => s711
    | 2, _ => s712
    | 3, _ => s713
    | 4, _ => s714
    | 5, _ => s715
    | 6, _ => s716
    | 7, _ => s717
    | 8, _ => s718
    | 9, _ => s719
    | 10, _ => s720
    | 11, _ => s721
    | 12, _ => s722
    | 13, _ => s723
    | 14, _ => s724
    | j+15, h => absurd h (by omega))
theorem s743 : all 26 21 3 (pf 26 2 3 (pl (good 500 cert))) = true :=
  all_split 25 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s726
  (fun k h => match k, h with
    | 0, _ => s727
    | 1, _ => s728
    | 2, _ => s729
    | 3, _ => s730
    | 4, _ => s731
    | 5, _ => s732
    | 6, _ => s733
    | 7, _ => s734
    | 8, _ => s735
    | 9, _ => s736
    | 10, _ => s737
    | 11, _ => s738
    | 12, _ => s739
    | 13, _ => s740
    | 14, _ => s741
    | 15, _ => s742
    | j+16, h => absurd h (by omega))
theorem s744 : all 27 25 3 (pl (good 500 cert)) = true :=
  all_split 26 25 3 _ (by omega)
  (fun h => absurd h (by decide))
  s673
  (fun k h => match k, h with
    | 0, _ => s674
    | 1, _ => s675
    | 2, _ => s678
    | 3, _ => s679
    | 4, _ => s680
    | 5, _ => s681
    | 6, _ => s682
    | 7, _ => s683
    | 8, _ => s684
    | 9, _ => s685
    | 10, _ => s686
    | 11, _ => s687
    | 12, _ => s688
    | 13, _ => s689
    | 14, _ => s690
    | 15, _ => s691
    | 16, _ => s692
    | 17, _ => s708
    | 18, _ => s725
    | 19, _ => s743
    | j+20, h => absurd h (by omega))
theorem s748 : all 27 4 2 (pf 27 21 2 (good 500 cert)) = true :=
  all_split 26 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s747
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s750 : all 27 5 2 (pf 27 20 2 (good 500 cert)) = true :=
  all_split 26 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s749
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s753 : all 26 4 3 (pl (pf 27 19 2 (good 500 cert))) = true :=
  all_split 25 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s751)))
  s752
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s755 : all 27 6 2 (pf 27 19 2 (good 500 cert)) = true :=
  all_split 26 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s753
  (fun k h => match k, h with
    | 0, _ => s754
    | j+1, h => absurd h (by omega))
theorem s761 : all 27 8 2 (pf 27 17 2 (good 500 cert)) = true :=
  all_split 26 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s757
  (fun k h => match k, h with
    | 0, _ => s758
    | 1, _ => s759
    | 2, _ => s760
    | j+3, h => absurd h (by omega))
theorem s783 : all 27 17 2 (pf 27 8 2 (good 500 cert)) = true :=
  all_split 26 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s770
  (fun k h => match k, h with
    | 0, _ => s771
    | 1, _ => s772
    | 2, _ => s773
    | 3, _ => s774
    | 4, _ => s775
    | 5, _ => s776
    | 6, _ => s777
    | 7, _ => s778
    | 8, _ => s779
    | 9, _ => s780
    | 10, _ => s781
    | 11, _ => s782
    | j+12, h => absurd h (by omega))
theorem s800 : all 27 19 2 (pf 27 6 2 (good 500 cert)) = true :=
  all_split 26 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s785
  (fun k h => match k, h with
    | 0, _ => s786
    | 1, _ => s787
    | 2, _ => s788
    | 3, _ => s789
    | 4, _ => s790
    | 5, _ => s791
    | 6, _ => s792
    | 7, _ => s793
    | 8, _ => s794
    | 9, _ => s795
    | 10, _ => s796
    | 11, _ => s797
    | 12, _ => s798
    | 13, _ => s799
    | j+14, h => absurd h (by omega))
theorem s817 : all 27 20 2 (pf 27 5 2 (good 500 cert)) = true :=
  all_split 26 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s801
  (fun k h => match k, h with
    | 0, _ => s802
    | 1, _ => s803
    | 2, _ => s804
    | 3, _ => s805
    | 4, _ => s806
    | 5, _ => s807
    | 6, _ => s808
    | 7, _ => s809
    | 8, _ => s810
    | 9, _ => s811
    | 10, _ => s812
    | 11, _ => s813
    | 12, _ => s814
    | 13, _ => s815
    | 14, _ => s816
    | j+15, h => absurd h (by omega))
theorem s835 : all 27 21 2 (pf 27 4 2 (good 500 cert)) = true :=
  all_split 26 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s818
  (fun k h => match k, h with
    | 0, _ => s819
    | 1, _ => s820
    | 2, _ => s821
    | 3, _ => s822
    | 4, _ => s823
    | 5, _ => s824
    | 6, _ => s825
    | 7, _ => s826
    | 8, _ => s827
    | 9, _ => s828
    | 10, _ => s829
    | 11, _ => s830
    | 12, _ => s831
    | 13, _ => s832
    | 14, _ => s833
    | 15, _ => s834
    | j+16, h => absurd h (by omega))
theorem s852 : all 26 20 3 (pl (pf 27 3 2 (good 500 cert))) = true :=
  all_split 25 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s836
  (fun k h => match k, h with
    | 0, _ => s837
    | 1, _ => s838
    | 2, _ => s839
    | 3, _ => s840
    | 4, _ => s841
    | 5, _ => s842
    | 6, _ => s843
    | 7, _ => s844
    | 8, _ => s845
    | 9, _ => s846
    | 10, _ => s847
    | 11, _ => s848
    | 12, _ => s849
    | 13, _ => s850
    | 14, _ => s851
    | j+15, h => absurd h (by omega))
theorem s870 : all 27 22 2 (pf 27 3 2 (good 500 cert)) = true :=
  all_split 26 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s852
  (fun k h => match k, h with
    | 0, _ => s853
    | 1, _ => s854
    | 2, _ => s855
    | 3, _ => s856
    | 4, _ => s857
    | 5, _ => s858
    | 6, _ => s859
    | 7, _ => s860
    | 8, _ => s861
    | 9, _ => s862
    | 10, _ => s863
    | 11, _ => s864
    | 12, _ => s865
    | 13, _ => s866
    | 14, _ => s867
    | 15, _ => s868
    | 16, _ => s869
    | j+17, h => absurd h (by omega))
theorem s888 : all 26 21 3 (pl (pf 27 2 2 (good 500 cert))) = true :=
  all_split 25 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s871
  (fun k h => match k, h with
    | 0, _ => s872
    | 1, _ => s873
    | 2, _ => s874
    | 3, _ => s875
    | 4, _ => s876
    | 5, _ => s877
    | 6, _ => s878
    | 7, _ => s879
    | 8, _ => s880
    | 9, _ => s881
    | 10, _ => s882
    | 11, _ => s883
    | 12, _ => s884
    | 13, _ => s885
    | 14, _ => s886
    | 15, _ => s887
    | j+16, h => absurd h (by omega))
theorem s907 : all 27 23 2 (pf 27 2 2 (good 500 cert)) = true :=
  all_split 26 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s888
  (fun k h => match k, h with
    | 0, _ => s889
    | 1, _ => s890
    | 2, _ => s891
    | 3, _ => s892
    | 4, _ => s893
    | 5, _ => s894
    | 6, _ => s895
    | 7, _ => s896
    | 8, _ => s897
    | 9, _ => s898
    | 10, _ => s899
    | 11, _ => s900
    | 12, _ => s901
    | 13, _ => s902
    | 14, _ => s903
    | 15, _ => s904
    | 16, _ => s905
    | 17, _ => s906
    | j+18, h => absurd h (by omega))
theorem s908 : all 28 27 2 (good 500 cert) = true :=
  all_split 27 27 2 _ (by omega)
  (fun h => absurd h (by decide))
  s744
  (fun k h => match k, h with
    | 0, _ => s745
    | 1, _ => s746
    | 2, _ => s748
    | 3, _ => s750
    | 4, _ => s755
    | 5, _ => s756
    | 6, _ => s761
    | 7, _ => s762
    | 8, _ => s763
    | 9, _ => s764
    | 10, _ => s765
    | 11, _ => s766
    | 12, _ => s767
    | 13, _ => s768
    | 14, _ => s769
    | 15, _ => s783
    | 16, _ => s784
    | 17, _ => s800
    | 18, _ => s817
    | 19, _ => s835
    | 20, _ => s870
    | 21, _ => s907
    | j+22, h => absurd h (by omega))
theorem s925 : all 25 20 6 (pl (pl (pl (pl (good 500 cert))))) = true :=
  all_split 24 20 6 _ (by omega)
  (fun h => absurd h (by decide))
  s909
  (fun k h => match k, h with
    | 0, _ => s910
    | 1, _ => s911
    | 2, _ => s912
    | 3, _ => s913
    | 4, _ => s914
    | 5, _ => s915
    | 6, _ => s916
    | 7, _ => s917
    | 8, _ => s918
    | 9, _ => s919
    | 10, _ => s920
    | 11, _ => s921
    | 12, _ => s922
    | 13, _ => s923
    | 14, _ => s924
    | j+15, h => absurd h (by omega))
theorem s943 : all 26 22 5 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 25 22 5 _ (by omega)
  (fun h => absurd h (by decide))
  s925
  (fun k h => match k, h with
    | 0, _ => s926
    | 1, _ => s927
    | 2, _ => s928
    | 3, _ => s929
    | 4, _ => s930
    | 5, _ => s931
    | 6, _ => s932
    | 7, _ => s933
    | 8, _ => s934
    | 9, _ => s935
    | 10, _ => s936
    | 11, _ => s937
    | 12, _ => s938
    | 13, _ => s939
    | 14, _ => s940
    | 15, _ => s941
    | 16, _ => s942
    | j+17, h => absurd h (by omega))
theorem s948 : all 26 4 4 (pf 26 18 4 (pl (pl (good 500 cert)))) = true :=
  all_split 25 4 4 _ (by omega)
  (fun _ => (of_pf s946))
  s947
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s976 : all 26 18 4 (pf 26 4 4 (pl (pl (good 500 cert)))) = true :=
  all_split 25 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s962
  (fun k h => match k, h with
    | 0, _ => s963
    | 1, _ => s964
    | 2, _ => s965
    | 3, _ => s966
    | 4, _ => s967
    | 5, _ => s968
    | 6, _ => s969
    | 7, _ => s970
    | 8, _ => s971
    | 9, _ => s972
    | 10, _ => s973
    | 11, _ => s974
    | 12, _ => s975
    | j+13, h => absurd h (by omega))
theorem s994 : all 26 20 4 (pf 26 2 4 (pl (pl (good 500 cert)))) = true :=
  all_split 25 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s978
  (fun k h => match k, h with
    | 0, _ => s979
    | 1, _ => s980
    | 2, _ => s981
    | 3, _ => s982
    | 4, _ => s983
    | 5, _ => s984
    | 6, _ => s985
    | 7, _ => s986
    | 8, _ => s987
    | 9, _ => s988
    | 10, _ => s989
    | 11, _ => s990
    | 12, _ => s991
    | 13, _ => s992
    | 14, _ => s993
    | j+15, h => absurd h (by omega))
theorem s995 : all 27 24 4 (pl (pl (good 500 cert))) = true :=
  all_split 26 24 4 _ (by omega)
  (fun h => absurd h (by decide))
  s943
  (fun k h => match k, h with
    | 0, _ => s944
    | 1, _ => s945
    | 2, _ => s948
    | 3, _ => s949
    | 4, _ => s950
    | 5, _ => s951
    | 6, _ => s952
    | 7, _ => s953
    | 8, _ => s954
    | 9, _ => s955
    | 10, _ => s956
    | 11, _ => s957
    | 12, _ => s958
    | 13, _ => s959
    | 14, _ => s960
    | 15, _ => s961
    | 16, _ => s976
    | 17, _ => s977
    | 18, _ => s994
    | j+19, h => absurd h (by omega))
theorem s1014 : all 27 20 3 (pa (.var 2) (pl (good 500 cert))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s998
  (fun k h => match k, h with
    | 0, _ => s999
    | 1, _ => s1000
    | 2, _ => s1001
    | 3, _ => s1002
    | 4, _ => s1003
    | 5, _ => s1004
    | 6, _ => s1005
    | 7, _ => s1006
    | 8, _ => s1007
    | 9, _ => s1008
    | 10, _ => s1009
    | 11, _ => s1010
    | 12, _ => s1011
    | 13, _ => s1012
    | 14, _ => s1013
    | j+15, h => absurd h (by omega))
theorem s1016 : all 27 4 3 (pf 27 20 3 (pl (good 500 cert))) = true :=
  all_split 26 4 3 _ (by omega)
  (fun _ => (of_pf s1014))
  s1015
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1020 : all 27 6 3 (pf 27 18 3 (pl (good 500 cert))) = true :=
  all_split 26 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1018
  (fun k h => match k, h with
    | 0, _ => s1019
    | j+1, h => absurd h (by omega))
theorem s1026 : all 27 8 3 (pf 27 16 3 (pl (good 500 cert))) = true :=
  all_split 26 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1022
  (fun k h => match k, h with
    | 0, _ => s1023
    | 1, _ => s1024
    | 2, _ => s1025
    | j+3, h => absurd h (by omega))
theorem s1046 : all 27 16 3 (pf 27 8 3 (pl (good 500 cert))) = true :=
  all_split 26 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1034
  (fun k h => match k, h with
    | 0, _ => s1035
    | 1, _ => s1036
    | 2, _ => s1037
    | 3, _ => s1038
    | 4, _ => s1039
    | 5, _ => s1040
    | 6, _ => s1041
    | 7, _ => s1042
    | 8, _ => s1043
    | 9, _ => s1044
    | 10, _ => s1045
    | j+11, h => absurd h (by omega))
theorem s1062 : all 27 18 3 (pf 27 6 3 (pl (good 500 cert))) = true :=
  all_split 26 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1048
  (fun k h => match k, h with
    | 0, _ => s1049
    | 1, _ => s1050
    | 2, _ => s1051
    | 3, _ => s1052
    | 4, _ => s1053
    | 5, _ => s1054
    | 6, _ => s1055
    | 7, _ => s1056
    | 8, _ => s1057
    | 9, _ => s1058
    | 10, _ => s1059
    | 11, _ => s1060
    | 12, _ => s1061
    | j+13, h => absurd h (by omega))
theorem s1078 : all 26 18 4 (pl (pf 27 4 3 (pl (good 500 cert)))) = true :=
  all_split 25 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1064
  (fun k h => match k, h with
    | 0, _ => s1065
    | 1, _ => s1066
    | 2, _ => s1067
    | 3, _ => s1068
    | 4, _ => s1069
    | 5, _ => s1070
    | 6, _ => s1071
    | 7, _ => s1072
    | 8, _ => s1073
    | 9, _ => s1074
    | 10, _ => s1075
    | 11, _ => s1076
    | 12, _ => s1077
    | j+13, h => absurd h (by omega))
theorem s1094 : all 27 20 3 (pf 27 4 3 (pl (good 500 cert))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1078
  (fun k h => match k, h with
    | 0, _ => s1079
    | 1, _ => s1080
    | 2, _ => s1081
    | 3, _ => s1082
    | 4, _ => s1083
    | 5, _ => s1084
    | 6, _ => s1085
    | 7, _ => s1086
    | 8, _ => s1087
    | 9, _ => s1088
    | 10, _ => s1089
    | 11, _ => s1090
    | 12, _ => s1091
    | 13, _ => s1092
    | 14, _ => s1093
    | j+15, h => absurd h (by omega))
theorem s1112 : all 27 21 3 (pf 27 3 3 (pl (good 500 cert))) = true :=
  all_split 26 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1095
  (fun k h => match k, h with
    | 0, _ => s1096
    | 1, _ => s1097
    | 2, _ => s1098
    | 3, _ => s1099
    | 4, _ => s1100
    | 5, _ => s1101
    | 6, _ => s1102
    | 7, _ => s1103
    | 8, _ => s1104
    | 9, _ => s1105
    | 10, _ => s1106
    | 11, _ => s1107
    | 12, _ => s1108
    | 13, _ => s1109
    | 14, _ => s1110
    | 15, _ => s1111
    | j+16, h => absurd h (by omega))
theorem s1129 : all 26 20 4 (pl (pf 27 2 3 (pl (good 500 cert)))) = true :=
  all_split 25 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1113
  (fun k h => match k, h with
    | 0, _ => s1114
    | 1, _ => s1115
    | 2, _ => s1116
    | 3, _ => s1117
    | 4, _ => s1118
    | 5, _ => s1119
    | 6, _ => s1120
    | 7, _ => s1121
    | 8, _ => s1122
    | 9, _ => s1123
    | 10, _ => s1124
    | 11, _ => s1125
    | 12, _ => s1126
    | 13, _ => s1127
    | 14, _ => s1128
    | j+15, h => absurd h (by omega))
theorem s1147 : all 27 22 3 (pf 27 2 3 (pl (good 500 cert))) = true :=
  all_split 26 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1129
  (fun k h => match k, h with
    | 0, _ => s1130
    | 1, _ => s1131
    | 2, _ => s1132
    | 3, _ => s1133
    | 4, _ => s1134
    | 5, _ => s1135
    | 6, _ => s1136
    | 7, _ => s1137
    | 8, _ => s1138
    | 9, _ => s1139
    | 10, _ => s1140
    | 11, _ => s1141
    | 12, _ => s1142
    | 13, _ => s1143
    | 14, _ => s1144
    | 15, _ => s1145
    | 16, _ => s1146
    | j+17, h => absurd h (by omega))
theorem s1148 : all 28 26 3 (pl (good 500 cert)) = true :=
  all_split 27 26 3 _ (by omega)
  (fun h => absurd h (by decide))
  s995
  (fun k h => match k, h with
    | 0, _ => s996
    | 1, _ => s997
    | 2, _ => s1016
    | 3, _ => s1017
    | 4, _ => s1020
    | 5, _ => s1021
    | 6, _ => s1026
    | 7, _ => s1027
    | 8, _ => s1028
    | 9, _ => s1029
    | 10, _ => s1030
    | 11, _ => s1031
    | 12, _ => s1032
    | 13, _ => s1033
    | 14, _ => s1046
    | 15, _ => s1047
    | 16, _ => s1062
    | 17, _ => s1063
    | 18, _ => s1094
    | 19, _ => s1112
    | 20, _ => s1147
    | j+21, h => absurd h (by omega))
theorem s1152 : all 28 4 2 (pf 28 22 2 (good 500 cert)) = true :=
  all_split 27 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1151
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1154 : all 28 5 2 (pf 28 21 2 (good 500 cert)) = true :=
  all_split 27 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1153
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1171 : all 28 20 2 (pa (.lam (.var 2)) (good 500 cert)) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1155
  (fun k h => match k, h with
    | 0, _ => s1156
    | 1, _ => s1157
    | 2, _ => s1158
    | 3, _ => s1159
    | 4, _ => s1160
    | 5, _ => s1161
    | 6, _ => s1162
    | 7, _ => s1163
    | 8, _ => s1164
    | 9, _ => s1165
    | 10, _ => s1166
    | 11, _ => s1167
    | 12, _ => s1168
    | 13, _ => s1169
    | 14, _ => s1170
    | j+15, h => absurd h (by omega))
theorem s1173 : all 27 4 3 (pl (pf 28 20 2 (good 500 cert))) = true :=
  all_split 26 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s1171)))
  s1172
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1175 : all 28 6 2 (pf 28 20 2 (good 500 cert)) = true :=
  all_split 27 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1173
  (fun k h => match k, h with
    | 0, _ => s1174
    | j+1, h => absurd h (by omega))
theorem s1179 : all 28 7 2 (pf 28 19 2 (good 500 cert)) = true :=
  all_split 27 7 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1176
  (fun k h => match k, h with
    | 0, _ => s1177
    | 1, _ => s1178
    | j+2, h => absurd h (by omega))
theorem s1184 : all 28 8 2 (pf 28 18 2 (good 500 cert)) = true :=
  all_split 27 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1180
  (fun k h => match k, h with
    | 0, _ => s1181
    | 1, _ => s1182
    | 2, _ => s1183
    | j+3, h => absurd h (by omega))
theorem s1190 : all 28 9 2 (pf 28 17 2 (good 500 cert)) = true :=
  all_split 27 9 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1185
  (fun k h => match k, h with
    | 0, _ => s1186
    | 1, _ => s1187
    | 2, _ => s1188
    | 3, _ => s1189
    | j+4, h => absurd h (by omega))
theorem s1197 : all 28 10 2 (pf 28 16 2 (good 500 cert)) = true :=
  all_split 27 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1191
  (fun k h => match k, h with
    | 0, _ => s1192
    | 1, _ => s1193
    | 2, _ => s1194
    | 3, _ => s1195
    | 4, _ => s1196
    | j+5, h => absurd h (by omega))
theorem s1205 : all 28 11 2 (pf 28 15 2 (good 500 cert)) = true :=
  all_split 27 11 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1198
  (fun k h => match k, h with
    | 0, _ => s1199
    | 1, _ => s1200
    | 2, _ => s1201
    | 3, _ => s1202
    | 4, _ => s1203
    | 5, _ => s1204
    | j+6, h => absurd h (by omega))
theorem s1214 : all 28 12 2 (pf 28 14 2 (good 500 cert)) = true :=
  all_split 27 12 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1206
  (fun k h => match k, h with
    | 0, _ => s1207
    | 1, _ => s1208
    | 2, _ => s1209
    | 3, _ => s1210
    | 4, _ => s1211
    | 5, _ => s1212
    | 6, _ => s1213
    | j+7, h => absurd h (by omega))
theorem s1224 : all 28 13 2 (pf 28 13 2 (good 500 cert)) = true :=
  all_split 27 13 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1215
  (fun k h => match k, h with
    | 0, _ => s1216
    | 1, _ => s1217
    | 2, _ => s1218
    | 3, _ => s1219
    | 4, _ => s1220
    | 5, _ => s1221
    | 6, _ => s1222
    | 7, _ => s1223
    | j+8, h => absurd h (by omega))
theorem s1235 : all 28 14 2 (pf 28 12 2 (good 500 cert)) = true :=
  all_split 27 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1225
  (fun k h => match k, h with
    | 0, _ => s1226
    | 1, _ => s1227
    | 2, _ => s1228
    | 3, _ => s1229
    | 4, _ => s1230
    | 5, _ => s1231
    | 6, _ => s1232
    | 7, _ => s1233
    | 8, _ => s1234
    | j+9, h => absurd h (by omega))
theorem s1247 : all 28 15 2 (pf 28 11 2 (good 500 cert)) = true :=
  all_split 27 15 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1236
  (fun k h => match k, h with
    | 0, _ => s1237
    | 1, _ => s1238
    | 2, _ => s1239
    | 3, _ => s1240
    | 4, _ => s1241
    | 5, _ => s1242
    | 6, _ => s1243
    | 7, _ => s1244
    | 8, _ => s1245
    | 9, _ => s1246
    | j+10, h => absurd h (by omega))
theorem s1260 : all 28 16 2 (pf 28 10 2 (good 500 cert)) = true :=
  all_split 27 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1248
  (fun k h => match k, h with
    | 0, _ => s1249
    | 1, _ => s1250
    | 2, _ => s1251
    | 3, _ => s1252
    | 4, _ => s1253
    | 5, _ => s1254
    | 6, _ => s1255
    | 7, _ => s1256
    | 8, _ => s1257
    | 9, _ => s1258
    | 10, _ => s1259
    | j+11, h => absurd h (by omega))
theorem s1274 : all 28 17 2 (pf 28 9 2 (good 500 cert)) = true :=
  all_split 27 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1261
  (fun k h => match k, h with
    | 0, _ => s1262
    | 1, _ => s1263
    | 2, _ => s1264
    | 3, _ => s1265
    | 4, _ => s1266
    | 5, _ => s1267
    | 6, _ => s1268
    | 7, _ => s1269
    | 8, _ => s1270
    | 9, _ => s1271
    | 10, _ => s1272
    | 11, _ => s1273
    | j+12, h => absurd h (by omega))
theorem s1289 : all 28 18 2 (pf 28 8 2 (good 500 cert)) = true :=
  all_split 27 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1275
  (fun k h => match k, h with
    | 0, _ => s1276
    | 1, _ => s1277
    | 2, _ => s1278
    | 3, _ => s1279
    | 4, _ => s1280
    | 5, _ => s1281
    | 6, _ => s1282
    | 7, _ => s1283
    | 8, _ => s1284
    | 9, _ => s1285
    | 10, _ => s1286
    | 11, _ => s1287
    | 12, _ => s1288
    | j+13, h => absurd h (by omega))
theorem s1305 : all 28 19 2 (pf 28 7 2 (good 500 cert)) = true :=
  all_split 27 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1290
  (fun k h => match k, h with
    | 0, _ => s1291
    | 1, _ => s1292
    | 2, _ => s1293
    | 3, _ => s1294
    | 4, _ => s1295
    | 5, _ => s1296
    | 6, _ => s1297
    | 7, _ => s1298
    | 8, _ => s1299
    | 9, _ => s1300
    | 10, _ => s1301
    | 11, _ => s1302
    | 12, _ => s1303
    | 13, _ => s1304
    | j+14, h => absurd h (by omega))
theorem s1320 : all 27 18 3 (pl (pf 28 6 2 (good 500 cert))) = true :=
  all_split 26 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1306
  (fun k h => match k, h with
    | 0, _ => s1307
    | 1, _ => s1308
    | 2, _ => s1309
    | 3, _ => s1310
    | 4, _ => s1311
    | 5, _ => s1312
    | 6, _ => s1313
    | 7, _ => s1314
    | 8, _ => s1315
    | 9, _ => s1316
    | 10, _ => s1317
    | 11, _ => s1318
    | 12, _ => s1319
    | j+13, h => absurd h (by omega))
theorem s1336 : all 28 20 2 (pf 28 6 2 (good 500 cert)) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1320
  (fun k h => match k, h with
    | 0, _ => s1321
    | 1, _ => s1322
    | 2, _ => s1323
    | 3, _ => s1324
    | 4, _ => s1325
    | 5, _ => s1326
    | 6, _ => s1327
    | 7, _ => s1328
    | 8, _ => s1329
    | 9, _ => s1330
    | 10, _ => s1331
    | 11, _ => s1332
    | 12, _ => s1333
    | 13, _ => s1334
    | 14, _ => s1335
    | j+15, h => absurd h (by omega))
theorem s1354 : all 28 21 2 (pf 28 5 2 (good 500 cert)) = true :=
  all_split 27 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1337
  (fun k h => match k, h with
    | 0, _ => s1338
    | 1, _ => s1339
    | 2, _ => s1340
    | 3, _ => s1341
    | 4, _ => s1342
    | 5, _ => s1343
    | 6, _ => s1344
    | 7, _ => s1345
    | 8, _ => s1346
    | 9, _ => s1347
    | 10, _ => s1348
    | 11, _ => s1349
    | 12, _ => s1350
    | 13, _ => s1351
    | 14, _ => s1352
    | 15, _ => s1353
    | j+16, h => absurd h (by omega))
theorem s1371 : all 27 20 3 (pl (pf 28 4 2 (good 500 cert))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1355
  (fun k h => match k, h with
    | 0, _ => s1356
    | 1, _ => s1357
    | 2, _ => s1358
    | 3, _ => s1359
    | 4, _ => s1360
    | 5, _ => s1361
    | 6, _ => s1362
    | 7, _ => s1363
    | 8, _ => s1364
    | 9, _ => s1365
    | 10, _ => s1366
    | 11, _ => s1367
    | 12, _ => s1368
    | 13, _ => s1369
    | 14, _ => s1370
    | j+15, h => absurd h (by omega))
theorem s1389 : all 28 22 2 (pf 28 4 2 (good 500 cert)) = true :=
  all_split 27 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1371
  (fun k h => match k, h with
    | 0, _ => s1372
    | 1, _ => s1373
    | 2, _ => s1374
    | 3, _ => s1375
    | 4, _ => s1376
    | 5, _ => s1377
    | 6, _ => s1378
    | 7, _ => s1379
    | 8, _ => s1380
    | 9, _ => s1381
    | 10, _ => s1382
    | 11, _ => s1383
    | 12, _ => s1384
    | 13, _ => s1385
    | 14, _ => s1386
    | 15, _ => s1387
    | 16, _ => s1388
    | j+17, h => absurd h (by omega))
theorem s1407 : all 27 21 3 (pl (pf 28 3 2 (good 500 cert))) = true :=
  all_split 26 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1390
  (fun k h => match k, h with
    | 0, _ => s1391
    | 1, _ => s1392
    | 2, _ => s1393
    | 3, _ => s1394
    | 4, _ => s1395
    | 5, _ => s1396
    | 6, _ => s1397
    | 7, _ => s1398
    | 8, _ => s1399
    | 9, _ => s1400
    | 10, _ => s1401
    | 11, _ => s1402
    | 12, _ => s1403
    | 13, _ => s1404
    | 14, _ => s1405
    | 15, _ => s1406
    | j+16, h => absurd h (by omega))
theorem s1426 : all 28 23 2 (pf 28 3 2 (good 500 cert)) = true :=
  all_split 27 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1407
  (fun k h => match k, h with
    | 0, _ => s1408
    | 1, _ => s1409
    | 2, _ => s1410
    | 3, _ => s1411
    | 4, _ => s1412
    | 5, _ => s1413
    | 6, _ => s1414
    | 7, _ => s1415
    | 8, _ => s1416
    | 9, _ => s1417
    | 10, _ => s1418
    | 11, _ => s1419
    | 12, _ => s1420
    | 13, _ => s1421
    | 14, _ => s1422
    | 15, _ => s1423
    | 16, _ => s1424
    | 17, _ => s1425
    | j+18, h => absurd h (by omega))
theorem s1443 : all 26 20 4 (pl (pl (pf 28 2 2 (good 500 cert)))) = true :=
  all_split 25 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1427
  (fun k h => match k, h with
    | 0, _ => s1428
    | 1, _ => s1429
    | 2, _ => s1430
    | 3, _ => s1431
    | 4, _ => s1432
    | 5, _ => s1433
    | 6, _ => s1434
    | 7, _ => s1435
    | 8, _ => s1436
    | 9, _ => s1437
    | 10, _ => s1438
    | 11, _ => s1439
    | 12, _ => s1440
    | 13, _ => s1441
    | 14, _ => s1442
    | j+15, h => absurd h (by omega))
theorem s1461 : all 27 22 3 (pl (pf 28 2 2 (good 500 cert))) = true :=
  all_split 26 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1443
  (fun k h => match k, h with
    | 0, _ => s1444
    | 1, _ => s1445
    | 2, _ => s1446
    | 3, _ => s1447
    | 4, _ => s1448
    | 5, _ => s1449
    | 6, _ => s1450
    | 7, _ => s1451
    | 8, _ => s1452
    | 9, _ => s1453
    | 10, _ => s1454
    | 11, _ => s1455
    | 12, _ => s1456
    | 13, _ => s1457
    | 14, _ => s1458
    | 15, _ => s1459
    | 16, _ => s1460
    | j+17, h => absurd h (by omega))
theorem s1496 : all 27 20 2 (pf 27 2 2 (pf 28 2 2 (good 500 cert))) = true :=
  all_split 26 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1480
  (fun k h => match k, h with
    | 0, _ => s1481
    | 1, _ => s1482
    | 2, _ => s1483
    | 3, _ => s1484
    | 4, _ => s1485
    | 5, _ => s1486
    | 6, _ => s1487
    | 7, _ => s1488
    | 8, _ => s1489
    | 9, _ => s1490
    | 10, _ => s1491
    | 11, _ => s1492
    | 12, _ => s1493
    | 13, _ => s1494
    | 14, _ => s1495
    | j+15, h => absurd h (by omega))
theorem s1497 : all 28 24 2 (pf 28 2 2 (good 500 cert)) = true :=
  all_split 27 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1461
  (fun k h => match k, h with
    | 0, _ => s1462
    | 1, _ => s1463
    | 2, _ => s1464
    | 3, _ => s1465
    | 4, _ => s1466
    | 5, _ => s1467
    | 6, _ => s1468
    | 7, _ => s1469
    | 8, _ => s1470
    | 9, _ => s1471
    | 10, _ => s1472
    | 11, _ => s1473
    | 12, _ => s1474
    | 13, _ => s1475
    | 14, _ => s1476
    | 15, _ => s1477
    | 16, _ => s1478
    | 17, _ => s1479
    | 18, _ => s1496
    | j+19, h => absurd h (by omega))
theorem s1498 : all 29 28 2 (good 500 cert) = true :=
  all_split 28 28 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1148
  (fun k h => match k, h with
    | 0, _ => s1149
    | 1, _ => s1150
    | 2, _ => s1152
    | 3, _ => s1154
    | 4, _ => s1175
    | 5, _ => s1179
    | 6, _ => s1184
    | 7, _ => s1190
    | 8, _ => s1197
    | 9, _ => s1205
    | 10, _ => s1214
    | 11, _ => s1224
    | 12, _ => s1235
    | 13, _ => s1247
    | 14, _ => s1260
    | 15, _ => s1274
    | 16, _ => s1289
    | 17, _ => s1305
    | 18, _ => s1336
    | 19, _ => s1354
    | 20, _ => s1389
    | 21, _ => s1426
    | 22, _ => s1497
    | j+23, h => absurd h (by omega))
theorem s1514 : all 25 19 6 (pl (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 24 19 6 _ (by omega)
  (fun h => absurd h (by decide))
  s1499
  (fun k h => match k, h with
    | 0, _ => s1500
    | 1, _ => s1501
    | 2, _ => s1502
    | 3, _ => s1503
    | 4, _ => s1504
    | 5, _ => s1505
    | 6, _ => s1506
    | 7, _ => s1507
    | 8, _ => s1508
    | 9, _ => s1509
    | 10, _ => s1510
    | 11, _ => s1511
    | 12, _ => s1512
    | 13, _ => s1513
    | j+14, h => absurd h (by omega))
theorem s1531 : all 26 21 5 (pl (pl (pl (pl (good 500 cert))))) = true :=
  all_split 25 21 5 _ (by omega)
  (fun h => absurd h (by decide))
  s1514
  (fun k h => match k, h with
    | 0, _ => s1515
    | 1, _ => s1516
    | 2, _ => s1517
    | 3, _ => s1518
    | 4, _ => s1519
    | 5, _ => s1520
    | 6, _ => s1521
    | 7, _ => s1522
    | 8, _ => s1523
    | 9, _ => s1524
    | 10, _ => s1525
    | 11, _ => s1526
    | 12, _ => s1527
    | 13, _ => s1528
    | 14, _ => s1529
    | 15, _ => s1530
    | j+16, h => absurd h (by omega))
theorem s1550 : all 27 23 4 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 26 23 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1531
  (fun k h => match k, h with
    | 0, _ => s1532
    | 1, _ => s1533
    | 2, _ => s1534
    | 3, _ => s1535
    | 4, _ => s1536
    | 5, _ => s1537
    | 6, _ => s1538
    | 7, _ => s1539
    | 8, _ => s1540
    | 9, _ => s1541
    | 10, _ => s1542
    | 11, _ => s1543
    | 12, _ => s1544
    | 13, _ => s1545
    | 14, _ => s1546
    | 15, _ => s1547
    | 16, _ => s1548
    | 17, _ => s1549
    | j+18, h => absurd h (by omega))
theorem s1555 : all 27 4 3 (pf 27 19 3 (pl (pl (good 500 cert)))) = true :=
  all_split 26 4 3 _ (by omega)
  (fun _ => (of_pf s1553))
  s1554
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1585 : all 27 19 3 (pf 27 4 3 (pl (pl (good 500 cert)))) = true :=
  all_split 26 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1570
  (fun k h => match k, h with
    | 0, _ => s1571
    | 1, _ => s1572
    | 2, _ => s1573
    | 3, _ => s1574
    | 4, _ => s1575
    | 5, _ => s1576
    | 6, _ => s1577
    | 7, _ => s1578
    | 8, _ => s1579
    | 9, _ => s1580
    | 10, _ => s1581
    | 11, _ => s1582
    | 12, _ => s1583
    | 13, _ => s1584
    | j+14, h => absurd h (by omega))
theorem s1602 : all 27 20 3 (pf 27 3 3 (pl (pl (good 500 cert)))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1586
  (fun k h => match k, h with
    | 0, _ => s1587
    | 1, _ => s1588
    | 2, _ => s1589
    | 3, _ => s1590
    | 4, _ => s1591
    | 5, _ => s1592
    | 6, _ => s1593
    | 7, _ => s1594
    | 8, _ => s1595
    | 9, _ => s1596
    | 10, _ => s1597
    | 11, _ => s1598
    | 12, _ => s1599
    | 13, _ => s1600
    | 14, _ => s1601
    | j+15, h => absurd h (by omega))
theorem s1620 : all 27 21 3 (pf 27 2 3 (pl (pl (good 500 cert)))) = true :=
  all_split 26 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1603
  (fun k h => match k, h with
    | 0, _ => s1604
    | 1, _ => s1605
    | 2, _ => s1606
    | 3, _ => s1607
    | 4, _ => s1608
    | 5, _ => s1609
    | 6, _ => s1610
    | 7, _ => s1611
    | 8, _ => s1612
    | 9, _ => s1613
    | 10, _ => s1614
    | 11, _ => s1615
    | 12, _ => s1616
    | 13, _ => s1617
    | 14, _ => s1618
    | 15, _ => s1619
    | j+16, h => absurd h (by omega))
theorem s1621 : all 28 25 3 (pl (pl (good 500 cert))) = true :=
  all_split 27 25 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1550
  (fun k h => match k, h with
    | 0, _ => s1551
    | 1, _ => s1552
    | 2, _ => s1555
    | 3, _ => s1556
    | 4, _ => s1557
    | 5, _ => s1558
    | 6, _ => s1559
    | 7, _ => s1560
    | 8, _ => s1561
    | 9, _ => s1562
    | 10, _ => s1563
    | 11, _ => s1564
    | 12, _ => s1565
    | 13, _ => s1566
    | 14, _ => s1567
    | 15, _ => s1568
    | 16, _ => s1569
    | 17, _ => s1585
    | 18, _ => s1602
    | 19, _ => s1620
    | j+20, h => absurd h (by omega))
theorem s1625 : all 28 4 2 (pf 28 21 2 (pl (good 500 cert))) = true :=
  all_split 27 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1624
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1627 : all 28 5 2 (pf 28 20 2 (pl (good 500 cert))) = true :=
  all_split 27 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1626
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1630 : all 27 4 3 (pl (pf 28 19 2 (pl (good 500 cert)))) = true :=
  all_split 26 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s1628)))
  s1629
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1632 : all 28 6 2 (pf 28 19 2 (pl (good 500 cert))) = true :=
  all_split 27 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1630
  (fun k h => match k, h with
    | 0, _ => s1631
    | j+1, h => absurd h (by omega))
theorem s1638 : all 28 8 2 (pf 28 17 2 (pl (good 500 cert))) = true :=
  all_split 27 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1634
  (fun k h => match k, h with
    | 0, _ => s1635
    | 1, _ => s1636
    | 2, _ => s1637
    | j+3, h => absurd h (by omega))
theorem s1660 : all 28 17 2 (pf 28 8 2 (pl (good 500 cert))) = true :=
  all_split 27 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1647
  (fun k h => match k, h with
    | 0, _ => s1648
    | 1, _ => s1649
    | 2, _ => s1650
    | 3, _ => s1651
    | 4, _ => s1652
    | 5, _ => s1653
    | 6, _ => s1654
    | 7, _ => s1655
    | 8, _ => s1656
    | 9, _ => s1657
    | 10, _ => s1658
    | 11, _ => s1659
    | j+12, h => absurd h (by omega))
theorem s1677 : all 28 19 2 (pf 28 6 2 (pl (good 500 cert))) = true :=
  all_split 27 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1662
  (fun k h => match k, h with
    | 0, _ => s1663
    | 1, _ => s1664
    | 2, _ => s1665
    | 3, _ => s1666
    | 4, _ => s1667
    | 5, _ => s1668
    | 6, _ => s1669
    | 7, _ => s1670
    | 8, _ => s1671
    | 9, _ => s1672
    | 10, _ => s1673
    | 11, _ => s1674
    | 12, _ => s1675
    | 13, _ => s1676
    | j+14, h => absurd h (by omega))
theorem s1694 : all 28 20 2 (pf 28 5 2 (pl (good 500 cert))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1678
  (fun k h => match k, h with
    | 0, _ => s1679
    | 1, _ => s1680
    | 2, _ => s1681
    | 3, _ => s1682
    | 4, _ => s1683
    | 5, _ => s1684
    | 6, _ => s1685
    | 7, _ => s1686
    | 8, _ => s1687
    | 9, _ => s1688
    | 10, _ => s1689
    | 11, _ => s1690
    | 12, _ => s1691
    | 13, _ => s1692
    | 14, _ => s1693
    | j+15, h => absurd h (by omega))
theorem s1712 : all 28 21 2 (pf 28 4 2 (pl (good 500 cert))) = true :=
  all_split 27 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1695
  (fun k h => match k, h with
    | 0, _ => s1696
    | 1, _ => s1697
    | 2, _ => s1698
    | 3, _ => s1699
    | 4, _ => s1700
    | 5, _ => s1701
    | 6, _ => s1702
    | 7, _ => s1703
    | 8, _ => s1704
    | 9, _ => s1705
    | 10, _ => s1706
    | 11, _ => s1707
    | 12, _ => s1708
    | 13, _ => s1709
    | 14, _ => s1710
    | 15, _ => s1711
    | j+16, h => absurd h (by omega))
theorem s1729 : all 27 20 3 (pl (pf 28 3 2 (pl (good 500 cert)))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1713
  (fun k h => match k, h with
    | 0, _ => s1714
    | 1, _ => s1715
    | 2, _ => s1716
    | 3, _ => s1717
    | 4, _ => s1718
    | 5, _ => s1719
    | 6, _ => s1720
    | 7, _ => s1721
    | 8, _ => s1722
    | 9, _ => s1723
    | 10, _ => s1724
    | 11, _ => s1725
    | 12, _ => s1726
    | 13, _ => s1727
    | 14, _ => s1728
    | j+15, h => absurd h (by omega))
theorem s1747 : all 28 22 2 (pf 28 3 2 (pl (good 500 cert))) = true :=
  all_split 27 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1729
  (fun k h => match k, h with
    | 0, _ => s1730
    | 1, _ => s1731
    | 2, _ => s1732
    | 3, _ => s1733
    | 4, _ => s1734
    | 5, _ => s1735
    | 6, _ => s1736
    | 7, _ => s1737
    | 8, _ => s1738
    | 9, _ => s1739
    | 10, _ => s1740
    | 11, _ => s1741
    | 12, _ => s1742
    | 13, _ => s1743
    | 14, _ => s1744
    | 15, _ => s1745
    | 16, _ => s1746
    | j+17, h => absurd h (by omega))
theorem s1765 : all 27 21 3 (pl (pf 28 2 2 (pl (good 500 cert)))) = true :=
  all_split 26 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1748
  (fun k h => match k, h with
    | 0, _ => s1749
    | 1, _ => s1750
    | 2, _ => s1751
    | 3, _ => s1752
    | 4, _ => s1753
    | 5, _ => s1754
    | 6, _ => s1755
    | 7, _ => s1756
    | 8, _ => s1757
    | 9, _ => s1758
    | 10, _ => s1759
    | 11, _ => s1760
    | 12, _ => s1761
    | 13, _ => s1762
    | 14, _ => s1763
    | 15, _ => s1764
    | j+16, h => absurd h (by omega))
theorem s1784 : all 28 23 2 (pf 28 2 2 (pl (good 500 cert))) = true :=
  all_split 27 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1765
  (fun k h => match k, h with
    | 0, _ => s1766
    | 1, _ => s1767
    | 2, _ => s1768
    | 3, _ => s1769
    | 4, _ => s1770
    | 5, _ => s1771
    | 6, _ => s1772
    | 7, _ => s1773
    | 8, _ => s1774
    | 9, _ => s1775
    | 10, _ => s1776
    | 11, _ => s1777
    | 12, _ => s1778
    | 13, _ => s1779
    | 14, _ => s1780
    | 15, _ => s1781
    | 16, _ => s1782
    | 17, _ => s1783
    | j+18, h => absurd h (by omega))
theorem s1785 : all 29 27 2 (pl (good 500 cert)) = true :=
  all_split 28 27 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1621
  (fun k h => match k, h with
    | 0, _ => s1622
    | 1, _ => s1623
    | 2, _ => s1625
    | 3, _ => s1627
    | 4, _ => s1632
    | 5, _ => s1633
    | 6, _ => s1638
    | 7, _ => s1639
    | 8, _ => s1640
    | 9, _ => s1641
    | 10, _ => s1642
    | 11, _ => s1643
    | 12, _ => s1644
    | 13, _ => s1645
    | 14, _ => s1646
    | 15, _ => s1660
    | 16, _ => s1661
    | 17, _ => s1677
    | 18, _ => s1694
    | 19, _ => s1712
    | 20, _ => s1747
    | 21, _ => s1784
    | j+22, h => absurd h (by omega))
theorem s1789 : all 29 4 1 (pf 29 23 1 (good 500 cert)) = true :=
  all_split 28 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1788
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1791 : all 29 5 1 (pf 29 22 1 (good 500 cert)) = true :=
  all_split 28 5 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1790
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1794 : all 29 6 1 (pf 29 21 1 (good 500 cert)) = true :=
  all_split 28 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1792
  (fun k h => match k, h with
    | 0, _ => s1793
    | j+1, h => absurd h (by omega))
theorem s1800 : all 29 8 1 (pf 29 19 1 (good 500 cert)) = true :=
  all_split 28 8 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1796
  (fun k h => match k, h with
    | 0, _ => s1797
    | 1, _ => s1798
    | 2, _ => s1799
    | j+3, h => absurd h (by omega))
theorem s1808 : all 29 10 1 (pf 29 17 1 (good 500 cert)) = true :=
  all_split 28 10 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1802
  (fun k h => match k, h with
    | 0, _ => s1803
    | 1, _ => s1804
    | 2, _ => s1805
    | 3, _ => s1806
    | 4, _ => s1807
    | j+5, h => absurd h (by omega))
theorem s1828 : all 29 17 1 (pf 29 10 1 (good 500 cert)) = true :=
  all_split 28 17 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1815
  (fun k h => match k, h with
    | 0, _ => s1816
    | 1, _ => s1817
    | 2, _ => s1818
    | 3, _ => s1819
    | 4, _ => s1820
    | 5, _ => s1821
    | 6, _ => s1822
    | 7, _ => s1823
    | 8, _ => s1824
    | 9, _ => s1825
    | 10, _ => s1826
    | 11, _ => s1827
    | j+12, h => absurd h (by omega))
theorem s1845 : all 29 19 1 (pf 29 8 1 (good 500 cert)) = true :=
  all_split 28 19 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1830
  (fun k h => match k, h with
    | 0, _ => s1831
    | 1, _ => s1832
    | 2, _ => s1833
    | 3, _ => s1834
    | 4, _ => s1835
    | 5, _ => s1836
    | 6, _ => s1837
    | 7, _ => s1838
    | 8, _ => s1839
    | 9, _ => s1840
    | 10, _ => s1841
    | 11, _ => s1842
    | 12, _ => s1843
    | 13, _ => s1844
    | j+14, h => absurd h (by omega))
theorem s1862 : all 28 19 2 (pl (pf 29 6 1 (good 500 cert))) = true :=
  all_split 27 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1847
  (fun k h => match k, h with
    | 0, _ => s1848
    | 1, _ => s1849
    | 2, _ => s1850
    | 3, _ => s1851
    | 4, _ => s1852
    | 5, _ => s1853
    | 6, _ => s1854
    | 7, _ => s1855
    | 8, _ => s1856
    | 9, _ => s1857
    | 10, _ => s1858
    | 11, _ => s1859
    | 12, _ => s1860
    | 13, _ => s1861
    | j+14, h => absurd h (by omega))
theorem s1879 : all 29 21 1 (pf 29 6 1 (good 500 cert)) = true :=
  all_split 28 21 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1862
  (fun k h => match k, h with
    | 0, _ => s1863
    | 1, _ => s1864
    | 2, _ => s1865
    | 3, _ => s1866
    | 4, _ => s1867
    | 5, _ => s1868
    | 6, _ => s1869
    | 7, _ => s1870
    | 8, _ => s1871
    | 9, _ => s1872
    | 10, _ => s1873
    | 11, _ => s1874
    | 12, _ => s1875
    | 13, _ => s1876
    | 14, _ => s1877
    | 15, _ => s1878
    | j+16, h => absurd h (by omega))
theorem s1896 : all 28 20 2 (pl (pf 29 5 1 (good 500 cert))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1880
  (fun k h => match k, h with
    | 0, _ => s1881
    | 1, _ => s1882
    | 2, _ => s1883
    | 3, _ => s1884
    | 4, _ => s1885
    | 5, _ => s1886
    | 6, _ => s1887
    | 7, _ => s1888
    | 8, _ => s1889
    | 9, _ => s1890
    | 10, _ => s1891
    | 11, _ => s1892
    | 12, _ => s1893
    | 13, _ => s1894
    | 14, _ => s1895
    | j+15, h => absurd h (by omega))
theorem s1914 : all 29 22 1 (pf 29 5 1 (good 500 cert)) = true :=
  all_split 28 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1896
  (fun k h => match k, h with
    | 0, _ => s1897
    | 1, _ => s1898
    | 2, _ => s1899
    | 3, _ => s1900
    | 4, _ => s1901
    | 5, _ => s1902
    | 6, _ => s1903
    | 7, _ => s1904
    | 8, _ => s1905
    | 9, _ => s1906
    | 10, _ => s1907
    | 11, _ => s1908
    | 12, _ => s1909
    | 13, _ => s1910
    | 14, _ => s1911
    | 15, _ => s1912
    | 16, _ => s1913
    | j+17, h => absurd h (by omega))
theorem s1932 : all 28 21 2 (pl (pf 29 4 1 (good 500 cert))) = true :=
  all_split 27 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1915
  (fun k h => match k, h with
    | 0, _ => s1916
    | 1, _ => s1917
    | 2, _ => s1918
    | 3, _ => s1919
    | 4, _ => s1920
    | 5, _ => s1921
    | 6, _ => s1922
    | 7, _ => s1923
    | 8, _ => s1924
    | 9, _ => s1925
    | 10, _ => s1926
    | 11, _ => s1927
    | 12, _ => s1928
    | 13, _ => s1929
    | 14, _ => s1930
    | 15, _ => s1931
    | j+16, h => absurd h (by omega))
theorem s1951 : all 29 23 1 (pf 29 4 1 (good 500 cert)) = true :=
  all_split 28 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1932
  (fun k h => match k, h with
    | 0, _ => s1933
    | 1, _ => s1934
    | 2, _ => s1935
    | 3, _ => s1936
    | 4, _ => s1937
    | 5, _ => s1938
    | 6, _ => s1939
    | 7, _ => s1940
    | 8, _ => s1941
    | 9, _ => s1942
    | 10, _ => s1943
    | 11, _ => s1944
    | 12, _ => s1945
    | 13, _ => s1946
    | 14, _ => s1947
    | 15, _ => s1948
    | 16, _ => s1949
    | 17, _ => s1950
    | j+18, h => absurd h (by omega))
theorem s1970 : all 27 21 3 (pl (pl (pf 29 2 1 (good 500 cert)))) = true :=
  all_split 26 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1953
  (fun k h => match k, h with
    | 0, _ => s1954
    | 1, _ => s1955
    | 2, _ => s1956
    | 3, _ => s1957
    | 4, _ => s1958
    | 5, _ => s1959
    | 6, _ => s1960
    | 7, _ => s1961
    | 8, _ => s1962
    | 9, _ => s1963
    | 10, _ => s1964
    | 11, _ => s1965
    | 12, _ => s1966
    | 13, _ => s1967
    | 14, _ => s1968
    | 15, _ => s1969
    | j+16, h => absurd h (by omega))
theorem s1989 : all 28 23 2 (pl (pf 29 2 1 (good 500 cert))) = true :=
  all_split 27 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1970
  (fun k h => match k, h with
    | 0, _ => s1971
    | 1, _ => s1972
    | 2, _ => s1973
    | 3, _ => s1974
    | 4, _ => s1975
    | 5, _ => s1976
    | 6, _ => s1977
    | 7, _ => s1978
    | 8, _ => s1979
    | 9, _ => s1980
    | 10, _ => s1981
    | 11, _ => s1982
    | 12, _ => s1983
    | 13, _ => s1984
    | 14, _ => s1985
    | 15, _ => s1986
    | 16, _ => s1987
    | 17, _ => s1988
    | j+18, h => absurd h (by omega))
theorem s2010 : all 29 25 1 (pf 29 2 1 (good 500 cert)) = true :=
  all_split 28 25 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1989
  (fun k h => match k, h with
    | 0, _ => s1990
    | 1, _ => s1991
    | 2, _ => s1992
    | 3, _ => s1993
    | 4, _ => s1994
    | 5, _ => s1995
    | 6, _ => s1996
    | 7, _ => s1997
    | 8, _ => s1998
    | 9, _ => s1999
    | 10, _ => s2000
    | 11, _ => s2001
    | 12, _ => s2002
    | 13, _ => s2003
    | 14, _ => s2004
    | 15, _ => s2005
    | 16, _ => s2006
    | 17, _ => s2007
    | 18, _ => s2008
    | 19, _ => s2009
    | j+20, h => absurd h (by omega))
theorem s2011 : all 30 29 1 (good 500 cert) = true :=
  all_split 29 29 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1785
  (fun k h => match k, h with
    | 0, _ => s1786
    | 1, _ => s1787
    | 2, _ => s1789
    | 3, _ => s1791
    | 4, _ => s1794
    | 5, _ => s1795
    | 6, _ => s1800
    | 7, _ => s1801
    | 8, _ => s1808
    | 9, _ => s1809
    | 10, _ => s1810
    | 11, _ => s1811
    | 12, _ => s1812
    | 13, _ => s1813
    | 14, _ => s1814
    | 15, _ => s1828
    | 16, _ => s1829
    | 17, _ => s1845
    | 18, _ => s1846
    | 19, _ => s1879
    | 20, _ => s1914
    | 21, _ => s1951
    | 22, _ => s1952
    | 23, _ => s2010
    | j+24, h => absurd h (by omega))
theorem s2028 : all 26 20 6 (pl (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 25 20 6 _ (by omega)
  (fun h => absurd h (by decide))
  s2012
  (fun k h => match k, h with
    | 0, _ => s2013
    | 1, _ => s2014
    | 2, _ => s2015
    | 3, _ => s2016
    | 4, _ => s2017
    | 5, _ => s2018
    | 6, _ => s2019
    | 7, _ => s2020
    | 8, _ => s2021
    | 9, _ => s2022
    | 10, _ => s2023
    | 11, _ => s2024
    | 12, _ => s2025
    | 13, _ => s2026
    | 14, _ => s2027
    | j+15, h => absurd h (by omega))
theorem s2046 : all 27 22 5 (pl (pl (pl (pl (good 500 cert))))) = true :=
  all_split 26 22 5 _ (by omega)
  (fun h => absurd h (by decide))
  s2028
  (fun k h => match k, h with
    | 0, _ => s2029
    | 1, _ => s2030
    | 2, _ => s2031
    | 3, _ => s2032
    | 4, _ => s2033
    | 5, _ => s2034
    | 6, _ => s2035
    | 7, _ => s2036
    | 8, _ => s2037
    | 9, _ => s2038
    | 10, _ => s2039
    | 11, _ => s2040
    | 12, _ => s2041
    | 13, _ => s2042
    | 14, _ => s2043
    | 15, _ => s2044
    | 16, _ => s2045
    | j+17, h => absurd h (by omega))
theorem s2051 : all 27 4 4 (pf 27 18 4 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 26 4 4 _ (by omega)
  (fun _ => (of_pf s2049))
  s2050
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2079 : all 27 18 4 (pf 27 4 4 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 26 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2065
  (fun k h => match k, h with
    | 0, _ => s2066
    | 1, _ => s2067
    | 2, _ => s2068
    | 3, _ => s2069
    | 4, _ => s2070
    | 5, _ => s2071
    | 6, _ => s2072
    | 7, _ => s2073
    | 8, _ => s2074
    | 9, _ => s2075
    | 10, _ => s2076
    | 11, _ => s2077
    | 12, _ => s2078
    | j+13, h => absurd h (by omega))
theorem s2097 : all 27 20 4 (pf 27 2 4 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 26 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2081
  (fun k h => match k, h with
    | 0, _ => s2082
    | 1, _ => s2083
    | 2, _ => s2084
    | 3, _ => s2085
    | 4, _ => s2086
    | 5, _ => s2087
    | 6, _ => s2088
    | 7, _ => s2089
    | 8, _ => s2090
    | 9, _ => s2091
    | 10, _ => s2092
    | 11, _ => s2093
    | 12, _ => s2094
    | 13, _ => s2095
    | 14, _ => s2096
    | j+15, h => absurd h (by omega))
theorem s2098 : all 28 24 4 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 27 24 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2046
  (fun k h => match k, h with
    | 0, _ => s2047
    | 1, _ => s2048
    | 2, _ => s2051
    | 3, _ => s2052
    | 4, _ => s2053
    | 5, _ => s2054
    | 6, _ => s2055
    | 7, _ => s2056
    | 8, _ => s2057
    | 9, _ => s2058
    | 10, _ => s2059
    | 11, _ => s2060
    | 12, _ => s2061
    | 13, _ => s2062
    | 14, _ => s2063
    | 15, _ => s2064
    | 16, _ => s2079
    | 17, _ => s2080
    | 18, _ => s2097
    | j+19, h => absurd h (by omega))
theorem s2117 : all 28 20 3 (pa (.var 2) (pl (pl (good 500 cert)))) = true :=
  all_split 27 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2101
  (fun k h => match k, h with
    | 0, _ => s2102
    | 1, _ => s2103
    | 2, _ => s2104
    | 3, _ => s2105
    | 4, _ => s2106
    | 5, _ => s2107
    | 6, _ => s2108
    | 7, _ => s2109
    | 8, _ => s2110
    | 9, _ => s2111
    | 10, _ => s2112
    | 11, _ => s2113
    | 12, _ => s2114
    | 13, _ => s2115
    | 14, _ => s2116
    | j+15, h => absurd h (by omega))
theorem s2119 : all 28 4 3 (pf 28 20 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 4 3 _ (by omega)
  (fun _ => (of_pf s2117))
  s2118
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2123 : all 28 6 3 (pf 28 18 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2121
  (fun k h => match k, h with
    | 0, _ => s2122
    | j+1, h => absurd h (by omega))
theorem s2129 : all 28 8 3 (pf 28 16 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2125
  (fun k h => match k, h with
    | 0, _ => s2126
    | 1, _ => s2127
    | 2, _ => s2128
    | j+3, h => absurd h (by omega))
theorem s2149 : all 28 16 3 (pf 28 8 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2137
  (fun k h => match k, h with
    | 0, _ => s2138
    | 1, _ => s2139
    | 2, _ => s2140
    | 3, _ => s2141
    | 4, _ => s2142
    | 5, _ => s2143
    | 6, _ => s2144
    | 7, _ => s2145
    | 8, _ => s2146
    | 9, _ => s2147
    | 10, _ => s2148
    | j+11, h => absurd h (by omega))
theorem s2165 : all 28 18 3 (pf 28 6 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2151
  (fun k h => match k, h with
    | 0, _ => s2152
    | 1, _ => s2153
    | 2, _ => s2154
    | 3, _ => s2155
    | 4, _ => s2156
    | 5, _ => s2157
    | 6, _ => s2158
    | 7, _ => s2159
    | 8, _ => s2160
    | 9, _ => s2161
    | 10, _ => s2162
    | 11, _ => s2163
    | 12, _ => s2164
    | j+13, h => absurd h (by omega))
theorem s2181 : all 27 18 4 (pl (pf 28 4 3 (pl (pl (good 500 cert))))) = true :=
  all_split 26 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2167
  (fun k h => match k, h with
    | 0, _ => s2168
    | 1, _ => s2169
    | 2, _ => s2170
    | 3, _ => s2171
    | 4, _ => s2172
    | 5, _ => s2173
    | 6, _ => s2174
    | 7, _ => s2175
    | 8, _ => s2176
    | 9, _ => s2177
    | 10, _ => s2178
    | 11, _ => s2179
    | 12, _ => s2180
    | j+13, h => absurd h (by omega))
theorem s2197 : all 28 20 3 (pf 28 4 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2181
  (fun k h => match k, h with
    | 0, _ => s2182
    | 1, _ => s2183
    | 2, _ => s2184
    | 3, _ => s2185
    | 4, _ => s2186
    | 5, _ => s2187
    | 6, _ => s2188
    | 7, _ => s2189
    | 8, _ => s2190
    | 9, _ => s2191
    | 10, _ => s2192
    | 11, _ => s2193
    | 12, _ => s2194
    | 13, _ => s2195
    | 14, _ => s2196
    | j+15, h => absurd h (by omega))
theorem s2215 : all 28 21 3 (pf 28 3 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2198
  (fun k h => match k, h with
    | 0, _ => s2199
    | 1, _ => s2200
    | 2, _ => s2201
    | 3, _ => s2202
    | 4, _ => s2203
    | 5, _ => s2204
    | 6, _ => s2205
    | 7, _ => s2206
    | 8, _ => s2207
    | 9, _ => s2208
    | 10, _ => s2209
    | 11, _ => s2210
    | 12, _ => s2211
    | 13, _ => s2212
    | 14, _ => s2213
    | 15, _ => s2214
    | j+16, h => absurd h (by omega))
theorem s2232 : all 27 20 4 (pl (pf 28 2 3 (pl (pl (good 500 cert))))) = true :=
  all_split 26 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2216
  (fun k h => match k, h with
    | 0, _ => s2217
    | 1, _ => s2218
    | 2, _ => s2219
    | 3, _ => s2220
    | 4, _ => s2221
    | 5, _ => s2222
    | 6, _ => s2223
    | 7, _ => s2224
    | 8, _ => s2225
    | 9, _ => s2226
    | 10, _ => s2227
    | 11, _ => s2228
    | 12, _ => s2229
    | 13, _ => s2230
    | 14, _ => s2231
    | j+15, h => absurd h (by omega))
theorem s2250 : all 28 22 3 (pf 28 2 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2232
  (fun k h => match k, h with
    | 0, _ => s2233
    | 1, _ => s2234
    | 2, _ => s2235
    | 3, _ => s2236
    | 4, _ => s2237
    | 5, _ => s2238
    | 6, _ => s2239
    | 7, _ => s2240
    | 8, _ => s2241
    | 9, _ => s2242
    | 10, _ => s2243
    | 11, _ => s2244
    | 12, _ => s2245
    | 13, _ => s2246
    | 14, _ => s2247
    | 15, _ => s2248
    | 16, _ => s2249
    | j+17, h => absurd h (by omega))
theorem s2251 : all 29 26 3 (pl (pl (good 500 cert))) = true :=
  all_split 28 26 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2098
  (fun k h => match k, h with
    | 0, _ => s2099
    | 1, _ => s2100
    | 2, _ => s2119
    | 3, _ => s2120
    | 4, _ => s2123
    | 5, _ => s2124
    | 6, _ => s2129
    | 7, _ => s2130
    | 8, _ => s2131
    | 9, _ => s2132
    | 10, _ => s2133
    | 11, _ => s2134
    | 12, _ => s2135
    | 13, _ => s2136
    | 14, _ => s2149
    | 15, _ => s2150
    | 16, _ => s2165
    | 17, _ => s2166
    | 18, _ => s2197
    | 19, _ => s2215
    | 20, _ => s2250
    | j+21, h => absurd h (by omega))
theorem s2255 : all 29 4 2 (pf 29 22 2 (pl (good 500 cert))) = true :=
  all_split 28 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2254
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2257 : all 29 5 2 (pf 29 21 2 (pl (good 500 cert))) = true :=
  all_split 28 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2256
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2274 : all 29 20 2 (pa (.lam (.var 2)) (pl (good 500 cert))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2258
  (fun k h => match k, h with
    | 0, _ => s2259
    | 1, _ => s2260
    | 2, _ => s2261
    | 3, _ => s2262
    | 4, _ => s2263
    | 5, _ => s2264
    | 6, _ => s2265
    | 7, _ => s2266
    | 8, _ => s2267
    | 9, _ => s2268
    | 10, _ => s2269
    | 11, _ => s2270
    | 12, _ => s2271
    | 13, _ => s2272
    | 14, _ => s2273
    | j+15, h => absurd h (by omega))
theorem s2276 : all 28 4 3 (pl (pf 29 20 2 (pl (good 500 cert)))) = true :=
  all_split 27 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s2274)))
  s2275
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2278 : all 29 6 2 (pf 29 20 2 (pl (good 500 cert))) = true :=
  all_split 28 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2276
  (fun k h => match k, h with
    | 0, _ => s2277
    | j+1, h => absurd h (by omega))
theorem s2282 : all 29 7 2 (pf 29 19 2 (pl (good 500 cert))) = true :=
  all_split 28 7 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2279
  (fun k h => match k, h with
    | 0, _ => s2280
    | 1, _ => s2281
    | j+2, h => absurd h (by omega))
theorem s2287 : all 29 8 2 (pf 29 18 2 (pl (good 500 cert))) = true :=
  all_split 28 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2283
  (fun k h => match k, h with
    | 0, _ => s2284
    | 1, _ => s2285
    | 2, _ => s2286
    | j+3, h => absurd h (by omega))
theorem s2293 : all 29 9 2 (pf 29 17 2 (pl (good 500 cert))) = true :=
  all_split 28 9 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2288
  (fun k h => match k, h with
    | 0, _ => s2289
    | 1, _ => s2290
    | 2, _ => s2291
    | 3, _ => s2292
    | j+4, h => absurd h (by omega))
theorem s2300 : all 29 10 2 (pf 29 16 2 (pl (good 500 cert))) = true :=
  all_split 28 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2294
  (fun k h => match k, h with
    | 0, _ => s2295
    | 1, _ => s2296
    | 2, _ => s2297
    | 3, _ => s2298
    | 4, _ => s2299
    | j+5, h => absurd h (by omega))
theorem s2308 : all 29 11 2 (pf 29 15 2 (pl (good 500 cert))) = true :=
  all_split 28 11 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2301
  (fun k h => match k, h with
    | 0, _ => s2302
    | 1, _ => s2303
    | 2, _ => s2304
    | 3, _ => s2305
    | 4, _ => s2306
    | 5, _ => s2307
    | j+6, h => absurd h (by omega))
theorem s2317 : all 29 12 2 (pf 29 14 2 (pl (good 500 cert))) = true :=
  all_split 28 12 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2309
  (fun k h => match k, h with
    | 0, _ => s2310
    | 1, _ => s2311
    | 2, _ => s2312
    | 3, _ => s2313
    | 4, _ => s2314
    | 5, _ => s2315
    | 6, _ => s2316
    | j+7, h => absurd h (by omega))
theorem s2327 : all 29 13 2 (pf 29 13 2 (pl (good 500 cert))) = true :=
  all_split 28 13 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2318
  (fun k h => match k, h with
    | 0, _ => s2319
    | 1, _ => s2320
    | 2, _ => s2321
    | 3, _ => s2322
    | 4, _ => s2323
    | 5, _ => s2324
    | 6, _ => s2325
    | 7, _ => s2326
    | j+8, h => absurd h (by omega))
theorem s2338 : all 29 14 2 (pf 29 12 2 (pl (good 500 cert))) = true :=
  all_split 28 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2328
  (fun k h => match k, h with
    | 0, _ => s2329
    | 1, _ => s2330
    | 2, _ => s2331
    | 3, _ => s2332
    | 4, _ => s2333
    | 5, _ => s2334
    | 6, _ => s2335
    | 7, _ => s2336
    | 8, _ => s2337
    | j+9, h => absurd h (by omega))
theorem s2350 : all 29 15 2 (pf 29 11 2 (pl (good 500 cert))) = true :=
  all_split 28 15 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2339
  (fun k h => match k, h with
    | 0, _ => s2340
    | 1, _ => s2341
    | 2, _ => s2342
    | 3, _ => s2343
    | 4, _ => s2344
    | 5, _ => s2345
    | 6, _ => s2346
    | 7, _ => s2347
    | 8, _ => s2348
    | 9, _ => s2349
    | j+10, h => absurd h (by omega))
theorem s2363 : all 29 16 2 (pf 29 10 2 (pl (good 500 cert))) = true :=
  all_split 28 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2351
  (fun k h => match k, h with
    | 0, _ => s2352
    | 1, _ => s2353
    | 2, _ => s2354
    | 3, _ => s2355
    | 4, _ => s2356
    | 5, _ => s2357
    | 6, _ => s2358
    | 7, _ => s2359
    | 8, _ => s2360
    | 9, _ => s2361
    | 10, _ => s2362
    | j+11, h => absurd h (by omega))
theorem s2377 : all 29 17 2 (pf 29 9 2 (pl (good 500 cert))) = true :=
  all_split 28 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2364
  (fun k h => match k, h with
    | 0, _ => s2365
    | 1, _ => s2366
    | 2, _ => s2367
    | 3, _ => s2368
    | 4, _ => s2369
    | 5, _ => s2370
    | 6, _ => s2371
    | 7, _ => s2372
    | 8, _ => s2373
    | 9, _ => s2374
    | 10, _ => s2375
    | 11, _ => s2376
    | j+12, h => absurd h (by omega))
theorem s2392 : all 29 18 2 (pf 29 8 2 (pl (good 500 cert))) = true :=
  all_split 28 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2378
  (fun k h => match k, h with
    | 0, _ => s2379
    | 1, _ => s2380
    | 2, _ => s2381
    | 3, _ => s2382
    | 4, _ => s2383
    | 5, _ => s2384
    | 6, _ => s2385
    | 7, _ => s2386
    | 8, _ => s2387
    | 9, _ => s2388
    | 10, _ => s2389
    | 11, _ => s2390
    | 12, _ => s2391
    | j+13, h => absurd h (by omega))
theorem s2408 : all 29 19 2 (pf 29 7 2 (pl (good 500 cert))) = true :=
  all_split 28 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2393
  (fun k h => match k, h with
    | 0, _ => s2394
    | 1, _ => s2395
    | 2, _ => s2396
    | 3, _ => s2397
    | 4, _ => s2398
    | 5, _ => s2399
    | 6, _ => s2400
    | 7, _ => s2401
    | 8, _ => s2402
    | 9, _ => s2403
    | 10, _ => s2404
    | 11, _ => s2405
    | 12, _ => s2406
    | 13, _ => s2407
    | j+14, h => absurd h (by omega))
theorem s2423 : all 28 18 3 (pl (pf 29 6 2 (pl (good 500 cert)))) = true :=
  all_split 27 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2409
  (fun k h => match k, h with
    | 0, _ => s2410
    | 1, _ => s2411
    | 2, _ => s2412
    | 3, _ => s2413
    | 4, _ => s2414
    | 5, _ => s2415
    | 6, _ => s2416
    | 7, _ => s2417
    | 8, _ => s2418
    | 9, _ => s2419
    | 10, _ => s2420
    | 11, _ => s2421
    | 12, _ => s2422
    | j+13, h => absurd h (by omega))
theorem s2439 : all 29 20 2 (pf 29 6 2 (pl (good 500 cert))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2423
  (fun k h => match k, h with
    | 0, _ => s2424
    | 1, _ => s2425
    | 2, _ => s2426
    | 3, _ => s2427
    | 4, _ => s2428
    | 5, _ => s2429
    | 6, _ => s2430
    | 7, _ => s2431
    | 8, _ => s2432
    | 9, _ => s2433
    | 10, _ => s2434
    | 11, _ => s2435
    | 12, _ => s2436
    | 13, _ => s2437
    | 14, _ => s2438
    | j+15, h => absurd h (by omega))
theorem s2457 : all 29 21 2 (pf 29 5 2 (pl (good 500 cert))) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2440
  (fun k h => match k, h with
    | 0, _ => s2441
    | 1, _ => s2442
    | 2, _ => s2443
    | 3, _ => s2444
    | 4, _ => s2445
    | 5, _ => s2446
    | 6, _ => s2447
    | 7, _ => s2448
    | 8, _ => s2449
    | 9, _ => s2450
    | 10, _ => s2451
    | 11, _ => s2452
    | 12, _ => s2453
    | 13, _ => s2454
    | 14, _ => s2455
    | 15, _ => s2456
    | j+16, h => absurd h (by omega))
theorem s2474 : all 28 20 3 (pl (pf 29 4 2 (pl (good 500 cert)))) = true :=
  all_split 27 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2458
  (fun k h => match k, h with
    | 0, _ => s2459
    | 1, _ => s2460
    | 2, _ => s2461
    | 3, _ => s2462
    | 4, _ => s2463
    | 5, _ => s2464
    | 6, _ => s2465
    | 7, _ => s2466
    | 8, _ => s2467
    | 9, _ => s2468
    | 10, _ => s2469
    | 11, _ => s2470
    | 12, _ => s2471
    | 13, _ => s2472
    | 14, _ => s2473
    | j+15, h => absurd h (by omega))
theorem s2492 : all 29 22 2 (pf 29 4 2 (pl (good 500 cert))) = true :=
  all_split 28 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2474
  (fun k h => match k, h with
    | 0, _ => s2475
    | 1, _ => s2476
    | 2, _ => s2477
    | 3, _ => s2478
    | 4, _ => s2479
    | 5, _ => s2480
    | 6, _ => s2481
    | 7, _ => s2482
    | 8, _ => s2483
    | 9, _ => s2484
    | 10, _ => s2485
    | 11, _ => s2486
    | 12, _ => s2487
    | 13, _ => s2488
    | 14, _ => s2489
    | 15, _ => s2490
    | 16, _ => s2491
    | j+17, h => absurd h (by omega))
theorem s2510 : all 28 21 3 (pl (pf 29 3 2 (pl (good 500 cert)))) = true :=
  all_split 27 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2493
  (fun k h => match k, h with
    | 0, _ => s2494
    | 1, _ => s2495
    | 2, _ => s2496
    | 3, _ => s2497
    | 4, _ => s2498
    | 5, _ => s2499
    | 6, _ => s2500
    | 7, _ => s2501
    | 8, _ => s2502
    | 9, _ => s2503
    | 10, _ => s2504
    | 11, _ => s2505
    | 12, _ => s2506
    | 13, _ => s2507
    | 14, _ => s2508
    | 15, _ => s2509
    | j+16, h => absurd h (by omega))
theorem s2529 : all 29 23 2 (pf 29 3 2 (pl (good 500 cert))) = true :=
  all_split 28 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2510
  (fun k h => match k, h with
    | 0, _ => s2511
    | 1, _ => s2512
    | 2, _ => s2513
    | 3, _ => s2514
    | 4, _ => s2515
    | 5, _ => s2516
    | 6, _ => s2517
    | 7, _ => s2518
    | 8, _ => s2519
    | 9, _ => s2520
    | 10, _ => s2521
    | 11, _ => s2522
    | 12, _ => s2523
    | 13, _ => s2524
    | 14, _ => s2525
    | 15, _ => s2526
    | 16, _ => s2527
    | 17, _ => s2528
    | j+18, h => absurd h (by omega))
theorem s2546 : all 27 20 4 (pl (pl (pf 29 2 2 (pl (good 500 cert))))) = true :=
  all_split 26 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2530
  (fun k h => match k, h with
    | 0, _ => s2531
    | 1, _ => s2532
    | 2, _ => s2533
    | 3, _ => s2534
    | 4, _ => s2535
    | 5, _ => s2536
    | 6, _ => s2537
    | 7, _ => s2538
    | 8, _ => s2539
    | 9, _ => s2540
    | 10, _ => s2541
    | 11, _ => s2542
    | 12, _ => s2543
    | 13, _ => s2544
    | 14, _ => s2545
    | j+15, h => absurd h (by omega))
theorem s2564 : all 28 22 3 (pl (pf 29 2 2 (pl (good 500 cert)))) = true :=
  all_split 27 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2546
  (fun k h => match k, h with
    | 0, _ => s2547
    | 1, _ => s2548
    | 2, _ => s2549
    | 3, _ => s2550
    | 4, _ => s2551
    | 5, _ => s2552
    | 6, _ => s2553
    | 7, _ => s2554
    | 8, _ => s2555
    | 9, _ => s2556
    | 10, _ => s2557
    | 11, _ => s2558
    | 12, _ => s2559
    | 13, _ => s2560
    | 14, _ => s2561
    | 15, _ => s2562
    | 16, _ => s2563
    | j+17, h => absurd h (by omega))
theorem s2599 : all 28 20 2 (pf 28 2 2 (pf 29 2 2 (pl (good 500 cert)))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2583
  (fun k h => match k, h with
    | 0, _ => s2584
    | 1, _ => s2585
    | 2, _ => s2586
    | 3, _ => s2587
    | 4, _ => s2588
    | 5, _ => s2589
    | 6, _ => s2590
    | 7, _ => s2591
    | 8, _ => s2592
    | 9, _ => s2593
    | 10, _ => s2594
    | 11, _ => s2595
    | 12, _ => s2596
    | 13, _ => s2597
    | 14, _ => s2598
    | j+15, h => absurd h (by omega))
theorem s2600 : all 29 24 2 (pf 29 2 2 (pl (good 500 cert))) = true :=
  all_split 28 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2564
  (fun k h => match k, h with
    | 0, _ => s2565
    | 1, _ => s2566
    | 2, _ => s2567
    | 3, _ => s2568
    | 4, _ => s2569
    | 5, _ => s2570
    | 6, _ => s2571
    | 7, _ => s2572
    | 8, _ => s2573
    | 9, _ => s2574
    | 10, _ => s2575
    | 11, _ => s2576
    | 12, _ => s2577
    | 13, _ => s2578
    | 14, _ => s2579
    | 15, _ => s2580
    | 16, _ => s2581
    | 17, _ => s2582
    | 18, _ => s2599
    | j+19, h => absurd h (by omega))
theorem s2601 : all 30 28 2 (pl (good 500 cert)) = true :=
  all_split 29 28 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2251
  (fun k h => match k, h with
    | 0, _ => s2252
    | 1, _ => s2253
    | 2, _ => s2255
    | 3, _ => s2257
    | 4, _ => s2278
    | 5, _ => s2282
    | 6, _ => s2287
    | 7, _ => s2293
    | 8, _ => s2300
    | 9, _ => s2308
    | 10, _ => s2317
    | 11, _ => s2327
    | 12, _ => s2338
    | 13, _ => s2350
    | 14, _ => s2363
    | 15, _ => s2377
    | 16, _ => s2392
    | 17, _ => s2408
    | 18, _ => s2439
    | 19, _ => s2457
    | 20, _ => s2492
    | 21, _ => s2529
    | 22, _ => s2600
    | j+23, h => absurd h (by omega))
theorem s2605 : all 30 4 1 (pf 30 24 1 (good 500 cert)) = true :=
  all_split 29 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2604
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2607 : all 30 5 1 (pf 30 23 1 (good 500 cert)) = true :=
  all_split 29 5 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2606
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2609 : all 29 4 2 (pl (pf 30 22 1 (good 500 cert))) = true :=
  all_split 28 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2608
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2611 : all 30 6 1 (pf 30 22 1 (good 500 cert)) = true :=
  all_split 29 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2609
  (fun k h => match k, h with
    | 0, _ => s2610
    | j+1, h => absurd h (by omega))
theorem s2615 : all 28 4 3 (pl (pl (pf 30 20 1 (good 500 cert)))) = true :=
  all_split 27 4 3 _ (by omega)
  (fun _ => (of_pl (of_pl (of_pf s2613))))
  s2614
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2617 : all 29 6 2 (pl (pf 30 20 1 (good 500 cert))) = true :=
  all_split 28 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2615
  (fun k h => match k, h with
    | 0, _ => s2616
    | j+1, h => absurd h (by omega))
theorem s2621 : all 30 8 1 (pf 30 20 1 (good 500 cert)) = true :=
  all_split 29 8 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2617
  (fun k h => match k, h with
    | 0, _ => s2618
    | 1, _ => s2619
    | 2, _ => s2620
    | j+3, h => absurd h (by omega))
theorem s2627 : all 30 9 1 (pf 30 19 1 (good 500 cert)) = true :=
  all_split 29 9 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2622
  (fun k h => match k, h with
    | 0, _ => s2623
    | 1, _ => s2624
    | 2, _ => s2625
    | 3, _ => s2626
    | j+4, h => absurd h (by omega))
theorem s2632 : all 29 8 2 (pl (pf 30 18 1 (good 500 cert))) = true :=
  all_split 28 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2628
  (fun k h => match k, h with
    | 0, _ => s2629
    | 1, _ => s2630
    | 2, _ => s2631
    | j+3, h => absurd h (by omega))
theorem s2638 : all 30 10 1 (pf 30 18 1 (good 500 cert)) = true :=
  all_split 29 10 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2632
  (fun k h => match k, h with
    | 0, _ => s2633
    | 1, _ => s2634
    | 2, _ => s2635
    | 3, _ => s2636
    | 4, _ => s2637
    | j+5, h => absurd h (by omega))
theorem s2646 : all 30 11 1 (pf 30 17 1 (good 500 cert)) = true :=
  all_split 29 11 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2639
  (fun k h => match k, h with
    | 0, _ => s2640
    | 1, _ => s2641
    | 2, _ => s2642
    | 3, _ => s2643
    | 4, _ => s2644
    | 5, _ => s2645
    | j+6, h => absurd h (by omega))
theorem s2653 : all 29 10 2 (pl (pf 30 16 1 (good 500 cert))) = true :=
  all_split 28 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2647
  (fun k h => match k, h with
    | 0, _ => s2648
    | 1, _ => s2649
    | 2, _ => s2650
    | 3, _ => s2651
    | 4, _ => s2652
    | j+5, h => absurd h (by omega))
theorem s2661 : all 30 12 1 (pf 30 16 1 (good 500 cert)) = true :=
  all_split 29 12 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2653
  (fun k h => match k, h with
    | 0, _ => s2654
    | 1, _ => s2655
    | 2, _ => s2656
    | 3, _ => s2657
    | 4, _ => s2658
    | 5, _ => s2659
    | 6, _ => s2660
    | j+7, h => absurd h (by omega))
theorem s2671 : all 30 13 1 (pf 30 15 1 (good 500 cert)) = true :=
  all_split 29 13 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2662
  (fun k h => match k, h with
    | 0, _ => s2663
    | 1, _ => s2664
    | 2, _ => s2665
    | 3, _ => s2666
    | 4, _ => s2667
    | 5, _ => s2668
    | 6, _ => s2669
    | 7, _ => s2670
    | j+8, h => absurd h (by omega))
theorem s2682 : all 30 14 1 (pf 30 14 1 (good 500 cert)) = true :=
  all_split 29 14 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2672
  (fun k h => match k, h with
    | 0, _ => s2673
    | 1, _ => s2674
    | 2, _ => s2675
    | 3, _ => s2676
    | 4, _ => s2677
    | 5, _ => s2678
    | 6, _ => s2679
    | 7, _ => s2680
    | 8, _ => s2681
    | j+9, h => absurd h (by omega))
theorem s2694 : all 30 15 1 (pf 30 13 1 (good 500 cert)) = true :=
  all_split 29 15 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2683
  (fun k h => match k, h with
    | 0, _ => s2684
    | 1, _ => s2685
    | 2, _ => s2686
    | 3, _ => s2687
    | 4, _ => s2688
    | 5, _ => s2689
    | 6, _ => s2690
    | 7, _ => s2691
    | 8, _ => s2692
    | 9, _ => s2693
    | j+10, h => absurd h (by omega))
theorem s2705 : all 29 14 2 (pl (pf 30 12 1 (good 500 cert))) = true :=
  all_split 28 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2695
  (fun k h => match k, h with
    | 0, _ => s2696
    | 1, _ => s2697
    | 2, _ => s2698
    | 3, _ => s2699
    | 4, _ => s2700
    | 5, _ => s2701
    | 6, _ => s2702
    | 7, _ => s2703
    | 8, _ => s2704
    | j+9, h => absurd h (by omega))
theorem s2717 : all 30 16 1 (pf 30 12 1 (good 500 cert)) = true :=
  all_split 29 16 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2705
  (fun k h => match k, h with
    | 0, _ => s2706
    | 1, _ => s2707
    | 2, _ => s2708
    | 3, _ => s2709
    | 4, _ => s2710
    | 5, _ => s2711
    | 6, _ => s2712
    | 7, _ => s2713
    | 8, _ => s2714
    | 9, _ => s2715
    | 10, _ => s2716
    | j+11, h => absurd h (by omega))
theorem s2731 : all 30 17 1 (pf 30 11 1 (good 500 cert)) = true :=
  all_split 29 17 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2718
  (fun k h => match k, h with
    | 0, _ => s2719
    | 1, _ => s2720
    | 2, _ => s2721
    | 3, _ => s2722
    | 4, _ => s2723
    | 5, _ => s2724
    | 6, _ => s2725
    | 7, _ => s2726
    | 8, _ => s2727
    | 9, _ => s2728
    | 10, _ => s2729
    | 11, _ => s2730
    | j+12, h => absurd h (by omega))
theorem s2744 : all 29 16 2 (pl (pf 30 10 1 (good 500 cert))) = true :=
  all_split 28 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2732
  (fun k h => match k, h with
    | 0, _ => s2733
    | 1, _ => s2734
    | 2, _ => s2735
    | 3, _ => s2736
    | 4, _ => s2737
    | 5, _ => s2738
    | 6, _ => s2739
    | 7, _ => s2740
    | 8, _ => s2741
    | 9, _ => s2742
    | 10, _ => s2743
    | j+11, h => absurd h (by omega))
theorem s2758 : all 30 18 1 (pf 30 10 1 (good 500 cert)) = true :=
  all_split 29 18 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2744
  (fun k h => match k, h with
    | 0, _ => s2745
    | 1, _ => s2746
    | 2, _ => s2747
    | 3, _ => s2748
    | 4, _ => s2749
    | 5, _ => s2750
    | 6, _ => s2751
    | 7, _ => s2752
    | 8, _ => s2753
    | 9, _ => s2754
    | 10, _ => s2755
    | 11, _ => s2756
    | 12, _ => s2757
    | j+13, h => absurd h (by omega))
theorem s2774 : all 30 19 1 (pf 30 9 1 (good 500 cert)) = true :=
  all_split 29 19 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2759
  (fun k h => match k, h with
    | 0, _ => s2760
    | 1, _ => s2761
    | 2, _ => s2762
    | 3, _ => s2763
    | 4, _ => s2764
    | 5, _ => s2765
    | 6, _ => s2766
    | 7, _ => s2767
    | 8, _ => s2768
    | 9, _ => s2769
    | 10, _ => s2770
    | 11, _ => s2771
    | 12, _ => s2772
    | 13, _ => s2773
    | j+14, h => absurd h (by omega))
theorem s2789 : all 29 18 2 (pl (pf 30 8 1 (good 500 cert))) = true :=
  all_split 28 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2775
  (fun k h => match k, h with
    | 0, _ => s2776
    | 1, _ => s2777
    | 2, _ => s2778
    | 3, _ => s2779
    | 4, _ => s2780
    | 5, _ => s2781
    | 6, _ => s2782
    | 7, _ => s2783
    | 8, _ => s2784
    | 9, _ => s2785
    | 10, _ => s2786
    | 11, _ => s2787
    | 12, _ => s2788
    | j+13, h => absurd h (by omega))
theorem s2805 : all 30 20 1 (pf 30 8 1 (good 500 cert)) = true :=
  all_split 29 20 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2789
  (fun k h => match k, h with
    | 0, _ => s2790
    | 1, _ => s2791
    | 2, _ => s2792
    | 3, _ => s2793
    | 4, _ => s2794
    | 5, _ => s2795
    | 6, _ => s2796
    | 7, _ => s2797
    | 8, _ => s2798
    | 9, _ => s2799
    | 10, _ => s2800
    | 11, _ => s2801
    | 12, _ => s2802
    | 13, _ => s2803
    | 14, _ => s2804
    | j+15, h => absurd h (by omega))
theorem s2823 : all 29 20 2 (pl (pf 30 6 1 (good 500 cert))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2807
  (fun k h => match k, h with
    | 0, _ => s2808
    | 1, _ => s2809
    | 2, _ => s2810
    | 3, _ => s2811
    | 4, _ => s2812
    | 5, _ => s2813
    | 6, _ => s2814
    | 7, _ => s2815
    | 8, _ => s2816
    | 9, _ => s2817
    | 10, _ => s2818
    | 11, _ => s2819
    | 12, _ => s2820
    | 13, _ => s2821
    | 14, _ => s2822
    | j+15, h => absurd h (by omega))
theorem s2841 : all 30 22 1 (pf 30 6 1 (good 500 cert)) = true :=
  all_split 29 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2823
  (fun k h => match k, h with
    | 0, _ => s2824
    | 1, _ => s2825
    | 2, _ => s2826
    | 3, _ => s2827
    | 4, _ => s2828
    | 5, _ => s2829
    | 6, _ => s2830
    | 7, _ => s2831
    | 8, _ => s2832
    | 9, _ => s2833
    | 10, _ => s2834
    | 11, _ => s2835
    | 12, _ => s2836
    | 13, _ => s2837
    | 14, _ => s2838
    | 15, _ => s2839
    | 16, _ => s2840
    | j+17, h => absurd h (by omega))
theorem s2859 : all 29 21 2 (pl (pf 30 5 1 (good 500 cert))) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2842
  (fun k h => match k, h with
    | 0, _ => s2843
    | 1, _ => s2844
    | 2, _ => s2845
    | 3, _ => s2846
    | 4, _ => s2847
    | 5, _ => s2848
    | 6, _ => s2849
    | 7, _ => s2850
    | 8, _ => s2851
    | 9, _ => s2852
    | 10, _ => s2853
    | 11, _ => s2854
    | 12, _ => s2855
    | 13, _ => s2856
    | 14, _ => s2857
    | 15, _ => s2858
    | j+16, h => absurd h (by omega))
theorem s2878 : all 30 23 1 (pf 30 5 1 (good 500 cert)) = true :=
  all_split 29 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2859
  (fun k h => match k, h with
    | 0, _ => s2860
    | 1, _ => s2861
    | 2, _ => s2862
    | 3, _ => s2863
    | 4, _ => s2864
    | 5, _ => s2865
    | 6, _ => s2866
    | 7, _ => s2867
    | 8, _ => s2868
    | 9, _ => s2869
    | 10, _ => s2870
    | 11, _ => s2871
    | 12, _ => s2872
    | 13, _ => s2873
    | 14, _ => s2874
    | 15, _ => s2875
    | 16, _ => s2876
    | 17, _ => s2877
    | j+18, h => absurd h (by omega))
theorem s2895 : all 28 20 3 (pl (pl (pf 30 4 1 (good 500 cert)))) = true :=
  all_split 27 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2879
  (fun k h => match k, h with
    | 0, _ => s2880
    | 1, _ => s2881
    | 2, _ => s2882
    | 3, _ => s2883
    | 4, _ => s2884
    | 5, _ => s2885
    | 6, _ => s2886
    | 7, _ => s2887
    | 8, _ => s2888
    | 9, _ => s2889
    | 10, _ => s2890
    | 11, _ => s2891
    | 12, _ => s2892
    | 13, _ => s2893
    | 14, _ => s2894
    | j+15, h => absurd h (by omega))
theorem s2913 : all 29 22 2 (pl (pf 30 4 1 (good 500 cert))) = true :=
  all_split 28 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2895
  (fun k h => match k, h with
    | 0, _ => s2896
    | 1, _ => s2897
    | 2, _ => s2898
    | 3, _ => s2899
    | 4, _ => s2900
    | 5, _ => s2901
    | 6, _ => s2902
    | 7, _ => s2903
    | 8, _ => s2904
    | 9, _ => s2905
    | 10, _ => s2906
    | 11, _ => s2907
    | 12, _ => s2908
    | 13, _ => s2909
    | 14, _ => s2910
    | 15, _ => s2911
    | 16, _ => s2912
    | j+17, h => absurd h (by omega))
theorem s2933 : all 30 24 1 (pf 30 4 1 (good 500 cert)) = true :=
  all_split 29 24 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2913
  (fun k h => match k, h with
    | 0, _ => s2914
    | 1, _ => s2915
    | 2, _ => s2916
    | 3, _ => s2917
    | 4, _ => s2918
    | 5, _ => s2919
    | 6, _ => s2920
    | 7, _ => s2921
    | 8, _ => s2922
    | 9, _ => s2923
    | 10, _ => s2924
    | 11, _ => s2925
    | 12, _ => s2926
    | 13, _ => s2927
    | 14, _ => s2928
    | 15, _ => s2929
    | 16, _ => s2930
    | 17, _ => s2931
    | 18, _ => s2932
    | j+19, h => absurd h (by omega))
theorem s2951 : all 27 20 4 (pl (pl (pl (pf 30 2 1 (good 500 cert))))) = true :=
  all_split 26 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2935
  (fun k h => match k, h with
    | 0, _ => s2936
    | 1, _ => s2937
    | 2, _ => s2938
    | 3, _ => s2939
    | 4, _ => s2940
    | 5, _ => s2941
    | 6, _ => s2942
    | 7, _ => s2943
    | 8, _ => s2944
    | 9, _ => s2945
    | 10, _ => s2946
    | 11, _ => s2947
    | 12, _ => s2948
    | 13, _ => s2949
    | 14, _ => s2950
    | j+15, h => absurd h (by omega))
theorem s2969 : all 28 22 3 (pl (pl (pf 30 2 1 (good 500 cert)))) = true :=
  all_split 27 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2951
  (fun k h => match k, h with
    | 0, _ => s2952
    | 1, _ => s2953
    | 2, _ => s2954
    | 3, _ => s2955
    | 4, _ => s2956
    | 5, _ => s2957
    | 6, _ => s2958
    | 7, _ => s2959
    | 8, _ => s2960
    | 9, _ => s2961
    | 10, _ => s2962
    | 11, _ => s2963
    | 12, _ => s2964
    | 13, _ => s2965
    | 14, _ => s2966
    | 15, _ => s2967
    | 16, _ => s2968
    | j+17, h => absurd h (by omega))
theorem s3004 : all 28 20 2 (pf 28 2 2 (pl (pf 30 2 1 (good 500 cert)))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2988
  (fun k h => match k, h with
    | 0, _ => s2989
    | 1, _ => s2990
    | 2, _ => s2991
    | 3, _ => s2992
    | 4, _ => s2993
    | 5, _ => s2994
    | 6, _ => s2995
    | 7, _ => s2996
    | 8, _ => s2997
    | 9, _ => s2998
    | 10, _ => s2999
    | 11, _ => s3000
    | 12, _ => s3001
    | 13, _ => s3002
    | 14, _ => s3003
    | j+15, h => absurd h (by omega))
theorem s3005 : all 29 24 2 (pl (pf 30 2 1 (good 500 cert))) = true :=
  all_split 28 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2969
  (fun k h => match k, h with
    | 0, _ => s2970
    | 1, _ => s2971
    | 2, _ => s2972
    | 3, _ => s2973
    | 4, _ => s2974
    | 5, _ => s2975
    | 6, _ => s2976
    | 7, _ => s2977
    | 8, _ => s2978
    | 9, _ => s2979
    | 10, _ => s2980
    | 11, _ => s2981
    | 12, _ => s2982
    | 13, _ => s2983
    | 14, _ => s2984
    | 15, _ => s2985
    | 16, _ => s2986
    | 17, _ => s2987
    | 18, _ => s3004
    | j+19, h => absurd h (by omega))
theorem s3042 : all 28 20 2 (pl (pf 29 2 1 (pf 30 2 1 (good 500 cert)))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3026
  (fun k h => match k, h with
    | 0, _ => s3027
    | 1, _ => s3028
    | 2, _ => s3029
    | 3, _ => s3030
    | 4, _ => s3031
    | 5, _ => s3032
    | 6, _ => s3033
    | 7, _ => s3034
    | 8, _ => s3035
    | 9, _ => s3036
    | 10, _ => s3037
    | 11, _ => s3038
    | 12, _ => s3039
    | 13, _ => s3040
    | 14, _ => s3041
    | j+15, h => absurd h (by omega))
theorem s3060 : all 29 22 1 (pf 29 2 1 (pf 30 2 1 (good 500 cert))) = true :=
  all_split 28 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3042
  (fun k h => match k, h with
    | 0, _ => s3043
    | 1, _ => s3044
    | 2, _ => s3045
    | 3, _ => s3046
    | 4, _ => s3047
    | 5, _ => s3048
    | 6, _ => s3049
    | 7, _ => s3050
    | 8, _ => s3051
    | 9, _ => s3052
    | 10, _ => s3053
    | 11, _ => s3054
    | 12, _ => s3055
    | 13, _ => s3056
    | 14, _ => s3057
    | 15, _ => s3058
    | 16, _ => s3059
    | j+17, h => absurd h (by omega))
theorem s3061 : all 30 26 1 (pf 30 2 1 (good 500 cert)) = true :=
  all_split 29 26 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3005
  (fun k h => match k, h with
    | 0, _ => s3006
    | 1, _ => s3007
    | 2, _ => s3008
    | 3, _ => s3009
    | 4, _ => s3010
    | 5, _ => s3011
    | 6, _ => s3012
    | 7, _ => s3013
    | 8, _ => s3014
    | 9, _ => s3015
    | 10, _ => s3016
    | 11, _ => s3017
    | 12, _ => s3018
    | 13, _ => s3019
    | 14, _ => s3020
    | 15, _ => s3021
    | 16, _ => s3022
    | 17, _ => s3023
    | 18, _ => s3024
    | 19, _ => s3025
    | 20, _ => s3060
    | j+21, h => absurd h (by omega))
theorem s3062 : all 31 30 1 (good 500 cert) = true :=
  all_split 30 30 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2601
  (fun k h => match k, h with
    | 0, _ => s2602
    | 1, _ => s2603
    | 2, _ => s2605
    | 3, _ => s2607
    | 4, _ => s2611
    | 5, _ => s2612
    | 6, _ => s2621
    | 7, _ => s2627
    | 8, _ => s2638
    | 9, _ => s2646
    | 10, _ => s2661
    | 11, _ => s2671
    | 12, _ => s2682
    | 13, _ => s2694
    | 14, _ => s2717
    | 15, _ => s2731
    | 16, _ => s2758
    | 17, _ => s2774
    | 18, _ => s2805
    | 19, _ => s2806
    | 20, _ => s2841
    | 21, _ => s2878
    | 22, _ => s2933
    | 23, _ => s2934
    | 24, _ => s3061
    | j+25, h => absurd h (by omega))
theorem s3078 : all 26 19 6 (pl (pl (pl (pl (pl (pl (good 500 cert))))))) = true :=
  all_split 25 19 6 _ (by omega)
  (fun h => absurd h (by decide))
  s3063
  (fun k h => match k, h with
    | 0, _ => s3064
    | 1, _ => s3065
    | 2, _ => s3066
    | 3, _ => s3067
    | 4, _ => s3068
    | 5, _ => s3069
    | 6, _ => s3070
    | 7, _ => s3071
    | 8, _ => s3072
    | 9, _ => s3073
    | 10, _ => s3074
    | 11, _ => s3075
    | 12, _ => s3076
    | 13, _ => s3077
    | j+14, h => absurd h (by omega))
theorem s3095 : all 27 21 5 (pl (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 26 21 5 _ (by omega)
  (fun h => absurd h (by decide))
  s3078
  (fun k h => match k, h with
    | 0, _ => s3079
    | 1, _ => s3080
    | 2, _ => s3081
    | 3, _ => s3082
    | 4, _ => s3083
    | 5, _ => s3084
    | 6, _ => s3085
    | 7, _ => s3086
    | 8, _ => s3087
    | 9, _ => s3088
    | 10, _ => s3089
    | 11, _ => s3090
    | 12, _ => s3091
    | 13, _ => s3092
    | 14, _ => s3093
    | 15, _ => s3094
    | j+16, h => absurd h (by omega))
theorem s3114 : all 28 23 4 (pl (pl (pl (pl (good 500 cert))))) = true :=
  all_split 27 23 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3095
  (fun k h => match k, h with
    | 0, _ => s3096
    | 1, _ => s3097
    | 2, _ => s3098
    | 3, _ => s3099
    | 4, _ => s3100
    | 5, _ => s3101
    | 6, _ => s3102
    | 7, _ => s3103
    | 8, _ => s3104
    | 9, _ => s3105
    | 10, _ => s3106
    | 11, _ => s3107
    | 12, _ => s3108
    | 13, _ => s3109
    | 14, _ => s3110
    | 15, _ => s3111
    | 16, _ => s3112
    | 17, _ => s3113
    | j+18, h => absurd h (by omega))
theorem s3119 : all 28 4 3 (pf 28 19 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 27 4 3 _ (by omega)
  (fun _ => (of_pf s3117))
  s3118
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3149 : all 28 19 3 (pf 28 4 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 27 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3134
  (fun k h => match k, h with
    | 0, _ => s3135
    | 1, _ => s3136
    | 2, _ => s3137
    | 3, _ => s3138
    | 4, _ => s3139
    | 5, _ => s3140
    | 6, _ => s3141
    | 7, _ => s3142
    | 8, _ => s3143
    | 9, _ => s3144
    | 10, _ => s3145
    | 11, _ => s3146
    | 12, _ => s3147
    | 13, _ => s3148
    | j+14, h => absurd h (by omega))
theorem s3166 : all 28 20 3 (pf 28 3 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 27 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3150
  (fun k h => match k, h with
    | 0, _ => s3151
    | 1, _ => s3152
    | 2, _ => s3153
    | 3, _ => s3154
    | 4, _ => s3155
    | 5, _ => s3156
    | 6, _ => s3157
    | 7, _ => s3158
    | 8, _ => s3159
    | 9, _ => s3160
    | 10, _ => s3161
    | 11, _ => s3162
    | 12, _ => s3163
    | 13, _ => s3164
    | 14, _ => s3165
    | j+15, h => absurd h (by omega))
theorem s3184 : all 28 21 3 (pf 28 2 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 27 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3167
  (fun k h => match k, h with
    | 0, _ => s3168
    | 1, _ => s3169
    | 2, _ => s3170
    | 3, _ => s3171
    | 4, _ => s3172
    | 5, _ => s3173
    | 6, _ => s3174
    | 7, _ => s3175
    | 8, _ => s3176
    | 9, _ => s3177
    | 10, _ => s3178
    | 11, _ => s3179
    | 12, _ => s3180
    | 13, _ => s3181
    | 14, _ => s3182
    | 15, _ => s3183
    | j+16, h => absurd h (by omega))
theorem s3185 : all 29 25 3 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 28 25 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3114
  (fun k h => match k, h with
    | 0, _ => s3115
    | 1, _ => s3116
    | 2, _ => s3119
    | 3, _ => s3120
    | 4, _ => s3121
    | 5, _ => s3122
    | 6, _ => s3123
    | 7, _ => s3124
    | 8, _ => s3125
    | 9, _ => s3126
    | 10, _ => s3127
    | 11, _ => s3128
    | 12, _ => s3129
    | 13, _ => s3130
    | 14, _ => s3131
    | 15, _ => s3132
    | 16, _ => s3133
    | 17, _ => s3149
    | 18, _ => s3166
    | 19, _ => s3184
    | j+20, h => absurd h (by omega))
theorem s3189 : all 29 4 2 (pf 29 21 2 (pl (pl (good 500 cert)))) = true :=
  all_split 28 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3188
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3191 : all 29 5 2 (pf 29 20 2 (pl (pl (good 500 cert)))) = true :=
  all_split 28 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3190
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3194 : all 28 4 3 (pl (pf 29 19 2 (pl (pl (good 500 cert))))) = true :=
  all_split 27 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s3192)))
  s3193
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3196 : all 29 6 2 (pf 29 19 2 (pl (pl (good 500 cert)))) = true :=
  all_split 28 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3194
  (fun k h => match k, h with
    | 0, _ => s3195
    | j+1, h => absurd h (by omega))
theorem s3202 : all 29 8 2 (pf 29 17 2 (pl (pl (good 500 cert)))) = true :=
  all_split 28 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3198
  (fun k h => match k, h with
    | 0, _ => s3199
    | 1, _ => s3200
    | 2, _ => s3201
    | j+3, h => absurd h (by omega))
theorem s3224 : all 29 17 2 (pf 29 8 2 (pl (pl (good 500 cert)))) = true :=
  all_split 28 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3211
  (fun k h => match k, h with
    | 0, _ => s3212
    | 1, _ => s3213
    | 2, _ => s3214
    | 3, _ => s3215
    | 4, _ => s3216
    | 5, _ => s3217
    | 6, _ => s3218
    | 7, _ => s3219
    | 8, _ => s3220
    | 9, _ => s3221
    | 10, _ => s3222
    | 11, _ => s3223
    | j+12, h => absurd h (by omega))
theorem s3241 : all 29 19 2 (pf 29 6 2 (pl (pl (good 500 cert)))) = true :=
  all_split 28 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3226
  (fun k h => match k, h with
    | 0, _ => s3227
    | 1, _ => s3228
    | 2, _ => s3229
    | 3, _ => s3230
    | 4, _ => s3231
    | 5, _ => s3232
    | 6, _ => s3233
    | 7, _ => s3234
    | 8, _ => s3235
    | 9, _ => s3236
    | 10, _ => s3237
    | 11, _ => s3238
    | 12, _ => s3239
    | 13, _ => s3240
    | j+14, h => absurd h (by omega))
theorem s3258 : all 29 20 2 (pf 29 5 2 (pl (pl (good 500 cert)))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3242
  (fun k h => match k, h with
    | 0, _ => s3243
    | 1, _ => s3244
    | 2, _ => s3245
    | 3, _ => s3246
    | 4, _ => s3247
    | 5, _ => s3248
    | 6, _ => s3249
    | 7, _ => s3250
    | 8, _ => s3251
    | 9, _ => s3252
    | 10, _ => s3253
    | 11, _ => s3254
    | 12, _ => s3255
    | 13, _ => s3256
    | 14, _ => s3257
    | j+15, h => absurd h (by omega))
theorem s3276 : all 29 21 2 (pf 29 4 2 (pl (pl (good 500 cert)))) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3259
  (fun k h => match k, h with
    | 0, _ => s3260
    | 1, _ => s3261
    | 2, _ => s3262
    | 3, _ => s3263
    | 4, _ => s3264
    | 5, _ => s3265
    | 6, _ => s3266
    | 7, _ => s3267
    | 8, _ => s3268
    | 9, _ => s3269
    | 10, _ => s3270
    | 11, _ => s3271
    | 12, _ => s3272
    | 13, _ => s3273
    | 14, _ => s3274
    | 15, _ => s3275
    | j+16, h => absurd h (by omega))
theorem s3293 : all 28 20 3 (pl (pf 29 3 2 (pl (pl (good 500 cert))))) = true :=
  all_split 27 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3277
  (fun k h => match k, h with
    | 0, _ => s3278
    | 1, _ => s3279
    | 2, _ => s3280
    | 3, _ => s3281
    | 4, _ => s3282
    | 5, _ => s3283
    | 6, _ => s3284
    | 7, _ => s3285
    | 8, _ => s3286
    | 9, _ => s3287
    | 10, _ => s3288
    | 11, _ => s3289
    | 12, _ => s3290
    | 13, _ => s3291
    | 14, _ => s3292
    | j+15, h => absurd h (by omega))
theorem s3311 : all 29 22 2 (pf 29 3 2 (pl (pl (good 500 cert)))) = true :=
  all_split 28 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3293
  (fun k h => match k, h with
    | 0, _ => s3294
    | 1, _ => s3295
    | 2, _ => s3296
    | 3, _ => s3297
    | 4, _ => s3298
    | 5, _ => s3299
    | 6, _ => s3300
    | 7, _ => s3301
    | 8, _ => s3302
    | 9, _ => s3303
    | 10, _ => s3304
    | 11, _ => s3305
    | 12, _ => s3306
    | 13, _ => s3307
    | 14, _ => s3308
    | 15, _ => s3309
    | 16, _ => s3310
    | j+17, h => absurd h (by omega))
theorem s3329 : all 28 21 3 (pl (pf 29 2 2 (pl (pl (good 500 cert))))) = true :=
  all_split 27 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3312
  (fun k h => match k, h with
    | 0, _ => s3313
    | 1, _ => s3314
    | 2, _ => s3315
    | 3, _ => s3316
    | 4, _ => s3317
    | 5, _ => s3318
    | 6, _ => s3319
    | 7, _ => s3320
    | 8, _ => s3321
    | 9, _ => s3322
    | 10, _ => s3323
    | 11, _ => s3324
    | 12, _ => s3325
    | 13, _ => s3326
    | 14, _ => s3327
    | 15, _ => s3328
    | j+16, h => absurd h (by omega))
theorem s3348 : all 29 23 2 (pf 29 2 2 (pl (pl (good 500 cert)))) = true :=
  all_split 28 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3329
  (fun k h => match k, h with
    | 0, _ => s3330
    | 1, _ => s3331
    | 2, _ => s3332
    | 3, _ => s3333
    | 4, _ => s3334
    | 5, _ => s3335
    | 6, _ => s3336
    | 7, _ => s3337
    | 8, _ => s3338
    | 9, _ => s3339
    | 10, _ => s3340
    | 11, _ => s3341
    | 12, _ => s3342
    | 13, _ => s3343
    | 14, _ => s3344
    | 15, _ => s3345
    | 16, _ => s3346
    | 17, _ => s3347
    | j+18, h => absurd h (by omega))
theorem s3349 : all 30 27 2 (pl (pl (good 500 cert))) = true :=
  all_split 29 27 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3185
  (fun k h => match k, h with
    | 0, _ => s3186
    | 1, _ => s3187
    | 2, _ => s3189
    | 3, _ => s3191
    | 4, _ => s3196
    | 5, _ => s3197
    | 6, _ => s3202
    | 7, _ => s3203
    | 8, _ => s3204
    | 9, _ => s3205
    | 10, _ => s3206
    | 11, _ => s3207
    | 12, _ => s3208
    | 13, _ => s3209
    | 14, _ => s3210
    | 15, _ => s3224
    | 16, _ => s3225
    | 17, _ => s3241
    | 18, _ => s3258
    | 19, _ => s3276
    | 20, _ => s3311
    | 21, _ => s3348
    | j+22, h => absurd h (by omega))
theorem s3353 : all 30 4 1 (pf 30 23 1 (pl (good 500 cert))) = true :=
  all_split 29 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3352
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3355 : all 30 5 1 (pf 30 22 1 (pl (good 500 cert))) = true :=
  all_split 29 5 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3354
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3358 : all 30 6 1 (pf 30 21 1 (pl (good 500 cert))) = true :=
  all_split 29 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3356
  (fun k h => match k, h with
    | 0, _ => s3357
    | j+1, h => absurd h (by omega))
theorem s3364 : all 30 8 1 (pf 30 19 1 (pl (good 500 cert))) = true :=
  all_split 29 8 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3360
  (fun k h => match k, h with
    | 0, _ => s3361
    | 1, _ => s3362
    | 2, _ => s3363
    | j+3, h => absurd h (by omega))
theorem s3372 : all 30 10 1 (pf 30 17 1 (pl (good 500 cert))) = true :=
  all_split 29 10 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3366
  (fun k h => match k, h with
    | 0, _ => s3367
    | 1, _ => s3368
    | 2, _ => s3369
    | 3, _ => s3370
    | 4, _ => s3371
    | j+5, h => absurd h (by omega))
theorem s3392 : all 30 17 1 (pf 30 10 1 (pl (good 500 cert))) = true :=
  all_split 29 17 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3379
  (fun k h => match k, h with
    | 0, _ => s3380
    | 1, _ => s3381
    | 2, _ => s3382
    | 3, _ => s3383
    | 4, _ => s3384
    | 5, _ => s3385
    | 6, _ => s3386
    | 7, _ => s3387
    | 8, _ => s3388
    | 9, _ => s3389
    | 10, _ => s3390
    | 11, _ => s3391
    | j+12, h => absurd h (by omega))
theorem s3409 : all 30 19 1 (pf 30 8 1 (pl (good 500 cert))) = true :=
  all_split 29 19 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3394
  (fun k h => match k, h with
    | 0, _ => s3395
    | 1, _ => s3396
    | 2, _ => s3397
    | 3, _ => s3398
    | 4, _ => s3399
    | 5, _ => s3400
    | 6, _ => s3401
    | 7, _ => s3402
    | 8, _ => s3403
    | 9, _ => s3404
    | 10, _ => s3405
    | 11, _ => s3406
    | 12, _ => s3407
    | 13, _ => s3408
    | j+14, h => absurd h (by omega))
theorem s3426 : all 29 19 2 (pl (pf 30 6 1 (pl (good 500 cert)))) = true :=
  all_split 28 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3411
  (fun k h => match k, h with
    | 0, _ => s3412
    | 1, _ => s3413
    | 2, _ => s3414
    | 3, _ => s3415
    | 4, _ => s3416
    | 5, _ => s3417
    | 6, _ => s3418
    | 7, _ => s3419
    | 8, _ => s3420
    | 9, _ => s3421
    | 10, _ => s3422
    | 11, _ => s3423
    | 12, _ => s3424
    | 13, _ => s3425
    | j+14, h => absurd h (by omega))
theorem s3443 : all 30 21 1 (pf 30 6 1 (pl (good 500 cert))) = true :=
  all_split 29 21 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3426
  (fun k h => match k, h with
    | 0, _ => s3427
    | 1, _ => s3428
    | 2, _ => s3429
    | 3, _ => s3430
    | 4, _ => s3431
    | 5, _ => s3432
    | 6, _ => s3433
    | 7, _ => s3434
    | 8, _ => s3435
    | 9, _ => s3436
    | 10, _ => s3437
    | 11, _ => s3438
    | 12, _ => s3439
    | 13, _ => s3440
    | 14, _ => s3441
    | 15, _ => s3442
    | j+16, h => absurd h (by omega))
theorem s3460 : all 29 20 2 (pl (pf 30 5 1 (pl (good 500 cert)))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3444
  (fun k h => match k, h with
    | 0, _ => s3445
    | 1, _ => s3446
    | 2, _ => s3447
    | 3, _ => s3448
    | 4, _ => s3449
    | 5, _ => s3450
    | 6, _ => s3451
    | 7, _ => s3452
    | 8, _ => s3453
    | 9, _ => s3454
    | 10, _ => s3455
    | 11, _ => s3456
    | 12, _ => s3457
    | 13, _ => s3458
    | 14, _ => s3459
    | j+15, h => absurd h (by omega))
theorem s3478 : all 30 22 1 (pf 30 5 1 (pl (good 500 cert))) = true :=
  all_split 29 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3460
  (fun k h => match k, h with
    | 0, _ => s3461
    | 1, _ => s3462
    | 2, _ => s3463
    | 3, _ => s3464
    | 4, _ => s3465
    | 5, _ => s3466
    | 6, _ => s3467
    | 7, _ => s3468
    | 8, _ => s3469
    | 9, _ => s3470
    | 10, _ => s3471
    | 11, _ => s3472
    | 12, _ => s3473
    | 13, _ => s3474
    | 14, _ => s3475
    | 15, _ => s3476
    | 16, _ => s3477
    | j+17, h => absurd h (by omega))
theorem s3496 : all 29 21 2 (pl (pf 30 4 1 (pl (good 500 cert)))) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3479
  (fun k h => match k, h with
    | 0, _ => s3480
    | 1, _ => s3481
    | 2, _ => s3482
    | 3, _ => s3483
    | 4, _ => s3484
    | 5, _ => s3485
    | 6, _ => s3486
    | 7, _ => s3487
    | 8, _ => s3488
    | 9, _ => s3489
    | 10, _ => s3490
    | 11, _ => s3491
    | 12, _ => s3492
    | 13, _ => s3493
    | 14, _ => s3494
    | 15, _ => s3495
    | j+16, h => absurd h (by omega))
theorem s3515 : all 30 23 1 (pf 30 4 1 (pl (good 500 cert))) = true :=
  all_split 29 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3496
  (fun k h => match k, h with
    | 0, _ => s3497
    | 1, _ => s3498
    | 2, _ => s3499
    | 3, _ => s3500
    | 4, _ => s3501
    | 5, _ => s3502
    | 6, _ => s3503
    | 7, _ => s3504
    | 8, _ => s3505
    | 9, _ => s3506
    | 10, _ => s3507
    | 11, _ => s3508
    | 12, _ => s3509
    | 13, _ => s3510
    | 14, _ => s3511
    | 15, _ => s3512
    | 16, _ => s3513
    | 17, _ => s3514
    | j+18, h => absurd h (by omega))
theorem s3534 : all 28 21 3 (pl (pl (pf 30 2 1 (pl (good 500 cert))))) = true :=
  all_split 27 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3517
  (fun k h => match k, h with
    | 0, _ => s3518
    | 1, _ => s3519
    | 2, _ => s3520
    | 3, _ => s3521
    | 4, _ => s3522
    | 5, _ => s3523
    | 6, _ => s3524
    | 7, _ => s3525
    | 8, _ => s3526
    | 9, _ => s3527
    | 10, _ => s3528
    | 11, _ => s3529
    | 12, _ => s3530
    | 13, _ => s3531
    | 14, _ => s3532
    | 15, _ => s3533
    | j+16, h => absurd h (by omega))
theorem s3553 : all 29 23 2 (pl (pf 30 2 1 (pl (good 500 cert)))) = true :=
  all_split 28 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3534
  (fun k h => match k, h with
    | 0, _ => s3535
    | 1, _ => s3536
    | 2, _ => s3537
    | 3, _ => s3538
    | 4, _ => s3539
    | 5, _ => s3540
    | 6, _ => s3541
    | 7, _ => s3542
    | 8, _ => s3543
    | 9, _ => s3544
    | 10, _ => s3545
    | 11, _ => s3546
    | 12, _ => s3547
    | 13, _ => s3548
    | 14, _ => s3549
    | 15, _ => s3550
    | 16, _ => s3551
    | 17, _ => s3552
    | j+18, h => absurd h (by omega))
theorem s3574 : all 30 25 1 (pf 30 2 1 (pl (good 500 cert))) = true :=
  all_split 29 25 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3553
  (fun k h => match k, h with
    | 0, _ => s3554
    | 1, _ => s3555
    | 2, _ => s3556
    | 3, _ => s3557
    | 4, _ => s3558
    | 5, _ => s3559
    | 6, _ => s3560
    | 7, _ => s3561
    | 8, _ => s3562
    | 9, _ => s3563
    | 10, _ => s3564
    | 11, _ => s3565
    | 12, _ => s3566
    | 13, _ => s3567
    | 14, _ => s3568
    | 15, _ => s3569
    | 16, _ => s3570
    | 17, _ => s3571
    | 18, _ => s3572
    | 19, _ => s3573
    | j+20, h => absurd h (by omega))
theorem s3575 : all 31 29 1 (pl (good 500 cert)) = true :=
  all_split 30 29 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3349
  (fun k h => match k, h with
    | 0, _ => s3350
    | 1, _ => s3351
    | 2, _ => s3353
    | 3, _ => s3355
    | 4, _ => s3358
    | 5, _ => s3359
    | 6, _ => s3364
    | 7, _ => s3365
    | 8, _ => s3372
    | 9, _ => s3373
    | 10, _ => s3374
    | 11, _ => s3375
    | 12, _ => s3376
    | 13, _ => s3377
    | 14, _ => s3378
    | 15, _ => s3392
    | 16, _ => s3393
    | 17, _ => s3409
    | 18, _ => s3410
    | 19, _ => s3443
    | 20, _ => s3478
    | 21, _ => s3515
    | 22, _ => s3516
    | 23, _ => s3574
    | j+24, h => absurd h (by omega))
theorem s3579 : all 31 4 0 (pf 31 25 0 (good 500 cert)) = true :=
  all_split 30 4 0 _ (by omega)
  (fun h => absurd h (by decide))
  s3578
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3582 : all 30 4 1 (pl (pf 31 23 0 (good 500 cert))) = true :=
  all_split 29 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3581
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3584 : all 31 6 0 (pf 31 23 0 (good 500 cert)) = true :=
  all_split 30 6 0 _ (by omega)
  (fun h => absurd h (by decide))
  s3582
  (fun k h => match k, h with
    | 0, _ => s3583
    | j+1, h => absurd h (by omega))
theorem s3620 : all 31 23 0 (pf 31 6 0 (good 500 cert)) = true :=
  all_split 30 23 0 _ (by omega)
  (fun h => absurd h (by decide))
  s3601
  (fun k h => match k, h with
    | 0, _ => s3602
    | 1, _ => s3603
    | 2, _ => s3604
    | 3, _ => s3605
    | 4, _ => s3606
    | 5, _ => s3607
    | 6, _ => s3608
    | 7, _ => s3609
    | 8, _ => s3610
    | 9, _ => s3611
    | 10, _ => s3612
    | 11, _ => s3613
    | 12, _ => s3614
    | 13, _ => s3615
    | 14, _ => s3616
    | 15, _ => s3617
    | 16, _ => s3618
    | 17, _ => s3619
    | j+18, h => absurd h (by omega))
theorem s3639 : all 29 21 2 (pl (pl (pf 31 4 0 (good 500 cert)))) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3622
  (fun k h => match k, h with
    | 0, _ => s3623
    | 1, _ => s3624
    | 2, _ => s3625
    | 3, _ => s3626
    | 4, _ => s3627
    | 5, _ => s3628
    | 6, _ => s3629
    | 7, _ => s3630
    | 8, _ => s3631
    | 9, _ => s3632
    | 10, _ => s3633
    | 11, _ => s3634
    | 12, _ => s3635
    | 13, _ => s3636
    | 14, _ => s3637
    | 15, _ => s3638
    | j+16, h => absurd h (by omega))
theorem s3658 : all 30 23 1 (pl (pf 31 4 0 (good 500 cert))) = true :=
  all_split 29 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3639
  (fun k h => match k, h with
    | 0, _ => s3640
    | 1, _ => s3641
    | 2, _ => s3642
    | 3, _ => s3643
    | 4, _ => s3644
    | 5, _ => s3645
    | 6, _ => s3646
    | 7, _ => s3647
    | 8, _ => s3648
    | 9, _ => s3649
    | 10, _ => s3650
    | 11, _ => s3651
    | 12, _ => s3652
    | 13, _ => s3653
    | 14, _ => s3654
    | 15, _ => s3655
    | 16, _ => s3656
    | 17, _ => s3657
    | j+18, h => absurd h (by omega))
theorem s3679 : all 31 25 0 (pf 31 4 0 (good 500 cert)) = true :=
  all_split 30 25 0 _ (by omega)
  (fun h => absurd h (by decide))
  s3658
  (fun k h => match k, h with
    | 0, _ => s3659
    | 1, _ => s3660
    | 2, _ => s3661
    | 3, _ => s3662
    | 4, _ => s3663
    | 5, _ => s3664
    | 6, _ => s3665
    | 7, _ => s3666
    | 8, _ => s3667
    | 9, _ => s3668
    | 10, _ => s3669
    | 11, _ => s3670
    | 12, _ => s3671
    | 13, _ => s3672
    | 14, _ => s3673
    | 15, _ => s3674
    | 16, _ => s3675
    | 17, _ => s3676
    | 18, _ => s3677
    | 19, _ => s3678
    | j+20, h => absurd h (by omega))
theorem s3682 : all 32 31 0 (good 500 cert) = true :=
  all_split 31 31 0 _ (by omega)
  (fun h => absurd h (by decide))
  s3575
  (fun k h => match k, h with
    | 0, _ => s3576
    | 1, _ => s3577
    | 2, _ => s3579
    | 3, _ => s3580
    | 4, _ => s3584
    | 5, _ => s3585
    | 6, _ => s3586
    | 7, _ => s3587
    | 8, _ => s3588
    | 9, _ => s3589
    | 10, _ => s3590
    | 11, _ => s3591
    | 12, _ => s3592
    | 13, _ => s3593
    | 14, _ => s3594
    | 15, _ => s3595
    | 16, _ => s3596
    | 17, _ => s3597
    | 18, _ => s3598
    | 19, _ => s3599
    | 20, _ => s3600
    | 21, _ => s3620
    | 22, _ => s3621
    | 23, _ => s3679
    | 24, _ => s3680
    | 25, _ => s3681
    | j+26, h => absurd h (by omega))
theorem s3699 : all 27 20 6 (pl (pl (pl (pl (pl (pl (good 500 cert))))))) = true :=
  all_split 26 20 6 _ (by omega)
  (fun h => absurd h (by decide))
  s3683
  (fun k h => match k, h with
    | 0, _ => s3684
    | 1, _ => s3685
    | 2, _ => s3686
    | 3, _ => s3687
    | 4, _ => s3688
    | 5, _ => s3689
    | 6, _ => s3690
    | 7, _ => s3691
    | 8, _ => s3692
    | 9, _ => s3693
    | 10, _ => s3694
    | 11, _ => s3695
    | 12, _ => s3696
    | 13, _ => s3697
    | 14, _ => s3698
    | j+15, h => absurd h (by omega))
theorem s3717 : all 28 22 5 (pl (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 27 22 5 _ (by omega)
  (fun h => absurd h (by decide))
  s3699
  (fun k h => match k, h with
    | 0, _ => s3700
    | 1, _ => s3701
    | 2, _ => s3702
    | 3, _ => s3703
    | 4, _ => s3704
    | 5, _ => s3705
    | 6, _ => s3706
    | 7, _ => s3707
    | 8, _ => s3708
    | 9, _ => s3709
    | 10, _ => s3710
    | 11, _ => s3711
    | 12, _ => s3712
    | 13, _ => s3713
    | 14, _ => s3714
    | 15, _ => s3715
    | 16, _ => s3716
    | j+17, h => absurd h (by omega))
theorem s3722 : all 28 4 4 (pf 28 18 4 (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 27 4 4 _ (by omega)
  (fun _ => (of_pf s3720))
  s3721
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3750 : all 28 18 4 (pf 28 4 4 (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 27 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3736
  (fun k h => match k, h with
    | 0, _ => s3737
    | 1, _ => s3738
    | 2, _ => s3739
    | 3, _ => s3740
    | 4, _ => s3741
    | 5, _ => s3742
    | 6, _ => s3743
    | 7, _ => s3744
    | 8, _ => s3745
    | 9, _ => s3746
    | 10, _ => s3747
    | 11, _ => s3748
    | 12, _ => s3749
    | j+13, h => absurd h (by omega))
theorem s3768 : all 28 20 4 (pf 28 2 4 (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 27 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3752
  (fun k h => match k, h with
    | 0, _ => s3753
    | 1, _ => s3754
    | 2, _ => s3755
    | 3, _ => s3756
    | 4, _ => s3757
    | 5, _ => s3758
    | 6, _ => s3759
    | 7, _ => s3760
    | 8, _ => s3761
    | 9, _ => s3762
    | 10, _ => s3763
    | 11, _ => s3764
    | 12, _ => s3765
    | 13, _ => s3766
    | 14, _ => s3767
    | j+15, h => absurd h (by omega))
theorem s3769 : all 29 24 4 (pl (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 24 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3717
  (fun k h => match k, h with
    | 0, _ => s3718
    | 1, _ => s3719
    | 2, _ => s3722
    | 3, _ => s3723
    | 4, _ => s3724
    | 5, _ => s3725
    | 6, _ => s3726
    | 7, _ => s3727
    | 8, _ => s3728
    | 9, _ => s3729
    | 10, _ => s3730
    | 11, _ => s3731
    | 12, _ => s3732
    | 13, _ => s3733
    | 14, _ => s3734
    | 15, _ => s3735
    | 16, _ => s3750
    | 17, _ => s3751
    | 18, _ => s3768
    | j+19, h => absurd h (by omega))
theorem s3788 : all 29 20 3 (pa (.var 2) (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3772
  (fun k h => match k, h with
    | 0, _ => s3773
    | 1, _ => s3774
    | 2, _ => s3775
    | 3, _ => s3776
    | 4, _ => s3777
    | 5, _ => s3778
    | 6, _ => s3779
    | 7, _ => s3780
    | 8, _ => s3781
    | 9, _ => s3782
    | 10, _ => s3783
    | 11, _ => s3784
    | 12, _ => s3785
    | 13, _ => s3786
    | 14, _ => s3787
    | j+15, h => absurd h (by omega))
theorem s3790 : all 29 4 3 (pf 29 20 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 4 3 _ (by omega)
  (fun _ => (of_pf s3788))
  s3789
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3794 : all 29 6 3 (pf 29 18 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3792
  (fun k h => match k, h with
    | 0, _ => s3793
    | j+1, h => absurd h (by omega))
theorem s3800 : all 29 8 3 (pf 29 16 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3796
  (fun k h => match k, h with
    | 0, _ => s3797
    | 1, _ => s3798
    | 2, _ => s3799
    | j+3, h => absurd h (by omega))
theorem s3820 : all 29 16 3 (pf 29 8 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3808
  (fun k h => match k, h with
    | 0, _ => s3809
    | 1, _ => s3810
    | 2, _ => s3811
    | 3, _ => s3812
    | 4, _ => s3813
    | 5, _ => s3814
    | 6, _ => s3815
    | 7, _ => s3816
    | 8, _ => s3817
    | 9, _ => s3818
    | 10, _ => s3819
    | j+11, h => absurd h (by omega))
theorem s3836 : all 29 18 3 (pf 29 6 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3822
  (fun k h => match k, h with
    | 0, _ => s3823
    | 1, _ => s3824
    | 2, _ => s3825
    | 3, _ => s3826
    | 4, _ => s3827
    | 5, _ => s3828
    | 6, _ => s3829
    | 7, _ => s3830
    | 8, _ => s3831
    | 9, _ => s3832
    | 10, _ => s3833
    | 11, _ => s3834
    | 12, _ => s3835
    | j+13, h => absurd h (by omega))
theorem s3852 : all 28 18 4 (pl (pf 29 4 3 (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 27 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3838
  (fun k h => match k, h with
    | 0, _ => s3839
    | 1, _ => s3840
    | 2, _ => s3841
    | 3, _ => s3842
    | 4, _ => s3843
    | 5, _ => s3844
    | 6, _ => s3845
    | 7, _ => s3846
    | 8, _ => s3847
    | 9, _ => s3848
    | 10, _ => s3849
    | 11, _ => s3850
    | 12, _ => s3851
    | j+13, h => absurd h (by omega))
theorem s3868 : all 29 20 3 (pf 29 4 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3852
  (fun k h => match k, h with
    | 0, _ => s3853
    | 1, _ => s3854
    | 2, _ => s3855
    | 3, _ => s3856
    | 4, _ => s3857
    | 5, _ => s3858
    | 6, _ => s3859
    | 7, _ => s3860
    | 8, _ => s3861
    | 9, _ => s3862
    | 10, _ => s3863
    | 11, _ => s3864
    | 12, _ => s3865
    | 13, _ => s3866
    | 14, _ => s3867
    | j+15, h => absurd h (by omega))
theorem s3886 : all 29 21 3 (pf 29 3 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3869
  (fun k h => match k, h with
    | 0, _ => s3870
    | 1, _ => s3871
    | 2, _ => s3872
    | 3, _ => s3873
    | 4, _ => s3874
    | 5, _ => s3875
    | 6, _ => s3876
    | 7, _ => s3877
    | 8, _ => s3878
    | 9, _ => s3879
    | 10, _ => s3880
    | 11, _ => s3881
    | 12, _ => s3882
    | 13, _ => s3883
    | 14, _ => s3884
    | 15, _ => s3885
    | j+16, h => absurd h (by omega))
theorem s3903 : all 28 20 4 (pl (pf 29 2 3 (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 27 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3887
  (fun k h => match k, h with
    | 0, _ => s3888
    | 1, _ => s3889
    | 2, _ => s3890
    | 3, _ => s3891
    | 4, _ => s3892
    | 5, _ => s3893
    | 6, _ => s3894
    | 7, _ => s3895
    | 8, _ => s3896
    | 9, _ => s3897
    | 10, _ => s3898
    | 11, _ => s3899
    | 12, _ => s3900
    | 13, _ => s3901
    | 14, _ => s3902
    | j+15, h => absurd h (by omega))
theorem s3921 : all 29 22 3 (pf 29 2 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3903
  (fun k h => match k, h with
    | 0, _ => s3904
    | 1, _ => s3905
    | 2, _ => s3906
    | 3, _ => s3907
    | 4, _ => s3908
    | 5, _ => s3909
    | 6, _ => s3910
    | 7, _ => s3911
    | 8, _ => s3912
    | 9, _ => s3913
    | 10, _ => s3914
    | 11, _ => s3915
    | 12, _ => s3916
    | 13, _ => s3917
    | 14, _ => s3918
    | 15, _ => s3919
    | 16, _ => s3920
    | j+17, h => absurd h (by omega))
theorem s3922 : all 30 26 3 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 29 26 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3769
  (fun k h => match k, h with
    | 0, _ => s3770
    | 1, _ => s3771
    | 2, _ => s3790
    | 3, _ => s3791
    | 4, _ => s3794
    | 5, _ => s3795
    | 6, _ => s3800
    | 7, _ => s3801
    | 8, _ => s3802
    | 9, _ => s3803
    | 10, _ => s3804
    | 11, _ => s3805
    | 12, _ => s3806
    | 13, _ => s3807
    | 14, _ => s3820
    | 15, _ => s3821
    | 16, _ => s3836
    | 17, _ => s3837
    | 18, _ => s3868
    | 19, _ => s3886
    | 20, _ => s3921
    | j+21, h => absurd h (by omega))
theorem s3926 : all 30 4 2 (pf 30 22 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3925
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3928 : all 30 5 2 (pf 30 21 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3927
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3945 : all 30 20 2 (pa (.lam (.var 2)) (pl (pl (good 500 cert)))) = true :=
  all_split 29 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3929
  (fun k h => match k, h with
    | 0, _ => s3930
    | 1, _ => s3931
    | 2, _ => s3932
    | 3, _ => s3933
    | 4, _ => s3934
    | 5, _ => s3935
    | 6, _ => s3936
    | 7, _ => s3937
    | 8, _ => s3938
    | 9, _ => s3939
    | 10, _ => s3940
    | 11, _ => s3941
    | 12, _ => s3942
    | 13, _ => s3943
    | 14, _ => s3944
    | j+15, h => absurd h (by omega))
theorem s3947 : all 29 4 3 (pl (pf 30 20 2 (pl (pl (good 500 cert))))) = true :=
  all_split 28 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s3945)))
  s3946
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3949 : all 30 6 2 (pf 30 20 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3947
  (fun k h => match k, h with
    | 0, _ => s3948
    | j+1, h => absurd h (by omega))
theorem s3953 : all 30 7 2 (pf 30 19 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 7 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3950
  (fun k h => match k, h with
    | 0, _ => s3951
    | 1, _ => s3952
    | j+2, h => absurd h (by omega))
theorem s3958 : all 30 8 2 (pf 30 18 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3954
  (fun k h => match k, h with
    | 0, _ => s3955
    | 1, _ => s3956
    | 2, _ => s3957
    | j+3, h => absurd h (by omega))
theorem s3964 : all 30 9 2 (pf 30 17 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 9 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3959
  (fun k h => match k, h with
    | 0, _ => s3960
    | 1, _ => s3961
    | 2, _ => s3962
    | 3, _ => s3963
    | j+4, h => absurd h (by omega))
theorem s3971 : all 30 10 2 (pf 30 16 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3965
  (fun k h => match k, h with
    | 0, _ => s3966
    | 1, _ => s3967
    | 2, _ => s3968
    | 3, _ => s3969
    | 4, _ => s3970
    | j+5, h => absurd h (by omega))
theorem s3979 : all 30 11 2 (pf 30 15 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 11 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3972
  (fun k h => match k, h with
    | 0, _ => s3973
    | 1, _ => s3974
    | 2, _ => s3975
    | 3, _ => s3976
    | 4, _ => s3977
    | 5, _ => s3978
    | j+6, h => absurd h (by omega))
theorem s3988 : all 30 12 2 (pf 30 14 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 12 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3980
  (fun k h => match k, h with
    | 0, _ => s3981
    | 1, _ => s3982
    | 2, _ => s3983
    | 3, _ => s3984
    | 4, _ => s3985
    | 5, _ => s3986
    | 6, _ => s3987
    | j+7, h => absurd h (by omega))
theorem s3998 : all 30 13 2 (pf 30 13 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 13 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3989
  (fun k h => match k, h with
    | 0, _ => s3990
    | 1, _ => s3991
    | 2, _ => s3992
    | 3, _ => s3993
    | 4, _ => s3994
    | 5, _ => s3995
    | 6, _ => s3996
    | 7, _ => s3997
    | j+8, h => absurd h (by omega))
theorem s4009 : all 30 14 2 (pf 30 12 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3999
  (fun k h => match k, h with
    | 0, _ => s4000
    | 1, _ => s4001
    | 2, _ => s4002
    | 3, _ => s4003
    | 4, _ => s4004
    | 5, _ => s4005
    | 6, _ => s4006
    | 7, _ => s4007
    | 8, _ => s4008
    | j+9, h => absurd h (by omega))
theorem s4021 : all 30 15 2 (pf 30 11 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 15 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4010
  (fun k h => match k, h with
    | 0, _ => s4011
    | 1, _ => s4012
    | 2, _ => s4013
    | 3, _ => s4014
    | 4, _ => s4015
    | 5, _ => s4016
    | 6, _ => s4017
    | 7, _ => s4018
    | 8, _ => s4019
    | 9, _ => s4020
    | j+10, h => absurd h (by omega))
theorem s4034 : all 30 16 2 (pf 30 10 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4022
  (fun k h => match k, h with
    | 0, _ => s4023
    | 1, _ => s4024
    | 2, _ => s4025
    | 3, _ => s4026
    | 4, _ => s4027
    | 5, _ => s4028
    | 6, _ => s4029
    | 7, _ => s4030
    | 8, _ => s4031
    | 9, _ => s4032
    | 10, _ => s4033
    | j+11, h => absurd h (by omega))
theorem s4048 : all 30 17 2 (pf 30 9 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4035
  (fun k h => match k, h with
    | 0, _ => s4036
    | 1, _ => s4037
    | 2, _ => s4038
    | 3, _ => s4039
    | 4, _ => s4040
    | 5, _ => s4041
    | 6, _ => s4042
    | 7, _ => s4043
    | 8, _ => s4044
    | 9, _ => s4045
    | 10, _ => s4046
    | 11, _ => s4047
    | j+12, h => absurd h (by omega))
theorem s4063 : all 30 18 2 (pf 30 8 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4049
  (fun k h => match k, h with
    | 0, _ => s4050
    | 1, _ => s4051
    | 2, _ => s4052
    | 3, _ => s4053
    | 4, _ => s4054
    | 5, _ => s4055
    | 6, _ => s4056
    | 7, _ => s4057
    | 8, _ => s4058
    | 9, _ => s4059
    | 10, _ => s4060
    | 11, _ => s4061
    | 12, _ => s4062
    | j+13, h => absurd h (by omega))
theorem s4079 : all 30 19 2 (pf 30 7 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4064
  (fun k h => match k, h with
    | 0, _ => s4065
    | 1, _ => s4066
    | 2, _ => s4067
    | 3, _ => s4068
    | 4, _ => s4069
    | 5, _ => s4070
    | 6, _ => s4071
    | 7, _ => s4072
    | 8, _ => s4073
    | 9, _ => s4074
    | 10, _ => s4075
    | 11, _ => s4076
    | 12, _ => s4077
    | 13, _ => s4078
    | j+14, h => absurd h (by omega))
theorem s4094 : all 29 18 3 (pl (pf 30 6 2 (pl (pl (good 500 cert))))) = true :=
  all_split 28 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4080
  (fun k h => match k, h with
    | 0, _ => s4081
    | 1, _ => s4082
    | 2, _ => s4083
    | 3, _ => s4084
    | 4, _ => s4085
    | 5, _ => s4086
    | 6, _ => s4087
    | 7, _ => s4088
    | 8, _ => s4089
    | 9, _ => s4090
    | 10, _ => s4091
    | 11, _ => s4092
    | 12, _ => s4093
    | j+13, h => absurd h (by omega))
theorem s4110 : all 30 20 2 (pf 30 6 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4094
  (fun k h => match k, h with
    | 0, _ => s4095
    | 1, _ => s4096
    | 2, _ => s4097
    | 3, _ => s4098
    | 4, _ => s4099
    | 5, _ => s4100
    | 6, _ => s4101
    | 7, _ => s4102
    | 8, _ => s4103
    | 9, _ => s4104
    | 10, _ => s4105
    | 11, _ => s4106
    | 12, _ => s4107
    | 13, _ => s4108
    | 14, _ => s4109
    | j+15, h => absurd h (by omega))
theorem s4128 : all 30 21 2 (pf 30 5 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4111
  (fun k h => match k, h with
    | 0, _ => s4112
    | 1, _ => s4113
    | 2, _ => s4114
    | 3, _ => s4115
    | 4, _ => s4116
    | 5, _ => s4117
    | 6, _ => s4118
    | 7, _ => s4119
    | 8, _ => s4120
    | 9, _ => s4121
    | 10, _ => s4122
    | 11, _ => s4123
    | 12, _ => s4124
    | 13, _ => s4125
    | 14, _ => s4126
    | 15, _ => s4127
    | j+16, h => absurd h (by omega))
theorem s4145 : all 29 20 3 (pl (pf 30 4 2 (pl (pl (good 500 cert))))) = true :=
  all_split 28 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4129
  (fun k h => match k, h with
    | 0, _ => s4130
    | 1, _ => s4131
    | 2, _ => s4132
    | 3, _ => s4133
    | 4, _ => s4134
    | 5, _ => s4135
    | 6, _ => s4136
    | 7, _ => s4137
    | 8, _ => s4138
    | 9, _ => s4139
    | 10, _ => s4140
    | 11, _ => s4141
    | 12, _ => s4142
    | 13, _ => s4143
    | 14, _ => s4144
    | j+15, h => absurd h (by omega))
theorem s4163 : all 30 22 2 (pf 30 4 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4145
  (fun k h => match k, h with
    | 0, _ => s4146
    | 1, _ => s4147
    | 2, _ => s4148
    | 3, _ => s4149
    | 4, _ => s4150
    | 5, _ => s4151
    | 6, _ => s4152
    | 7, _ => s4153
    | 8, _ => s4154
    | 9, _ => s4155
    | 10, _ => s4156
    | 11, _ => s4157
    | 12, _ => s4158
    | 13, _ => s4159
    | 14, _ => s4160
    | 15, _ => s4161
    | 16, _ => s4162
    | j+17, h => absurd h (by omega))
theorem s4181 : all 29 21 3 (pl (pf 30 3 2 (pl (pl (good 500 cert))))) = true :=
  all_split 28 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4164
  (fun k h => match k, h with
    | 0, _ => s4165
    | 1, _ => s4166
    | 2, _ => s4167
    | 3, _ => s4168
    | 4, _ => s4169
    | 5, _ => s4170
    | 6, _ => s4171
    | 7, _ => s4172
    | 8, _ => s4173
    | 9, _ => s4174
    | 10, _ => s4175
    | 11, _ => s4176
    | 12, _ => s4177
    | 13, _ => s4178
    | 14, _ => s4179
    | 15, _ => s4180
    | j+16, h => absurd h (by omega))
theorem s4200 : all 30 23 2 (pf 30 3 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4181
  (fun k h => match k, h with
    | 0, _ => s4182
    | 1, _ => s4183
    | 2, _ => s4184
    | 3, _ => s4185
    | 4, _ => s4186
    | 5, _ => s4187
    | 6, _ => s4188
    | 7, _ => s4189
    | 8, _ => s4190
    | 9, _ => s4191
    | 10, _ => s4192
    | 11, _ => s4193
    | 12, _ => s4194
    | 13, _ => s4195
    | 14, _ => s4196
    | 15, _ => s4197
    | 16, _ => s4198
    | 17, _ => s4199
    | j+18, h => absurd h (by omega))
theorem s4217 : all 28 20 4 (pl (pl (pf 30 2 2 (pl (pl (good 500 cert)))))) = true :=
  all_split 27 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s4201
  (fun k h => match k, h with
    | 0, _ => s4202
    | 1, _ => s4203
    | 2, _ => s4204
    | 3, _ => s4205
    | 4, _ => s4206
    | 5, _ => s4207
    | 6, _ => s4208
    | 7, _ => s4209
    | 8, _ => s4210
    | 9, _ => s4211
    | 10, _ => s4212
    | 11, _ => s4213
    | 12, _ => s4214
    | 13, _ => s4215
    | 14, _ => s4216
    | j+15, h => absurd h (by omega))
theorem s4235 : all 29 22 3 (pl (pf 30 2 2 (pl (pl (good 500 cert))))) = true :=
  all_split 28 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4217
  (fun k h => match k, h with
    | 0, _ => s4218
    | 1, _ => s4219
    | 2, _ => s4220
    | 3, _ => s4221
    | 4, _ => s4222
    | 5, _ => s4223
    | 6, _ => s4224
    | 7, _ => s4225
    | 8, _ => s4226
    | 9, _ => s4227
    | 10, _ => s4228
    | 11, _ => s4229
    | 12, _ => s4230
    | 13, _ => s4231
    | 14, _ => s4232
    | 15, _ => s4233
    | 16, _ => s4234
    | j+17, h => absurd h (by omega))
theorem s4270 : all 29 20 2 (pf 29 2 2 (pf 30 2 2 (pl (pl (good 500 cert))))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4254
  (fun k h => match k, h with
    | 0, _ => s4255
    | 1, _ => s4256
    | 2, _ => s4257
    | 3, _ => s4258
    | 4, _ => s4259
    | 5, _ => s4260
    | 6, _ => s4261
    | 7, _ => s4262
    | 8, _ => s4263
    | 9, _ => s4264
    | 10, _ => s4265
    | 11, _ => s4266
    | 12, _ => s4267
    | 13, _ => s4268
    | 14, _ => s4269
    | j+15, h => absurd h (by omega))
theorem s4271 : all 30 24 2 (pf 30 2 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4235
  (fun k h => match k, h with
    | 0, _ => s4236
    | 1, _ => s4237
    | 2, _ => s4238
    | 3, _ => s4239
    | 4, _ => s4240
    | 5, _ => s4241
    | 6, _ => s4242
    | 7, _ => s4243
    | 8, _ => s4244
    | 9, _ => s4245
    | 10, _ => s4246
    | 11, _ => s4247
    | 12, _ => s4248
    | 13, _ => s4249
    | 14, _ => s4250
    | 15, _ => s4251
    | 16, _ => s4252
    | 17, _ => s4253
    | 18, _ => s4270
    | j+19, h => absurd h (by omega))
theorem s4272 : all 31 28 2 (pl (pl (good 500 cert))) = true :=
  all_split 30 28 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3922
  (fun k h => match k, h with
    | 0, _ => s3923
    | 1, _ => s3924
    | 2, _ => s3926
    | 3, _ => s3928
    | 4, _ => s3949
    | 5, _ => s3953
    | 6, _ => s3958
    | 7, _ => s3964
    | 8, _ => s3971
    | 9, _ => s3979
    | 10, _ => s3988
    | 11, _ => s3998
    | 12, _ => s4009
    | 13, _ => s4021
    | 14, _ => s4034
    | 15, _ => s4048
    | 16, _ => s4063
    | 17, _ => s4079
    | 18, _ => s4110
    | 19, _ => s4128
    | 20, _ => s4163
    | 21, _ => s4200
    | 22, _ => s4271
    | j+23, h => absurd h (by omega))
theorem s4276 : all 31 4 1 (pf 31 24 1 (pl (good 500 cert))) = true :=
  all_split 30 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4275
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4278 : all 31 5 1 (pf 31 23 1 (pl (good 500 cert))) = true :=
  all_split 30 5 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4277
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4280 : all 30 4 2 (pl (pf 31 22 1 (pl (good 500 cert)))) = true :=
  all_split 29 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4279
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4282 : all 31 6 1 (pf 31 22 1 (pl (good 500 cert))) = true :=
  all_split 30 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4280
  (fun k h => match k, h with
    | 0, _ => s4281
    | j+1, h => absurd h (by omega))
theorem s4286 : all 29 4 3 (pl (pl (pf 31 20 1 (pl (good 500 cert))))) = true :=
  all_split 28 4 3 _ (by omega)
  (fun _ => (of_pl (of_pl (of_pf s4284))))
  s4285
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4288 : all 30 6 2 (pl (pf 31 20 1 (pl (good 500 cert)))) = true :=
  all_split 29 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4286
  (fun k h => match k, h with
    | 0, _ => s4287
    | j+1, h => absurd h (by omega))
theorem s4292 : all 31 8 1 (pf 31 20 1 (pl (good 500 cert))) = true :=
  all_split 30 8 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4288
  (fun k h => match k, h with
    | 0, _ => s4289
    | 1, _ => s4290
    | 2, _ => s4291
    | j+3, h => absurd h (by omega))
theorem s4298 : all 31 9 1 (pf 31 19 1 (pl (good 500 cert))) = true :=
  all_split 30 9 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4293
  (fun k h => match k, h with
    | 0, _ => s4294
    | 1, _ => s4295
    | 2, _ => s4296
    | 3, _ => s4297
    | j+4, h => absurd h (by omega))
theorem s4303 : all 30 8 2 (pl (pf 31 18 1 (pl (good 500 cert)))) = true :=
  all_split 29 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4299
  (fun k h => match k, h with
    | 0, _ => s4300
    | 1, _ => s4301
    | 2, _ => s4302
    | j+3, h => absurd h (by omega))
theorem s4309 : all 31 10 1 (pf 31 18 1 (pl (good 500 cert))) = true :=
  all_split 30 10 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4303
  (fun k h => match k, h with
    | 0, _ => s4304
    | 1, _ => s4305
    | 2, _ => s4306
    | 3, _ => s4307
    | 4, _ => s4308
    | j+5, h => absurd h (by omega))
theorem s4317 : all 31 11 1 (pf 31 17 1 (pl (good 500 cert))) = true :=
  all_split 30 11 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4310
  (fun k h => match k, h with
    | 0, _ => s4311
    | 1, _ => s4312
    | 2, _ => s4313
    | 3, _ => s4314
    | 4, _ => s4315
    | 5, _ => s4316
    | j+6, h => absurd h (by omega))
theorem s4324 : all 30 10 2 (pl (pf 31 16 1 (pl (good 500 cert)))) = true :=
  all_split 29 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4318
  (fun k h => match k, h with
    | 0, _ => s4319
    | 1, _ => s4320
    | 2, _ => s4321
    | 3, _ => s4322
    | 4, _ => s4323
    | j+5, h => absurd h (by omega))
theorem s4332 : all 31 12 1 (pf 31 16 1 (pl (good 500 cert))) = true :=
  all_split 30 12 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4324
  (fun k h => match k, h with
    | 0, _ => s4325
    | 1, _ => s4326
    | 2, _ => s4327
    | 3, _ => s4328
    | 4, _ => s4329
    | 5, _ => s4330
    | 6, _ => s4331
    | j+7, h => absurd h (by omega))
theorem s4342 : all 31 13 1 (pf 31 15 1 (pl (good 500 cert))) = true :=
  all_split 30 13 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4333
  (fun k h => match k, h with
    | 0, _ => s4334
    | 1, _ => s4335
    | 2, _ => s4336
    | 3, _ => s4337
    | 4, _ => s4338
    | 5, _ => s4339
    | 6, _ => s4340
    | 7, _ => s4341
    | j+8, h => absurd h (by omega))
theorem s4353 : all 31 14 1 (pf 31 14 1 (pl (good 500 cert))) = true :=
  all_split 30 14 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4343
  (fun k h => match k, h with
    | 0, _ => s4344
    | 1, _ => s4345
    | 2, _ => s4346
    | 3, _ => s4347
    | 4, _ => s4348
    | 5, _ => s4349
    | 6, _ => s4350
    | 7, _ => s4351
    | 8, _ => s4352
    | j+9, h => absurd h (by omega))
theorem s4365 : all 31 15 1 (pf 31 13 1 (pl (good 500 cert))) = true :=
  all_split 30 15 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4354
  (fun k h => match k, h with
    | 0, _ => s4355
    | 1, _ => s4356
    | 2, _ => s4357
    | 3, _ => s4358
    | 4, _ => s4359
    | 5, _ => s4360
    | 6, _ => s4361
    | 7, _ => s4362
    | 8, _ => s4363
    | 9, _ => s4364
    | j+10, h => absurd h (by omega))
theorem s4376 : all 30 14 2 (pl (pf 31 12 1 (pl (good 500 cert)))) = true :=
  all_split 29 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4366
  (fun k h => match k, h with
    | 0, _ => s4367
    | 1, _ => s4368
    | 2, _ => s4369
    | 3, _ => s4370
    | 4, _ => s4371
    | 5, _ => s4372
    | 6, _ => s4373
    | 7, _ => s4374
    | 8, _ => s4375
    | j+9, h => absurd h (by omega))
theorem s4388 : all 31 16 1 (pf 31 12 1 (pl (good 500 cert))) = true :=
  all_split 30 16 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4376
  (fun k h => match k, h with
    | 0, _ => s4377
    | 1, _ => s4378
    | 2, _ => s4379
    | 3, _ => s4380
    | 4, _ => s4381
    | 5, _ => s4382
    | 6, _ => s4383
    | 7, _ => s4384
    | 8, _ => s4385
    | 9, _ => s4386
    | 10, _ => s4387
    | j+11, h => absurd h (by omega))
theorem s4402 : all 31 17 1 (pf 31 11 1 (pl (good 500 cert))) = true :=
  all_split 30 17 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4389
  (fun k h => match k, h with
    | 0, _ => s4390
    | 1, _ => s4391
    | 2, _ => s4392
    | 3, _ => s4393
    | 4, _ => s4394
    | 5, _ => s4395
    | 6, _ => s4396
    | 7, _ => s4397
    | 8, _ => s4398
    | 9, _ => s4399
    | 10, _ => s4400
    | 11, _ => s4401
    | j+12, h => absurd h (by omega))
theorem s4415 : all 30 16 2 (pl (pf 31 10 1 (pl (good 500 cert)))) = true :=
  all_split 29 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4403
  (fun k h => match k, h with
    | 0, _ => s4404
    | 1, _ => s4405
    | 2, _ => s4406
    | 3, _ => s4407
    | 4, _ => s4408
    | 5, _ => s4409
    | 6, _ => s4410
    | 7, _ => s4411
    | 8, _ => s4412
    | 9, _ => s4413
    | 10, _ => s4414
    | j+11, h => absurd h (by omega))
theorem s4429 : all 31 18 1 (pf 31 10 1 (pl (good 500 cert))) = true :=
  all_split 30 18 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4415
  (fun k h => match k, h with
    | 0, _ => s4416
    | 1, _ => s4417
    | 2, _ => s4418
    | 3, _ => s4419
    | 4, _ => s4420
    | 5, _ => s4421
    | 6, _ => s4422
    | 7, _ => s4423
    | 8, _ => s4424
    | 9, _ => s4425
    | 10, _ => s4426
    | 11, _ => s4427
    | 12, _ => s4428
    | j+13, h => absurd h (by omega))
theorem s4445 : all 31 19 1 (pf 31 9 1 (pl (good 500 cert))) = true :=
  all_split 30 19 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4430
  (fun k h => match k, h with
    | 0, _ => s4431
    | 1, _ => s4432
    | 2, _ => s4433
    | 3, _ => s4434
    | 4, _ => s4435
    | 5, _ => s4436
    | 6, _ => s4437
    | 7, _ => s4438
    | 8, _ => s4439
    | 9, _ => s4440
    | 10, _ => s4441
    | 11, _ => s4442
    | 12, _ => s4443
    | 13, _ => s4444
    | j+14, h => absurd h (by omega))
theorem s4460 : all 30 18 2 (pl (pf 31 8 1 (pl (good 500 cert)))) = true :=
  all_split 29 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4446
  (fun k h => match k, h with
    | 0, _ => s4447
    | 1, _ => s4448
    | 2, _ => s4449
    | 3, _ => s4450
    | 4, _ => s4451
    | 5, _ => s4452
    | 6, _ => s4453
    | 7, _ => s4454
    | 8, _ => s4455
    | 9, _ => s4456
    | 10, _ => s4457
    | 11, _ => s4458
    | 12, _ => s4459
    | j+13, h => absurd h (by omega))
theorem s4476 : all 31 20 1 (pf 31 8 1 (pl (good 500 cert))) = true :=
  all_split 30 20 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4460
  (fun k h => match k, h with
    | 0, _ => s4461
    | 1, _ => s4462
    | 2, _ => s4463
    | 3, _ => s4464
    | 4, _ => s4465
    | 5, _ => s4466
    | 6, _ => s4467
    | 7, _ => s4468
    | 8, _ => s4469
    | 9, _ => s4470
    | 10, _ => s4471
    | 11, _ => s4472
    | 12, _ => s4473
    | 13, _ => s4474
    | 14, _ => s4475
    | j+15, h => absurd h (by omega))
theorem s4494 : all 30 20 2 (pl (pf 31 6 1 (pl (good 500 cert)))) = true :=
  all_split 29 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4478
  (fun k h => match k, h with
    | 0, _ => s4479
    | 1, _ => s4480
    | 2, _ => s4481
    | 3, _ => s4482
    | 4, _ => s4483
    | 5, _ => s4484
    | 6, _ => s4485
    | 7, _ => s4486
    | 8, _ => s4487
    | 9, _ => s4488
    | 10, _ => s4489
    | 11, _ => s4490
    | 12, _ => s4491
    | 13, _ => s4492
    | 14, _ => s4493
    | j+15, h => absurd h (by omega))
theorem s4512 : all 31 22 1 (pf 31 6 1 (pl (good 500 cert))) = true :=
  all_split 30 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4494
  (fun k h => match k, h with
    | 0, _ => s4495
    | 1, _ => s4496
    | 2, _ => s4497
    | 3, _ => s4498
    | 4, _ => s4499
    | 5, _ => s4500
    | 6, _ => s4501
    | 7, _ => s4502
    | 8, _ => s4503
    | 9, _ => s4504
    | 10, _ => s4505
    | 11, _ => s4506
    | 12, _ => s4507
    | 13, _ => s4508
    | 14, _ => s4509
    | 15, _ => s4510
    | 16, _ => s4511
    | j+17, h => absurd h (by omega))
theorem s4530 : all 30 21 2 (pl (pf 31 5 1 (pl (good 500 cert)))) = true :=
  all_split 29 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4513
  (fun k h => match k, h with
    | 0, _ => s4514
    | 1, _ => s4515
    | 2, _ => s4516
    | 3, _ => s4517
    | 4, _ => s4518
    | 5, _ => s4519
    | 6, _ => s4520
    | 7, _ => s4521
    | 8, _ => s4522
    | 9, _ => s4523
    | 10, _ => s4524
    | 11, _ => s4525
    | 12, _ => s4526
    | 13, _ => s4527
    | 14, _ => s4528
    | 15, _ => s4529
    | j+16, h => absurd h (by omega))
theorem s4549 : all 31 23 1 (pf 31 5 1 (pl (good 500 cert))) = true :=
  all_split 30 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4530
  (fun k h => match k, h with
    | 0, _ => s4531
    | 1, _ => s4532
    | 2, _ => s4533
    | 3, _ => s4534
    | 4, _ => s4535
    | 5, _ => s4536
    | 6, _ => s4537
    | 7, _ => s4538
    | 8, _ => s4539
    | 9, _ => s4540
    | 10, _ => s4541
    | 11, _ => s4542
    | 12, _ => s4543
    | 13, _ => s4544
    | 14, _ => s4545
    | 15, _ => s4546
    | 16, _ => s4547
    | 17, _ => s4548
    | j+18, h => absurd h (by omega))
theorem s4566 : all 29 20 3 (pl (pl (pf 31 4 1 (pl (good 500 cert))))) = true :=
  all_split 28 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4550
  (fun k h => match k, h with
    | 0, _ => s4551
    | 1, _ => s4552
    | 2, _ => s4553
    | 3, _ => s4554
    | 4, _ => s4555
    | 5, _ => s4556
    | 6, _ => s4557
    | 7, _ => s4558
    | 8, _ => s4559
    | 9, _ => s4560
    | 10, _ => s4561
    | 11, _ => s4562
    | 12, _ => s4563
    | 13, _ => s4564
    | 14, _ => s4565
    | j+15, h => absurd h (by omega))
theorem s4584 : all 30 22 2 (pl (pf 31 4 1 (pl (good 500 cert)))) = true :=
  all_split 29 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4566
  (fun k h => match k, h with
    | 0, _ => s4567
    | 1, _ => s4568
    | 2, _ => s4569
    | 3, _ => s4570
    | 4, _ => s4571
    | 5, _ => s4572
    | 6, _ => s4573
    | 7, _ => s4574
    | 8, _ => s4575
    | 9, _ => s4576
    | 10, _ => s4577
    | 11, _ => s4578
    | 12, _ => s4579
    | 13, _ => s4580
    | 14, _ => s4581
    | 15, _ => s4582
    | 16, _ => s4583
    | j+17, h => absurd h (by omega))
theorem s4604 : all 31 24 1 (pf 31 4 1 (pl (good 500 cert))) = true :=
  all_split 30 24 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4584
  (fun k h => match k, h with
    | 0, _ => s4585
    | 1, _ => s4586
    | 2, _ => s4587
    | 3, _ => s4588
    | 4, _ => s4589
    | 5, _ => s4590
    | 6, _ => s4591
    | 7, _ => s4592
    | 8, _ => s4593
    | 9, _ => s4594
    | 10, _ => s4595
    | 11, _ => s4596
    | 12, _ => s4597
    | 13, _ => s4598
    | 14, _ => s4599
    | 15, _ => s4600
    | 16, _ => s4601
    | 17, _ => s4602
    | 18, _ => s4603
    | j+19, h => absurd h (by omega))
theorem s4622 : all 28 20 4 (pl (pl (pl (pf 31 2 1 (pl (good 500 cert)))))) = true :=
  all_split 27 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s4606
  (fun k h => match k, h with
    | 0, _ => s4607
    | 1, _ => s4608
    | 2, _ => s4609
    | 3, _ => s4610
    | 4, _ => s4611
    | 5, _ => s4612
    | 6, _ => s4613
    | 7, _ => s4614
    | 8, _ => s4615
    | 9, _ => s4616
    | 10, _ => s4617
    | 11, _ => s4618
    | 12, _ => s4619
    | 13, _ => s4620
    | 14, _ => s4621
    | j+15, h => absurd h (by omega))
theorem s4640 : all 29 22 3 (pl (pl (pf 31 2 1 (pl (good 500 cert))))) = true :=
  all_split 28 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4622
  (fun k h => match k, h with
    | 0, _ => s4623
    | 1, _ => s4624
    | 2, _ => s4625
    | 3, _ => s4626
    | 4, _ => s4627
    | 5, _ => s4628
    | 6, _ => s4629
    | 7, _ => s4630
    | 8, _ => s4631
    | 9, _ => s4632
    | 10, _ => s4633
    | 11, _ => s4634
    | 12, _ => s4635
    | 13, _ => s4636
    | 14, _ => s4637
    | 15, _ => s4638
    | 16, _ => s4639
    | j+17, h => absurd h (by omega))
theorem s4675 : all 29 20 2 (pf 29 2 2 (pl (pf 31 2 1 (pl (good 500 cert))))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4659
  (fun k h => match k, h with
    | 0, _ => s4660
    | 1, _ => s4661
    | 2, _ => s4662
    | 3, _ => s4663
    | 4, _ => s4664
    | 5, _ => s4665
    | 6, _ => s4666
    | 7, _ => s4667
    | 8, _ => s4668
    | 9, _ => s4669
    | 10, _ => s4670
    | 11, _ => s4671
    | 12, _ => s4672
    | 13, _ => s4673
    | 14, _ => s4674
    | j+15, h => absurd h (by omega))
theorem s4676 : all 30 24 2 (pl (pf 31 2 1 (pl (good 500 cert)))) = true :=
  all_split 29 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4640
  (fun k h => match k, h with
    | 0, _ => s4641
    | 1, _ => s4642
    | 2, _ => s4643
    | 3, _ => s4644
    | 4, _ => s4645
    | 5, _ => s4646
    | 6, _ => s4647
    | 7, _ => s4648
    | 8, _ => s4649
    | 9, _ => s4650
    | 10, _ => s4651
    | 11, _ => s4652
    | 12, _ => s4653
    | 13, _ => s4654
    | 14, _ => s4655
    | 15, _ => s4656
    | 16, _ => s4657
    | 17, _ => s4658
    | 18, _ => s4675
    | j+19, h => absurd h (by omega))
theorem s4713 : all 29 20 2 (pl (pf 30 2 1 (pf 31 2 1 (pl (good 500 cert))))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4697
  (fun k h => match k, h with
    | 0, _ => s4698
    | 1, _ => s4699
    | 2, _ => s4700
    | 3, _ => s4701
    | 4, _ => s4702
    | 5, _ => s4703
    | 6, _ => s4704
    | 7, _ => s4705
    | 8, _ => s4706
    | 9, _ => s4707
    | 10, _ => s4708
    | 11, _ => s4709
    | 12, _ => s4710
    | 13, _ => s4711
    | 14, _ => s4712
    | j+15, h => absurd h (by omega))
theorem s4731 : all 30 22 1 (pf 30 2 1 (pf 31 2 1 (pl (good 500 cert)))) = true :=
  all_split 29 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4713
  (fun k h => match k, h with
    | 0, _ => s4714
    | 1, _ => s4715
    | 2, _ => s4716
    | 3, _ => s4717
    | 4, _ => s4718
    | 5, _ => s4719
    | 6, _ => s4720
    | 7, _ => s4721
    | 8, _ => s4722
    | 9, _ => s4723
    | 10, _ => s4724
    | 11, _ => s4725
    | 12, _ => s4726
    | 13, _ => s4727
    | 14, _ => s4728
    | 15, _ => s4729
    | 16, _ => s4730
    | j+17, h => absurd h (by omega))
theorem s4732 : all 31 26 1 (pf 31 2 1 (pl (good 500 cert))) = true :=
  all_split 30 26 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4676
  (fun k h => match k, h with
    | 0, _ => s4677
    | 1, _ => s4678
    | 2, _ => s4679
    | 3, _ => s4680
    | 4, _ => s4681
    | 5, _ => s4682
    | 6, _ => s4683
    | 7, _ => s4684
    | 8, _ => s4685
    | 9, _ => s4686
    | 10, _ => s4687
    | 11, _ => s4688
    | 12, _ => s4689
    | 13, _ => s4690
    | 14, _ => s4691
    | 15, _ => s4692
    | 16, _ => s4693
    | 17, _ => s4694
    | 18, _ => s4695
    | 19, _ => s4696
    | 20, _ => s4731
    | j+21, h => absurd h (by omega))
theorem s4733 : all 32 30 1 (pl (good 500 cert)) = true :=
  all_split 31 30 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4272
  (fun k h => match k, h with
    | 0, _ => s4273
    | 1, _ => s4274
    | 2, _ => s4276
    | 3, _ => s4278
    | 4, _ => s4282
    | 5, _ => s4283
    | 6, _ => s4292
    | 7, _ => s4298
    | 8, _ => s4309
    | 9, _ => s4317
    | 10, _ => s4332
    | 11, _ => s4342
    | 12, _ => s4353
    | 13, _ => s4365
    | 14, _ => s4388
    | 15, _ => s4402
    | 16, _ => s4429
    | 17, _ => s4445
    | 18, _ => s4476
    | 19, _ => s4477
    | 20, _ => s4512
    | 21, _ => s4549
    | 22, _ => s4604
    | 23, _ => s4605
    | 24, _ => s4732
    | j+25, h => absurd h (by omega))
theorem s4737 : all 32 4 0 (pf 32 26 0 (good 500 cert)) = true :=
  all_split 31 4 0 _ (by omega)
  (fun h => absurd h (by decide))
  s4736
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4740 : all 31 4 1 (pl (pf 32 24 0 (good 500 cert))) = true :=
  all_split 30 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4739
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4742 : all 32 6 0 (pf 32 24 0 (good 500 cert)) = true :=
  all_split 31 6 0 _ (by omega)
  (fun h => absurd h (by decide))
  s4740
  (fun k h => match k, h with
    | 0, _ => s4741
    | j+1, h => absurd h (by omega))
theorem s4744 : all 31 5 1 (pl (pf 32 23 0 (good 500 cert))) = true :=
  all_split 30 5 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4743
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4747 : all 32 7 0 (pf 32 23 0 (good 500 cert)) = true :=
  all_split 31 7 0 _ (by omega)
  (fun h => absurd h (by decide))
  s4744
  (fun k h => match k, h with
    | 0, _ => s4745
    | 1, _ => s4746
    | j+2, h => absurd h (by omega))
theorem s4750 : all 31 6 1 (pl (pf 32 22 0 (good 500 cert))) = true :=
  all_split 30 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4748
  (fun k h => match k, h with
    | 0, _ => s4749
    | j+1, h => absurd h (by omega))
theorem s4754 : all 32 8 0 (pf 32 22 0 (good 500 cert)) = true :=
  all_split 31 8 0 _ (by omega)
  (fun h => absurd h (by decide))
  s4750
  (fun k h => match k, h with
    | 0, _ => s4751
    | 1, _ => s4752
    | 2, _ => s4753
    | j+3, h => absurd h (by omega))
theorem s4760 : all 31 8 1 (pl (pf 32 20 0 (good 500 cert))) = true :=
  all_split 30 8 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4756
  (fun k h => match k, h with
    | 0, _ => s4757
    | 1, _ => s4758
    | 2, _ => s4759
    | j+3, h => absurd h (by omega))
theorem s4766 : all 32 10 0 (pf 32 20 0 (good 500 cert)) = true :=
  all_split 31 10 0 _ (by omega)
  (fun h => absurd h (by decide))
  s4760
  (fun k h => match k, h with
    | 0, _ => s4761
    | 1, _ => s4762
    | 2, _ => s4763
    | 3, _ => s4764
    | 4, _ => s4765
    | j+5, h => absurd h (by omega))
theorem s4790 : all 31 18 1 (pl (pf 32 10 0 (good 500 cert))) = true :=
  all_split 30 18 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4776
  (fun k h => match k, h with
    | 0, _ => s4777
    | 1, _ => s4778
    | 2, _ => s4779
    | 3, _ => s4780
    | 4, _ => s4781
    | 5, _ => s4782
    | 6, _ => s4783
    | 7, _ => s4784
    | 8, _ => s4785
    | 9, _ => s4786
    | 10, _ => s4787
    | 11, _ => s4788
    | 12, _ => s4789
    | j+13, h => absurd h (by omega))
theorem s4806 : all 32 20 0 (pf 32 10 0 (good 500 cert)) = true :=
  all_split 31 20 0 _ (by omega)
  (fun h => absurd h (by decide))
  s4790
  (fun k h => match k, h with
    | 0, _ => s4791
    | 1, _ => s4792
    | 2, _ => s4793
    | 3, _ => s4794
    | 4, _ => s4795
    | 5, _ => s4796
    | 6, _ => s4797
    | 7, _ => s4798
    | 8, _ => s4799
    | 9, _ => s4800
    | 10, _ => s4801
    | 11, _ => s4802
    | 12, _ => s4803
    | 13, _ => s4804
    | 14, _ => s4805
    | j+15, h => absurd h (by omega))
theorem s4824 : all 31 20 1 (pl (pf 32 8 0 (good 500 cert))) = true :=
  all_split 30 20 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4808
  (fun k h => match k, h with
    | 0, _ => s4809
    | 1, _ => s4810
    | 2, _ => s4811
    | 3, _ => s4812
    | 4, _ => s4813
    | 5, _ => s4814
    | 6, _ => s4815
    | 7, _ => s4816
    | 8, _ => s4817
    | 9, _ => s4818
    | 10, _ => s4819
    | 11, _ => s4820
    | 12, _ => s4821
    | 13, _ => s4822
    | 14, _ => s4823
    | j+15, h => absurd h (by omega))
theorem s4842 : all 32 22 0 (pf 32 8 0 (good 500 cert)) = true :=
  all_split 31 22 0 _ (by omega)
  (fun h => absurd h (by decide))
  s4824
  (fun k h => match k, h with
    | 0, _ => s4825
    | 1, _ => s4826
    | 2, _ => s4827
    | 3, _ => s4828
    | 4, _ => s4829
    | 5, _ => s4830
    | 6, _ => s4831
    | 7, _ => s4832
    | 8, _ => s4833
    | 9, _ => s4834
    | 10, _ => s4835
    | 11, _ => s4836
    | 12, _ => s4837
    | 13, _ => s4838
    | 14, _ => s4839
    | 15, _ => s4840
    | 16, _ => s4841
    | j+17, h => absurd h (by omega))
theorem s4862 : all 32 23 0 (pf 32 7 0 (good 500 cert)) = true :=
  all_split 31 23 0 _ (by omega)
  (fun h => absurd h (by decide))
  s4843
  (fun k h => match k, h with
    | 0, _ => s4844
    | 1, _ => s4845
    | 2, _ => s4846
    | 3, _ => s4847
    | 4, _ => s4848
    | 5, _ => s4849
    | 6, _ => s4850
    | 7, _ => s4851
    | 8, _ => s4852
    | 9, _ => s4853
    | 10, _ => s4854
    | 11, _ => s4855
    | 12, _ => s4856
    | 13, _ => s4857
    | 14, _ => s4858
    | 15, _ => s4859
    | 16, _ => s4860
    | 17, _ => s4861
    | j+18, h => absurd h (by omega))
theorem s4879 : all 30 20 2 (pl (pl (pf 32 6 0 (good 500 cert)))) = true :=
  all_split 29 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4863
  (fun k h => match k, h with
    | 0, _ => s4864
    | 1, _ => s4865
    | 2, _ => s4866
    | 3, _ => s4867
    | 4, _ => s4868
    | 5, _ => s4869
    | 6, _ => s4870
    | 7, _ => s4871
    | 8, _ => s4872
    | 9, _ => s4873
    | 10, _ => s4874
    | 11, _ => s4875
    | 12, _ => s4876
    | 13, _ => s4877
    | 14, _ => s4878
    | j+15, h => absurd h (by omega))
theorem s4897 : all 31 22 1 (pl (pf 32 6 0 (good 500 cert))) = true :=
  all_split 30 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4879
  (fun k h => match k, h with
    | 0, _ => s4880
    | 1, _ => s4881
    | 2, _ => s4882
    | 3, _ => s4883
    | 4, _ => s4884
    | 5, _ => s4885
    | 6, _ => s4886
    | 7, _ => s4887
    | 8, _ => s4888
    | 9, _ => s4889
    | 10, _ => s4890
    | 11, _ => s4891
    | 12, _ => s4892
    | 13, _ => s4893
    | 14, _ => s4894
    | 15, _ => s4895
    | 16, _ => s4896
    | j+17, h => absurd h (by omega))
theorem s4917 : all 32 24 0 (pf 32 6 0 (good 500 cert)) = true :=
  all_split 31 24 0 _ (by omega)
  (fun h => absurd h (by decide))
  s4897
  (fun k h => match k, h with
    | 0, _ => s4898
    | 1, _ => s4899
    | 2, _ => s4900
    | 3, _ => s4901
    | 4, _ => s4902
    | 5, _ => s4903
    | 6, _ => s4904
    | 7, _ => s4905
    | 8, _ => s4906
    | 9, _ => s4907
    | 10, _ => s4908
    | 11, _ => s4909
    | 12, _ => s4910
    | 13, _ => s4911
    | 14, _ => s4912
    | 15, _ => s4913
    | 16, _ => s4914
    | 17, _ => s4915
    | 18, _ => s4916
    | j+19, h => absurd h (by omega))
theorem s4935 : all 29 20 3 (pl (pl (pl (pf 32 4 0 (good 500 cert))))) = true :=
  all_split 28 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4919
  (fun k h => match k, h with
    | 0, _ => s4920
    | 1, _ => s4921
    | 2, _ => s4922
    | 3, _ => s4923
    | 4, _ => s4924
    | 5, _ => s4925
    | 6, _ => s4926
    | 7, _ => s4927
    | 8, _ => s4928
    | 9, _ => s4929
    | 10, _ => s4930
    | 11, _ => s4931
    | 12, _ => s4932
    | 13, _ => s4933
    | 14, _ => s4934
    | j+15, h => absurd h (by omega))
theorem s4953 : all 30 22 2 (pl (pl (pf 32 4 0 (good 500 cert)))) = true :=
  all_split 29 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4935
  (fun k h => match k, h with
    | 0, _ => s4936
    | 1, _ => s4937
    | 2, _ => s4938
    | 3, _ => s4939
    | 4, _ => s4940
    | 5, _ => s4941
    | 6, _ => s4942
    | 7, _ => s4943
    | 8, _ => s4944
    | 9, _ => s4945
    | 10, _ => s4946
    | 11, _ => s4947
    | 12, _ => s4948
    | 13, _ => s4949
    | 14, _ => s4950
    | 15, _ => s4951
    | 16, _ => s4952
    | j+17, h => absurd h (by omega))
theorem s4973 : all 31 24 1 (pl (pf 32 4 0 (good 500 cert))) = true :=
  all_split 30 24 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4953
  (fun k h => match k, h with
    | 0, _ => s4954
    | 1, _ => s4955
    | 2, _ => s4956
    | 3, _ => s4957
    | 4, _ => s4958
    | 5, _ => s4959
    | 6, _ => s4960
    | 7, _ => s4961
    | 8, _ => s4962
    | 9, _ => s4963
    | 10, _ => s4964
    | 11, _ => s4965
    | 12, _ => s4966
    | 13, _ => s4967
    | 14, _ => s4968
    | 15, _ => s4969
    | 16, _ => s4970
    | 17, _ => s4971
    | 18, _ => s4972
    | j+19, h => absurd h (by omega))
theorem s4995 : all 32 26 0 (pf 32 4 0 (good 500 cert)) = true :=
  all_split 31 26 0 _ (by omega)
  (fun h => absurd h (by decide))
  s4973
  (fun k h => match k, h with
    | 0, _ => s4974
    | 1, _ => s4975
    | 2, _ => s4976
    | 3, _ => s4977
    | 4, _ => s4978
    | 5, _ => s4979
    | 6, _ => s4980
    | 7, _ => s4981
    | 8, _ => s4982
    | 9, _ => s4983
    | 10, _ => s4984
    | 11, _ => s4985
    | 12, _ => s4986
    | 13, _ => s4987
    | 14, _ => s4988
    | 15, _ => s4989
    | 16, _ => s4990
    | 17, _ => s4991
    | 18, _ => s4992
    | 19, _ => s4993
    | 20, _ => s4994
    | j+21, h => absurd h (by omega))
theorem s4998 : all 33 32 0 (good 500 cert) = true :=
  all_split 32 32 0 _ (by omega)
  (fun h => absurd h (by decide))
  s4733
  (fun k h => match k, h with
    | 0, _ => s4734
    | 1, _ => s4735
    | 2, _ => s4737
    | 3, _ => s4738
    | 4, _ => s4742
    | 5, _ => s4747
    | 6, _ => s4754
    | 7, _ => s4755
    | 8, _ => s4766
    | 9, _ => s4767
    | 10, _ => s4768
    | 11, _ => s4769
    | 12, _ => s4770
    | 13, _ => s4771
    | 14, _ => s4772
    | 15, _ => s4773
    | 16, _ => s4774
    | 17, _ => s4775
    | 18, _ => s4806
    | 19, _ => s4807
    | 20, _ => s4842
    | 21, _ => s4862
    | 22, _ => s4917
    | 23, _ => s4918
    | 24, _ => s4995
    | 25, _ => s4996
    | 26, _ => s4997
    | j+27, h => absurd h (by omega))

theorem checked (n : Nat) (h : n ≤ 32) : checkLen 500 cert 32 n = true :=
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
  | 19, _ => s34
  | 20, _ => s51
  | 21, _ => s84
  | 22, _ => s119
  | 23, _ => s171
  | 24, _ => s258
  | 25, _ => s381
  | 26, _ => s621
  | 27, _ => s908
  | 28, _ => s1498
  | 29, _ => s2011
  | 30, _ => s3062
  | 31, _ => s3682
  | 32, _ => s4998
  | k+33, h => absurd h (by omega)

/-- Every closed program of at most 32 bits: the verdict is exactly existence of a beta-normal form. -/
theorem closed (t : Term) (hc : fvb t = 0) (h : size t ≤ 32) : diverges 500 t = false ↔ WN t :=
  verdict 500 32 cert (fun _ h => Tree.sound table table_ok _ _ h) checked t (by omega)

#print axioms closed

end BLC.Bound32
