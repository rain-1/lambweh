import Bounds.B33.L0
import Bounds.B33.L1
import Bounds.B33.L2
import Bounds.B33.L3
import Bounds.B33.L4
import Bounds.B33.L5
import Bounds.B33.L6
import Bounds.B33.L7
import Bounds.B33.L8
import Bounds.B33.L9
import Bounds.B33.L10
import Bounds.B33.L11
import Bounds.B33.L12
import Bounds.B33.L13
import Bounds.B33.L14
import Bounds.B33.L15
import Bounds.B33.L16
import Bounds.B33.L17
import Bounds.B33.L18
import Bounds.B33.L19
import Bounds.B33.L20
import Bounds.B33.L21
import Bounds.B33.L22
import Bounds.B33.L23
import Bounds.B33.L24
import Bounds.B33.L25
import Bounds.B33.L26
import Bounds.B33.L27
import Bounds.B33.L28
import Bounds.B33.L29
import Bounds.B33.L30
import Bounds.B33.L31
import Bounds.B33.L32
import Bounds.B33.L33
import Bounds.B33.L34
import Bounds.B33.L35
import Bounds.B33.L36
import Bounds.B33.L37
import Bounds.B33.L38
import Bounds.B33.L39
import Bounds.B33.L40
import Bounds.B33.L41
import Bounds.B33.L42
import Bounds.B33.L43
import Bounds.B33.L44
import Bounds.B33.L45
import Bounds.B33.L46
import Bounds.B33.L47
import Bounds.B33.L48
import Bounds.B33.L49
import Bounds.B33.L50
import Bounds.B33.L51
namespace BLC.Bound33
open Term
set_option maxRecDepth 100000
theorem s34 : all 20 19 7 (good 500 cert) = true :=
  all_split 19 19 7 _ (by omega)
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
theorem s67 : all 21 19 7 (pl (good 500 cert)) = true :=
  all_split 20 19 7 _ (by omega)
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
theorem s84 : all 22 21 6 (good 500 cert) = true :=
  all_split 21 21 6 _ (by omega)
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
theorem s135 : all 22 19 7 (pl (pl (good 500 cert))) = true :=
  all_split 21 19 7 _ (by omega)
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
theorem s152 : all 23 21 6 (pl (good 500 cert)) = true :=
  all_split 22 21 6 _ (by omega)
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
theorem s171 : all 24 23 5 (good 500 cert) = true :=
  all_split 23 23 5 _ (by omega)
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
theorem s274 : all 23 19 7 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 22 19 7 _ (by omega)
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
theorem s291 : all 24 21 6 (pl (pl (good 500 cert))) = true :=
  all_split 23 21 6 _ (by omega)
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
theorem s310 : all 25 23 5 (pl (good 500 cert)) = true :=
  all_split 24 23 5 _ (by omega)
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
theorem s315 : all 25 4 4 (pf 25 19 4 (good 500 cert)) = true :=
  all_split 24 4 4 _ (by omega)
  (fun _ => (of_pf s313))
  s314
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s318 : all 25 5 4 (pf 25 18 4 (good 500 cert)) = true :=
  all_split 24 5 4 _ (by omega)
  (fun _ => (of_pf s316))
  s317
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s345 : all 25 18 4 (pf 25 5 4 (good 500 cert)) = true :=
  all_split 24 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s331
  (fun k h => match k, h with
    | 0, _ => s332
    | 1, _ => s333
    | 2, _ => s334
    | 3, _ => s335
    | 4, _ => s336
    | 5, _ => s337
    | 6, _ => s338
    | 7, _ => s339
    | 8, _ => s340
    | 9, _ => s341
    | 10, _ => s342
    | 11, _ => s343
    | 12, _ => s344
    | j+13, h => absurd h (by omega))
theorem s361 : all 25 19 4 (pf 25 4 4 (good 500 cert)) = true :=
  all_split 24 19 4 _ (by omega)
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
    | j+14, h => absurd h (by omega))
theorem s378 : all 25 20 4 (pf 25 3 4 (good 500 cert)) = true :=
  all_split 24 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s362
  (fun k h => match k, h with
    | 0, _ => s363
    | 1, _ => s364
    | 2, _ => s365
    | 3, _ => s366
    | 4, _ => s367
    | 5, _ => s368
    | 6, _ => s369
    | 7, _ => s370
    | 8, _ => s371
    | 9, _ => s372
    | 10, _ => s373
    | 11, _ => s374
    | 12, _ => s375
    | 13, _ => s376
    | 14, _ => s377
    | j+15, h => absurd h (by omega))
theorem s396 : all 25 21 4 (pf 25 2 4 (good 500 cert)) = true :=
  all_split 24 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s379
  (fun k h => match k, h with
    | 0, _ => s380
    | 1, _ => s381
    | 2, _ => s382
    | 3, _ => s383
    | 4, _ => s384
    | 5, _ => s385
    | 6, _ => s386
    | 7, _ => s387
    | 8, _ => s388
    | 9, _ => s389
    | 10, _ => s390
    | 11, _ => s391
    | 12, _ => s392
    | 13, _ => s393
    | 14, _ => s394
    | 15, _ => s395
    | j+16, h => absurd h (by omega))
theorem s397 : all 26 25 4 (good 500 cert) = true :=
  all_split 25 25 4 _ (by omega)
  (fun h => absurd h (by decide))
  s310
  (fun k h => match k, h with
    | 0, _ => s311
    | 1, _ => s312
    | 2, _ => s315
    | 3, _ => s318
    | 4, _ => s319
    | 5, _ => s320
    | 6, _ => s321
    | 7, _ => s322
    | 8, _ => s323
    | 9, _ => s324
    | 10, _ => s325
    | 11, _ => s326
    | 12, _ => s327
    | 13, _ => s328
    | 14, _ => s329
    | 15, _ => s330
    | 16, _ => s345
    | 17, _ => s361
    | 18, _ => s378
    | 19, _ => s396
    | j+20, h => absurd h (by omega))
theorem s414 : all 24 20 6 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 23 20 6 _ (by omega)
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
    | j+15, h => absurd h (by omega))
theorem s432 : all 25 22 5 (pl (pl (good 500 cert))) = true :=
  all_split 24 22 5 _ (by omega)
  (fun h => absurd h (by decide))
  s414
  (fun k h => match k, h with
    | 0, _ => s415
    | 1, _ => s416
    | 2, _ => s417
    | 3, _ => s418
    | 4, _ => s419
    | 5, _ => s420
    | 6, _ => s421
    | 7, _ => s422
    | 8, _ => s423
    | 9, _ => s424
    | 10, _ => s425
    | 11, _ => s426
    | 12, _ => s427
    | 13, _ => s428
    | 14, _ => s429
    | 15, _ => s430
    | 16, _ => s431
    | j+17, h => absurd h (by omega))
theorem s437 : all 25 4 4 (pf 25 18 4 (pl (good 500 cert))) = true :=
  all_split 24 4 4 _ (by omega)
  (fun _ => (of_pf s435))
  s436
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s465 : all 25 18 4 (pf 25 4 4 (pl (good 500 cert))) = true :=
  all_split 24 18 4 _ (by omega)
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
    | j+13, h => absurd h (by omega))
theorem s483 : all 25 20 4 (pf 25 2 4 (pl (good 500 cert))) = true :=
  all_split 24 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s467
  (fun k h => match k, h with
    | 0, _ => s468
    | 1, _ => s469
    | 2, _ => s470
    | 3, _ => s471
    | 4, _ => s472
    | 5, _ => s473
    | 6, _ => s474
    | 7, _ => s475
    | 8, _ => s476
    | 9, _ => s477
    | 10, _ => s478
    | 11, _ => s479
    | 12, _ => s480
    | 13, _ => s481
    | 14, _ => s482
    | j+15, h => absurd h (by omega))
theorem s484 : all 26 24 4 (pl (good 500 cert)) = true :=
  all_split 25 24 4 _ (by omega)
  (fun h => absurd h (by decide))
  s432
  (fun k h => match k, h with
    | 0, _ => s433
    | 1, _ => s434
    | 2, _ => s437
    | 3, _ => s438
    | 4, _ => s439
    | 5, _ => s440
    | 6, _ => s441
    | 7, _ => s442
    | 8, _ => s443
    | 9, _ => s444
    | 10, _ => s445
    | 11, _ => s446
    | 12, _ => s447
    | 13, _ => s448
    | 14, _ => s449
    | 15, _ => s450
    | 16, _ => s465
    | 17, _ => s466
    | 18, _ => s483
    | j+19, h => absurd h (by omega))
theorem s503 : all 26 20 3 (pa (.var 2) (good 500 cert)) = true :=
  all_split 25 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s487
  (fun k h => match k, h with
    | 0, _ => s488
    | 1, _ => s489
    | 2, _ => s490
    | 3, _ => s491
    | 4, _ => s492
    | 5, _ => s493
    | 6, _ => s494
    | 7, _ => s495
    | 8, _ => s496
    | 9, _ => s497
    | 10, _ => s498
    | 11, _ => s499
    | 12, _ => s500
    | 13, _ => s501
    | 14, _ => s502
    | j+15, h => absurd h (by omega))
theorem s505 : all 26 4 3 (pf 26 20 3 (good 500 cert)) = true :=
  all_split 25 4 3 _ (by omega)
  (fun _ => (of_pf s503))
  s504
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s509 : all 26 6 3 (pf 26 18 3 (good 500 cert)) = true :=
  all_split 25 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s507
  (fun k h => match k, h with
    | 0, _ => s508
    | j+1, h => absurd h (by omega))
theorem s515 : all 26 8 3 (pf 26 16 3 (good 500 cert)) = true :=
  all_split 25 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s511
  (fun k h => match k, h with
    | 0, _ => s512
    | 1, _ => s513
    | 2, _ => s514
    | j+3, h => absurd h (by omega))
theorem s535 : all 26 16 3 (pf 26 8 3 (good 500 cert)) = true :=
  all_split 25 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s523
  (fun k h => match k, h with
    | 0, _ => s524
    | 1, _ => s525
    | 2, _ => s526
    | 3, _ => s527
    | 4, _ => s528
    | 5, _ => s529
    | 6, _ => s530
    | 7, _ => s531
    | 8, _ => s532
    | 9, _ => s533
    | 10, _ => s534
    | j+11, h => absurd h (by omega))
theorem s551 : all 26 18 3 (pf 26 6 3 (good 500 cert)) = true :=
  all_split 25 18 3 _ (by omega)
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
theorem s567 : all 25 18 4 (pl (pf 26 4 3 (good 500 cert))) = true :=
  all_split 24 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s553
  (fun k h => match k, h with
    | 0, _ => s554
    | 1, _ => s555
    | 2, _ => s556
    | 3, _ => s557
    | 4, _ => s558
    | 5, _ => s559
    | 6, _ => s560
    | 7, _ => s561
    | 8, _ => s562
    | 9, _ => s563
    | 10, _ => s564
    | 11, _ => s565
    | 12, _ => s566
    | j+13, h => absurd h (by omega))
theorem s583 : all 26 20 3 (pf 26 4 3 (good 500 cert)) = true :=
  all_split 25 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s567
  (fun k h => match k, h with
    | 0, _ => s568
    | 1, _ => s569
    | 2, _ => s570
    | 3, _ => s571
    | 4, _ => s572
    | 5, _ => s573
    | 6, _ => s574
    | 7, _ => s575
    | 8, _ => s576
    | 9, _ => s577
    | 10, _ => s578
    | 11, _ => s579
    | 12, _ => s580
    | 13, _ => s581
    | 14, _ => s582
    | j+15, h => absurd h (by omega))
theorem s601 : all 26 21 3 (pf 26 3 3 (good 500 cert)) = true :=
  all_split 25 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s584
  (fun k h => match k, h with
    | 0, _ => s585
    | 1, _ => s586
    | 2, _ => s587
    | 3, _ => s588
    | 4, _ => s589
    | 5, _ => s590
    | 6, _ => s591
    | 7, _ => s592
    | 8, _ => s593
    | 9, _ => s594
    | 10, _ => s595
    | 11, _ => s596
    | 12, _ => s597
    | 13, _ => s598
    | 14, _ => s599
    | 15, _ => s600
    | j+16, h => absurd h (by omega))
theorem s618 : all 25 20 4 (pl (pf 26 2 3 (good 500 cert))) = true :=
  all_split 24 20 4 _ (by omega)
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
    | j+15, h => absurd h (by omega))
theorem s636 : all 26 22 3 (pf 26 2 3 (good 500 cert)) = true :=
  all_split 25 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s618
  (fun k h => match k, h with
    | 0, _ => s619
    | 1, _ => s620
    | 2, _ => s621
    | 3, _ => s622
    | 4, _ => s623
    | 5, _ => s624
    | 6, _ => s625
    | 7, _ => s626
    | 8, _ => s627
    | 9, _ => s628
    | 10, _ => s629
    | 11, _ => s630
    | 12, _ => s631
    | 13, _ => s632
    | 14, _ => s633
    | 15, _ => s634
    | 16, _ => s635
    | j+17, h => absurd h (by omega))
theorem s637 : all 27 26 3 (good 500 cert) = true :=
  all_split 26 26 3 _ (by omega)
  (fun h => absurd h (by decide))
  s484
  (fun k h => match k, h with
    | 0, _ => s485
    | 1, _ => s486
    | 2, _ => s505
    | 3, _ => s506
    | 4, _ => s509
    | 5, _ => s510
    | 6, _ => s515
    | 7, _ => s516
    | 8, _ => s517
    | 9, _ => s518
    | 10, _ => s519
    | 11, _ => s520
    | 12, _ => s521
    | 13, _ => s522
    | 14, _ => s535
    | 15, _ => s536
    | 16, _ => s551
    | 17, _ => s552
    | 18, _ => s583
    | 19, _ => s601
    | 20, _ => s636
    | j+21, h => absurd h (by omega))
theorem s653 : all 24 19 7 (pl (pl (pl (pl (good 500 cert))))) = true :=
  all_split 23 19 7 _ (by omega)
  (fun h => absurd h (by decide))
  s638
  (fun k h => match k, h with
    | 0, _ => s639
    | 1, _ => s640
    | 2, _ => s641
    | 3, _ => s642
    | 4, _ => s643
    | 5, _ => s644
    | 6, _ => s645
    | 7, _ => s646
    | 8, _ => s647
    | 9, _ => s648
    | 10, _ => s649
    | 11, _ => s650
    | 12, _ => s651
    | 13, _ => s652
    | j+14, h => absurd h (by omega))
theorem s670 : all 25 21 6 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 24 21 6 _ (by omega)
  (fun h => absurd h (by decide))
  s653
  (fun k h => match k, h with
    | 0, _ => s654
    | 1, _ => s655
    | 2, _ => s656
    | 3, _ => s657
    | 4, _ => s658
    | 5, _ => s659
    | 6, _ => s660
    | 7, _ => s661
    | 8, _ => s662
    | 9, _ => s663
    | 10, _ => s664
    | 11, _ => s665
    | 12, _ => s666
    | 13, _ => s667
    | 14, _ => s668
    | 15, _ => s669
    | j+16, h => absurd h (by omega))
theorem s689 : all 26 23 5 (pl (pl (good 500 cert))) = true :=
  all_split 25 23 5 _ (by omega)
  (fun h => absurd h (by decide))
  s670
  (fun k h => match k, h with
    | 0, _ => s671
    | 1, _ => s672
    | 2, _ => s673
    | 3, _ => s674
    | 4, _ => s675
    | 5, _ => s676
    | 6, _ => s677
    | 7, _ => s678
    | 8, _ => s679
    | 9, _ => s680
    | 10, _ => s681
    | 11, _ => s682
    | 12, _ => s683
    | 13, _ => s684
    | 14, _ => s685
    | 15, _ => s686
    | 16, _ => s687
    | 17, _ => s688
    | j+18, h => absurd h (by omega))
theorem s694 : all 26 4 4 (pf 26 19 4 (pl (good 500 cert))) = true :=
  all_split 25 4 4 _ (by omega)
  (fun _ => (of_pf s692))
  s693
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s697 : all 26 5 4 (pf 26 18 4 (pl (good 500 cert))) = true :=
  all_split 25 5 4 _ (by omega)
  (fun _ => (of_pf s695))
  s696
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s724 : all 26 18 4 (pf 26 5 4 (pl (good 500 cert))) = true :=
  all_split 25 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s710
  (fun k h => match k, h with
    | 0, _ => s711
    | 1, _ => s712
    | 2, _ => s713
    | 3, _ => s714
    | 4, _ => s715
    | 5, _ => s716
    | 6, _ => s717
    | 7, _ => s718
    | 8, _ => s719
    | 9, _ => s720
    | 10, _ => s721
    | 11, _ => s722
    | 12, _ => s723
    | j+13, h => absurd h (by omega))
theorem s740 : all 26 19 4 (pf 26 4 4 (pl (good 500 cert))) = true :=
  all_split 25 19 4 _ (by omega)
  (fun h => absurd h (by decide))
  s725
  (fun k h => match k, h with
    | 0, _ => s726
    | 1, _ => s727
    | 2, _ => s728
    | 3, _ => s729
    | 4, _ => s730
    | 5, _ => s731
    | 6, _ => s732
    | 7, _ => s733
    | 8, _ => s734
    | 9, _ => s735
    | 10, _ => s736
    | 11, _ => s737
    | 12, _ => s738
    | 13, _ => s739
    | j+14, h => absurd h (by omega))
theorem s757 : all 26 20 4 (pf 26 3 4 (pl (good 500 cert))) = true :=
  all_split 25 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s741
  (fun k h => match k, h with
    | 0, _ => s742
    | 1, _ => s743
    | 2, _ => s744
    | 3, _ => s745
    | 4, _ => s746
    | 5, _ => s747
    | 6, _ => s748
    | 7, _ => s749
    | 8, _ => s750
    | 9, _ => s751
    | 10, _ => s752
    | 11, _ => s753
    | 12, _ => s754
    | 13, _ => s755
    | 14, _ => s756
    | j+15, h => absurd h (by omega))
theorem s775 : all 26 21 4 (pf 26 2 4 (pl (good 500 cert))) = true :=
  all_split 25 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s758
  (fun k h => match k, h with
    | 0, _ => s759
    | 1, _ => s760
    | 2, _ => s761
    | 3, _ => s762
    | 4, _ => s763
    | 5, _ => s764
    | 6, _ => s765
    | 7, _ => s766
    | 8, _ => s767
    | 9, _ => s768
    | 10, _ => s769
    | 11, _ => s770
    | 12, _ => s771
    | 13, _ => s772
    | 14, _ => s773
    | 15, _ => s774
    | j+16, h => absurd h (by omega))
theorem s776 : all 27 25 4 (pl (good 500 cert)) = true :=
  all_split 26 25 4 _ (by omega)
  (fun h => absurd h (by decide))
  s689
  (fun k h => match k, h with
    | 0, _ => s690
    | 1, _ => s691
    | 2, _ => s694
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
    | 14, _ => s708
    | 15, _ => s709
    | 16, _ => s724
    | 17, _ => s740
    | 18, _ => s757
    | 19, _ => s775
    | j+20, h => absurd h (by omega))
theorem s796 : all 27 21 3 (pa (.var 2) (good 500 cert)) = true :=
  all_split 26 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s779
  (fun k h => match k, h with
    | 0, _ => s780
    | 1, _ => s781
    | 2, _ => s782
    | 3, _ => s783
    | 4, _ => s784
    | 5, _ => s785
    | 6, _ => s786
    | 7, _ => s787
    | 8, _ => s788
    | 9, _ => s789
    | 10, _ => s790
    | 11, _ => s791
    | 12, _ => s792
    | 13, _ => s793
    | 14, _ => s794
    | 15, _ => s795
    | j+16, h => absurd h (by omega))
theorem s798 : all 27 4 3 (pf 27 21 3 (good 500 cert)) = true :=
  all_split 26 4 3 _ (by omega)
  (fun _ => (of_pf s796))
  s797
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s800 : all 27 5 3 (pf 27 20 3 (good 500 cert)) = true :=
  all_split 26 5 3 _ (by omega)
  (fun h => absurd h (by decide))
  s799
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s803 : all 26 4 4 (pl (pf 27 19 3 (good 500 cert))) = true :=
  all_split 25 4 4 _ (by omega)
  (fun _ => (of_pl (of_pf s801)))
  s802
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s805 : all 27 6 3 (pf 27 19 3 (good 500 cert)) = true :=
  all_split 26 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s803
  (fun k h => match k, h with
    | 0, _ => s804
    | j+1, h => absurd h (by omega))
theorem s809 : all 27 7 3 (pf 27 18 3 (good 500 cert)) = true :=
  all_split 26 7 3 _ (by omega)
  (fun h => absurd h (by decide))
  s806
  (fun k h => match k, h with
    | 0, _ => s807
    | 1, _ => s808
    | j+2, h => absurd h (by omega))
theorem s814 : all 27 8 3 (pf 27 17 3 (good 500 cert)) = true :=
  all_split 26 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s810
  (fun k h => match k, h with
    | 0, _ => s811
    | 1, _ => s812
    | 2, _ => s813
    | j+3, h => absurd h (by omega))
theorem s820 : all 27 9 3 (pf 27 16 3 (good 500 cert)) = true :=
  all_split 26 9 3 _ (by omega)
  (fun h => absurd h (by decide))
  s815
  (fun k h => match k, h with
    | 0, _ => s816
    | 1, _ => s817
    | 2, _ => s818
    | 3, _ => s819
    | j+4, h => absurd h (by omega))
theorem s827 : all 27 10 3 (pf 27 15 3 (good 500 cert)) = true :=
  all_split 26 10 3 _ (by omega)
  (fun h => absurd h (by decide))
  s821
  (fun k h => match k, h with
    | 0, _ => s822
    | 1, _ => s823
    | 2, _ => s824
    | 3, _ => s825
    | 4, _ => s826
    | j+5, h => absurd h (by omega))
theorem s835 : all 27 11 3 (pf 27 14 3 (good 500 cert)) = true :=
  all_split 26 11 3 _ (by omega)
  (fun h => absurd h (by decide))
  s828
  (fun k h => match k, h with
    | 0, _ => s829
    | 1, _ => s830
    | 2, _ => s831
    | 3, _ => s832
    | 4, _ => s833
    | 5, _ => s834
    | j+6, h => absurd h (by omega))
theorem s844 : all 27 12 3 (pf 27 13 3 (good 500 cert)) = true :=
  all_split 26 12 3 _ (by omega)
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
    | j+7, h => absurd h (by omega))
theorem s854 : all 27 13 3 (pf 27 12 3 (good 500 cert)) = true :=
  all_split 26 13 3 _ (by omega)
  (fun h => absurd h (by decide))
  s845
  (fun k h => match k, h with
    | 0, _ => s846
    | 1, _ => s847
    | 2, _ => s848
    | 3, _ => s849
    | 4, _ => s850
    | 5, _ => s851
    | 6, _ => s852
    | 7, _ => s853
    | j+8, h => absurd h (by omega))
theorem s865 : all 27 14 3 (pf 27 11 3 (good 500 cert)) = true :=
  all_split 26 14 3 _ (by omega)
  (fun h => absurd h (by decide))
  s855
  (fun k h => match k, h with
    | 0, _ => s856
    | 1, _ => s857
    | 2, _ => s858
    | 3, _ => s859
    | 4, _ => s860
    | 5, _ => s861
    | 6, _ => s862
    | 7, _ => s863
    | 8, _ => s864
    | j+9, h => absurd h (by omega))
theorem s877 : all 27 15 3 (pf 27 10 3 (good 500 cert)) = true :=
  all_split 26 15 3 _ (by omega)
  (fun h => absurd h (by decide))
  s866
  (fun k h => match k, h with
    | 0, _ => s867
    | 1, _ => s868
    | 2, _ => s869
    | 3, _ => s870
    | 4, _ => s871
    | 5, _ => s872
    | 6, _ => s873
    | 7, _ => s874
    | 8, _ => s875
    | 9, _ => s876
    | j+10, h => absurd h (by omega))
theorem s890 : all 27 16 3 (pf 27 9 3 (good 500 cert)) = true :=
  all_split 26 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s878
  (fun k h => match k, h with
    | 0, _ => s879
    | 1, _ => s880
    | 2, _ => s881
    | 3, _ => s882
    | 4, _ => s883
    | 5, _ => s884
    | 6, _ => s885
    | 7, _ => s886
    | 8, _ => s887
    | 9, _ => s888
    | 10, _ => s889
    | j+11, h => absurd h (by omega))
theorem s904 : all 27 17 3 (pf 27 8 3 (good 500 cert)) = true :=
  all_split 26 17 3 _ (by omega)
  (fun h => absurd h (by decide))
  s891
  (fun k h => match k, h with
    | 0, _ => s892
    | 1, _ => s893
    | 2, _ => s894
    | 3, _ => s895
    | 4, _ => s896
    | 5, _ => s897
    | 6, _ => s898
    | 7, _ => s899
    | 8, _ => s900
    | 9, _ => s901
    | 10, _ => s902
    | 11, _ => s903
    | j+12, h => absurd h (by omega))
theorem s919 : all 27 18 3 (pf 27 7 3 (good 500 cert)) = true :=
  all_split 26 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s905
  (fun k h => match k, h with
    | 0, _ => s906
    | 1, _ => s907
    | 2, _ => s908
    | 3, _ => s909
    | 4, _ => s910
    | 5, _ => s911
    | 6, _ => s912
    | 7, _ => s913
    | 8, _ => s914
    | 9, _ => s915
    | 10, _ => s916
    | 11, _ => s917
    | 12, _ => s918
    | j+13, h => absurd h (by omega))
theorem s935 : all 27 19 3 (pf 27 6 3 (good 500 cert)) = true :=
  all_split 26 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s920
  (fun k h => match k, h with
    | 0, _ => s921
    | 1, _ => s922
    | 2, _ => s923
    | 3, _ => s924
    | 4, _ => s925
    | 5, _ => s926
    | 6, _ => s927
    | 7, _ => s928
    | 8, _ => s929
    | 9, _ => s930
    | 10, _ => s931
    | 11, _ => s932
    | 12, _ => s933
    | 13, _ => s934
    | j+14, h => absurd h (by omega))
theorem s952 : all 27 20 3 (pf 27 5 3 (good 500 cert)) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s936
  (fun k h => match k, h with
    | 0, _ => s937
    | 1, _ => s938
    | 2, _ => s939
    | 3, _ => s940
    | 4, _ => s941
    | 5, _ => s942
    | 6, _ => s943
    | 7, _ => s944
    | 8, _ => s945
    | 9, _ => s946
    | 10, _ => s947
    | 11, _ => s948
    | 12, _ => s949
    | 13, _ => s950
    | 14, _ => s951
    | j+15, h => absurd h (by omega))
theorem s968 : all 26 19 4 (pl (pf 27 4 3 (good 500 cert))) = true :=
  all_split 25 19 4 _ (by omega)
  (fun h => absurd h (by decide))
  s953
  (fun k h => match k, h with
    | 0, _ => s954
    | 1, _ => s955
    | 2, _ => s956
    | 3, _ => s957
    | 4, _ => s958
    | 5, _ => s959
    | 6, _ => s960
    | 7, _ => s961
    | 8, _ => s962
    | 9, _ => s963
    | 10, _ => s964
    | 11, _ => s965
    | 12, _ => s966
    | 13, _ => s967
    | j+14, h => absurd h (by omega))
theorem s985 : all 27 21 3 (pf 27 4 3 (good 500 cert)) = true :=
  all_split 26 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s968
  (fun k h => match k, h with
    | 0, _ => s969
    | 1, _ => s970
    | 2, _ => s971
    | 3, _ => s972
    | 4, _ => s973
    | 5, _ => s974
    | 6, _ => s975
    | 7, _ => s976
    | 8, _ => s977
    | 9, _ => s978
    | 10, _ => s979
    | 11, _ => s980
    | 12, _ => s981
    | 13, _ => s982
    | 14, _ => s983
    | 15, _ => s984
    | j+16, h => absurd h (by omega))
theorem s1002 : all 26 20 4 (pl (pf 27 3 3 (good 500 cert))) = true :=
  all_split 25 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s986
  (fun k h => match k, h with
    | 0, _ => s987
    | 1, _ => s988
    | 2, _ => s989
    | 3, _ => s990
    | 4, _ => s991
    | 5, _ => s992
    | 6, _ => s993
    | 7, _ => s994
    | 8, _ => s995
    | 9, _ => s996
    | 10, _ => s997
    | 11, _ => s998
    | 12, _ => s999
    | 13, _ => s1000
    | 14, _ => s1001
    | j+15, h => absurd h (by omega))
theorem s1020 : all 27 22 3 (pf 27 3 3 (good 500 cert)) = true :=
  all_split 26 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1002
  (fun k h => match k, h with
    | 0, _ => s1003
    | 1, _ => s1004
    | 2, _ => s1005
    | 3, _ => s1006
    | 4, _ => s1007
    | 5, _ => s1008
    | 6, _ => s1009
    | 7, _ => s1010
    | 8, _ => s1011
    | 9, _ => s1012
    | 10, _ => s1013
    | 11, _ => s1014
    | 12, _ => s1015
    | 13, _ => s1016
    | 14, _ => s1017
    | 15, _ => s1018
    | 16, _ => s1019
    | j+17, h => absurd h (by omega))
theorem s1038 : all 26 21 4 (pl (pf 27 2 3 (good 500 cert))) = true :=
  all_split 25 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1021
  (fun k h => match k, h with
    | 0, _ => s1022
    | 1, _ => s1023
    | 2, _ => s1024
    | 3, _ => s1025
    | 4, _ => s1026
    | 5, _ => s1027
    | 6, _ => s1028
    | 7, _ => s1029
    | 8, _ => s1030
    | 9, _ => s1031
    | 10, _ => s1032
    | 11, _ => s1033
    | 12, _ => s1034
    | 13, _ => s1035
    | 14, _ => s1036
    | 15, _ => s1037
    | j+16, h => absurd h (by omega))
theorem s1057 : all 27 23 3 (pf 27 2 3 (good 500 cert)) = true :=
  all_split 26 23 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1038
  (fun k h => match k, h with
    | 0, _ => s1039
    | 1, _ => s1040
    | 2, _ => s1041
    | 3, _ => s1042
    | 4, _ => s1043
    | 5, _ => s1044
    | 6, _ => s1045
    | 7, _ => s1046
    | 8, _ => s1047
    | 9, _ => s1048
    | 10, _ => s1049
    | 11, _ => s1050
    | 12, _ => s1051
    | 13, _ => s1052
    | 14, _ => s1053
    | 15, _ => s1054
    | 16, _ => s1055
    | 17, _ => s1056
    | j+18, h => absurd h (by omega))
theorem s1058 : all 28 27 3 (good 500 cert) = true :=
  all_split 27 27 3 _ (by omega)
  (fun h => absurd h (by decide))
  s776
  (fun k h => match k, h with
    | 0, _ => s777
    | 1, _ => s778
    | 2, _ => s798
    | 3, _ => s800
    | 4, _ => s805
    | 5, _ => s809
    | 6, _ => s814
    | 7, _ => s820
    | 8, _ => s827
    | 9, _ => s835
    | 10, _ => s844
    | 11, _ => s854
    | 12, _ => s865
    | 13, _ => s877
    | 14, _ => s890
    | 15, _ => s904
    | 16, _ => s919
    | 17, _ => s935
    | 18, _ => s952
    | 19, _ => s985
    | 20, _ => s1020
    | 21, _ => s1057
    | j+22, h => absurd h (by omega))
theorem s1075 : all 25 20 6 (pl (pl (pl (pl (good 500 cert))))) = true :=
  all_split 24 20 6 _ (by omega)
  (fun h => absurd h (by decide))
  s1059
  (fun k h => match k, h with
    | 0, _ => s1060
    | 1, _ => s1061
    | 2, _ => s1062
    | 3, _ => s1063
    | 4, _ => s1064
    | 5, _ => s1065
    | 6, _ => s1066
    | 7, _ => s1067
    | 8, _ => s1068
    | 9, _ => s1069
    | 10, _ => s1070
    | 11, _ => s1071
    | 12, _ => s1072
    | 13, _ => s1073
    | 14, _ => s1074
    | j+15, h => absurd h (by omega))
theorem s1093 : all 26 22 5 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 25 22 5 _ (by omega)
  (fun h => absurd h (by decide))
  s1075
  (fun k h => match k, h with
    | 0, _ => s1076
    | 1, _ => s1077
    | 2, _ => s1078
    | 3, _ => s1079
    | 4, _ => s1080
    | 5, _ => s1081
    | 6, _ => s1082
    | 7, _ => s1083
    | 8, _ => s1084
    | 9, _ => s1085
    | 10, _ => s1086
    | 11, _ => s1087
    | 12, _ => s1088
    | 13, _ => s1089
    | 14, _ => s1090
    | 15, _ => s1091
    | 16, _ => s1092
    | j+17, h => absurd h (by omega))
theorem s1098 : all 26 4 4 (pf 26 18 4 (pl (pl (good 500 cert)))) = true :=
  all_split 25 4 4 _ (by omega)
  (fun _ => (of_pf s1096))
  s1097
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1126 : all 26 18 4 (pf 26 4 4 (pl (pl (good 500 cert)))) = true :=
  all_split 25 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1112
  (fun k h => match k, h with
    | 0, _ => s1113
    | 1, _ => s1114
    | 2, _ => s1115
    | 3, _ => s1116
    | 4, _ => s1117
    | 5, _ => s1118
    | 6, _ => s1119
    | 7, _ => s1120
    | 8, _ => s1121
    | 9, _ => s1122
    | 10, _ => s1123
    | 11, _ => s1124
    | 12, _ => s1125
    | j+13, h => absurd h (by omega))
theorem s1144 : all 26 20 4 (pf 26 2 4 (pl (pl (good 500 cert)))) = true :=
  all_split 25 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1128
  (fun k h => match k, h with
    | 0, _ => s1129
    | 1, _ => s1130
    | 2, _ => s1131
    | 3, _ => s1132
    | 4, _ => s1133
    | 5, _ => s1134
    | 6, _ => s1135
    | 7, _ => s1136
    | 8, _ => s1137
    | 9, _ => s1138
    | 10, _ => s1139
    | 11, _ => s1140
    | 12, _ => s1141
    | 13, _ => s1142
    | 14, _ => s1143
    | j+15, h => absurd h (by omega))
theorem s1145 : all 27 24 4 (pl (pl (good 500 cert))) = true :=
  all_split 26 24 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1093
  (fun k h => match k, h with
    | 0, _ => s1094
    | 1, _ => s1095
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
    | 16, _ => s1126
    | 17, _ => s1127
    | 18, _ => s1144
    | j+19, h => absurd h (by omega))
theorem s1164 : all 27 20 3 (pa (.var 2) (pl (good 500 cert))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1148
  (fun k h => match k, h with
    | 0, _ => s1149
    | 1, _ => s1150
    | 2, _ => s1151
    | 3, _ => s1152
    | 4, _ => s1153
    | 5, _ => s1154
    | 6, _ => s1155
    | 7, _ => s1156
    | 8, _ => s1157
    | 9, _ => s1158
    | 10, _ => s1159
    | 11, _ => s1160
    | 12, _ => s1161
    | 13, _ => s1162
    | 14, _ => s1163
    | j+15, h => absurd h (by omega))
theorem s1166 : all 27 4 3 (pf 27 20 3 (pl (good 500 cert))) = true :=
  all_split 26 4 3 _ (by omega)
  (fun _ => (of_pf s1164))
  s1165
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1170 : all 27 6 3 (pf 27 18 3 (pl (good 500 cert))) = true :=
  all_split 26 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1168
  (fun k h => match k, h with
    | 0, _ => s1169
    | j+1, h => absurd h (by omega))
theorem s1176 : all 27 8 3 (pf 27 16 3 (pl (good 500 cert))) = true :=
  all_split 26 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1172
  (fun k h => match k, h with
    | 0, _ => s1173
    | 1, _ => s1174
    | 2, _ => s1175
    | j+3, h => absurd h (by omega))
theorem s1196 : all 27 16 3 (pf 27 8 3 (pl (good 500 cert))) = true :=
  all_split 26 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1184
  (fun k h => match k, h with
    | 0, _ => s1185
    | 1, _ => s1186
    | 2, _ => s1187
    | 3, _ => s1188
    | 4, _ => s1189
    | 5, _ => s1190
    | 6, _ => s1191
    | 7, _ => s1192
    | 8, _ => s1193
    | 9, _ => s1194
    | 10, _ => s1195
    | j+11, h => absurd h (by omega))
theorem s1212 : all 27 18 3 (pf 27 6 3 (pl (good 500 cert))) = true :=
  all_split 26 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1198
  (fun k h => match k, h with
    | 0, _ => s1199
    | 1, _ => s1200
    | 2, _ => s1201
    | 3, _ => s1202
    | 4, _ => s1203
    | 5, _ => s1204
    | 6, _ => s1205
    | 7, _ => s1206
    | 8, _ => s1207
    | 9, _ => s1208
    | 10, _ => s1209
    | 11, _ => s1210
    | 12, _ => s1211
    | j+13, h => absurd h (by omega))
theorem s1228 : all 26 18 4 (pl (pf 27 4 3 (pl (good 500 cert)))) = true :=
  all_split 25 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1214
  (fun k h => match k, h with
    | 0, _ => s1215
    | 1, _ => s1216
    | 2, _ => s1217
    | 3, _ => s1218
    | 4, _ => s1219
    | 5, _ => s1220
    | 6, _ => s1221
    | 7, _ => s1222
    | 8, _ => s1223
    | 9, _ => s1224
    | 10, _ => s1225
    | 11, _ => s1226
    | 12, _ => s1227
    | j+13, h => absurd h (by omega))
theorem s1244 : all 27 20 3 (pf 27 4 3 (pl (good 500 cert))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1228
  (fun k h => match k, h with
    | 0, _ => s1229
    | 1, _ => s1230
    | 2, _ => s1231
    | 3, _ => s1232
    | 4, _ => s1233
    | 5, _ => s1234
    | 6, _ => s1235
    | 7, _ => s1236
    | 8, _ => s1237
    | 9, _ => s1238
    | 10, _ => s1239
    | 11, _ => s1240
    | 12, _ => s1241
    | 13, _ => s1242
    | 14, _ => s1243
    | j+15, h => absurd h (by omega))
theorem s1262 : all 27 21 3 (pf 27 3 3 (pl (good 500 cert))) = true :=
  all_split 26 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1245
  (fun k h => match k, h with
    | 0, _ => s1246
    | 1, _ => s1247
    | 2, _ => s1248
    | 3, _ => s1249
    | 4, _ => s1250
    | 5, _ => s1251
    | 6, _ => s1252
    | 7, _ => s1253
    | 8, _ => s1254
    | 9, _ => s1255
    | 10, _ => s1256
    | 11, _ => s1257
    | 12, _ => s1258
    | 13, _ => s1259
    | 14, _ => s1260
    | 15, _ => s1261
    | j+16, h => absurd h (by omega))
theorem s1279 : all 26 20 4 (pl (pf 27 2 3 (pl (good 500 cert)))) = true :=
  all_split 25 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1263
  (fun k h => match k, h with
    | 0, _ => s1264
    | 1, _ => s1265
    | 2, _ => s1266
    | 3, _ => s1267
    | 4, _ => s1268
    | 5, _ => s1269
    | 6, _ => s1270
    | 7, _ => s1271
    | 8, _ => s1272
    | 9, _ => s1273
    | 10, _ => s1274
    | 11, _ => s1275
    | 12, _ => s1276
    | 13, _ => s1277
    | 14, _ => s1278
    | j+15, h => absurd h (by omega))
theorem s1297 : all 27 22 3 (pf 27 2 3 (pl (good 500 cert))) = true :=
  all_split 26 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1279
  (fun k h => match k, h with
    | 0, _ => s1280
    | 1, _ => s1281
    | 2, _ => s1282
    | 3, _ => s1283
    | 4, _ => s1284
    | 5, _ => s1285
    | 6, _ => s1286
    | 7, _ => s1287
    | 8, _ => s1288
    | 9, _ => s1289
    | 10, _ => s1290
    | 11, _ => s1291
    | 12, _ => s1292
    | 13, _ => s1293
    | 14, _ => s1294
    | 15, _ => s1295
    | 16, _ => s1296
    | j+17, h => absurd h (by omega))
theorem s1298 : all 28 26 3 (pl (good 500 cert)) = true :=
  all_split 27 26 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1145
  (fun k h => match k, h with
    | 0, _ => s1146
    | 1, _ => s1147
    | 2, _ => s1166
    | 3, _ => s1167
    | 4, _ => s1170
    | 5, _ => s1171
    | 6, _ => s1176
    | 7, _ => s1177
    | 8, _ => s1178
    | 9, _ => s1179
    | 10, _ => s1180
    | 11, _ => s1181
    | 12, _ => s1182
    | 13, _ => s1183
    | 14, _ => s1196
    | 15, _ => s1197
    | 16, _ => s1212
    | 17, _ => s1213
    | 18, _ => s1244
    | 19, _ => s1262
    | 20, _ => s1297
    | j+21, h => absurd h (by omega))
theorem s1302 : all 28 4 2 (pf 28 22 2 (good 500 cert)) = true :=
  all_split 27 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1301
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1304 : all 28 5 2 (pf 28 21 2 (good 500 cert)) = true :=
  all_split 27 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1303
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1321 : all 28 20 2 (pa (.lam (.var 2)) (good 500 cert)) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1305
  (fun k h => match k, h with
    | 0, _ => s1306
    | 1, _ => s1307
    | 2, _ => s1308
    | 3, _ => s1309
    | 4, _ => s1310
    | 5, _ => s1311
    | 6, _ => s1312
    | 7, _ => s1313
    | 8, _ => s1314
    | 9, _ => s1315
    | 10, _ => s1316
    | 11, _ => s1317
    | 12, _ => s1318
    | 13, _ => s1319
    | 14, _ => s1320
    | j+15, h => absurd h (by omega))
theorem s1323 : all 27 4 3 (pl (pf 28 20 2 (good 500 cert))) = true :=
  all_split 26 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s1321)))
  s1322
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1325 : all 28 6 2 (pf 28 20 2 (good 500 cert)) = true :=
  all_split 27 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1323
  (fun k h => match k, h with
    | 0, _ => s1324
    | j+1, h => absurd h (by omega))
theorem s1329 : all 28 7 2 (pf 28 19 2 (good 500 cert)) = true :=
  all_split 27 7 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1326
  (fun k h => match k, h with
    | 0, _ => s1327
    | 1, _ => s1328
    | j+2, h => absurd h (by omega))
theorem s1334 : all 28 8 2 (pf 28 18 2 (good 500 cert)) = true :=
  all_split 27 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1330
  (fun k h => match k, h with
    | 0, _ => s1331
    | 1, _ => s1332
    | 2, _ => s1333
    | j+3, h => absurd h (by omega))
theorem s1340 : all 28 9 2 (pf 28 17 2 (good 500 cert)) = true :=
  all_split 27 9 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1335
  (fun k h => match k, h with
    | 0, _ => s1336
    | 1, _ => s1337
    | 2, _ => s1338
    | 3, _ => s1339
    | j+4, h => absurd h (by omega))
theorem s1347 : all 28 10 2 (pf 28 16 2 (good 500 cert)) = true :=
  all_split 27 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1341
  (fun k h => match k, h with
    | 0, _ => s1342
    | 1, _ => s1343
    | 2, _ => s1344
    | 3, _ => s1345
    | 4, _ => s1346
    | j+5, h => absurd h (by omega))
theorem s1355 : all 28 11 2 (pf 28 15 2 (good 500 cert)) = true :=
  all_split 27 11 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1348
  (fun k h => match k, h with
    | 0, _ => s1349
    | 1, _ => s1350
    | 2, _ => s1351
    | 3, _ => s1352
    | 4, _ => s1353
    | 5, _ => s1354
    | j+6, h => absurd h (by omega))
theorem s1364 : all 28 12 2 (pf 28 14 2 (good 500 cert)) = true :=
  all_split 27 12 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1356
  (fun k h => match k, h with
    | 0, _ => s1357
    | 1, _ => s1358
    | 2, _ => s1359
    | 3, _ => s1360
    | 4, _ => s1361
    | 5, _ => s1362
    | 6, _ => s1363
    | j+7, h => absurd h (by omega))
theorem s1374 : all 28 13 2 (pf 28 13 2 (good 500 cert)) = true :=
  all_split 27 13 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1365
  (fun k h => match k, h with
    | 0, _ => s1366
    | 1, _ => s1367
    | 2, _ => s1368
    | 3, _ => s1369
    | 4, _ => s1370
    | 5, _ => s1371
    | 6, _ => s1372
    | 7, _ => s1373
    | j+8, h => absurd h (by omega))
theorem s1385 : all 28 14 2 (pf 28 12 2 (good 500 cert)) = true :=
  all_split 27 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1375
  (fun k h => match k, h with
    | 0, _ => s1376
    | 1, _ => s1377
    | 2, _ => s1378
    | 3, _ => s1379
    | 4, _ => s1380
    | 5, _ => s1381
    | 6, _ => s1382
    | 7, _ => s1383
    | 8, _ => s1384
    | j+9, h => absurd h (by omega))
theorem s1397 : all 28 15 2 (pf 28 11 2 (good 500 cert)) = true :=
  all_split 27 15 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1386
  (fun k h => match k, h with
    | 0, _ => s1387
    | 1, _ => s1388
    | 2, _ => s1389
    | 3, _ => s1390
    | 4, _ => s1391
    | 5, _ => s1392
    | 6, _ => s1393
    | 7, _ => s1394
    | 8, _ => s1395
    | 9, _ => s1396
    | j+10, h => absurd h (by omega))
theorem s1410 : all 28 16 2 (pf 28 10 2 (good 500 cert)) = true :=
  all_split 27 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1398
  (fun k h => match k, h with
    | 0, _ => s1399
    | 1, _ => s1400
    | 2, _ => s1401
    | 3, _ => s1402
    | 4, _ => s1403
    | 5, _ => s1404
    | 6, _ => s1405
    | 7, _ => s1406
    | 8, _ => s1407
    | 9, _ => s1408
    | 10, _ => s1409
    | j+11, h => absurd h (by omega))
theorem s1424 : all 28 17 2 (pf 28 9 2 (good 500 cert)) = true :=
  all_split 27 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1411
  (fun k h => match k, h with
    | 0, _ => s1412
    | 1, _ => s1413
    | 2, _ => s1414
    | 3, _ => s1415
    | 4, _ => s1416
    | 5, _ => s1417
    | 6, _ => s1418
    | 7, _ => s1419
    | 8, _ => s1420
    | 9, _ => s1421
    | 10, _ => s1422
    | 11, _ => s1423
    | j+12, h => absurd h (by omega))
theorem s1439 : all 28 18 2 (pf 28 8 2 (good 500 cert)) = true :=
  all_split 27 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1425
  (fun k h => match k, h with
    | 0, _ => s1426
    | 1, _ => s1427
    | 2, _ => s1428
    | 3, _ => s1429
    | 4, _ => s1430
    | 5, _ => s1431
    | 6, _ => s1432
    | 7, _ => s1433
    | 8, _ => s1434
    | 9, _ => s1435
    | 10, _ => s1436
    | 11, _ => s1437
    | 12, _ => s1438
    | j+13, h => absurd h (by omega))
theorem s1455 : all 28 19 2 (pf 28 7 2 (good 500 cert)) = true :=
  all_split 27 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1440
  (fun k h => match k, h with
    | 0, _ => s1441
    | 1, _ => s1442
    | 2, _ => s1443
    | 3, _ => s1444
    | 4, _ => s1445
    | 5, _ => s1446
    | 6, _ => s1447
    | 7, _ => s1448
    | 8, _ => s1449
    | 9, _ => s1450
    | 10, _ => s1451
    | 11, _ => s1452
    | 12, _ => s1453
    | 13, _ => s1454
    | j+14, h => absurd h (by omega))
theorem s1470 : all 27 18 3 (pl (pf 28 6 2 (good 500 cert))) = true :=
  all_split 26 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1456
  (fun k h => match k, h with
    | 0, _ => s1457
    | 1, _ => s1458
    | 2, _ => s1459
    | 3, _ => s1460
    | 4, _ => s1461
    | 5, _ => s1462
    | 6, _ => s1463
    | 7, _ => s1464
    | 8, _ => s1465
    | 9, _ => s1466
    | 10, _ => s1467
    | 11, _ => s1468
    | 12, _ => s1469
    | j+13, h => absurd h (by omega))
theorem s1486 : all 28 20 2 (pf 28 6 2 (good 500 cert)) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1470
  (fun k h => match k, h with
    | 0, _ => s1471
    | 1, _ => s1472
    | 2, _ => s1473
    | 3, _ => s1474
    | 4, _ => s1475
    | 5, _ => s1476
    | 6, _ => s1477
    | 7, _ => s1478
    | 8, _ => s1479
    | 9, _ => s1480
    | 10, _ => s1481
    | 11, _ => s1482
    | 12, _ => s1483
    | 13, _ => s1484
    | 14, _ => s1485
    | j+15, h => absurd h (by omega))
theorem s1504 : all 28 21 2 (pf 28 5 2 (good 500 cert)) = true :=
  all_split 27 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1487
  (fun k h => match k, h with
    | 0, _ => s1488
    | 1, _ => s1489
    | 2, _ => s1490
    | 3, _ => s1491
    | 4, _ => s1492
    | 5, _ => s1493
    | 6, _ => s1494
    | 7, _ => s1495
    | 8, _ => s1496
    | 9, _ => s1497
    | 10, _ => s1498
    | 11, _ => s1499
    | 12, _ => s1500
    | 13, _ => s1501
    | 14, _ => s1502
    | 15, _ => s1503
    | j+16, h => absurd h (by omega))
theorem s1521 : all 27 20 3 (pl (pf 28 4 2 (good 500 cert))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1505
  (fun k h => match k, h with
    | 0, _ => s1506
    | 1, _ => s1507
    | 2, _ => s1508
    | 3, _ => s1509
    | 4, _ => s1510
    | 5, _ => s1511
    | 6, _ => s1512
    | 7, _ => s1513
    | 8, _ => s1514
    | 9, _ => s1515
    | 10, _ => s1516
    | 11, _ => s1517
    | 12, _ => s1518
    | 13, _ => s1519
    | 14, _ => s1520
    | j+15, h => absurd h (by omega))
theorem s1539 : all 28 22 2 (pf 28 4 2 (good 500 cert)) = true :=
  all_split 27 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1521
  (fun k h => match k, h with
    | 0, _ => s1522
    | 1, _ => s1523
    | 2, _ => s1524
    | 3, _ => s1525
    | 4, _ => s1526
    | 5, _ => s1527
    | 6, _ => s1528
    | 7, _ => s1529
    | 8, _ => s1530
    | 9, _ => s1531
    | 10, _ => s1532
    | 11, _ => s1533
    | 12, _ => s1534
    | 13, _ => s1535
    | 14, _ => s1536
    | 15, _ => s1537
    | 16, _ => s1538
    | j+17, h => absurd h (by omega))
theorem s1557 : all 27 21 3 (pl (pf 28 3 2 (good 500 cert))) = true :=
  all_split 26 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1540
  (fun k h => match k, h with
    | 0, _ => s1541
    | 1, _ => s1542
    | 2, _ => s1543
    | 3, _ => s1544
    | 4, _ => s1545
    | 5, _ => s1546
    | 6, _ => s1547
    | 7, _ => s1548
    | 8, _ => s1549
    | 9, _ => s1550
    | 10, _ => s1551
    | 11, _ => s1552
    | 12, _ => s1553
    | 13, _ => s1554
    | 14, _ => s1555
    | 15, _ => s1556
    | j+16, h => absurd h (by omega))
theorem s1576 : all 28 23 2 (pf 28 3 2 (good 500 cert)) = true :=
  all_split 27 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1557
  (fun k h => match k, h with
    | 0, _ => s1558
    | 1, _ => s1559
    | 2, _ => s1560
    | 3, _ => s1561
    | 4, _ => s1562
    | 5, _ => s1563
    | 6, _ => s1564
    | 7, _ => s1565
    | 8, _ => s1566
    | 9, _ => s1567
    | 10, _ => s1568
    | 11, _ => s1569
    | 12, _ => s1570
    | 13, _ => s1571
    | 14, _ => s1572
    | 15, _ => s1573
    | 16, _ => s1574
    | 17, _ => s1575
    | j+18, h => absurd h (by omega))
theorem s1593 : all 26 20 4 (pl (pl (pf 28 2 2 (good 500 cert)))) = true :=
  all_split 25 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1577
  (fun k h => match k, h with
    | 0, _ => s1578
    | 1, _ => s1579
    | 2, _ => s1580
    | 3, _ => s1581
    | 4, _ => s1582
    | 5, _ => s1583
    | 6, _ => s1584
    | 7, _ => s1585
    | 8, _ => s1586
    | 9, _ => s1587
    | 10, _ => s1588
    | 11, _ => s1589
    | 12, _ => s1590
    | 13, _ => s1591
    | 14, _ => s1592
    | j+15, h => absurd h (by omega))
theorem s1611 : all 27 22 3 (pl (pf 28 2 2 (good 500 cert))) = true :=
  all_split 26 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1593
  (fun k h => match k, h with
    | 0, _ => s1594
    | 1, _ => s1595
    | 2, _ => s1596
    | 3, _ => s1597
    | 4, _ => s1598
    | 5, _ => s1599
    | 6, _ => s1600
    | 7, _ => s1601
    | 8, _ => s1602
    | 9, _ => s1603
    | 10, _ => s1604
    | 11, _ => s1605
    | 12, _ => s1606
    | 13, _ => s1607
    | 14, _ => s1608
    | 15, _ => s1609
    | 16, _ => s1610
    | j+17, h => absurd h (by omega))
theorem s1646 : all 27 20 2 (pf 27 2 2 (pf 28 2 2 (good 500 cert))) = true :=
  all_split 26 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1630
  (fun k h => match k, h with
    | 0, _ => s1631
    | 1, _ => s1632
    | 2, _ => s1633
    | 3, _ => s1634
    | 4, _ => s1635
    | 5, _ => s1636
    | 6, _ => s1637
    | 7, _ => s1638
    | 8, _ => s1639
    | 9, _ => s1640
    | 10, _ => s1641
    | 11, _ => s1642
    | 12, _ => s1643
    | 13, _ => s1644
    | 14, _ => s1645
    | j+15, h => absurd h (by omega))
theorem s1647 : all 28 24 2 (pf 28 2 2 (good 500 cert)) = true :=
  all_split 27 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1611
  (fun k h => match k, h with
    | 0, _ => s1612
    | 1, _ => s1613
    | 2, _ => s1614
    | 3, _ => s1615
    | 4, _ => s1616
    | 5, _ => s1617
    | 6, _ => s1618
    | 7, _ => s1619
    | 8, _ => s1620
    | 9, _ => s1621
    | 10, _ => s1622
    | 11, _ => s1623
    | 12, _ => s1624
    | 13, _ => s1625
    | 14, _ => s1626
    | 15, _ => s1627
    | 16, _ => s1628
    | 17, _ => s1629
    | 18, _ => s1646
    | j+19, h => absurd h (by omega))
theorem s1648 : all 29 28 2 (good 500 cert) = true :=
  all_split 28 28 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1298
  (fun k h => match k, h with
    | 0, _ => s1299
    | 1, _ => s1300
    | 2, _ => s1302
    | 3, _ => s1304
    | 4, _ => s1325
    | 5, _ => s1329
    | 6, _ => s1334
    | 7, _ => s1340
    | 8, _ => s1347
    | 9, _ => s1355
    | 10, _ => s1364
    | 11, _ => s1374
    | 12, _ => s1385
    | 13, _ => s1397
    | 14, _ => s1410
    | 15, _ => s1424
    | 16, _ => s1439
    | 17, _ => s1455
    | 18, _ => s1486
    | 19, _ => s1504
    | 20, _ => s1539
    | 21, _ => s1576
    | 22, _ => s1647
    | j+23, h => absurd h (by omega))
theorem s1664 : all 25 19 7 (pl (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 24 19 7 _ (by omega)
  (fun h => absurd h (by decide))
  s1649
  (fun k h => match k, h with
    | 0, _ => s1650
    | 1, _ => s1651
    | 2, _ => s1652
    | 3, _ => s1653
    | 4, _ => s1654
    | 5, _ => s1655
    | 6, _ => s1656
    | 7, _ => s1657
    | 8, _ => s1658
    | 9, _ => s1659
    | 10, _ => s1660
    | 11, _ => s1661
    | 12, _ => s1662
    | 13, _ => s1663
    | j+14, h => absurd h (by omega))
theorem s1681 : all 26 21 6 (pl (pl (pl (pl (good 500 cert))))) = true :=
  all_split 25 21 6 _ (by omega)
  (fun h => absurd h (by decide))
  s1664
  (fun k h => match k, h with
    | 0, _ => s1665
    | 1, _ => s1666
    | 2, _ => s1667
    | 3, _ => s1668
    | 4, _ => s1669
    | 5, _ => s1670
    | 6, _ => s1671
    | 7, _ => s1672
    | 8, _ => s1673
    | 9, _ => s1674
    | 10, _ => s1675
    | 11, _ => s1676
    | 12, _ => s1677
    | 13, _ => s1678
    | 14, _ => s1679
    | 15, _ => s1680
    | j+16, h => absurd h (by omega))
theorem s1700 : all 27 23 5 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 26 23 5 _ (by omega)
  (fun h => absurd h (by decide))
  s1681
  (fun k h => match k, h with
    | 0, _ => s1682
    | 1, _ => s1683
    | 2, _ => s1684
    | 3, _ => s1685
    | 4, _ => s1686
    | 5, _ => s1687
    | 6, _ => s1688
    | 7, _ => s1689
    | 8, _ => s1690
    | 9, _ => s1691
    | 10, _ => s1692
    | 11, _ => s1693
    | 12, _ => s1694
    | 13, _ => s1695
    | 14, _ => s1696
    | 15, _ => s1697
    | 16, _ => s1698
    | 17, _ => s1699
    | j+18, h => absurd h (by omega))
theorem s1705 : all 27 4 4 (pf 27 19 4 (pl (pl (good 500 cert)))) = true :=
  all_split 26 4 4 _ (by omega)
  (fun _ => (of_pf s1703))
  s1704
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1708 : all 27 5 4 (pf 27 18 4 (pl (pl (good 500 cert)))) = true :=
  all_split 26 5 4 _ (by omega)
  (fun _ => (of_pf s1706))
  s1707
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1735 : all 27 18 4 (pf 27 5 4 (pl (pl (good 500 cert)))) = true :=
  all_split 26 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1721
  (fun k h => match k, h with
    | 0, _ => s1722
    | 1, _ => s1723
    | 2, _ => s1724
    | 3, _ => s1725
    | 4, _ => s1726
    | 5, _ => s1727
    | 6, _ => s1728
    | 7, _ => s1729
    | 8, _ => s1730
    | 9, _ => s1731
    | 10, _ => s1732
    | 11, _ => s1733
    | 12, _ => s1734
    | j+13, h => absurd h (by omega))
theorem s1751 : all 27 19 4 (pf 27 4 4 (pl (pl (good 500 cert)))) = true :=
  all_split 26 19 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1736
  (fun k h => match k, h with
    | 0, _ => s1737
    | 1, _ => s1738
    | 2, _ => s1739
    | 3, _ => s1740
    | 4, _ => s1741
    | 5, _ => s1742
    | 6, _ => s1743
    | 7, _ => s1744
    | 8, _ => s1745
    | 9, _ => s1746
    | 10, _ => s1747
    | 11, _ => s1748
    | 12, _ => s1749
    | 13, _ => s1750
    | j+14, h => absurd h (by omega))
theorem s1768 : all 27 20 4 (pf 27 3 4 (pl (pl (good 500 cert)))) = true :=
  all_split 26 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1752
  (fun k h => match k, h with
    | 0, _ => s1753
    | 1, _ => s1754
    | 2, _ => s1755
    | 3, _ => s1756
    | 4, _ => s1757
    | 5, _ => s1758
    | 6, _ => s1759
    | 7, _ => s1760
    | 8, _ => s1761
    | 9, _ => s1762
    | 10, _ => s1763
    | 11, _ => s1764
    | 12, _ => s1765
    | 13, _ => s1766
    | 14, _ => s1767
    | j+15, h => absurd h (by omega))
theorem s1786 : all 27 21 4 (pf 27 2 4 (pl (pl (good 500 cert)))) = true :=
  all_split 26 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1769
  (fun k h => match k, h with
    | 0, _ => s1770
    | 1, _ => s1771
    | 2, _ => s1772
    | 3, _ => s1773
    | 4, _ => s1774
    | 5, _ => s1775
    | 6, _ => s1776
    | 7, _ => s1777
    | 8, _ => s1778
    | 9, _ => s1779
    | 10, _ => s1780
    | 11, _ => s1781
    | 12, _ => s1782
    | 13, _ => s1783
    | 14, _ => s1784
    | 15, _ => s1785
    | j+16, h => absurd h (by omega))
theorem s1787 : all 28 25 4 (pl (pl (good 500 cert))) = true :=
  all_split 27 25 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1700
  (fun k h => match k, h with
    | 0, _ => s1701
    | 1, _ => s1702
    | 2, _ => s1705
    | 3, _ => s1708
    | 4, _ => s1709
    | 5, _ => s1710
    | 6, _ => s1711
    | 7, _ => s1712
    | 8, _ => s1713
    | 9, _ => s1714
    | 10, _ => s1715
    | 11, _ => s1716
    | 12, _ => s1717
    | 13, _ => s1718
    | 14, _ => s1719
    | 15, _ => s1720
    | 16, _ => s1735
    | 17, _ => s1751
    | 18, _ => s1768
    | 19, _ => s1786
    | j+20, h => absurd h (by omega))
theorem s1807 : all 28 21 3 (pa (.var 2) (pl (good 500 cert))) = true :=
  all_split 27 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1790
  (fun k h => match k, h with
    | 0, _ => s1791
    | 1, _ => s1792
    | 2, _ => s1793
    | 3, _ => s1794
    | 4, _ => s1795
    | 5, _ => s1796
    | 6, _ => s1797
    | 7, _ => s1798
    | 8, _ => s1799
    | 9, _ => s1800
    | 10, _ => s1801
    | 11, _ => s1802
    | 12, _ => s1803
    | 13, _ => s1804
    | 14, _ => s1805
    | 15, _ => s1806
    | j+16, h => absurd h (by omega))
theorem s1809 : all 28 4 3 (pf 28 21 3 (pl (good 500 cert))) = true :=
  all_split 27 4 3 _ (by omega)
  (fun _ => (of_pf s1807))
  s1808
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1811 : all 28 5 3 (pf 28 20 3 (pl (good 500 cert))) = true :=
  all_split 27 5 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1810
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1814 : all 27 4 4 (pl (pf 28 19 3 (pl (good 500 cert)))) = true :=
  all_split 26 4 4 _ (by omega)
  (fun _ => (of_pl (of_pf s1812)))
  s1813
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1816 : all 28 6 3 (pf 28 19 3 (pl (good 500 cert))) = true :=
  all_split 27 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1814
  (fun k h => match k, h with
    | 0, _ => s1815
    | j+1, h => absurd h (by omega))
theorem s1820 : all 28 7 3 (pf 28 18 3 (pl (good 500 cert))) = true :=
  all_split 27 7 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1817
  (fun k h => match k, h with
    | 0, _ => s1818
    | 1, _ => s1819
    | j+2, h => absurd h (by omega))
theorem s1825 : all 28 8 3 (pf 28 17 3 (pl (good 500 cert))) = true :=
  all_split 27 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1821
  (fun k h => match k, h with
    | 0, _ => s1822
    | 1, _ => s1823
    | 2, _ => s1824
    | j+3, h => absurd h (by omega))
theorem s1831 : all 28 9 3 (pf 28 16 3 (pl (good 500 cert))) = true :=
  all_split 27 9 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1826
  (fun k h => match k, h with
    | 0, _ => s1827
    | 1, _ => s1828
    | 2, _ => s1829
    | 3, _ => s1830
    | j+4, h => absurd h (by omega))
theorem s1838 : all 28 10 3 (pf 28 15 3 (pl (good 500 cert))) = true :=
  all_split 27 10 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1832
  (fun k h => match k, h with
    | 0, _ => s1833
    | 1, _ => s1834
    | 2, _ => s1835
    | 3, _ => s1836
    | 4, _ => s1837
    | j+5, h => absurd h (by omega))
theorem s1846 : all 28 11 3 (pf 28 14 3 (pl (good 500 cert))) = true :=
  all_split 27 11 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1839
  (fun k h => match k, h with
    | 0, _ => s1840
    | 1, _ => s1841
    | 2, _ => s1842
    | 3, _ => s1843
    | 4, _ => s1844
    | 5, _ => s1845
    | j+6, h => absurd h (by omega))
theorem s1855 : all 28 12 3 (pf 28 13 3 (pl (good 500 cert))) = true :=
  all_split 27 12 3 _ (by omega)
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
    | j+7, h => absurd h (by omega))
theorem s1865 : all 28 13 3 (pf 28 12 3 (pl (good 500 cert))) = true :=
  all_split 27 13 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1856
  (fun k h => match k, h with
    | 0, _ => s1857
    | 1, _ => s1858
    | 2, _ => s1859
    | 3, _ => s1860
    | 4, _ => s1861
    | 5, _ => s1862
    | 6, _ => s1863
    | 7, _ => s1864
    | j+8, h => absurd h (by omega))
theorem s1876 : all 28 14 3 (pf 28 11 3 (pl (good 500 cert))) = true :=
  all_split 27 14 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1866
  (fun k h => match k, h with
    | 0, _ => s1867
    | 1, _ => s1868
    | 2, _ => s1869
    | 3, _ => s1870
    | 4, _ => s1871
    | 5, _ => s1872
    | 6, _ => s1873
    | 7, _ => s1874
    | 8, _ => s1875
    | j+9, h => absurd h (by omega))
theorem s1888 : all 28 15 3 (pf 28 10 3 (pl (good 500 cert))) = true :=
  all_split 27 15 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1877
  (fun k h => match k, h with
    | 0, _ => s1878
    | 1, _ => s1879
    | 2, _ => s1880
    | 3, _ => s1881
    | 4, _ => s1882
    | 5, _ => s1883
    | 6, _ => s1884
    | 7, _ => s1885
    | 8, _ => s1886
    | 9, _ => s1887
    | j+10, h => absurd h (by omega))
theorem s1901 : all 28 16 3 (pf 28 9 3 (pl (good 500 cert))) = true :=
  all_split 27 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1889
  (fun k h => match k, h with
    | 0, _ => s1890
    | 1, _ => s1891
    | 2, _ => s1892
    | 3, _ => s1893
    | 4, _ => s1894
    | 5, _ => s1895
    | 6, _ => s1896
    | 7, _ => s1897
    | 8, _ => s1898
    | 9, _ => s1899
    | 10, _ => s1900
    | j+11, h => absurd h (by omega))
theorem s1915 : all 28 17 3 (pf 28 8 3 (pl (good 500 cert))) = true :=
  all_split 27 17 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1902
  (fun k h => match k, h with
    | 0, _ => s1903
    | 1, _ => s1904
    | 2, _ => s1905
    | 3, _ => s1906
    | 4, _ => s1907
    | 5, _ => s1908
    | 6, _ => s1909
    | 7, _ => s1910
    | 8, _ => s1911
    | 9, _ => s1912
    | 10, _ => s1913
    | 11, _ => s1914
    | j+12, h => absurd h (by omega))
theorem s1930 : all 28 18 3 (pf 28 7 3 (pl (good 500 cert))) = true :=
  all_split 27 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1916
  (fun k h => match k, h with
    | 0, _ => s1917
    | 1, _ => s1918
    | 2, _ => s1919
    | 3, _ => s1920
    | 4, _ => s1921
    | 5, _ => s1922
    | 6, _ => s1923
    | 7, _ => s1924
    | 8, _ => s1925
    | 9, _ => s1926
    | 10, _ => s1927
    | 11, _ => s1928
    | 12, _ => s1929
    | j+13, h => absurd h (by omega))
theorem s1946 : all 28 19 3 (pf 28 6 3 (pl (good 500 cert))) = true :=
  all_split 27 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1931
  (fun k h => match k, h with
    | 0, _ => s1932
    | 1, _ => s1933
    | 2, _ => s1934
    | 3, _ => s1935
    | 4, _ => s1936
    | 5, _ => s1937
    | 6, _ => s1938
    | 7, _ => s1939
    | 8, _ => s1940
    | 9, _ => s1941
    | 10, _ => s1942
    | 11, _ => s1943
    | 12, _ => s1944
    | 13, _ => s1945
    | j+14, h => absurd h (by omega))
theorem s1963 : all 28 20 3 (pf 28 5 3 (pl (good 500 cert))) = true :=
  all_split 27 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1947
  (fun k h => match k, h with
    | 0, _ => s1948
    | 1, _ => s1949
    | 2, _ => s1950
    | 3, _ => s1951
    | 4, _ => s1952
    | 5, _ => s1953
    | 6, _ => s1954
    | 7, _ => s1955
    | 8, _ => s1956
    | 9, _ => s1957
    | 10, _ => s1958
    | 11, _ => s1959
    | 12, _ => s1960
    | 13, _ => s1961
    | 14, _ => s1962
    | j+15, h => absurd h (by omega))
theorem s1979 : all 27 19 4 (pl (pf 28 4 3 (pl (good 500 cert)))) = true :=
  all_split 26 19 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1964
  (fun k h => match k, h with
    | 0, _ => s1965
    | 1, _ => s1966
    | 2, _ => s1967
    | 3, _ => s1968
    | 4, _ => s1969
    | 5, _ => s1970
    | 6, _ => s1971
    | 7, _ => s1972
    | 8, _ => s1973
    | 9, _ => s1974
    | 10, _ => s1975
    | 11, _ => s1976
    | 12, _ => s1977
    | 13, _ => s1978
    | j+14, h => absurd h (by omega))
theorem s1996 : all 28 21 3 (pf 28 4 3 (pl (good 500 cert))) = true :=
  all_split 27 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1979
  (fun k h => match k, h with
    | 0, _ => s1980
    | 1, _ => s1981
    | 2, _ => s1982
    | 3, _ => s1983
    | 4, _ => s1984
    | 5, _ => s1985
    | 6, _ => s1986
    | 7, _ => s1987
    | 8, _ => s1988
    | 9, _ => s1989
    | 10, _ => s1990
    | 11, _ => s1991
    | 12, _ => s1992
    | 13, _ => s1993
    | 14, _ => s1994
    | 15, _ => s1995
    | j+16, h => absurd h (by omega))
theorem s2013 : all 27 20 4 (pl (pf 28 3 3 (pl (good 500 cert)))) = true :=
  all_split 26 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1997
  (fun k h => match k, h with
    | 0, _ => s1998
    | 1, _ => s1999
    | 2, _ => s2000
    | 3, _ => s2001
    | 4, _ => s2002
    | 5, _ => s2003
    | 6, _ => s2004
    | 7, _ => s2005
    | 8, _ => s2006
    | 9, _ => s2007
    | 10, _ => s2008
    | 11, _ => s2009
    | 12, _ => s2010
    | 13, _ => s2011
    | 14, _ => s2012
    | j+15, h => absurd h (by omega))
theorem s2031 : all 28 22 3 (pf 28 3 3 (pl (good 500 cert))) = true :=
  all_split 27 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2013
  (fun k h => match k, h with
    | 0, _ => s2014
    | 1, _ => s2015
    | 2, _ => s2016
    | 3, _ => s2017
    | 4, _ => s2018
    | 5, _ => s2019
    | 6, _ => s2020
    | 7, _ => s2021
    | 8, _ => s2022
    | 9, _ => s2023
    | 10, _ => s2024
    | 11, _ => s2025
    | 12, _ => s2026
    | 13, _ => s2027
    | 14, _ => s2028
    | 15, _ => s2029
    | 16, _ => s2030
    | j+17, h => absurd h (by omega))
theorem s2049 : all 27 21 4 (pl (pf 28 2 3 (pl (good 500 cert)))) = true :=
  all_split 26 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2032
  (fun k h => match k, h with
    | 0, _ => s2033
    | 1, _ => s2034
    | 2, _ => s2035
    | 3, _ => s2036
    | 4, _ => s2037
    | 5, _ => s2038
    | 6, _ => s2039
    | 7, _ => s2040
    | 8, _ => s2041
    | 9, _ => s2042
    | 10, _ => s2043
    | 11, _ => s2044
    | 12, _ => s2045
    | 13, _ => s2046
    | 14, _ => s2047
    | 15, _ => s2048
    | j+16, h => absurd h (by omega))
theorem s2068 : all 28 23 3 (pf 28 2 3 (pl (good 500 cert))) = true :=
  all_split 27 23 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2049
  (fun k h => match k, h with
    | 0, _ => s2050
    | 1, _ => s2051
    | 2, _ => s2052
    | 3, _ => s2053
    | 4, _ => s2054
    | 5, _ => s2055
    | 6, _ => s2056
    | 7, _ => s2057
    | 8, _ => s2058
    | 9, _ => s2059
    | 10, _ => s2060
    | 11, _ => s2061
    | 12, _ => s2062
    | 13, _ => s2063
    | 14, _ => s2064
    | 15, _ => s2065
    | 16, _ => s2066
    | 17, _ => s2067
    | j+18, h => absurd h (by omega))
theorem s2069 : all 29 27 3 (pl (good 500 cert)) = true :=
  all_split 28 27 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1787
  (fun k h => match k, h with
    | 0, _ => s1788
    | 1, _ => s1789
    | 2, _ => s1809
    | 3, _ => s1811
    | 4, _ => s1816
    | 5, _ => s1820
    | 6, _ => s1825
    | 7, _ => s1831
    | 8, _ => s1838
    | 9, _ => s1846
    | 10, _ => s1855
    | 11, _ => s1865
    | 12, _ => s1876
    | 13, _ => s1888
    | 14, _ => s1901
    | 15, _ => s1915
    | 16, _ => s1930
    | 17, _ => s1946
    | 18, _ => s1963
    | 19, _ => s1996
    | 20, _ => s2031
    | 21, _ => s2068
    | j+22, h => absurd h (by omega))
theorem s2073 : all 29 4 2 (pf 29 23 2 (good 500 cert)) = true :=
  all_split 28 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2072
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2075 : all 29 5 2 (pf 29 22 2 (good 500 cert)) = true :=
  all_split 28 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2074
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2093 : all 29 21 2 (pa (.lam (.var 2)) (good 500 cert)) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2076
  (fun k h => match k, h with
    | 0, _ => s2077
    | 1, _ => s2078
    | 2, _ => s2079
    | 3, _ => s2080
    | 4, _ => s2081
    | 5, _ => s2082
    | 6, _ => s2083
    | 7, _ => s2084
    | 8, _ => s2085
    | 9, _ => s2086
    | 10, _ => s2087
    | 11, _ => s2088
    | 12, _ => s2089
    | 13, _ => s2090
    | 14, _ => s2091
    | 15, _ => s2092
    | j+16, h => absurd h (by omega))
theorem s2095 : all 28 4 3 (pl (pf 29 21 2 (good 500 cert))) = true :=
  all_split 27 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s2093)))
  s2094
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2097 : all 29 6 2 (pf 29 21 2 (good 500 cert)) = true :=
  all_split 28 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2095
  (fun k h => match k, h with
    | 0, _ => s2096
    | j+1, h => absurd h (by omega))
theorem s2099 : all 28 5 3 (pl (pf 29 20 2 (good 500 cert))) = true :=
  all_split 27 5 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2098
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2102 : all 29 7 2 (pf 29 20 2 (good 500 cert)) = true :=
  all_split 28 7 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2099
  (fun k h => match k, h with
    | 0, _ => s2100
    | 1, _ => s2101
    | j+2, h => absurd h (by omega))
theorem s2105 : all 27 4 4 (pl (pl (pf 29 19 2 (good 500 cert)))) = true :=
  all_split 26 4 4 _ (by omega)
  (fun _ => (of_pl (of_pl (of_pf s2103))))
  s2104
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2107 : all 28 6 3 (pl (pf 29 19 2 (good 500 cert))) = true :=
  all_split 27 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2105
  (fun k h => match k, h with
    | 0, _ => s2106
    | j+1, h => absurd h (by omega))
theorem s2111 : all 29 8 2 (pf 29 19 2 (good 500 cert)) = true :=
  all_split 28 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2107
  (fun k h => match k, h with
    | 0, _ => s2108
    | 1, _ => s2109
    | 2, _ => s2110
    | j+3, h => absurd h (by omega))
theorem s2115 : all 28 7 3 (pl (pf 29 18 2 (good 500 cert))) = true :=
  all_split 27 7 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2112
  (fun k h => match k, h with
    | 0, _ => s2113
    | 1, _ => s2114
    | j+2, h => absurd h (by omega))
theorem s2120 : all 29 9 2 (pf 29 18 2 (good 500 cert)) = true :=
  all_split 28 9 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2115
  (fun k h => match k, h with
    | 0, _ => s2116
    | 1, _ => s2117
    | 2, _ => s2118
    | 3, _ => s2119
    | j+4, h => absurd h (by omega))
theorem s2125 : all 28 8 3 (pl (pf 29 17 2 (good 500 cert))) = true :=
  all_split 27 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2121
  (fun k h => match k, h with
    | 0, _ => s2122
    | 1, _ => s2123
    | 2, _ => s2124
    | j+3, h => absurd h (by omega))
theorem s2131 : all 29 10 2 (pf 29 17 2 (good 500 cert)) = true :=
  all_split 28 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2125
  (fun k h => match k, h with
    | 0, _ => s2126
    | 1, _ => s2127
    | 2, _ => s2128
    | 3, _ => s2129
    | 4, _ => s2130
    | j+5, h => absurd h (by omega))
theorem s2137 : all 28 9 3 (pl (pf 29 16 2 (good 500 cert))) = true :=
  all_split 27 9 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2132
  (fun k h => match k, h with
    | 0, _ => s2133
    | 1, _ => s2134
    | 2, _ => s2135
    | 3, _ => s2136
    | j+4, h => absurd h (by omega))
theorem s2144 : all 29 11 2 (pf 29 16 2 (good 500 cert)) = true :=
  all_split 28 11 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2137
  (fun k h => match k, h with
    | 0, _ => s2138
    | 1, _ => s2139
    | 2, _ => s2140
    | 3, _ => s2141
    | 4, _ => s2142
    | 5, _ => s2143
    | j+6, h => absurd h (by omega))
theorem s2151 : all 28 10 3 (pl (pf 29 15 2 (good 500 cert))) = true :=
  all_split 27 10 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2145
  (fun k h => match k, h with
    | 0, _ => s2146
    | 1, _ => s2147
    | 2, _ => s2148
    | 3, _ => s2149
    | 4, _ => s2150
    | j+5, h => absurd h (by omega))
theorem s2159 : all 29 12 2 (pf 29 15 2 (good 500 cert)) = true :=
  all_split 28 12 2 _ (by omega)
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
    | j+7, h => absurd h (by omega))
theorem s2167 : all 28 11 3 (pl (pf 29 14 2 (good 500 cert))) = true :=
  all_split 27 11 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2160
  (fun k h => match k, h with
    | 0, _ => s2161
    | 1, _ => s2162
    | 2, _ => s2163
    | 3, _ => s2164
    | 4, _ => s2165
    | 5, _ => s2166
    | j+6, h => absurd h (by omega))
theorem s2176 : all 29 13 2 (pf 29 14 2 (good 500 cert)) = true :=
  all_split 28 13 2 _ (by omega)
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
    | j+8, h => absurd h (by omega))
theorem s2185 : all 28 12 3 (pl (pf 29 13 2 (good 500 cert))) = true :=
  all_split 27 12 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2177
  (fun k h => match k, h with
    | 0, _ => s2178
    | 1, _ => s2179
    | 2, _ => s2180
    | 3, _ => s2181
    | 4, _ => s2182
    | 5, _ => s2183
    | 6, _ => s2184
    | j+7, h => absurd h (by omega))
theorem s2195 : all 29 14 2 (pf 29 13 2 (good 500 cert)) = true :=
  all_split 28 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2185
  (fun k h => match k, h with
    | 0, _ => s2186
    | 1, _ => s2187
    | 2, _ => s2188
    | 3, _ => s2189
    | 4, _ => s2190
    | 5, _ => s2191
    | 6, _ => s2192
    | 7, _ => s2193
    | 8, _ => s2194
    | j+9, h => absurd h (by omega))
theorem s2205 : all 28 13 3 (pl (pf 29 12 2 (good 500 cert))) = true :=
  all_split 27 13 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2196
  (fun k h => match k, h with
    | 0, _ => s2197
    | 1, _ => s2198
    | 2, _ => s2199
    | 3, _ => s2200
    | 4, _ => s2201
    | 5, _ => s2202
    | 6, _ => s2203
    | 7, _ => s2204
    | j+8, h => absurd h (by omega))
theorem s2216 : all 29 15 2 (pf 29 12 2 (good 500 cert)) = true :=
  all_split 28 15 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2205
  (fun k h => match k, h with
    | 0, _ => s2206
    | 1, _ => s2207
    | 2, _ => s2208
    | 3, _ => s2209
    | 4, _ => s2210
    | 5, _ => s2211
    | 6, _ => s2212
    | 7, _ => s2213
    | 8, _ => s2214
    | 9, _ => s2215
    | j+10, h => absurd h (by omega))
theorem s2227 : all 28 14 3 (pl (pf 29 11 2 (good 500 cert))) = true :=
  all_split 27 14 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2217
  (fun k h => match k, h with
    | 0, _ => s2218
    | 1, _ => s2219
    | 2, _ => s2220
    | 3, _ => s2221
    | 4, _ => s2222
    | 5, _ => s2223
    | 6, _ => s2224
    | 7, _ => s2225
    | 8, _ => s2226
    | j+9, h => absurd h (by omega))
theorem s2239 : all 29 16 2 (pf 29 11 2 (good 500 cert)) = true :=
  all_split 28 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2227
  (fun k h => match k, h with
    | 0, _ => s2228
    | 1, _ => s2229
    | 2, _ => s2230
    | 3, _ => s2231
    | 4, _ => s2232
    | 5, _ => s2233
    | 6, _ => s2234
    | 7, _ => s2235
    | 8, _ => s2236
    | 9, _ => s2237
    | 10, _ => s2238
    | j+11, h => absurd h (by omega))
theorem s2251 : all 28 15 3 (pl (pf 29 10 2 (good 500 cert))) = true :=
  all_split 27 15 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2240
  (fun k h => match k, h with
    | 0, _ => s2241
    | 1, _ => s2242
    | 2, _ => s2243
    | 3, _ => s2244
    | 4, _ => s2245
    | 5, _ => s2246
    | 6, _ => s2247
    | 7, _ => s2248
    | 8, _ => s2249
    | 9, _ => s2250
    | j+10, h => absurd h (by omega))
theorem s2264 : all 29 17 2 (pf 29 10 2 (good 500 cert)) = true :=
  all_split 28 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2251
  (fun k h => match k, h with
    | 0, _ => s2252
    | 1, _ => s2253
    | 2, _ => s2254
    | 3, _ => s2255
    | 4, _ => s2256
    | 5, _ => s2257
    | 6, _ => s2258
    | 7, _ => s2259
    | 8, _ => s2260
    | 9, _ => s2261
    | 10, _ => s2262
    | 11, _ => s2263
    | j+12, h => absurd h (by omega))
theorem s2277 : all 28 16 3 (pl (pf 29 9 2 (good 500 cert))) = true :=
  all_split 27 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2265
  (fun k h => match k, h with
    | 0, _ => s2266
    | 1, _ => s2267
    | 2, _ => s2268
    | 3, _ => s2269
    | 4, _ => s2270
    | 5, _ => s2271
    | 6, _ => s2272
    | 7, _ => s2273
    | 8, _ => s2274
    | 9, _ => s2275
    | 10, _ => s2276
    | j+11, h => absurd h (by omega))
theorem s2291 : all 29 18 2 (pf 29 9 2 (good 500 cert)) = true :=
  all_split 28 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2277
  (fun k h => match k, h with
    | 0, _ => s2278
    | 1, _ => s2279
    | 2, _ => s2280
    | 3, _ => s2281
    | 4, _ => s2282
    | 5, _ => s2283
    | 6, _ => s2284
    | 7, _ => s2285
    | 8, _ => s2286
    | 9, _ => s2287
    | 10, _ => s2288
    | 11, _ => s2289
    | 12, _ => s2290
    | j+13, h => absurd h (by omega))
theorem s2305 : all 28 17 3 (pl (pf 29 8 2 (good 500 cert))) = true :=
  all_split 27 17 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2292
  (fun k h => match k, h with
    | 0, _ => s2293
    | 1, _ => s2294
    | 2, _ => s2295
    | 3, _ => s2296
    | 4, _ => s2297
    | 5, _ => s2298
    | 6, _ => s2299
    | 7, _ => s2300
    | 8, _ => s2301
    | 9, _ => s2302
    | 10, _ => s2303
    | 11, _ => s2304
    | j+12, h => absurd h (by omega))
theorem s2320 : all 29 19 2 (pf 29 8 2 (good 500 cert)) = true :=
  all_split 28 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2305
  (fun k h => match k, h with
    | 0, _ => s2306
    | 1, _ => s2307
    | 2, _ => s2308
    | 3, _ => s2309
    | 4, _ => s2310
    | 5, _ => s2311
    | 6, _ => s2312
    | 7, _ => s2313
    | 8, _ => s2314
    | 9, _ => s2315
    | 10, _ => s2316
    | 11, _ => s2317
    | 12, _ => s2318
    | 13, _ => s2319
    | j+14, h => absurd h (by omega))
theorem s2335 : all 28 18 3 (pl (pf 29 7 2 (good 500 cert))) = true :=
  all_split 27 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2321
  (fun k h => match k, h with
    | 0, _ => s2322
    | 1, _ => s2323
    | 2, _ => s2324
    | 3, _ => s2325
    | 4, _ => s2326
    | 5, _ => s2327
    | 6, _ => s2328
    | 7, _ => s2329
    | 8, _ => s2330
    | 9, _ => s2331
    | 10, _ => s2332
    | 11, _ => s2333
    | 12, _ => s2334
    | j+13, h => absurd h (by omega))
theorem s2351 : all 29 20 2 (pf 29 7 2 (good 500 cert)) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2335
  (fun k h => match k, h with
    | 0, _ => s2336
    | 1, _ => s2337
    | 2, _ => s2338
    | 3, _ => s2339
    | 4, _ => s2340
    | 5, _ => s2341
    | 6, _ => s2342
    | 7, _ => s2343
    | 8, _ => s2344
    | 9, _ => s2345
    | 10, _ => s2346
    | 11, _ => s2347
    | 12, _ => s2348
    | 13, _ => s2349
    | 14, _ => s2350
    | j+15, h => absurd h (by omega))
theorem s2367 : all 28 19 3 (pl (pf 29 6 2 (good 500 cert))) = true :=
  all_split 27 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2352
  (fun k h => match k, h with
    | 0, _ => s2353
    | 1, _ => s2354
    | 2, _ => s2355
    | 3, _ => s2356
    | 4, _ => s2357
    | 5, _ => s2358
    | 6, _ => s2359
    | 7, _ => s2360
    | 8, _ => s2361
    | 9, _ => s2362
    | 10, _ => s2363
    | 11, _ => s2364
    | 12, _ => s2365
    | 13, _ => s2366
    | j+14, h => absurd h (by omega))
theorem s2384 : all 29 21 2 (pf 29 6 2 (good 500 cert)) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2367
  (fun k h => match k, h with
    | 0, _ => s2368
    | 1, _ => s2369
    | 2, _ => s2370
    | 3, _ => s2371
    | 4, _ => s2372
    | 5, _ => s2373
    | 6, _ => s2374
    | 7, _ => s2375
    | 8, _ => s2376
    | 9, _ => s2377
    | 10, _ => s2378
    | 11, _ => s2379
    | 12, _ => s2380
    | 13, _ => s2381
    | 14, _ => s2382
    | 15, _ => s2383
    | j+16, h => absurd h (by omega))
theorem s2401 : all 28 20 3 (pl (pf 29 5 2 (good 500 cert))) = true :=
  all_split 27 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2385
  (fun k h => match k, h with
    | 0, _ => s2386
    | 1, _ => s2387
    | 2, _ => s2388
    | 3, _ => s2389
    | 4, _ => s2390
    | 5, _ => s2391
    | 6, _ => s2392
    | 7, _ => s2393
    | 8, _ => s2394
    | 9, _ => s2395
    | 10, _ => s2396
    | 11, _ => s2397
    | 12, _ => s2398
    | 13, _ => s2399
    | 14, _ => s2400
    | j+15, h => absurd h (by omega))
theorem s2419 : all 29 22 2 (pf 29 5 2 (good 500 cert)) = true :=
  all_split 28 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2401
  (fun k h => match k, h with
    | 0, _ => s2402
    | 1, _ => s2403
    | 2, _ => s2404
    | 3, _ => s2405
    | 4, _ => s2406
    | 5, _ => s2407
    | 6, _ => s2408
    | 7, _ => s2409
    | 8, _ => s2410
    | 9, _ => s2411
    | 10, _ => s2412
    | 11, _ => s2413
    | 12, _ => s2414
    | 13, _ => s2415
    | 14, _ => s2416
    | 15, _ => s2417
    | 16, _ => s2418
    | j+17, h => absurd h (by omega))
theorem s2437 : all 28 21 3 (pl (pf 29 4 2 (good 500 cert))) = true :=
  all_split 27 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2420
  (fun k h => match k, h with
    | 0, _ => s2421
    | 1, _ => s2422
    | 2, _ => s2423
    | 3, _ => s2424
    | 4, _ => s2425
    | 5, _ => s2426
    | 6, _ => s2427
    | 7, _ => s2428
    | 8, _ => s2429
    | 9, _ => s2430
    | 10, _ => s2431
    | 11, _ => s2432
    | 12, _ => s2433
    | 13, _ => s2434
    | 14, _ => s2435
    | 15, _ => s2436
    | j+16, h => absurd h (by omega))
theorem s2456 : all 29 23 2 (pf 29 4 2 (good 500 cert)) = true :=
  all_split 28 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2437
  (fun k h => match k, h with
    | 0, _ => s2438
    | 1, _ => s2439
    | 2, _ => s2440
    | 3, _ => s2441
    | 4, _ => s2442
    | 5, _ => s2443
    | 6, _ => s2444
    | 7, _ => s2445
    | 8, _ => s2446
    | 9, _ => s2447
    | 10, _ => s2448
    | 11, _ => s2449
    | 12, _ => s2450
    | 13, _ => s2451
    | 14, _ => s2452
    | 15, _ => s2453
    | 16, _ => s2454
    | 17, _ => s2455
    | j+18, h => absurd h (by omega))
theorem s2473 : all 27 20 4 (pl (pl (pf 29 3 2 (good 500 cert)))) = true :=
  all_split 26 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2457
  (fun k h => match k, h with
    | 0, _ => s2458
    | 1, _ => s2459
    | 2, _ => s2460
    | 3, _ => s2461
    | 4, _ => s2462
    | 5, _ => s2463
    | 6, _ => s2464
    | 7, _ => s2465
    | 8, _ => s2466
    | 9, _ => s2467
    | 10, _ => s2468
    | 11, _ => s2469
    | 12, _ => s2470
    | 13, _ => s2471
    | 14, _ => s2472
    | j+15, h => absurd h (by omega))
theorem s2491 : all 28 22 3 (pl (pf 29 3 2 (good 500 cert))) = true :=
  all_split 27 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2473
  (fun k h => match k, h with
    | 0, _ => s2474
    | 1, _ => s2475
    | 2, _ => s2476
    | 3, _ => s2477
    | 4, _ => s2478
    | 5, _ => s2479
    | 6, _ => s2480
    | 7, _ => s2481
    | 8, _ => s2482
    | 9, _ => s2483
    | 10, _ => s2484
    | 11, _ => s2485
    | 12, _ => s2486
    | 13, _ => s2487
    | 14, _ => s2488
    | 15, _ => s2489
    | 16, _ => s2490
    | j+17, h => absurd h (by omega))
theorem s2526 : all 28 20 2 (pf 28 2 2 (pf 29 3 2 (good 500 cert))) = true :=
  all_split 27 20 2 _ (by omega)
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
    | j+15, h => absurd h (by omega))
theorem s2527 : all 29 24 2 (pf 29 3 2 (good 500 cert)) = true :=
  all_split 28 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2491
  (fun k h => match k, h with
    | 0, _ => s2492
    | 1, _ => s2493
    | 2, _ => s2494
    | 3, _ => s2495
    | 4, _ => s2496
    | 5, _ => s2497
    | 6, _ => s2498
    | 7, _ => s2499
    | 8, _ => s2500
    | 9, _ => s2501
    | 10, _ => s2502
    | 11, _ => s2503
    | 12, _ => s2504
    | 13, _ => s2505
    | 14, _ => s2506
    | 15, _ => s2507
    | 16, _ => s2508
    | 17, _ => s2509
    | 18, _ => s2526
    | j+19, h => absurd h (by omega))
theorem s2545 : all 27 21 4 (pl (pl (pf 29 2 2 (good 500 cert)))) = true :=
  all_split 26 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2528
  (fun k h => match k, h with
    | 0, _ => s2529
    | 1, _ => s2530
    | 2, _ => s2531
    | 3, _ => s2532
    | 4, _ => s2533
    | 5, _ => s2534
    | 6, _ => s2535
    | 7, _ => s2536
    | 8, _ => s2537
    | 9, _ => s2538
    | 10, _ => s2539
    | 11, _ => s2540
    | 12, _ => s2541
    | 13, _ => s2542
    | 14, _ => s2543
    | 15, _ => s2544
    | j+16, h => absurd h (by omega))
theorem s2564 : all 28 23 3 (pl (pf 29 2 2 (good 500 cert))) = true :=
  all_split 27 23 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2545
  (fun k h => match k, h with
    | 0, _ => s2546
    | 1, _ => s2547
    | 2, _ => s2548
    | 3, _ => s2549
    | 4, _ => s2550
    | 5, _ => s2551
    | 6, _ => s2552
    | 7, _ => s2553
    | 8, _ => s2554
    | 9, _ => s2555
    | 10, _ => s2556
    | 11, _ => s2557
    | 12, _ => s2558
    | 13, _ => s2559
    | 14, _ => s2560
    | 15, _ => s2561
    | 16, _ => s2562
    | 17, _ => s2563
    | j+18, h => absurd h (by omega))
theorem s2599 : all 28 20 2 (pf 28 3 2 (pf 29 2 2 (good 500 cert))) = true :=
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
theorem s2617 : all 28 21 2 (pf 28 2 2 (pf 29 2 2 (good 500 cert))) = true :=
  all_split 27 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2600
  (fun k h => match k, h with
    | 0, _ => s2601
    | 1, _ => s2602
    | 2, _ => s2603
    | 3, _ => s2604
    | 4, _ => s2605
    | 5, _ => s2606
    | 6, _ => s2607
    | 7, _ => s2608
    | 8, _ => s2609
    | 9, _ => s2610
    | 10, _ => s2611
    | 11, _ => s2612
    | 12, _ => s2613
    | 13, _ => s2614
    | 14, _ => s2615
    | 15, _ => s2616
    | j+16, h => absurd h (by omega))
theorem s2618 : all 29 25 2 (pf 29 2 2 (good 500 cert)) = true :=
  all_split 28 25 2 _ (by omega)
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
    | 19, _ => s2617
    | j+20, h => absurd h (by omega))
theorem s2619 : all 30 29 2 (good 500 cert) = true :=
  all_split 29 29 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2069
  (fun k h => match k, h with
    | 0, _ => s2070
    | 1, _ => s2071
    | 2, _ => s2073
    | 3, _ => s2075
    | 4, _ => s2097
    | 5, _ => s2102
    | 6, _ => s2111
    | 7, _ => s2120
    | 8, _ => s2131
    | 9, _ => s2144
    | 10, _ => s2159
    | 11, _ => s2176
    | 12, _ => s2195
    | 13, _ => s2216
    | 14, _ => s2239
    | 15, _ => s2264
    | 16, _ => s2291
    | 17, _ => s2320
    | 18, _ => s2351
    | 19, _ => s2384
    | 20, _ => s2419
    | 21, _ => s2456
    | 22, _ => s2527
    | 23, _ => s2618
    | j+24, h => absurd h (by omega))
theorem s2636 : all 26 20 6 (pl (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 25 20 6 _ (by omega)
  (fun h => absurd h (by decide))
  s2620
  (fun k h => match k, h with
    | 0, _ => s2621
    | 1, _ => s2622
    | 2, _ => s2623
    | 3, _ => s2624
    | 4, _ => s2625
    | 5, _ => s2626
    | 6, _ => s2627
    | 7, _ => s2628
    | 8, _ => s2629
    | 9, _ => s2630
    | 10, _ => s2631
    | 11, _ => s2632
    | 12, _ => s2633
    | 13, _ => s2634
    | 14, _ => s2635
    | j+15, h => absurd h (by omega))
theorem s2654 : all 27 22 5 (pl (pl (pl (pl (good 500 cert))))) = true :=
  all_split 26 22 5 _ (by omega)
  (fun h => absurd h (by decide))
  s2636
  (fun k h => match k, h with
    | 0, _ => s2637
    | 1, _ => s2638
    | 2, _ => s2639
    | 3, _ => s2640
    | 4, _ => s2641
    | 5, _ => s2642
    | 6, _ => s2643
    | 7, _ => s2644
    | 8, _ => s2645
    | 9, _ => s2646
    | 10, _ => s2647
    | 11, _ => s2648
    | 12, _ => s2649
    | 13, _ => s2650
    | 14, _ => s2651
    | 15, _ => s2652
    | 16, _ => s2653
    | j+17, h => absurd h (by omega))
theorem s2659 : all 27 4 4 (pf 27 18 4 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 26 4 4 _ (by omega)
  (fun _ => (of_pf s2657))
  s2658
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2687 : all 27 18 4 (pf 27 4 4 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 26 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2673
  (fun k h => match k, h with
    | 0, _ => s2674
    | 1, _ => s2675
    | 2, _ => s2676
    | 3, _ => s2677
    | 4, _ => s2678
    | 5, _ => s2679
    | 6, _ => s2680
    | 7, _ => s2681
    | 8, _ => s2682
    | 9, _ => s2683
    | 10, _ => s2684
    | 11, _ => s2685
    | 12, _ => s2686
    | j+13, h => absurd h (by omega))
theorem s2705 : all 27 20 4 (pf 27 2 4 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 26 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2689
  (fun k h => match k, h with
    | 0, _ => s2690
    | 1, _ => s2691
    | 2, _ => s2692
    | 3, _ => s2693
    | 4, _ => s2694
    | 5, _ => s2695
    | 6, _ => s2696
    | 7, _ => s2697
    | 8, _ => s2698
    | 9, _ => s2699
    | 10, _ => s2700
    | 11, _ => s2701
    | 12, _ => s2702
    | 13, _ => s2703
    | 14, _ => s2704
    | j+15, h => absurd h (by omega))
theorem s2706 : all 28 24 4 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 27 24 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2654
  (fun k h => match k, h with
    | 0, _ => s2655
    | 1, _ => s2656
    | 2, _ => s2659
    | 3, _ => s2660
    | 4, _ => s2661
    | 5, _ => s2662
    | 6, _ => s2663
    | 7, _ => s2664
    | 8, _ => s2665
    | 9, _ => s2666
    | 10, _ => s2667
    | 11, _ => s2668
    | 12, _ => s2669
    | 13, _ => s2670
    | 14, _ => s2671
    | 15, _ => s2672
    | 16, _ => s2687
    | 17, _ => s2688
    | 18, _ => s2705
    | j+19, h => absurd h (by omega))
theorem s2725 : all 28 20 3 (pa (.var 2) (pl (pl (good 500 cert)))) = true :=
  all_split 27 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2709
  (fun k h => match k, h with
    | 0, _ => s2710
    | 1, _ => s2711
    | 2, _ => s2712
    | 3, _ => s2713
    | 4, _ => s2714
    | 5, _ => s2715
    | 6, _ => s2716
    | 7, _ => s2717
    | 8, _ => s2718
    | 9, _ => s2719
    | 10, _ => s2720
    | 11, _ => s2721
    | 12, _ => s2722
    | 13, _ => s2723
    | 14, _ => s2724
    | j+15, h => absurd h (by omega))
theorem s2727 : all 28 4 3 (pf 28 20 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 4 3 _ (by omega)
  (fun _ => (of_pf s2725))
  s2726
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2731 : all 28 6 3 (pf 28 18 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2729
  (fun k h => match k, h with
    | 0, _ => s2730
    | j+1, h => absurd h (by omega))
theorem s2737 : all 28 8 3 (pf 28 16 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2733
  (fun k h => match k, h with
    | 0, _ => s2734
    | 1, _ => s2735
    | 2, _ => s2736
    | j+3, h => absurd h (by omega))
theorem s2757 : all 28 16 3 (pf 28 8 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2745
  (fun k h => match k, h with
    | 0, _ => s2746
    | 1, _ => s2747
    | 2, _ => s2748
    | 3, _ => s2749
    | 4, _ => s2750
    | 5, _ => s2751
    | 6, _ => s2752
    | 7, _ => s2753
    | 8, _ => s2754
    | 9, _ => s2755
    | 10, _ => s2756
    | j+11, h => absurd h (by omega))
theorem s2773 : all 28 18 3 (pf 28 6 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 18 3 _ (by omega)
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
    | j+13, h => absurd h (by omega))
theorem s2789 : all 27 18 4 (pl (pf 28 4 3 (pl (pl (good 500 cert))))) = true :=
  all_split 26 18 4 _ (by omega)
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
theorem s2805 : all 28 20 3 (pf 28 4 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 20 3 _ (by omega)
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
theorem s2823 : all 28 21 3 (pf 28 3 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2806
  (fun k h => match k, h with
    | 0, _ => s2807
    | 1, _ => s2808
    | 2, _ => s2809
    | 3, _ => s2810
    | 4, _ => s2811
    | 5, _ => s2812
    | 6, _ => s2813
    | 7, _ => s2814
    | 8, _ => s2815
    | 9, _ => s2816
    | 10, _ => s2817
    | 11, _ => s2818
    | 12, _ => s2819
    | 13, _ => s2820
    | 14, _ => s2821
    | 15, _ => s2822
    | j+16, h => absurd h (by omega))
theorem s2840 : all 27 20 4 (pl (pf 28 2 3 (pl (pl (good 500 cert))))) = true :=
  all_split 26 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2824
  (fun k h => match k, h with
    | 0, _ => s2825
    | 1, _ => s2826
    | 2, _ => s2827
    | 3, _ => s2828
    | 4, _ => s2829
    | 5, _ => s2830
    | 6, _ => s2831
    | 7, _ => s2832
    | 8, _ => s2833
    | 9, _ => s2834
    | 10, _ => s2835
    | 11, _ => s2836
    | 12, _ => s2837
    | 13, _ => s2838
    | 14, _ => s2839
    | j+15, h => absurd h (by omega))
theorem s2858 : all 28 22 3 (pf 28 2 3 (pl (pl (good 500 cert)))) = true :=
  all_split 27 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2840
  (fun k h => match k, h with
    | 0, _ => s2841
    | 1, _ => s2842
    | 2, _ => s2843
    | 3, _ => s2844
    | 4, _ => s2845
    | 5, _ => s2846
    | 6, _ => s2847
    | 7, _ => s2848
    | 8, _ => s2849
    | 9, _ => s2850
    | 10, _ => s2851
    | 11, _ => s2852
    | 12, _ => s2853
    | 13, _ => s2854
    | 14, _ => s2855
    | 15, _ => s2856
    | 16, _ => s2857
    | j+17, h => absurd h (by omega))
theorem s2859 : all 29 26 3 (pl (pl (good 500 cert))) = true :=
  all_split 28 26 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2706
  (fun k h => match k, h with
    | 0, _ => s2707
    | 1, _ => s2708
    | 2, _ => s2727
    | 3, _ => s2728
    | 4, _ => s2731
    | 5, _ => s2732
    | 6, _ => s2737
    | 7, _ => s2738
    | 8, _ => s2739
    | 9, _ => s2740
    | 10, _ => s2741
    | 11, _ => s2742
    | 12, _ => s2743
    | 13, _ => s2744
    | 14, _ => s2757
    | 15, _ => s2758
    | 16, _ => s2773
    | 17, _ => s2774
    | 18, _ => s2805
    | 19, _ => s2823
    | 20, _ => s2858
    | j+21, h => absurd h (by omega))
theorem s2863 : all 29 4 2 (pf 29 22 2 (pl (good 500 cert))) = true :=
  all_split 28 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2862
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2865 : all 29 5 2 (pf 29 21 2 (pl (good 500 cert))) = true :=
  all_split 28 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2864
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2882 : all 29 20 2 (pa (.lam (.var 2)) (pl (good 500 cert))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2866
  (fun k h => match k, h with
    | 0, _ => s2867
    | 1, _ => s2868
    | 2, _ => s2869
    | 3, _ => s2870
    | 4, _ => s2871
    | 5, _ => s2872
    | 6, _ => s2873
    | 7, _ => s2874
    | 8, _ => s2875
    | 9, _ => s2876
    | 10, _ => s2877
    | 11, _ => s2878
    | 12, _ => s2879
    | 13, _ => s2880
    | 14, _ => s2881
    | j+15, h => absurd h (by omega))
theorem s2884 : all 28 4 3 (pl (pf 29 20 2 (pl (good 500 cert)))) = true :=
  all_split 27 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s2882)))
  s2883
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2886 : all 29 6 2 (pf 29 20 2 (pl (good 500 cert))) = true :=
  all_split 28 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2884
  (fun k h => match k, h with
    | 0, _ => s2885
    | j+1, h => absurd h (by omega))
theorem s2890 : all 29 7 2 (pf 29 19 2 (pl (good 500 cert))) = true :=
  all_split 28 7 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2887
  (fun k h => match k, h with
    | 0, _ => s2888
    | 1, _ => s2889
    | j+2, h => absurd h (by omega))
theorem s2895 : all 29 8 2 (pf 29 18 2 (pl (good 500 cert))) = true :=
  all_split 28 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2891
  (fun k h => match k, h with
    | 0, _ => s2892
    | 1, _ => s2893
    | 2, _ => s2894
    | j+3, h => absurd h (by omega))
theorem s2901 : all 29 9 2 (pf 29 17 2 (pl (good 500 cert))) = true :=
  all_split 28 9 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2896
  (fun k h => match k, h with
    | 0, _ => s2897
    | 1, _ => s2898
    | 2, _ => s2899
    | 3, _ => s2900
    | j+4, h => absurd h (by omega))
theorem s2908 : all 29 10 2 (pf 29 16 2 (pl (good 500 cert))) = true :=
  all_split 28 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2902
  (fun k h => match k, h with
    | 0, _ => s2903
    | 1, _ => s2904
    | 2, _ => s2905
    | 3, _ => s2906
    | 4, _ => s2907
    | j+5, h => absurd h (by omega))
theorem s2916 : all 29 11 2 (pf 29 15 2 (pl (good 500 cert))) = true :=
  all_split 28 11 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2909
  (fun k h => match k, h with
    | 0, _ => s2910
    | 1, _ => s2911
    | 2, _ => s2912
    | 3, _ => s2913
    | 4, _ => s2914
    | 5, _ => s2915
    | j+6, h => absurd h (by omega))
theorem s2925 : all 29 12 2 (pf 29 14 2 (pl (good 500 cert))) = true :=
  all_split 28 12 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2917
  (fun k h => match k, h with
    | 0, _ => s2918
    | 1, _ => s2919
    | 2, _ => s2920
    | 3, _ => s2921
    | 4, _ => s2922
    | 5, _ => s2923
    | 6, _ => s2924
    | j+7, h => absurd h (by omega))
theorem s2935 : all 29 13 2 (pf 29 13 2 (pl (good 500 cert))) = true :=
  all_split 28 13 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2926
  (fun k h => match k, h with
    | 0, _ => s2927
    | 1, _ => s2928
    | 2, _ => s2929
    | 3, _ => s2930
    | 4, _ => s2931
    | 5, _ => s2932
    | 6, _ => s2933
    | 7, _ => s2934
    | j+8, h => absurd h (by omega))
theorem s2946 : all 29 14 2 (pf 29 12 2 (pl (good 500 cert))) = true :=
  all_split 28 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2936
  (fun k h => match k, h with
    | 0, _ => s2937
    | 1, _ => s2938
    | 2, _ => s2939
    | 3, _ => s2940
    | 4, _ => s2941
    | 5, _ => s2942
    | 6, _ => s2943
    | 7, _ => s2944
    | 8, _ => s2945
    | j+9, h => absurd h (by omega))
theorem s2958 : all 29 15 2 (pf 29 11 2 (pl (good 500 cert))) = true :=
  all_split 28 15 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2947
  (fun k h => match k, h with
    | 0, _ => s2948
    | 1, _ => s2949
    | 2, _ => s2950
    | 3, _ => s2951
    | 4, _ => s2952
    | 5, _ => s2953
    | 6, _ => s2954
    | 7, _ => s2955
    | 8, _ => s2956
    | 9, _ => s2957
    | j+10, h => absurd h (by omega))
theorem s2971 : all 29 16 2 (pf 29 10 2 (pl (good 500 cert))) = true :=
  all_split 28 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2959
  (fun k h => match k, h with
    | 0, _ => s2960
    | 1, _ => s2961
    | 2, _ => s2962
    | 3, _ => s2963
    | 4, _ => s2964
    | 5, _ => s2965
    | 6, _ => s2966
    | 7, _ => s2967
    | 8, _ => s2968
    | 9, _ => s2969
    | 10, _ => s2970
    | j+11, h => absurd h (by omega))
theorem s2985 : all 29 17 2 (pf 29 9 2 (pl (good 500 cert))) = true :=
  all_split 28 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2972
  (fun k h => match k, h with
    | 0, _ => s2973
    | 1, _ => s2974
    | 2, _ => s2975
    | 3, _ => s2976
    | 4, _ => s2977
    | 5, _ => s2978
    | 6, _ => s2979
    | 7, _ => s2980
    | 8, _ => s2981
    | 9, _ => s2982
    | 10, _ => s2983
    | 11, _ => s2984
    | j+12, h => absurd h (by omega))
theorem s3000 : all 29 18 2 (pf 29 8 2 (pl (good 500 cert))) = true :=
  all_split 28 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2986
  (fun k h => match k, h with
    | 0, _ => s2987
    | 1, _ => s2988
    | 2, _ => s2989
    | 3, _ => s2990
    | 4, _ => s2991
    | 5, _ => s2992
    | 6, _ => s2993
    | 7, _ => s2994
    | 8, _ => s2995
    | 9, _ => s2996
    | 10, _ => s2997
    | 11, _ => s2998
    | 12, _ => s2999
    | j+13, h => absurd h (by omega))
theorem s3016 : all 29 19 2 (pf 29 7 2 (pl (good 500 cert))) = true :=
  all_split 28 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3001
  (fun k h => match k, h with
    | 0, _ => s3002
    | 1, _ => s3003
    | 2, _ => s3004
    | 3, _ => s3005
    | 4, _ => s3006
    | 5, _ => s3007
    | 6, _ => s3008
    | 7, _ => s3009
    | 8, _ => s3010
    | 9, _ => s3011
    | 10, _ => s3012
    | 11, _ => s3013
    | 12, _ => s3014
    | 13, _ => s3015
    | j+14, h => absurd h (by omega))
theorem s3031 : all 28 18 3 (pl (pf 29 6 2 (pl (good 500 cert)))) = true :=
  all_split 27 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3017
  (fun k h => match k, h with
    | 0, _ => s3018
    | 1, _ => s3019
    | 2, _ => s3020
    | 3, _ => s3021
    | 4, _ => s3022
    | 5, _ => s3023
    | 6, _ => s3024
    | 7, _ => s3025
    | 8, _ => s3026
    | 9, _ => s3027
    | 10, _ => s3028
    | 11, _ => s3029
    | 12, _ => s3030
    | j+13, h => absurd h (by omega))
theorem s3047 : all 29 20 2 (pf 29 6 2 (pl (good 500 cert))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3031
  (fun k h => match k, h with
    | 0, _ => s3032
    | 1, _ => s3033
    | 2, _ => s3034
    | 3, _ => s3035
    | 4, _ => s3036
    | 5, _ => s3037
    | 6, _ => s3038
    | 7, _ => s3039
    | 8, _ => s3040
    | 9, _ => s3041
    | 10, _ => s3042
    | 11, _ => s3043
    | 12, _ => s3044
    | 13, _ => s3045
    | 14, _ => s3046
    | j+15, h => absurd h (by omega))
theorem s3065 : all 29 21 2 (pf 29 5 2 (pl (good 500 cert))) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3048
  (fun k h => match k, h with
    | 0, _ => s3049
    | 1, _ => s3050
    | 2, _ => s3051
    | 3, _ => s3052
    | 4, _ => s3053
    | 5, _ => s3054
    | 6, _ => s3055
    | 7, _ => s3056
    | 8, _ => s3057
    | 9, _ => s3058
    | 10, _ => s3059
    | 11, _ => s3060
    | 12, _ => s3061
    | 13, _ => s3062
    | 14, _ => s3063
    | 15, _ => s3064
    | j+16, h => absurd h (by omega))
theorem s3082 : all 28 20 3 (pl (pf 29 4 2 (pl (good 500 cert)))) = true :=
  all_split 27 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3066
  (fun k h => match k, h with
    | 0, _ => s3067
    | 1, _ => s3068
    | 2, _ => s3069
    | 3, _ => s3070
    | 4, _ => s3071
    | 5, _ => s3072
    | 6, _ => s3073
    | 7, _ => s3074
    | 8, _ => s3075
    | 9, _ => s3076
    | 10, _ => s3077
    | 11, _ => s3078
    | 12, _ => s3079
    | 13, _ => s3080
    | 14, _ => s3081
    | j+15, h => absurd h (by omega))
theorem s3100 : all 29 22 2 (pf 29 4 2 (pl (good 500 cert))) = true :=
  all_split 28 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3082
  (fun k h => match k, h with
    | 0, _ => s3083
    | 1, _ => s3084
    | 2, _ => s3085
    | 3, _ => s3086
    | 4, _ => s3087
    | 5, _ => s3088
    | 6, _ => s3089
    | 7, _ => s3090
    | 8, _ => s3091
    | 9, _ => s3092
    | 10, _ => s3093
    | 11, _ => s3094
    | 12, _ => s3095
    | 13, _ => s3096
    | 14, _ => s3097
    | 15, _ => s3098
    | 16, _ => s3099
    | j+17, h => absurd h (by omega))
theorem s3118 : all 28 21 3 (pl (pf 29 3 2 (pl (good 500 cert)))) = true :=
  all_split 27 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3101
  (fun k h => match k, h with
    | 0, _ => s3102
    | 1, _ => s3103
    | 2, _ => s3104
    | 3, _ => s3105
    | 4, _ => s3106
    | 5, _ => s3107
    | 6, _ => s3108
    | 7, _ => s3109
    | 8, _ => s3110
    | 9, _ => s3111
    | 10, _ => s3112
    | 11, _ => s3113
    | 12, _ => s3114
    | 13, _ => s3115
    | 14, _ => s3116
    | 15, _ => s3117
    | j+16, h => absurd h (by omega))
theorem s3137 : all 29 23 2 (pf 29 3 2 (pl (good 500 cert))) = true :=
  all_split 28 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3118
  (fun k h => match k, h with
    | 0, _ => s3119
    | 1, _ => s3120
    | 2, _ => s3121
    | 3, _ => s3122
    | 4, _ => s3123
    | 5, _ => s3124
    | 6, _ => s3125
    | 7, _ => s3126
    | 8, _ => s3127
    | 9, _ => s3128
    | 10, _ => s3129
    | 11, _ => s3130
    | 12, _ => s3131
    | 13, _ => s3132
    | 14, _ => s3133
    | 15, _ => s3134
    | 16, _ => s3135
    | 17, _ => s3136
    | j+18, h => absurd h (by omega))
theorem s3154 : all 27 20 4 (pl (pl (pf 29 2 2 (pl (good 500 cert))))) = true :=
  all_split 26 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3138
  (fun k h => match k, h with
    | 0, _ => s3139
    | 1, _ => s3140
    | 2, _ => s3141
    | 3, _ => s3142
    | 4, _ => s3143
    | 5, _ => s3144
    | 6, _ => s3145
    | 7, _ => s3146
    | 8, _ => s3147
    | 9, _ => s3148
    | 10, _ => s3149
    | 11, _ => s3150
    | 12, _ => s3151
    | 13, _ => s3152
    | 14, _ => s3153
    | j+15, h => absurd h (by omega))
theorem s3172 : all 28 22 3 (pl (pf 29 2 2 (pl (good 500 cert)))) = true :=
  all_split 27 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3154
  (fun k h => match k, h with
    | 0, _ => s3155
    | 1, _ => s3156
    | 2, _ => s3157
    | 3, _ => s3158
    | 4, _ => s3159
    | 5, _ => s3160
    | 6, _ => s3161
    | 7, _ => s3162
    | 8, _ => s3163
    | 9, _ => s3164
    | 10, _ => s3165
    | 11, _ => s3166
    | 12, _ => s3167
    | 13, _ => s3168
    | 14, _ => s3169
    | 15, _ => s3170
    | 16, _ => s3171
    | j+17, h => absurd h (by omega))
theorem s3207 : all 28 20 2 (pf 28 2 2 (pf 29 2 2 (pl (good 500 cert)))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3191
  (fun k h => match k, h with
    | 0, _ => s3192
    | 1, _ => s3193
    | 2, _ => s3194
    | 3, _ => s3195
    | 4, _ => s3196
    | 5, _ => s3197
    | 6, _ => s3198
    | 7, _ => s3199
    | 8, _ => s3200
    | 9, _ => s3201
    | 10, _ => s3202
    | 11, _ => s3203
    | 12, _ => s3204
    | 13, _ => s3205
    | 14, _ => s3206
    | j+15, h => absurd h (by omega))
theorem s3208 : all 29 24 2 (pf 29 2 2 (pl (good 500 cert))) = true :=
  all_split 28 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3172
  (fun k h => match k, h with
    | 0, _ => s3173
    | 1, _ => s3174
    | 2, _ => s3175
    | 3, _ => s3176
    | 4, _ => s3177
    | 5, _ => s3178
    | 6, _ => s3179
    | 7, _ => s3180
    | 8, _ => s3181
    | 9, _ => s3182
    | 10, _ => s3183
    | 11, _ => s3184
    | 12, _ => s3185
    | 13, _ => s3186
    | 14, _ => s3187
    | 15, _ => s3188
    | 16, _ => s3189
    | 17, _ => s3190
    | 18, _ => s3207
    | j+19, h => absurd h (by omega))
theorem s3209 : all 30 28 2 (pl (good 500 cert)) = true :=
  all_split 29 28 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2859
  (fun k h => match k, h with
    | 0, _ => s2860
    | 1, _ => s2861
    | 2, _ => s2863
    | 3, _ => s2865
    | 4, _ => s2886
    | 5, _ => s2890
    | 6, _ => s2895
    | 7, _ => s2901
    | 8, _ => s2908
    | 9, _ => s2916
    | 10, _ => s2925
    | 11, _ => s2935
    | 12, _ => s2946
    | 13, _ => s2958
    | 14, _ => s2971
    | 15, _ => s2985
    | 16, _ => s3000
    | 17, _ => s3016
    | 18, _ => s3047
    | 19, _ => s3065
    | 20, _ => s3100
    | 21, _ => s3137
    | 22, _ => s3208
    | j+23, h => absurd h (by omega))
theorem s3213 : all 30 4 1 (pf 30 24 1 (good 500 cert)) = true :=
  all_split 29 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3212
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3215 : all 30 5 1 (pf 30 23 1 (good 500 cert)) = true :=
  all_split 29 5 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3214
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3217 : all 29 4 2 (pl (pf 30 22 1 (good 500 cert))) = true :=
  all_split 28 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3216
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3219 : all 30 6 1 (pf 30 22 1 (good 500 cert)) = true :=
  all_split 29 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3217
  (fun k h => match k, h with
    | 0, _ => s3218
    | j+1, h => absurd h (by omega))
theorem s3223 : all 28 4 3 (pl (pl (pf 30 20 1 (good 500 cert)))) = true :=
  all_split 27 4 3 _ (by omega)
  (fun _ => (of_pl (of_pl (of_pf s3221))))
  s3222
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3225 : all 29 6 2 (pl (pf 30 20 1 (good 500 cert))) = true :=
  all_split 28 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3223
  (fun k h => match k, h with
    | 0, _ => s3224
    | j+1, h => absurd h (by omega))
theorem s3229 : all 30 8 1 (pf 30 20 1 (good 500 cert)) = true :=
  all_split 29 8 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3225
  (fun k h => match k, h with
    | 0, _ => s3226
    | 1, _ => s3227
    | 2, _ => s3228
    | j+3, h => absurd h (by omega))
theorem s3235 : all 30 9 1 (pf 30 19 1 (good 500 cert)) = true :=
  all_split 29 9 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3230
  (fun k h => match k, h with
    | 0, _ => s3231
    | 1, _ => s3232
    | 2, _ => s3233
    | 3, _ => s3234
    | j+4, h => absurd h (by omega))
theorem s3240 : all 29 8 2 (pl (pf 30 18 1 (good 500 cert))) = true :=
  all_split 28 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3236
  (fun k h => match k, h with
    | 0, _ => s3237
    | 1, _ => s3238
    | 2, _ => s3239
    | j+3, h => absurd h (by omega))
theorem s3246 : all 30 10 1 (pf 30 18 1 (good 500 cert)) = true :=
  all_split 29 10 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3240
  (fun k h => match k, h with
    | 0, _ => s3241
    | 1, _ => s3242
    | 2, _ => s3243
    | 3, _ => s3244
    | 4, _ => s3245
    | j+5, h => absurd h (by omega))
theorem s3254 : all 30 11 1 (pf 30 17 1 (good 500 cert)) = true :=
  all_split 29 11 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3247
  (fun k h => match k, h with
    | 0, _ => s3248
    | 1, _ => s3249
    | 2, _ => s3250
    | 3, _ => s3251
    | 4, _ => s3252
    | 5, _ => s3253
    | j+6, h => absurd h (by omega))
theorem s3261 : all 29 10 2 (pl (pf 30 16 1 (good 500 cert))) = true :=
  all_split 28 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3255
  (fun k h => match k, h with
    | 0, _ => s3256
    | 1, _ => s3257
    | 2, _ => s3258
    | 3, _ => s3259
    | 4, _ => s3260
    | j+5, h => absurd h (by omega))
theorem s3269 : all 30 12 1 (pf 30 16 1 (good 500 cert)) = true :=
  all_split 29 12 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3261
  (fun k h => match k, h with
    | 0, _ => s3262
    | 1, _ => s3263
    | 2, _ => s3264
    | 3, _ => s3265
    | 4, _ => s3266
    | 5, _ => s3267
    | 6, _ => s3268
    | j+7, h => absurd h (by omega))
theorem s3279 : all 30 13 1 (pf 30 15 1 (good 500 cert)) = true :=
  all_split 29 13 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3270
  (fun k h => match k, h with
    | 0, _ => s3271
    | 1, _ => s3272
    | 2, _ => s3273
    | 3, _ => s3274
    | 4, _ => s3275
    | 5, _ => s3276
    | 6, _ => s3277
    | 7, _ => s3278
    | j+8, h => absurd h (by omega))
theorem s3290 : all 30 14 1 (pf 30 14 1 (good 500 cert)) = true :=
  all_split 29 14 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3280
  (fun k h => match k, h with
    | 0, _ => s3281
    | 1, _ => s3282
    | 2, _ => s3283
    | 3, _ => s3284
    | 4, _ => s3285
    | 5, _ => s3286
    | 6, _ => s3287
    | 7, _ => s3288
    | 8, _ => s3289
    | j+9, h => absurd h (by omega))
theorem s3302 : all 30 15 1 (pf 30 13 1 (good 500 cert)) = true :=
  all_split 29 15 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3291
  (fun k h => match k, h with
    | 0, _ => s3292
    | 1, _ => s3293
    | 2, _ => s3294
    | 3, _ => s3295
    | 4, _ => s3296
    | 5, _ => s3297
    | 6, _ => s3298
    | 7, _ => s3299
    | 8, _ => s3300
    | 9, _ => s3301
    | j+10, h => absurd h (by omega))
theorem s3313 : all 29 14 2 (pl (pf 30 12 1 (good 500 cert))) = true :=
  all_split 28 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3303
  (fun k h => match k, h with
    | 0, _ => s3304
    | 1, _ => s3305
    | 2, _ => s3306
    | 3, _ => s3307
    | 4, _ => s3308
    | 5, _ => s3309
    | 6, _ => s3310
    | 7, _ => s3311
    | 8, _ => s3312
    | j+9, h => absurd h (by omega))
theorem s3325 : all 30 16 1 (pf 30 12 1 (good 500 cert)) = true :=
  all_split 29 16 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3313
  (fun k h => match k, h with
    | 0, _ => s3314
    | 1, _ => s3315
    | 2, _ => s3316
    | 3, _ => s3317
    | 4, _ => s3318
    | 5, _ => s3319
    | 6, _ => s3320
    | 7, _ => s3321
    | 8, _ => s3322
    | 9, _ => s3323
    | 10, _ => s3324
    | j+11, h => absurd h (by omega))
theorem s3339 : all 30 17 1 (pf 30 11 1 (good 500 cert)) = true :=
  all_split 29 17 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3326
  (fun k h => match k, h with
    | 0, _ => s3327
    | 1, _ => s3328
    | 2, _ => s3329
    | 3, _ => s3330
    | 4, _ => s3331
    | 5, _ => s3332
    | 6, _ => s3333
    | 7, _ => s3334
    | 8, _ => s3335
    | 9, _ => s3336
    | 10, _ => s3337
    | 11, _ => s3338
    | j+12, h => absurd h (by omega))
theorem s3352 : all 29 16 2 (pl (pf 30 10 1 (good 500 cert))) = true :=
  all_split 28 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3340
  (fun k h => match k, h with
    | 0, _ => s3341
    | 1, _ => s3342
    | 2, _ => s3343
    | 3, _ => s3344
    | 4, _ => s3345
    | 5, _ => s3346
    | 6, _ => s3347
    | 7, _ => s3348
    | 8, _ => s3349
    | 9, _ => s3350
    | 10, _ => s3351
    | j+11, h => absurd h (by omega))
theorem s3366 : all 30 18 1 (pf 30 10 1 (good 500 cert)) = true :=
  all_split 29 18 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3352
  (fun k h => match k, h with
    | 0, _ => s3353
    | 1, _ => s3354
    | 2, _ => s3355
    | 3, _ => s3356
    | 4, _ => s3357
    | 5, _ => s3358
    | 6, _ => s3359
    | 7, _ => s3360
    | 8, _ => s3361
    | 9, _ => s3362
    | 10, _ => s3363
    | 11, _ => s3364
    | 12, _ => s3365
    | j+13, h => absurd h (by omega))
theorem s3382 : all 30 19 1 (pf 30 9 1 (good 500 cert)) = true :=
  all_split 29 19 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3367
  (fun k h => match k, h with
    | 0, _ => s3368
    | 1, _ => s3369
    | 2, _ => s3370
    | 3, _ => s3371
    | 4, _ => s3372
    | 5, _ => s3373
    | 6, _ => s3374
    | 7, _ => s3375
    | 8, _ => s3376
    | 9, _ => s3377
    | 10, _ => s3378
    | 11, _ => s3379
    | 12, _ => s3380
    | 13, _ => s3381
    | j+14, h => absurd h (by omega))
theorem s3397 : all 29 18 2 (pl (pf 30 8 1 (good 500 cert))) = true :=
  all_split 28 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3383
  (fun k h => match k, h with
    | 0, _ => s3384
    | 1, _ => s3385
    | 2, _ => s3386
    | 3, _ => s3387
    | 4, _ => s3388
    | 5, _ => s3389
    | 6, _ => s3390
    | 7, _ => s3391
    | 8, _ => s3392
    | 9, _ => s3393
    | 10, _ => s3394
    | 11, _ => s3395
    | 12, _ => s3396
    | j+13, h => absurd h (by omega))
theorem s3413 : all 30 20 1 (pf 30 8 1 (good 500 cert)) = true :=
  all_split 29 20 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3397
  (fun k h => match k, h with
    | 0, _ => s3398
    | 1, _ => s3399
    | 2, _ => s3400
    | 3, _ => s3401
    | 4, _ => s3402
    | 5, _ => s3403
    | 6, _ => s3404
    | 7, _ => s3405
    | 8, _ => s3406
    | 9, _ => s3407
    | 10, _ => s3408
    | 11, _ => s3409
    | 12, _ => s3410
    | 13, _ => s3411
    | 14, _ => s3412
    | j+15, h => absurd h (by omega))
theorem s3431 : all 29 20 2 (pl (pf 30 6 1 (good 500 cert))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3415
  (fun k h => match k, h with
    | 0, _ => s3416
    | 1, _ => s3417
    | 2, _ => s3418
    | 3, _ => s3419
    | 4, _ => s3420
    | 5, _ => s3421
    | 6, _ => s3422
    | 7, _ => s3423
    | 8, _ => s3424
    | 9, _ => s3425
    | 10, _ => s3426
    | 11, _ => s3427
    | 12, _ => s3428
    | 13, _ => s3429
    | 14, _ => s3430
    | j+15, h => absurd h (by omega))
theorem s3449 : all 30 22 1 (pf 30 6 1 (good 500 cert)) = true :=
  all_split 29 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3431
  (fun k h => match k, h with
    | 0, _ => s3432
    | 1, _ => s3433
    | 2, _ => s3434
    | 3, _ => s3435
    | 4, _ => s3436
    | 5, _ => s3437
    | 6, _ => s3438
    | 7, _ => s3439
    | 8, _ => s3440
    | 9, _ => s3441
    | 10, _ => s3442
    | 11, _ => s3443
    | 12, _ => s3444
    | 13, _ => s3445
    | 14, _ => s3446
    | 15, _ => s3447
    | 16, _ => s3448
    | j+17, h => absurd h (by omega))
theorem s3467 : all 29 21 2 (pl (pf 30 5 1 (good 500 cert))) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3450
  (fun k h => match k, h with
    | 0, _ => s3451
    | 1, _ => s3452
    | 2, _ => s3453
    | 3, _ => s3454
    | 4, _ => s3455
    | 5, _ => s3456
    | 6, _ => s3457
    | 7, _ => s3458
    | 8, _ => s3459
    | 9, _ => s3460
    | 10, _ => s3461
    | 11, _ => s3462
    | 12, _ => s3463
    | 13, _ => s3464
    | 14, _ => s3465
    | 15, _ => s3466
    | j+16, h => absurd h (by omega))
theorem s3486 : all 30 23 1 (pf 30 5 1 (good 500 cert)) = true :=
  all_split 29 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3467
  (fun k h => match k, h with
    | 0, _ => s3468
    | 1, _ => s3469
    | 2, _ => s3470
    | 3, _ => s3471
    | 4, _ => s3472
    | 5, _ => s3473
    | 6, _ => s3474
    | 7, _ => s3475
    | 8, _ => s3476
    | 9, _ => s3477
    | 10, _ => s3478
    | 11, _ => s3479
    | 12, _ => s3480
    | 13, _ => s3481
    | 14, _ => s3482
    | 15, _ => s3483
    | 16, _ => s3484
    | 17, _ => s3485
    | j+18, h => absurd h (by omega))
theorem s3503 : all 28 20 3 (pl (pl (pf 30 4 1 (good 500 cert)))) = true :=
  all_split 27 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3487
  (fun k h => match k, h with
    | 0, _ => s3488
    | 1, _ => s3489
    | 2, _ => s3490
    | 3, _ => s3491
    | 4, _ => s3492
    | 5, _ => s3493
    | 6, _ => s3494
    | 7, _ => s3495
    | 8, _ => s3496
    | 9, _ => s3497
    | 10, _ => s3498
    | 11, _ => s3499
    | 12, _ => s3500
    | 13, _ => s3501
    | 14, _ => s3502
    | j+15, h => absurd h (by omega))
theorem s3521 : all 29 22 2 (pl (pf 30 4 1 (good 500 cert))) = true :=
  all_split 28 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3503
  (fun k h => match k, h with
    | 0, _ => s3504
    | 1, _ => s3505
    | 2, _ => s3506
    | 3, _ => s3507
    | 4, _ => s3508
    | 5, _ => s3509
    | 6, _ => s3510
    | 7, _ => s3511
    | 8, _ => s3512
    | 9, _ => s3513
    | 10, _ => s3514
    | 11, _ => s3515
    | 12, _ => s3516
    | 13, _ => s3517
    | 14, _ => s3518
    | 15, _ => s3519
    | 16, _ => s3520
    | j+17, h => absurd h (by omega))
theorem s3541 : all 30 24 1 (pf 30 4 1 (good 500 cert)) = true :=
  all_split 29 24 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3521
  (fun k h => match k, h with
    | 0, _ => s3522
    | 1, _ => s3523
    | 2, _ => s3524
    | 3, _ => s3525
    | 4, _ => s3526
    | 5, _ => s3527
    | 6, _ => s3528
    | 7, _ => s3529
    | 8, _ => s3530
    | 9, _ => s3531
    | 10, _ => s3532
    | 11, _ => s3533
    | 12, _ => s3534
    | 13, _ => s3535
    | 14, _ => s3536
    | 15, _ => s3537
    | 16, _ => s3538
    | 17, _ => s3539
    | 18, _ => s3540
    | j+19, h => absurd h (by omega))
theorem s3559 : all 27 20 4 (pl (pl (pl (pf 30 2 1 (good 500 cert))))) = true :=
  all_split 26 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3543
  (fun k h => match k, h with
    | 0, _ => s3544
    | 1, _ => s3545
    | 2, _ => s3546
    | 3, _ => s3547
    | 4, _ => s3548
    | 5, _ => s3549
    | 6, _ => s3550
    | 7, _ => s3551
    | 8, _ => s3552
    | 9, _ => s3553
    | 10, _ => s3554
    | 11, _ => s3555
    | 12, _ => s3556
    | 13, _ => s3557
    | 14, _ => s3558
    | j+15, h => absurd h (by omega))
theorem s3577 : all 28 22 3 (pl (pl (pf 30 2 1 (good 500 cert)))) = true :=
  all_split 27 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3559
  (fun k h => match k, h with
    | 0, _ => s3560
    | 1, _ => s3561
    | 2, _ => s3562
    | 3, _ => s3563
    | 4, _ => s3564
    | 5, _ => s3565
    | 6, _ => s3566
    | 7, _ => s3567
    | 8, _ => s3568
    | 9, _ => s3569
    | 10, _ => s3570
    | 11, _ => s3571
    | 12, _ => s3572
    | 13, _ => s3573
    | 14, _ => s3574
    | 15, _ => s3575
    | 16, _ => s3576
    | j+17, h => absurd h (by omega))
theorem s3612 : all 28 20 2 (pf 28 2 2 (pl (pf 30 2 1 (good 500 cert)))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3596
  (fun k h => match k, h with
    | 0, _ => s3597
    | 1, _ => s3598
    | 2, _ => s3599
    | 3, _ => s3600
    | 4, _ => s3601
    | 5, _ => s3602
    | 6, _ => s3603
    | 7, _ => s3604
    | 8, _ => s3605
    | 9, _ => s3606
    | 10, _ => s3607
    | 11, _ => s3608
    | 12, _ => s3609
    | 13, _ => s3610
    | 14, _ => s3611
    | j+15, h => absurd h (by omega))
theorem s3613 : all 29 24 2 (pl (pf 30 2 1 (good 500 cert))) = true :=
  all_split 28 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3577
  (fun k h => match k, h with
    | 0, _ => s3578
    | 1, _ => s3579
    | 2, _ => s3580
    | 3, _ => s3581
    | 4, _ => s3582
    | 5, _ => s3583
    | 6, _ => s3584
    | 7, _ => s3585
    | 8, _ => s3586
    | 9, _ => s3587
    | 10, _ => s3588
    | 11, _ => s3589
    | 12, _ => s3590
    | 13, _ => s3591
    | 14, _ => s3592
    | 15, _ => s3593
    | 16, _ => s3594
    | 17, _ => s3595
    | 18, _ => s3612
    | j+19, h => absurd h (by omega))
theorem s3650 : all 28 20 2 (pl (pf 29 2 1 (pf 30 2 1 (good 500 cert)))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s3634
  (fun k h => match k, h with
    | 0, _ => s3635
    | 1, _ => s3636
    | 2, _ => s3637
    | 3, _ => s3638
    | 4, _ => s3639
    | 5, _ => s3640
    | 6, _ => s3641
    | 7, _ => s3642
    | 8, _ => s3643
    | 9, _ => s3644
    | 10, _ => s3645
    | 11, _ => s3646
    | 12, _ => s3647
    | 13, _ => s3648
    | 14, _ => s3649
    | j+15, h => absurd h (by omega))
theorem s3668 : all 29 22 1 (pf 29 2 1 (pf 30 2 1 (good 500 cert))) = true :=
  all_split 28 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3650
  (fun k h => match k, h with
    | 0, _ => s3651
    | 1, _ => s3652
    | 2, _ => s3653
    | 3, _ => s3654
    | 4, _ => s3655
    | 5, _ => s3656
    | 6, _ => s3657
    | 7, _ => s3658
    | 8, _ => s3659
    | 9, _ => s3660
    | 10, _ => s3661
    | 11, _ => s3662
    | 12, _ => s3663
    | 13, _ => s3664
    | 14, _ => s3665
    | 15, _ => s3666
    | 16, _ => s3667
    | j+17, h => absurd h (by omega))
theorem s3669 : all 30 26 1 (pf 30 2 1 (good 500 cert)) = true :=
  all_split 29 26 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3613
  (fun k h => match k, h with
    | 0, _ => s3614
    | 1, _ => s3615
    | 2, _ => s3616
    | 3, _ => s3617
    | 4, _ => s3618
    | 5, _ => s3619
    | 6, _ => s3620
    | 7, _ => s3621
    | 8, _ => s3622
    | 9, _ => s3623
    | 10, _ => s3624
    | 11, _ => s3625
    | 12, _ => s3626
    | 13, _ => s3627
    | 14, _ => s3628
    | 15, _ => s3629
    | 16, _ => s3630
    | 17, _ => s3631
    | 18, _ => s3632
    | 19, _ => s3633
    | 20, _ => s3668
    | j+21, h => absurd h (by omega))
theorem s3670 : all 31 30 1 (good 500 cert) = true :=
  all_split 30 30 1 _ (by omega)
  (fun h => absurd h (by decide))
  s3209
  (fun k h => match k, h with
    | 0, _ => s3210
    | 1, _ => s3211
    | 2, _ => s3213
    | 3, _ => s3215
    | 4, _ => s3219
    | 5, _ => s3220
    | 6, _ => s3229
    | 7, _ => s3235
    | 8, _ => s3246
    | 9, _ => s3254
    | 10, _ => s3269
    | 11, _ => s3279
    | 12, _ => s3290
    | 13, _ => s3302
    | 14, _ => s3325
    | 15, _ => s3339
    | 16, _ => s3366
    | 17, _ => s3382
    | 18, _ => s3413
    | 19, _ => s3414
    | 20, _ => s3449
    | 21, _ => s3486
    | 22, _ => s3541
    | 23, _ => s3542
    | 24, _ => s3669
    | j+25, h => absurd h (by omega))
theorem s3686 : all 26 19 7 (pl (pl (pl (pl (pl (pl (good 500 cert))))))) = true :=
  all_split 25 19 7 _ (by omega)
  (fun h => absurd h (by decide))
  s3671
  (fun k h => match k, h with
    | 0, _ => s3672
    | 1, _ => s3673
    | 2, _ => s3674
    | 3, _ => s3675
    | 4, _ => s3676
    | 5, _ => s3677
    | 6, _ => s3678
    | 7, _ => s3679
    | 8, _ => s3680
    | 9, _ => s3681
    | 10, _ => s3682
    | 11, _ => s3683
    | 12, _ => s3684
    | 13, _ => s3685
    | j+14, h => absurd h (by omega))
theorem s3703 : all 27 21 6 (pl (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 26 21 6 _ (by omega)
  (fun h => absurd h (by decide))
  s3686
  (fun k h => match k, h with
    | 0, _ => s3687
    | 1, _ => s3688
    | 2, _ => s3689
    | 3, _ => s3690
    | 4, _ => s3691
    | 5, _ => s3692
    | 6, _ => s3693
    | 7, _ => s3694
    | 8, _ => s3695
    | 9, _ => s3696
    | 10, _ => s3697
    | 11, _ => s3698
    | 12, _ => s3699
    | 13, _ => s3700
    | 14, _ => s3701
    | 15, _ => s3702
    | j+16, h => absurd h (by omega))
theorem s3722 : all 28 23 5 (pl (pl (pl (pl (good 500 cert))))) = true :=
  all_split 27 23 5 _ (by omega)
  (fun h => absurd h (by decide))
  s3703
  (fun k h => match k, h with
    | 0, _ => s3704
    | 1, _ => s3705
    | 2, _ => s3706
    | 3, _ => s3707
    | 4, _ => s3708
    | 5, _ => s3709
    | 6, _ => s3710
    | 7, _ => s3711
    | 8, _ => s3712
    | 9, _ => s3713
    | 10, _ => s3714
    | 11, _ => s3715
    | 12, _ => s3716
    | 13, _ => s3717
    | 14, _ => s3718
    | 15, _ => s3719
    | 16, _ => s3720
    | 17, _ => s3721
    | j+18, h => absurd h (by omega))
theorem s3727 : all 28 4 4 (pf 28 19 4 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 27 4 4 _ (by omega)
  (fun _ => (of_pf s3725))
  s3726
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3730 : all 28 5 4 (pf 28 18 4 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 27 5 4 _ (by omega)
  (fun _ => (of_pf s3728))
  s3729
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3757 : all 28 18 4 (pf 28 5 4 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 27 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3743
  (fun k h => match k, h with
    | 0, _ => s3744
    | 1, _ => s3745
    | 2, _ => s3746
    | 3, _ => s3747
    | 4, _ => s3748
    | 5, _ => s3749
    | 6, _ => s3750
    | 7, _ => s3751
    | 8, _ => s3752
    | 9, _ => s3753
    | 10, _ => s3754
    | 11, _ => s3755
    | 12, _ => s3756
    | j+13, h => absurd h (by omega))
theorem s3773 : all 28 19 4 (pf 28 4 4 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 27 19 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3758
  (fun k h => match k, h with
    | 0, _ => s3759
    | 1, _ => s3760
    | 2, _ => s3761
    | 3, _ => s3762
    | 4, _ => s3763
    | 5, _ => s3764
    | 6, _ => s3765
    | 7, _ => s3766
    | 8, _ => s3767
    | 9, _ => s3768
    | 10, _ => s3769
    | 11, _ => s3770
    | 12, _ => s3771
    | 13, _ => s3772
    | j+14, h => absurd h (by omega))
theorem s3790 : all 28 20 4 (pf 28 3 4 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 27 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3774
  (fun k h => match k, h with
    | 0, _ => s3775
    | 1, _ => s3776
    | 2, _ => s3777
    | 3, _ => s3778
    | 4, _ => s3779
    | 5, _ => s3780
    | 6, _ => s3781
    | 7, _ => s3782
    | 8, _ => s3783
    | 9, _ => s3784
    | 10, _ => s3785
    | 11, _ => s3786
    | 12, _ => s3787
    | 13, _ => s3788
    | 14, _ => s3789
    | j+15, h => absurd h (by omega))
theorem s3808 : all 28 21 4 (pf 28 2 4 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 27 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3791
  (fun k h => match k, h with
    | 0, _ => s3792
    | 1, _ => s3793
    | 2, _ => s3794
    | 3, _ => s3795
    | 4, _ => s3796
    | 5, _ => s3797
    | 6, _ => s3798
    | 7, _ => s3799
    | 8, _ => s3800
    | 9, _ => s3801
    | 10, _ => s3802
    | 11, _ => s3803
    | 12, _ => s3804
    | 13, _ => s3805
    | 14, _ => s3806
    | 15, _ => s3807
    | j+16, h => absurd h (by omega))
theorem s3809 : all 29 25 4 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 28 25 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3722
  (fun k h => match k, h with
    | 0, _ => s3723
    | 1, _ => s3724
    | 2, _ => s3727
    | 3, _ => s3730
    | 4, _ => s3731
    | 5, _ => s3732
    | 6, _ => s3733
    | 7, _ => s3734
    | 8, _ => s3735
    | 9, _ => s3736
    | 10, _ => s3737
    | 11, _ => s3738
    | 12, _ => s3739
    | 13, _ => s3740
    | 14, _ => s3741
    | 15, _ => s3742
    | 16, _ => s3757
    | 17, _ => s3773
    | 18, _ => s3790
    | 19, _ => s3808
    | j+20, h => absurd h (by omega))
theorem s3829 : all 29 21 3 (pa (.var 2) (pl (pl (good 500 cert)))) = true :=
  all_split 28 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3812
  (fun k h => match k, h with
    | 0, _ => s3813
    | 1, _ => s3814
    | 2, _ => s3815
    | 3, _ => s3816
    | 4, _ => s3817
    | 5, _ => s3818
    | 6, _ => s3819
    | 7, _ => s3820
    | 8, _ => s3821
    | 9, _ => s3822
    | 10, _ => s3823
    | 11, _ => s3824
    | 12, _ => s3825
    | 13, _ => s3826
    | 14, _ => s3827
    | 15, _ => s3828
    | j+16, h => absurd h (by omega))
theorem s3831 : all 29 4 3 (pf 29 21 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 4 3 _ (by omega)
  (fun _ => (of_pf s3829))
  s3830
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3833 : all 29 5 3 (pf 29 20 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 5 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3832
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3836 : all 28 4 4 (pl (pf 29 19 3 (pl (pl (good 500 cert))))) = true :=
  all_split 27 4 4 _ (by omega)
  (fun _ => (of_pl (of_pf s3834)))
  s3835
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s3838 : all 29 6 3 (pf 29 19 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3836
  (fun k h => match k, h with
    | 0, _ => s3837
    | j+1, h => absurd h (by omega))
theorem s3842 : all 29 7 3 (pf 29 18 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 7 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3839
  (fun k h => match k, h with
    | 0, _ => s3840
    | 1, _ => s3841
    | j+2, h => absurd h (by omega))
theorem s3847 : all 29 8 3 (pf 29 17 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3843
  (fun k h => match k, h with
    | 0, _ => s3844
    | 1, _ => s3845
    | 2, _ => s3846
    | j+3, h => absurd h (by omega))
theorem s3853 : all 29 9 3 (pf 29 16 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 9 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3848
  (fun k h => match k, h with
    | 0, _ => s3849
    | 1, _ => s3850
    | 2, _ => s3851
    | 3, _ => s3852
    | j+4, h => absurd h (by omega))
theorem s3860 : all 29 10 3 (pf 29 15 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 10 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3854
  (fun k h => match k, h with
    | 0, _ => s3855
    | 1, _ => s3856
    | 2, _ => s3857
    | 3, _ => s3858
    | 4, _ => s3859
    | j+5, h => absurd h (by omega))
theorem s3868 : all 29 11 3 (pf 29 14 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 11 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3861
  (fun k h => match k, h with
    | 0, _ => s3862
    | 1, _ => s3863
    | 2, _ => s3864
    | 3, _ => s3865
    | 4, _ => s3866
    | 5, _ => s3867
    | j+6, h => absurd h (by omega))
theorem s3877 : all 29 12 3 (pf 29 13 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 12 3 _ (by omega)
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
    | j+7, h => absurd h (by omega))
theorem s3887 : all 29 13 3 (pf 29 12 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 13 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3878
  (fun k h => match k, h with
    | 0, _ => s3879
    | 1, _ => s3880
    | 2, _ => s3881
    | 3, _ => s3882
    | 4, _ => s3883
    | 5, _ => s3884
    | 6, _ => s3885
    | 7, _ => s3886
    | j+8, h => absurd h (by omega))
theorem s3898 : all 29 14 3 (pf 29 11 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 14 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3888
  (fun k h => match k, h with
    | 0, _ => s3889
    | 1, _ => s3890
    | 2, _ => s3891
    | 3, _ => s3892
    | 4, _ => s3893
    | 5, _ => s3894
    | 6, _ => s3895
    | 7, _ => s3896
    | 8, _ => s3897
    | j+9, h => absurd h (by omega))
theorem s3910 : all 29 15 3 (pf 29 10 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 15 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3899
  (fun k h => match k, h with
    | 0, _ => s3900
    | 1, _ => s3901
    | 2, _ => s3902
    | 3, _ => s3903
    | 4, _ => s3904
    | 5, _ => s3905
    | 6, _ => s3906
    | 7, _ => s3907
    | 8, _ => s3908
    | 9, _ => s3909
    | j+10, h => absurd h (by omega))
theorem s3923 : all 29 16 3 (pf 29 9 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3911
  (fun k h => match k, h with
    | 0, _ => s3912
    | 1, _ => s3913
    | 2, _ => s3914
    | 3, _ => s3915
    | 4, _ => s3916
    | 5, _ => s3917
    | 6, _ => s3918
    | 7, _ => s3919
    | 8, _ => s3920
    | 9, _ => s3921
    | 10, _ => s3922
    | j+11, h => absurd h (by omega))
theorem s3937 : all 29 17 3 (pf 29 8 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 17 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3924
  (fun k h => match k, h with
    | 0, _ => s3925
    | 1, _ => s3926
    | 2, _ => s3927
    | 3, _ => s3928
    | 4, _ => s3929
    | 5, _ => s3930
    | 6, _ => s3931
    | 7, _ => s3932
    | 8, _ => s3933
    | 9, _ => s3934
    | 10, _ => s3935
    | 11, _ => s3936
    | j+12, h => absurd h (by omega))
theorem s3952 : all 29 18 3 (pf 29 7 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3938
  (fun k h => match k, h with
    | 0, _ => s3939
    | 1, _ => s3940
    | 2, _ => s3941
    | 3, _ => s3942
    | 4, _ => s3943
    | 5, _ => s3944
    | 6, _ => s3945
    | 7, _ => s3946
    | 8, _ => s3947
    | 9, _ => s3948
    | 10, _ => s3949
    | 11, _ => s3950
    | 12, _ => s3951
    | j+13, h => absurd h (by omega))
theorem s3968 : all 29 19 3 (pf 29 6 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3953
  (fun k h => match k, h with
    | 0, _ => s3954
    | 1, _ => s3955
    | 2, _ => s3956
    | 3, _ => s3957
    | 4, _ => s3958
    | 5, _ => s3959
    | 6, _ => s3960
    | 7, _ => s3961
    | 8, _ => s3962
    | 9, _ => s3963
    | 10, _ => s3964
    | 11, _ => s3965
    | 12, _ => s3966
    | 13, _ => s3967
    | j+14, h => absurd h (by omega))
theorem s3985 : all 29 20 3 (pf 29 5 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3969
  (fun k h => match k, h with
    | 0, _ => s3970
    | 1, _ => s3971
    | 2, _ => s3972
    | 3, _ => s3973
    | 4, _ => s3974
    | 5, _ => s3975
    | 6, _ => s3976
    | 7, _ => s3977
    | 8, _ => s3978
    | 9, _ => s3979
    | 10, _ => s3980
    | 11, _ => s3981
    | 12, _ => s3982
    | 13, _ => s3983
    | 14, _ => s3984
    | j+15, h => absurd h (by omega))
theorem s4001 : all 28 19 4 (pl (pf 29 4 3 (pl (pl (good 500 cert))))) = true :=
  all_split 27 19 4 _ (by omega)
  (fun h => absurd h (by decide))
  s3986
  (fun k h => match k, h with
    | 0, _ => s3987
    | 1, _ => s3988
    | 2, _ => s3989
    | 3, _ => s3990
    | 4, _ => s3991
    | 5, _ => s3992
    | 6, _ => s3993
    | 7, _ => s3994
    | 8, _ => s3995
    | 9, _ => s3996
    | 10, _ => s3997
    | 11, _ => s3998
    | 12, _ => s3999
    | 13, _ => s4000
    | j+14, h => absurd h (by omega))
theorem s4018 : all 29 21 3 (pf 29 4 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4001
  (fun k h => match k, h with
    | 0, _ => s4002
    | 1, _ => s4003
    | 2, _ => s4004
    | 3, _ => s4005
    | 4, _ => s4006
    | 5, _ => s4007
    | 6, _ => s4008
    | 7, _ => s4009
    | 8, _ => s4010
    | 9, _ => s4011
    | 10, _ => s4012
    | 11, _ => s4013
    | 12, _ => s4014
    | 13, _ => s4015
    | 14, _ => s4016
    | 15, _ => s4017
    | j+16, h => absurd h (by omega))
theorem s4035 : all 28 20 4 (pl (pf 29 3 3 (pl (pl (good 500 cert))))) = true :=
  all_split 27 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s4019
  (fun k h => match k, h with
    | 0, _ => s4020
    | 1, _ => s4021
    | 2, _ => s4022
    | 3, _ => s4023
    | 4, _ => s4024
    | 5, _ => s4025
    | 6, _ => s4026
    | 7, _ => s4027
    | 8, _ => s4028
    | 9, _ => s4029
    | 10, _ => s4030
    | 11, _ => s4031
    | 12, _ => s4032
    | 13, _ => s4033
    | 14, _ => s4034
    | j+15, h => absurd h (by omega))
theorem s4053 : all 29 22 3 (pf 29 3 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 22 3 _ (by omega)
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
    | 12, _ => s4048
    | 13, _ => s4049
    | 14, _ => s4050
    | 15, _ => s4051
    | 16, _ => s4052
    | j+17, h => absurd h (by omega))
theorem s4071 : all 28 21 4 (pl (pf 29 2 3 (pl (pl (good 500 cert))))) = true :=
  all_split 27 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s4054
  (fun k h => match k, h with
    | 0, _ => s4055
    | 1, _ => s4056
    | 2, _ => s4057
    | 3, _ => s4058
    | 4, _ => s4059
    | 5, _ => s4060
    | 6, _ => s4061
    | 7, _ => s4062
    | 8, _ => s4063
    | 9, _ => s4064
    | 10, _ => s4065
    | 11, _ => s4066
    | 12, _ => s4067
    | 13, _ => s4068
    | 14, _ => s4069
    | 15, _ => s4070
    | j+16, h => absurd h (by omega))
theorem s4090 : all 29 23 3 (pf 29 2 3 (pl (pl (good 500 cert)))) = true :=
  all_split 28 23 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4071
  (fun k h => match k, h with
    | 0, _ => s4072
    | 1, _ => s4073
    | 2, _ => s4074
    | 3, _ => s4075
    | 4, _ => s4076
    | 5, _ => s4077
    | 6, _ => s4078
    | 7, _ => s4079
    | 8, _ => s4080
    | 9, _ => s4081
    | 10, _ => s4082
    | 11, _ => s4083
    | 12, _ => s4084
    | 13, _ => s4085
    | 14, _ => s4086
    | 15, _ => s4087
    | 16, _ => s4088
    | 17, _ => s4089
    | j+18, h => absurd h (by omega))
theorem s4091 : all 30 27 3 (pl (pl (good 500 cert))) = true :=
  all_split 29 27 3 _ (by omega)
  (fun h => absurd h (by decide))
  s3809
  (fun k h => match k, h with
    | 0, _ => s3810
    | 1, _ => s3811
    | 2, _ => s3831
    | 3, _ => s3833
    | 4, _ => s3838
    | 5, _ => s3842
    | 6, _ => s3847
    | 7, _ => s3853
    | 8, _ => s3860
    | 9, _ => s3868
    | 10, _ => s3877
    | 11, _ => s3887
    | 12, _ => s3898
    | 13, _ => s3910
    | 14, _ => s3923
    | 15, _ => s3937
    | 16, _ => s3952
    | 17, _ => s3968
    | 18, _ => s3985
    | 19, _ => s4018
    | 20, _ => s4053
    | 21, _ => s4090
    | j+22, h => absurd h (by omega))
theorem s4095 : all 30 4 2 (pf 30 23 2 (pl (good 500 cert))) = true :=
  all_split 29 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4094
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4097 : all 30 5 2 (pf 30 22 2 (pl (good 500 cert))) = true :=
  all_split 29 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4096
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4115 : all 30 21 2 (pa (.lam (.var 2)) (pl (good 500 cert))) = true :=
  all_split 29 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4098
  (fun k h => match k, h with
    | 0, _ => s4099
    | 1, _ => s4100
    | 2, _ => s4101
    | 3, _ => s4102
    | 4, _ => s4103
    | 5, _ => s4104
    | 6, _ => s4105
    | 7, _ => s4106
    | 8, _ => s4107
    | 9, _ => s4108
    | 10, _ => s4109
    | 11, _ => s4110
    | 12, _ => s4111
    | 13, _ => s4112
    | 14, _ => s4113
    | 15, _ => s4114
    | j+16, h => absurd h (by omega))
theorem s4117 : all 29 4 3 (pl (pf 30 21 2 (pl (good 500 cert)))) = true :=
  all_split 28 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s4115)))
  s4116
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4119 : all 30 6 2 (pf 30 21 2 (pl (good 500 cert))) = true :=
  all_split 29 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4117
  (fun k h => match k, h with
    | 0, _ => s4118
    | j+1, h => absurd h (by omega))
theorem s4121 : all 29 5 3 (pl (pf 30 20 2 (pl (good 500 cert)))) = true :=
  all_split 28 5 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4120
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4124 : all 30 7 2 (pf 30 20 2 (pl (good 500 cert))) = true :=
  all_split 29 7 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4121
  (fun k h => match k, h with
    | 0, _ => s4122
    | 1, _ => s4123
    | j+2, h => absurd h (by omega))
theorem s4127 : all 28 4 4 (pl (pl (pf 30 19 2 (pl (good 500 cert))))) = true :=
  all_split 27 4 4 _ (by omega)
  (fun _ => (of_pl (of_pl (of_pf s4125))))
  s4126
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4129 : all 29 6 3 (pl (pf 30 19 2 (pl (good 500 cert)))) = true :=
  all_split 28 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4127
  (fun k h => match k, h with
    | 0, _ => s4128
    | j+1, h => absurd h (by omega))
theorem s4133 : all 30 8 2 (pf 30 19 2 (pl (good 500 cert))) = true :=
  all_split 29 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4129
  (fun k h => match k, h with
    | 0, _ => s4130
    | 1, _ => s4131
    | 2, _ => s4132
    | j+3, h => absurd h (by omega))
theorem s4137 : all 29 7 3 (pl (pf 30 18 2 (pl (good 500 cert)))) = true :=
  all_split 28 7 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4134
  (fun k h => match k, h with
    | 0, _ => s4135
    | 1, _ => s4136
    | j+2, h => absurd h (by omega))
theorem s4142 : all 30 9 2 (pf 30 18 2 (pl (good 500 cert))) = true :=
  all_split 29 9 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4137
  (fun k h => match k, h with
    | 0, _ => s4138
    | 1, _ => s4139
    | 2, _ => s4140
    | 3, _ => s4141
    | j+4, h => absurd h (by omega))
theorem s4147 : all 29 8 3 (pl (pf 30 17 2 (pl (good 500 cert)))) = true :=
  all_split 28 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4143
  (fun k h => match k, h with
    | 0, _ => s4144
    | 1, _ => s4145
    | 2, _ => s4146
    | j+3, h => absurd h (by omega))
theorem s4153 : all 30 10 2 (pf 30 17 2 (pl (good 500 cert))) = true :=
  all_split 29 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4147
  (fun k h => match k, h with
    | 0, _ => s4148
    | 1, _ => s4149
    | 2, _ => s4150
    | 3, _ => s4151
    | 4, _ => s4152
    | j+5, h => absurd h (by omega))
theorem s4159 : all 29 9 3 (pl (pf 30 16 2 (pl (good 500 cert)))) = true :=
  all_split 28 9 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4154
  (fun k h => match k, h with
    | 0, _ => s4155
    | 1, _ => s4156
    | 2, _ => s4157
    | 3, _ => s4158
    | j+4, h => absurd h (by omega))
theorem s4166 : all 30 11 2 (pf 30 16 2 (pl (good 500 cert))) = true :=
  all_split 29 11 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4159
  (fun k h => match k, h with
    | 0, _ => s4160
    | 1, _ => s4161
    | 2, _ => s4162
    | 3, _ => s4163
    | 4, _ => s4164
    | 5, _ => s4165
    | j+6, h => absurd h (by omega))
theorem s4173 : all 29 10 3 (pl (pf 30 15 2 (pl (good 500 cert)))) = true :=
  all_split 28 10 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4167
  (fun k h => match k, h with
    | 0, _ => s4168
    | 1, _ => s4169
    | 2, _ => s4170
    | 3, _ => s4171
    | 4, _ => s4172
    | j+5, h => absurd h (by omega))
theorem s4181 : all 30 12 2 (pf 30 15 2 (pl (good 500 cert))) = true :=
  all_split 29 12 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4173
  (fun k h => match k, h with
    | 0, _ => s4174
    | 1, _ => s4175
    | 2, _ => s4176
    | 3, _ => s4177
    | 4, _ => s4178
    | 5, _ => s4179
    | 6, _ => s4180
    | j+7, h => absurd h (by omega))
theorem s4189 : all 29 11 3 (pl (pf 30 14 2 (pl (good 500 cert)))) = true :=
  all_split 28 11 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4182
  (fun k h => match k, h with
    | 0, _ => s4183
    | 1, _ => s4184
    | 2, _ => s4185
    | 3, _ => s4186
    | 4, _ => s4187
    | 5, _ => s4188
    | j+6, h => absurd h (by omega))
theorem s4198 : all 30 13 2 (pf 30 14 2 (pl (good 500 cert))) = true :=
  all_split 29 13 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4189
  (fun k h => match k, h with
    | 0, _ => s4190
    | 1, _ => s4191
    | 2, _ => s4192
    | 3, _ => s4193
    | 4, _ => s4194
    | 5, _ => s4195
    | 6, _ => s4196
    | 7, _ => s4197
    | j+8, h => absurd h (by omega))
theorem s4207 : all 29 12 3 (pl (pf 30 13 2 (pl (good 500 cert)))) = true :=
  all_split 28 12 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4199
  (fun k h => match k, h with
    | 0, _ => s4200
    | 1, _ => s4201
    | 2, _ => s4202
    | 3, _ => s4203
    | 4, _ => s4204
    | 5, _ => s4205
    | 6, _ => s4206
    | j+7, h => absurd h (by omega))
theorem s4217 : all 30 14 2 (pf 30 13 2 (pl (good 500 cert))) = true :=
  all_split 29 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4207
  (fun k h => match k, h with
    | 0, _ => s4208
    | 1, _ => s4209
    | 2, _ => s4210
    | 3, _ => s4211
    | 4, _ => s4212
    | 5, _ => s4213
    | 6, _ => s4214
    | 7, _ => s4215
    | 8, _ => s4216
    | j+9, h => absurd h (by omega))
theorem s4227 : all 29 13 3 (pl (pf 30 12 2 (pl (good 500 cert)))) = true :=
  all_split 28 13 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4218
  (fun k h => match k, h with
    | 0, _ => s4219
    | 1, _ => s4220
    | 2, _ => s4221
    | 3, _ => s4222
    | 4, _ => s4223
    | 5, _ => s4224
    | 6, _ => s4225
    | 7, _ => s4226
    | j+8, h => absurd h (by omega))
theorem s4238 : all 30 15 2 (pf 30 12 2 (pl (good 500 cert))) = true :=
  all_split 29 15 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4227
  (fun k h => match k, h with
    | 0, _ => s4228
    | 1, _ => s4229
    | 2, _ => s4230
    | 3, _ => s4231
    | 4, _ => s4232
    | 5, _ => s4233
    | 6, _ => s4234
    | 7, _ => s4235
    | 8, _ => s4236
    | 9, _ => s4237
    | j+10, h => absurd h (by omega))
theorem s4249 : all 29 14 3 (pl (pf 30 11 2 (pl (good 500 cert)))) = true :=
  all_split 28 14 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4239
  (fun k h => match k, h with
    | 0, _ => s4240
    | 1, _ => s4241
    | 2, _ => s4242
    | 3, _ => s4243
    | 4, _ => s4244
    | 5, _ => s4245
    | 6, _ => s4246
    | 7, _ => s4247
    | 8, _ => s4248
    | j+9, h => absurd h (by omega))
theorem s4261 : all 30 16 2 (pf 30 11 2 (pl (good 500 cert))) = true :=
  all_split 29 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4249
  (fun k h => match k, h with
    | 0, _ => s4250
    | 1, _ => s4251
    | 2, _ => s4252
    | 3, _ => s4253
    | 4, _ => s4254
    | 5, _ => s4255
    | 6, _ => s4256
    | 7, _ => s4257
    | 8, _ => s4258
    | 9, _ => s4259
    | 10, _ => s4260
    | j+11, h => absurd h (by omega))
theorem s4273 : all 29 15 3 (pl (pf 30 10 2 (pl (good 500 cert)))) = true :=
  all_split 28 15 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4262
  (fun k h => match k, h with
    | 0, _ => s4263
    | 1, _ => s4264
    | 2, _ => s4265
    | 3, _ => s4266
    | 4, _ => s4267
    | 5, _ => s4268
    | 6, _ => s4269
    | 7, _ => s4270
    | 8, _ => s4271
    | 9, _ => s4272
    | j+10, h => absurd h (by omega))
theorem s4286 : all 30 17 2 (pf 30 10 2 (pl (good 500 cert))) = true :=
  all_split 29 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4273
  (fun k h => match k, h with
    | 0, _ => s4274
    | 1, _ => s4275
    | 2, _ => s4276
    | 3, _ => s4277
    | 4, _ => s4278
    | 5, _ => s4279
    | 6, _ => s4280
    | 7, _ => s4281
    | 8, _ => s4282
    | 9, _ => s4283
    | 10, _ => s4284
    | 11, _ => s4285
    | j+12, h => absurd h (by omega))
theorem s4299 : all 29 16 3 (pl (pf 30 9 2 (pl (good 500 cert)))) = true :=
  all_split 28 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4287
  (fun k h => match k, h with
    | 0, _ => s4288
    | 1, _ => s4289
    | 2, _ => s4290
    | 3, _ => s4291
    | 4, _ => s4292
    | 5, _ => s4293
    | 6, _ => s4294
    | 7, _ => s4295
    | 8, _ => s4296
    | 9, _ => s4297
    | 10, _ => s4298
    | j+11, h => absurd h (by omega))
theorem s4313 : all 30 18 2 (pf 30 9 2 (pl (good 500 cert))) = true :=
  all_split 29 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4299
  (fun k h => match k, h with
    | 0, _ => s4300
    | 1, _ => s4301
    | 2, _ => s4302
    | 3, _ => s4303
    | 4, _ => s4304
    | 5, _ => s4305
    | 6, _ => s4306
    | 7, _ => s4307
    | 8, _ => s4308
    | 9, _ => s4309
    | 10, _ => s4310
    | 11, _ => s4311
    | 12, _ => s4312
    | j+13, h => absurd h (by omega))
theorem s4327 : all 29 17 3 (pl (pf 30 8 2 (pl (good 500 cert)))) = true :=
  all_split 28 17 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4314
  (fun k h => match k, h with
    | 0, _ => s4315
    | 1, _ => s4316
    | 2, _ => s4317
    | 3, _ => s4318
    | 4, _ => s4319
    | 5, _ => s4320
    | 6, _ => s4321
    | 7, _ => s4322
    | 8, _ => s4323
    | 9, _ => s4324
    | 10, _ => s4325
    | 11, _ => s4326
    | j+12, h => absurd h (by omega))
theorem s4342 : all 30 19 2 (pf 30 8 2 (pl (good 500 cert))) = true :=
  all_split 29 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4327
  (fun k h => match k, h with
    | 0, _ => s4328
    | 1, _ => s4329
    | 2, _ => s4330
    | 3, _ => s4331
    | 4, _ => s4332
    | 5, _ => s4333
    | 6, _ => s4334
    | 7, _ => s4335
    | 8, _ => s4336
    | 9, _ => s4337
    | 10, _ => s4338
    | 11, _ => s4339
    | 12, _ => s4340
    | 13, _ => s4341
    | j+14, h => absurd h (by omega))
theorem s4357 : all 29 18 3 (pl (pf 30 7 2 (pl (good 500 cert)))) = true :=
  all_split 28 18 3 _ (by omega)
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
    | 9, _ => s4353
    | 10, _ => s4354
    | 11, _ => s4355
    | 12, _ => s4356
    | j+13, h => absurd h (by omega))
theorem s4373 : all 30 20 2 (pf 30 7 2 (pl (good 500 cert))) = true :=
  all_split 29 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4357
  (fun k h => match k, h with
    | 0, _ => s4358
    | 1, _ => s4359
    | 2, _ => s4360
    | 3, _ => s4361
    | 4, _ => s4362
    | 5, _ => s4363
    | 6, _ => s4364
    | 7, _ => s4365
    | 8, _ => s4366
    | 9, _ => s4367
    | 10, _ => s4368
    | 11, _ => s4369
    | 12, _ => s4370
    | 13, _ => s4371
    | 14, _ => s4372
    | j+15, h => absurd h (by omega))
theorem s4389 : all 29 19 3 (pl (pf 30 6 2 (pl (good 500 cert)))) = true :=
  all_split 28 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4374
  (fun k h => match k, h with
    | 0, _ => s4375
    | 1, _ => s4376
    | 2, _ => s4377
    | 3, _ => s4378
    | 4, _ => s4379
    | 5, _ => s4380
    | 6, _ => s4381
    | 7, _ => s4382
    | 8, _ => s4383
    | 9, _ => s4384
    | 10, _ => s4385
    | 11, _ => s4386
    | 12, _ => s4387
    | 13, _ => s4388
    | j+14, h => absurd h (by omega))
theorem s4406 : all 30 21 2 (pf 30 6 2 (pl (good 500 cert))) = true :=
  all_split 29 21 2 _ (by omega)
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
    | 12, _ => s4402
    | 13, _ => s4403
    | 14, _ => s4404
    | 15, _ => s4405
    | j+16, h => absurd h (by omega))
theorem s4423 : all 29 20 3 (pl (pf 30 5 2 (pl (good 500 cert)))) = true :=
  all_split 28 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4407
  (fun k h => match k, h with
    | 0, _ => s4408
    | 1, _ => s4409
    | 2, _ => s4410
    | 3, _ => s4411
    | 4, _ => s4412
    | 5, _ => s4413
    | 6, _ => s4414
    | 7, _ => s4415
    | 8, _ => s4416
    | 9, _ => s4417
    | 10, _ => s4418
    | 11, _ => s4419
    | 12, _ => s4420
    | 13, _ => s4421
    | 14, _ => s4422
    | j+15, h => absurd h (by omega))
theorem s4441 : all 30 22 2 (pf 30 5 2 (pl (good 500 cert))) = true :=
  all_split 29 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4423
  (fun k h => match k, h with
    | 0, _ => s4424
    | 1, _ => s4425
    | 2, _ => s4426
    | 3, _ => s4427
    | 4, _ => s4428
    | 5, _ => s4429
    | 6, _ => s4430
    | 7, _ => s4431
    | 8, _ => s4432
    | 9, _ => s4433
    | 10, _ => s4434
    | 11, _ => s4435
    | 12, _ => s4436
    | 13, _ => s4437
    | 14, _ => s4438
    | 15, _ => s4439
    | 16, _ => s4440
    | j+17, h => absurd h (by omega))
theorem s4459 : all 29 21 3 (pl (pf 30 4 2 (pl (good 500 cert)))) = true :=
  all_split 28 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4442
  (fun k h => match k, h with
    | 0, _ => s4443
    | 1, _ => s4444
    | 2, _ => s4445
    | 3, _ => s4446
    | 4, _ => s4447
    | 5, _ => s4448
    | 6, _ => s4449
    | 7, _ => s4450
    | 8, _ => s4451
    | 9, _ => s4452
    | 10, _ => s4453
    | 11, _ => s4454
    | 12, _ => s4455
    | 13, _ => s4456
    | 14, _ => s4457
    | 15, _ => s4458
    | j+16, h => absurd h (by omega))
theorem s4478 : all 30 23 2 (pf 30 4 2 (pl (good 500 cert))) = true :=
  all_split 29 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4459
  (fun k h => match k, h with
    | 0, _ => s4460
    | 1, _ => s4461
    | 2, _ => s4462
    | 3, _ => s4463
    | 4, _ => s4464
    | 5, _ => s4465
    | 6, _ => s4466
    | 7, _ => s4467
    | 8, _ => s4468
    | 9, _ => s4469
    | 10, _ => s4470
    | 11, _ => s4471
    | 12, _ => s4472
    | 13, _ => s4473
    | 14, _ => s4474
    | 15, _ => s4475
    | 16, _ => s4476
    | 17, _ => s4477
    | j+18, h => absurd h (by omega))
theorem s4495 : all 28 20 4 (pl (pl (pf 30 3 2 (pl (good 500 cert))))) = true :=
  all_split 27 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s4479
  (fun k h => match k, h with
    | 0, _ => s4480
    | 1, _ => s4481
    | 2, _ => s4482
    | 3, _ => s4483
    | 4, _ => s4484
    | 5, _ => s4485
    | 6, _ => s4486
    | 7, _ => s4487
    | 8, _ => s4488
    | 9, _ => s4489
    | 10, _ => s4490
    | 11, _ => s4491
    | 12, _ => s4492
    | 13, _ => s4493
    | 14, _ => s4494
    | j+15, h => absurd h (by omega))
theorem s4513 : all 29 22 3 (pl (pf 30 3 2 (pl (good 500 cert)))) = true :=
  all_split 28 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4495
  (fun k h => match k, h with
    | 0, _ => s4496
    | 1, _ => s4497
    | 2, _ => s4498
    | 3, _ => s4499
    | 4, _ => s4500
    | 5, _ => s4501
    | 6, _ => s4502
    | 7, _ => s4503
    | 8, _ => s4504
    | 9, _ => s4505
    | 10, _ => s4506
    | 11, _ => s4507
    | 12, _ => s4508
    | 13, _ => s4509
    | 14, _ => s4510
    | 15, _ => s4511
    | 16, _ => s4512
    | j+17, h => absurd h (by omega))
theorem s4548 : all 29 20 2 (pf 29 2 2 (pf 30 3 2 (pl (good 500 cert)))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4532
  (fun k h => match k, h with
    | 0, _ => s4533
    | 1, _ => s4534
    | 2, _ => s4535
    | 3, _ => s4536
    | 4, _ => s4537
    | 5, _ => s4538
    | 6, _ => s4539
    | 7, _ => s4540
    | 8, _ => s4541
    | 9, _ => s4542
    | 10, _ => s4543
    | 11, _ => s4544
    | 12, _ => s4545
    | 13, _ => s4546
    | 14, _ => s4547
    | j+15, h => absurd h (by omega))
theorem s4549 : all 30 24 2 (pf 30 3 2 (pl (good 500 cert))) = true :=
  all_split 29 24 2 _ (by omega)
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
    | 16, _ => s4530
    | 17, _ => s4531
    | 18, _ => s4548
    | j+19, h => absurd h (by omega))
theorem s4567 : all 28 21 4 (pl (pl (pf 30 2 2 (pl (good 500 cert))))) = true :=
  all_split 27 21 4 _ (by omega)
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
    | 15, _ => s4566
    | j+16, h => absurd h (by omega))
theorem s4586 : all 29 23 3 (pl (pf 30 2 2 (pl (good 500 cert)))) = true :=
  all_split 28 23 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4567
  (fun k h => match k, h with
    | 0, _ => s4568
    | 1, _ => s4569
    | 2, _ => s4570
    | 3, _ => s4571
    | 4, _ => s4572
    | 5, _ => s4573
    | 6, _ => s4574
    | 7, _ => s4575
    | 8, _ => s4576
    | 9, _ => s4577
    | 10, _ => s4578
    | 11, _ => s4579
    | 12, _ => s4580
    | 13, _ => s4581
    | 14, _ => s4582
    | 15, _ => s4583
    | 16, _ => s4584
    | 17, _ => s4585
    | j+18, h => absurd h (by omega))
theorem s4621 : all 29 20 2 (pf 29 3 2 (pf 30 2 2 (pl (good 500 cert)))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4605
  (fun k h => match k, h with
    | 0, _ => s4606
    | 1, _ => s4607
    | 2, _ => s4608
    | 3, _ => s4609
    | 4, _ => s4610
    | 5, _ => s4611
    | 6, _ => s4612
    | 7, _ => s4613
    | 8, _ => s4614
    | 9, _ => s4615
    | 10, _ => s4616
    | 11, _ => s4617
    | 12, _ => s4618
    | 13, _ => s4619
    | 14, _ => s4620
    | j+15, h => absurd h (by omega))
theorem s4639 : all 29 21 2 (pf 29 2 2 (pf 30 2 2 (pl (good 500 cert)))) = true :=
  all_split 28 21 2 _ (by omega)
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
    | j+16, h => absurd h (by omega))
theorem s4640 : all 30 25 2 (pf 30 2 2 (pl (good 500 cert))) = true :=
  all_split 29 25 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4586
  (fun k h => match k, h with
    | 0, _ => s4587
    | 1, _ => s4588
    | 2, _ => s4589
    | 3, _ => s4590
    | 4, _ => s4591
    | 5, _ => s4592
    | 6, _ => s4593
    | 7, _ => s4594
    | 8, _ => s4595
    | 9, _ => s4596
    | 10, _ => s4597
    | 11, _ => s4598
    | 12, _ => s4599
    | 13, _ => s4600
    | 14, _ => s4601
    | 15, _ => s4602
    | 16, _ => s4603
    | 17, _ => s4604
    | 18, _ => s4621
    | 19, _ => s4639
    | j+20, h => absurd h (by omega))
theorem s4641 : all 31 29 2 (pl (good 500 cert)) = true :=
  all_split 30 29 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4091
  (fun k h => match k, h with
    | 0, _ => s4092
    | 1, _ => s4093
    | 2, _ => s4095
    | 3, _ => s4097
    | 4, _ => s4119
    | 5, _ => s4124
    | 6, _ => s4133
    | 7, _ => s4142
    | 8, _ => s4153
    | 9, _ => s4166
    | 10, _ => s4181
    | 11, _ => s4198
    | 12, _ => s4217
    | 13, _ => s4238
    | 14, _ => s4261
    | 15, _ => s4286
    | 16, _ => s4313
    | 17, _ => s4342
    | 18, _ => s4373
    | 19, _ => s4406
    | 20, _ => s4441
    | 21, _ => s4478
    | 22, _ => s4549
    | 23, _ => s4640
    | j+24, h => absurd h (by omega))
theorem s4645 : all 31 4 1 (pf 31 25 1 (good 500 cert)) = true :=
  all_split 30 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4644
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4647 : all 31 5 1 (pf 31 24 1 (good 500 cert)) = true :=
  all_split 30 5 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4646
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4649 : all 30 4 2 (pl (pf 31 23 1 (good 500 cert))) = true :=
  all_split 29 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4648
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4651 : all 31 6 1 (pf 31 23 1 (good 500 cert)) = true :=
  all_split 30 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4649
  (fun k h => match k, h with
    | 0, _ => s4650
    | j+1, h => absurd h (by omega))
theorem s4653 : all 30 5 2 (pl (pf 31 22 1 (good 500 cert))) = true :=
  all_split 29 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4652
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4656 : all 31 7 1 (pf 31 22 1 (good 500 cert)) = true :=
  all_split 30 7 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4653
  (fun k h => match k, h with
    | 0, _ => s4654
    | 1, _ => s4655
    | j+2, h => absurd h (by omega))
theorem s4659 : all 29 4 3 (pl (pl (pf 31 21 1 (good 500 cert)))) = true :=
  all_split 28 4 3 _ (by omega)
  (fun _ => (of_pl (of_pl (of_pf s4657))))
  s4658
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s4661 : all 30 6 2 (pl (pf 31 21 1 (good 500 cert))) = true :=
  all_split 29 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4659
  (fun k h => match k, h with
    | 0, _ => s4660
    | j+1, h => absurd h (by omega))
theorem s4665 : all 31 8 1 (pf 31 21 1 (good 500 cert)) = true :=
  all_split 30 8 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4661
  (fun k h => match k, h with
    | 0, _ => s4662
    | 1, _ => s4663
    | 2, _ => s4664
    | j+3, h => absurd h (by omega))
theorem s4669 : all 30 7 2 (pl (pf 31 20 1 (good 500 cert))) = true :=
  all_split 29 7 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4666
  (fun k h => match k, h with
    | 0, _ => s4667
    | 1, _ => s4668
    | j+2, h => absurd h (by omega))
theorem s4674 : all 31 9 1 (pf 31 20 1 (good 500 cert)) = true :=
  all_split 30 9 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4669
  (fun k h => match k, h with
    | 0, _ => s4670
    | 1, _ => s4671
    | 2, _ => s4672
    | 3, _ => s4673
    | j+4, h => absurd h (by omega))
theorem s4679 : all 30 8 2 (pl (pf 31 19 1 (good 500 cert))) = true :=
  all_split 29 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4675
  (fun k h => match k, h with
    | 0, _ => s4676
    | 1, _ => s4677
    | 2, _ => s4678
    | j+3, h => absurd h (by omega))
theorem s4685 : all 31 10 1 (pf 31 19 1 (good 500 cert)) = true :=
  all_split 30 10 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4679
  (fun k h => match k, h with
    | 0, _ => s4680
    | 1, _ => s4681
    | 2, _ => s4682
    | 3, _ => s4683
    | 4, _ => s4684
    | j+5, h => absurd h (by omega))
theorem s4691 : all 30 9 2 (pl (pf 31 18 1 (good 500 cert))) = true :=
  all_split 29 9 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4686
  (fun k h => match k, h with
    | 0, _ => s4687
    | 1, _ => s4688
    | 2, _ => s4689
    | 3, _ => s4690
    | j+4, h => absurd h (by omega))
theorem s4698 : all 31 11 1 (pf 31 18 1 (good 500 cert)) = true :=
  all_split 30 11 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4691
  (fun k h => match k, h with
    | 0, _ => s4692
    | 1, _ => s4693
    | 2, _ => s4694
    | 3, _ => s4695
    | 4, _ => s4696
    | 5, _ => s4697
    | j+6, h => absurd h (by omega))
theorem s4705 : all 30 10 2 (pl (pf 31 17 1 (good 500 cert))) = true :=
  all_split 29 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4699
  (fun k h => match k, h with
    | 0, _ => s4700
    | 1, _ => s4701
    | 2, _ => s4702
    | 3, _ => s4703
    | 4, _ => s4704
    | j+5, h => absurd h (by omega))
theorem s4713 : all 31 12 1 (pf 31 17 1 (good 500 cert)) = true :=
  all_split 30 12 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4705
  (fun k h => match k, h with
    | 0, _ => s4706
    | 1, _ => s4707
    | 2, _ => s4708
    | 3, _ => s4709
    | 4, _ => s4710
    | 5, _ => s4711
    | 6, _ => s4712
    | j+7, h => absurd h (by omega))
theorem s4721 : all 30 11 2 (pl (pf 31 16 1 (good 500 cert))) = true :=
  all_split 29 11 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4714
  (fun k h => match k, h with
    | 0, _ => s4715
    | 1, _ => s4716
    | 2, _ => s4717
    | 3, _ => s4718
    | 4, _ => s4719
    | 5, _ => s4720
    | j+6, h => absurd h (by omega))
theorem s4730 : all 31 13 1 (pf 31 16 1 (good 500 cert)) = true :=
  all_split 30 13 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4721
  (fun k h => match k, h with
    | 0, _ => s4722
    | 1, _ => s4723
    | 2, _ => s4724
    | 3, _ => s4725
    | 4, _ => s4726
    | 5, _ => s4727
    | 6, _ => s4728
    | 7, _ => s4729
    | j+8, h => absurd h (by omega))
theorem s4739 : all 30 12 2 (pl (pf 31 15 1 (good 500 cert))) = true :=
  all_split 29 12 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4731
  (fun k h => match k, h with
    | 0, _ => s4732
    | 1, _ => s4733
    | 2, _ => s4734
    | 3, _ => s4735
    | 4, _ => s4736
    | 5, _ => s4737
    | 6, _ => s4738
    | j+7, h => absurd h (by omega))
theorem s4749 : all 31 14 1 (pf 31 15 1 (good 500 cert)) = true :=
  all_split 30 14 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4739
  (fun k h => match k, h with
    | 0, _ => s4740
    | 1, _ => s4741
    | 2, _ => s4742
    | 3, _ => s4743
    | 4, _ => s4744
    | 5, _ => s4745
    | 6, _ => s4746
    | 7, _ => s4747
    | 8, _ => s4748
    | j+9, h => absurd h (by omega))
theorem s4759 : all 30 13 2 (pl (pf 31 14 1 (good 500 cert))) = true :=
  all_split 29 13 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4750
  (fun k h => match k, h with
    | 0, _ => s4751
    | 1, _ => s4752
    | 2, _ => s4753
    | 3, _ => s4754
    | 4, _ => s4755
    | 5, _ => s4756
    | 6, _ => s4757
    | 7, _ => s4758
    | j+8, h => absurd h (by omega))
theorem s4770 : all 31 15 1 (pf 31 14 1 (good 500 cert)) = true :=
  all_split 30 15 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4759
  (fun k h => match k, h with
    | 0, _ => s4760
    | 1, _ => s4761
    | 2, _ => s4762
    | 3, _ => s4763
    | 4, _ => s4764
    | 5, _ => s4765
    | 6, _ => s4766
    | 7, _ => s4767
    | 8, _ => s4768
    | 9, _ => s4769
    | j+10, h => absurd h (by omega))
theorem s4781 : all 30 14 2 (pl (pf 31 13 1 (good 500 cert))) = true :=
  all_split 29 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4771
  (fun k h => match k, h with
    | 0, _ => s4772
    | 1, _ => s4773
    | 2, _ => s4774
    | 3, _ => s4775
    | 4, _ => s4776
    | 5, _ => s4777
    | 6, _ => s4778
    | 7, _ => s4779
    | 8, _ => s4780
    | j+9, h => absurd h (by omega))
theorem s4793 : all 31 16 1 (pf 31 13 1 (good 500 cert)) = true :=
  all_split 30 16 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4781
  (fun k h => match k, h with
    | 0, _ => s4782
    | 1, _ => s4783
    | 2, _ => s4784
    | 3, _ => s4785
    | 4, _ => s4786
    | 5, _ => s4787
    | 6, _ => s4788
    | 7, _ => s4789
    | 8, _ => s4790
    | 9, _ => s4791
    | 10, _ => s4792
    | j+11, h => absurd h (by omega))
theorem s4805 : all 30 15 2 (pl (pf 31 12 1 (good 500 cert))) = true :=
  all_split 29 15 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4794
  (fun k h => match k, h with
    | 0, _ => s4795
    | 1, _ => s4796
    | 2, _ => s4797
    | 3, _ => s4798
    | 4, _ => s4799
    | 5, _ => s4800
    | 6, _ => s4801
    | 7, _ => s4802
    | 8, _ => s4803
    | 9, _ => s4804
    | j+10, h => absurd h (by omega))
theorem s4818 : all 31 17 1 (pf 31 12 1 (good 500 cert)) = true :=
  all_split 30 17 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4805
  (fun k h => match k, h with
    | 0, _ => s4806
    | 1, _ => s4807
    | 2, _ => s4808
    | 3, _ => s4809
    | 4, _ => s4810
    | 5, _ => s4811
    | 6, _ => s4812
    | 7, _ => s4813
    | 8, _ => s4814
    | 9, _ => s4815
    | 10, _ => s4816
    | 11, _ => s4817
    | j+12, h => absurd h (by omega))
theorem s4831 : all 30 16 2 (pl (pf 31 11 1 (good 500 cert))) = true :=
  all_split 29 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4819
  (fun k h => match k, h with
    | 0, _ => s4820
    | 1, _ => s4821
    | 2, _ => s4822
    | 3, _ => s4823
    | 4, _ => s4824
    | 5, _ => s4825
    | 6, _ => s4826
    | 7, _ => s4827
    | 8, _ => s4828
    | 9, _ => s4829
    | 10, _ => s4830
    | j+11, h => absurd h (by omega))
theorem s4845 : all 31 18 1 (pf 31 11 1 (good 500 cert)) = true :=
  all_split 30 18 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4831
  (fun k h => match k, h with
    | 0, _ => s4832
    | 1, _ => s4833
    | 2, _ => s4834
    | 3, _ => s4835
    | 4, _ => s4836
    | 5, _ => s4837
    | 6, _ => s4838
    | 7, _ => s4839
    | 8, _ => s4840
    | 9, _ => s4841
    | 10, _ => s4842
    | 11, _ => s4843
    | 12, _ => s4844
    | j+13, h => absurd h (by omega))
theorem s4859 : all 30 17 2 (pl (pf 31 10 1 (good 500 cert))) = true :=
  all_split 29 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4846
  (fun k h => match k, h with
    | 0, _ => s4847
    | 1, _ => s4848
    | 2, _ => s4849
    | 3, _ => s4850
    | 4, _ => s4851
    | 5, _ => s4852
    | 6, _ => s4853
    | 7, _ => s4854
    | 8, _ => s4855
    | 9, _ => s4856
    | 10, _ => s4857
    | 11, _ => s4858
    | j+12, h => absurd h (by omega))
theorem s4874 : all 31 19 1 (pf 31 10 1 (good 500 cert)) = true :=
  all_split 30 19 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4859
  (fun k h => match k, h with
    | 0, _ => s4860
    | 1, _ => s4861
    | 2, _ => s4862
    | 3, _ => s4863
    | 4, _ => s4864
    | 5, _ => s4865
    | 6, _ => s4866
    | 7, _ => s4867
    | 8, _ => s4868
    | 9, _ => s4869
    | 10, _ => s4870
    | 11, _ => s4871
    | 12, _ => s4872
    | 13, _ => s4873
    | j+14, h => absurd h (by omega))
theorem s4889 : all 30 18 2 (pl (pf 31 9 1 (good 500 cert))) = true :=
  all_split 29 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4875
  (fun k h => match k, h with
    | 0, _ => s4876
    | 1, _ => s4877
    | 2, _ => s4878
    | 3, _ => s4879
    | 4, _ => s4880
    | 5, _ => s4881
    | 6, _ => s4882
    | 7, _ => s4883
    | 8, _ => s4884
    | 9, _ => s4885
    | 10, _ => s4886
    | 11, _ => s4887
    | 12, _ => s4888
    | j+13, h => absurd h (by omega))
theorem s4905 : all 31 20 1 (pf 31 9 1 (good 500 cert)) = true :=
  all_split 30 20 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4889
  (fun k h => match k, h with
    | 0, _ => s4890
    | 1, _ => s4891
    | 2, _ => s4892
    | 3, _ => s4893
    | 4, _ => s4894
    | 5, _ => s4895
    | 6, _ => s4896
    | 7, _ => s4897
    | 8, _ => s4898
    | 9, _ => s4899
    | 10, _ => s4900
    | 11, _ => s4901
    | 12, _ => s4902
    | 13, _ => s4903
    | 14, _ => s4904
    | j+15, h => absurd h (by omega))
theorem s4919 : all 29 17 3 (pl (pl (pf 31 8 1 (good 500 cert)))) = true :=
  all_split 28 17 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4906
  (fun k h => match k, h with
    | 0, _ => s4907
    | 1, _ => s4908
    | 2, _ => s4909
    | 3, _ => s4910
    | 4, _ => s4911
    | 5, _ => s4912
    | 6, _ => s4913
    | 7, _ => s4914
    | 8, _ => s4915
    | 9, _ => s4916
    | 10, _ => s4917
    | 11, _ => s4918
    | j+12, h => absurd h (by omega))
theorem s4934 : all 30 19 2 (pl (pf 31 8 1 (good 500 cert))) = true :=
  all_split 29 19 2 _ (by omega)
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
    | j+14, h => absurd h (by omega))
theorem s4951 : all 31 21 1 (pf 31 8 1 (good 500 cert)) = true :=
  all_split 30 21 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4934
  (fun k h => match k, h with
    | 0, _ => s4935
    | 1, _ => s4936
    | 2, _ => s4937
    | 3, _ => s4938
    | 4, _ => s4939
    | 5, _ => s4940
    | 6, _ => s4941
    | 7, _ => s4942
    | 8, _ => s4943
    | 9, _ => s4944
    | 10, _ => s4945
    | 11, _ => s4946
    | 12, _ => s4947
    | 13, _ => s4948
    | 14, _ => s4949
    | 15, _ => s4950
    | j+16, h => absurd h (by omega))
theorem s4968 : all 30 20 2 (pl (pf 31 7 1 (good 500 cert))) = true :=
  all_split 29 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s4952
  (fun k h => match k, h with
    | 0, _ => s4953
    | 1, _ => s4954
    | 2, _ => s4955
    | 3, _ => s4956
    | 4, _ => s4957
    | 5, _ => s4958
    | 6, _ => s4959
    | 7, _ => s4960
    | 8, _ => s4961
    | 9, _ => s4962
    | 10, _ => s4963
    | 11, _ => s4964
    | 12, _ => s4965
    | 13, _ => s4966
    | 14, _ => s4967
    | j+15, h => absurd h (by omega))
theorem s4986 : all 31 22 1 (pf 31 7 1 (good 500 cert)) = true :=
  all_split 30 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4968
  (fun k h => match k, h with
    | 0, _ => s4969
    | 1, _ => s4970
    | 2, _ => s4971
    | 3, _ => s4972
    | 4, _ => s4973
    | 5, _ => s4974
    | 6, _ => s4975
    | 7, _ => s4976
    | 8, _ => s4977
    | 9, _ => s4978
    | 10, _ => s4979
    | 11, _ => s4980
    | 12, _ => s4981
    | 13, _ => s4982
    | 14, _ => s4983
    | 15, _ => s4984
    | 16, _ => s4985
    | j+17, h => absurd h (by omega))
theorem s5002 : all 29 19 3 (pl (pl (pf 31 6 1 (good 500 cert)))) = true :=
  all_split 28 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s4987
  (fun k h => match k, h with
    | 0, _ => s4988
    | 1, _ => s4989
    | 2, _ => s4990
    | 3, _ => s4991
    | 4, _ => s4992
    | 5, _ => s4993
    | 6, _ => s4994
    | 7, _ => s4995
    | 8, _ => s4996
    | 9, _ => s4997
    | 10, _ => s4998
    | 11, _ => s4999
    | 12, _ => s5000
    | 13, _ => s5001
    | j+14, h => absurd h (by omega))
theorem s5019 : all 30 21 2 (pl (pf 31 6 1 (good 500 cert))) = true :=
  all_split 29 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5002
  (fun k h => match k, h with
    | 0, _ => s5003
    | 1, _ => s5004
    | 2, _ => s5005
    | 3, _ => s5006
    | 4, _ => s5007
    | 5, _ => s5008
    | 6, _ => s5009
    | 7, _ => s5010
    | 8, _ => s5011
    | 9, _ => s5012
    | 10, _ => s5013
    | 11, _ => s5014
    | 12, _ => s5015
    | 13, _ => s5016
    | 14, _ => s5017
    | 15, _ => s5018
    | j+16, h => absurd h (by omega))
theorem s5038 : all 31 23 1 (pf 31 6 1 (good 500 cert)) = true :=
  all_split 30 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5019
  (fun k h => match k, h with
    | 0, _ => s5020
    | 1, _ => s5021
    | 2, _ => s5022
    | 3, _ => s5023
    | 4, _ => s5024
    | 5, _ => s5025
    | 6, _ => s5026
    | 7, _ => s5027
    | 8, _ => s5028
    | 9, _ => s5029
    | 10, _ => s5030
    | 11, _ => s5031
    | 12, _ => s5032
    | 13, _ => s5033
    | 14, _ => s5034
    | 15, _ => s5035
    | 16, _ => s5036
    | 17, _ => s5037
    | j+18, h => absurd h (by omega))
theorem s5055 : all 29 20 3 (pl (pl (pf 31 5 1 (good 500 cert)))) = true :=
  all_split 28 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5039
  (fun k h => match k, h with
    | 0, _ => s5040
    | 1, _ => s5041
    | 2, _ => s5042
    | 3, _ => s5043
    | 4, _ => s5044
    | 5, _ => s5045
    | 6, _ => s5046
    | 7, _ => s5047
    | 8, _ => s5048
    | 9, _ => s5049
    | 10, _ => s5050
    | 11, _ => s5051
    | 12, _ => s5052
    | 13, _ => s5053
    | 14, _ => s5054
    | j+15, h => absurd h (by omega))
theorem s5073 : all 30 22 2 (pl (pf 31 5 1 (good 500 cert))) = true :=
  all_split 29 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5055
  (fun k h => match k, h with
    | 0, _ => s5056
    | 1, _ => s5057
    | 2, _ => s5058
    | 3, _ => s5059
    | 4, _ => s5060
    | 5, _ => s5061
    | 6, _ => s5062
    | 7, _ => s5063
    | 8, _ => s5064
    | 9, _ => s5065
    | 10, _ => s5066
    | 11, _ => s5067
    | 12, _ => s5068
    | 13, _ => s5069
    | 14, _ => s5070
    | 15, _ => s5071
    | 16, _ => s5072
    | j+17, h => absurd h (by omega))
theorem s5093 : all 31 24 1 (pf 31 5 1 (good 500 cert)) = true :=
  all_split 30 24 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5073
  (fun k h => match k, h with
    | 0, _ => s5074
    | 1, _ => s5075
    | 2, _ => s5076
    | 3, _ => s5077
    | 4, _ => s5078
    | 5, _ => s5079
    | 6, _ => s5080
    | 7, _ => s5081
    | 8, _ => s5082
    | 9, _ => s5083
    | 10, _ => s5084
    | 11, _ => s5085
    | 12, _ => s5086
    | 13, _ => s5087
    | 14, _ => s5088
    | 15, _ => s5089
    | 16, _ => s5090
    | 17, _ => s5091
    | 18, _ => s5092
    | j+19, h => absurd h (by omega))
theorem s5111 : all 29 21 3 (pl (pl (pf 31 4 1 (good 500 cert)))) = true :=
  all_split 28 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5094
  (fun k h => match k, h with
    | 0, _ => s5095
    | 1, _ => s5096
    | 2, _ => s5097
    | 3, _ => s5098
    | 4, _ => s5099
    | 5, _ => s5100
    | 6, _ => s5101
    | 7, _ => s5102
    | 8, _ => s5103
    | 9, _ => s5104
    | 10, _ => s5105
    | 11, _ => s5106
    | 12, _ => s5107
    | 13, _ => s5108
    | 14, _ => s5109
    | 15, _ => s5110
    | j+16, h => absurd h (by omega))
theorem s5130 : all 30 23 2 (pl (pf 31 4 1 (good 500 cert))) = true :=
  all_split 29 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5111
  (fun k h => match k, h with
    | 0, _ => s5112
    | 1, _ => s5113
    | 2, _ => s5114
    | 3, _ => s5115
    | 4, _ => s5116
    | 5, _ => s5117
    | 6, _ => s5118
    | 7, _ => s5119
    | 8, _ => s5120
    | 9, _ => s5121
    | 10, _ => s5122
    | 11, _ => s5123
    | 12, _ => s5124
    | 13, _ => s5125
    | 14, _ => s5126
    | 15, _ => s5127
    | 16, _ => s5128
    | 17, _ => s5129
    | j+18, h => absurd h (by omega))
theorem s5151 : all 31 25 1 (pf 31 4 1 (good 500 cert)) = true :=
  all_split 30 25 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5130
  (fun k h => match k, h with
    | 0, _ => s5131
    | 1, _ => s5132
    | 2, _ => s5133
    | 3, _ => s5134
    | 4, _ => s5135
    | 5, _ => s5136
    | 6, _ => s5137
    | 7, _ => s5138
    | 8, _ => s5139
    | 9, _ => s5140
    | 10, _ => s5141
    | 11, _ => s5142
    | 12, _ => s5143
    | 13, _ => s5144
    | 14, _ => s5145
    | 15, _ => s5146
    | 16, _ => s5147
    | 17, _ => s5148
    | 18, _ => s5149
    | 19, _ => s5150
    | j+20, h => absurd h (by omega))
theorem s5170 : all 28 21 4 (pl (pl (pl (pf 31 2 1 (good 500 cert))))) = true :=
  all_split 27 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s5153
  (fun k h => match k, h with
    | 0, _ => s5154
    | 1, _ => s5155
    | 2, _ => s5156
    | 3, _ => s5157
    | 4, _ => s5158
    | 5, _ => s5159
    | 6, _ => s5160
    | 7, _ => s5161
    | 8, _ => s5162
    | 9, _ => s5163
    | 10, _ => s5164
    | 11, _ => s5165
    | 12, _ => s5166
    | 13, _ => s5167
    | 14, _ => s5168
    | 15, _ => s5169
    | j+16, h => absurd h (by omega))
theorem s5189 : all 29 23 3 (pl (pl (pf 31 2 1 (good 500 cert)))) = true :=
  all_split 28 23 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5170
  (fun k h => match k, h with
    | 0, _ => s5171
    | 1, _ => s5172
    | 2, _ => s5173
    | 3, _ => s5174
    | 4, _ => s5175
    | 5, _ => s5176
    | 6, _ => s5177
    | 7, _ => s5178
    | 8, _ => s5179
    | 9, _ => s5180
    | 10, _ => s5181
    | 11, _ => s5182
    | 12, _ => s5183
    | 13, _ => s5184
    | 14, _ => s5185
    | 15, _ => s5186
    | 16, _ => s5187
    | 17, _ => s5188
    | j+18, h => absurd h (by omega))
theorem s5224 : all 29 20 2 (pf 29 3 2 (pl (pf 31 2 1 (good 500 cert)))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5208
  (fun k h => match k, h with
    | 0, _ => s5209
    | 1, _ => s5210
    | 2, _ => s5211
    | 3, _ => s5212
    | 4, _ => s5213
    | 5, _ => s5214
    | 6, _ => s5215
    | 7, _ => s5216
    | 8, _ => s5217
    | 9, _ => s5218
    | 10, _ => s5219
    | 11, _ => s5220
    | 12, _ => s5221
    | 13, _ => s5222
    | 14, _ => s5223
    | j+15, h => absurd h (by omega))
theorem s5242 : all 29 21 2 (pf 29 2 2 (pl (pf 31 2 1 (good 500 cert)))) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5225
  (fun k h => match k, h with
    | 0, _ => s5226
    | 1, _ => s5227
    | 2, _ => s5228
    | 3, _ => s5229
    | 4, _ => s5230
    | 5, _ => s5231
    | 6, _ => s5232
    | 7, _ => s5233
    | 8, _ => s5234
    | 9, _ => s5235
    | 10, _ => s5236
    | 11, _ => s5237
    | 12, _ => s5238
    | 13, _ => s5239
    | 14, _ => s5240
    | 15, _ => s5241
    | j+16, h => absurd h (by omega))
theorem s5243 : all 30 25 2 (pl (pf 31 2 1 (good 500 cert))) = true :=
  all_split 29 25 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5189
  (fun k h => match k, h with
    | 0, _ => s5190
    | 1, _ => s5191
    | 2, _ => s5192
    | 3, _ => s5193
    | 4, _ => s5194
    | 5, _ => s5195
    | 6, _ => s5196
    | 7, _ => s5197
    | 8, _ => s5198
    | 9, _ => s5199
    | 10, _ => s5200
    | 11, _ => s5201
    | 12, _ => s5202
    | 13, _ => s5203
    | 14, _ => s5204
    | 15, _ => s5205
    | 16, _ => s5206
    | 17, _ => s5207
    | 18, _ => s5224
    | 19, _ => s5242
    | j+20, h => absurd h (by omega))
theorem s5282 : all 29 21 2 (pl (pf 30 2 1 (pf 31 2 1 (good 500 cert)))) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5265
  (fun k h => match k, h with
    | 0, _ => s5266
    | 1, _ => s5267
    | 2, _ => s5268
    | 3, _ => s5269
    | 4, _ => s5270
    | 5, _ => s5271
    | 6, _ => s5272
    | 7, _ => s5273
    | 8, _ => s5274
    | 9, _ => s5275
    | 10, _ => s5276
    | 11, _ => s5277
    | 12, _ => s5278
    | 13, _ => s5279
    | 14, _ => s5280
    | 15, _ => s5281
    | j+16, h => absurd h (by omega))
theorem s5301 : all 30 23 1 (pf 30 2 1 (pf 31 2 1 (good 500 cert))) = true :=
  all_split 29 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5282
  (fun k h => match k, h with
    | 0, _ => s5283
    | 1, _ => s5284
    | 2, _ => s5285
    | 3, _ => s5286
    | 4, _ => s5287
    | 5, _ => s5288
    | 6, _ => s5289
    | 7, _ => s5290
    | 8, _ => s5291
    | 9, _ => s5292
    | 10, _ => s5293
    | 11, _ => s5294
    | 12, _ => s5295
    | 13, _ => s5296
    | 14, _ => s5297
    | 15, _ => s5298
    | 16, _ => s5299
    | 17, _ => s5300
    | j+18, h => absurd h (by omega))
theorem s5302 : all 31 27 1 (pf 31 2 1 (good 500 cert)) = true :=
  all_split 30 27 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5243
  (fun k h => match k, h with
    | 0, _ => s5244
    | 1, _ => s5245
    | 2, _ => s5246
    | 3, _ => s5247
    | 4, _ => s5248
    | 5, _ => s5249
    | 6, _ => s5250
    | 7, _ => s5251
    | 8, _ => s5252
    | 9, _ => s5253
    | 10, _ => s5254
    | 11, _ => s5255
    | 12, _ => s5256
    | 13, _ => s5257
    | 14, _ => s5258
    | 15, _ => s5259
    | 16, _ => s5260
    | 17, _ => s5261
    | 18, _ => s5262
    | 19, _ => s5263
    | 20, _ => s5264
    | 21, _ => s5301
    | j+22, h => absurd h (by omega))
theorem s5303 : all 32 31 1 (good 500 cert) = true :=
  all_split 31 31 1 _ (by omega)
  (fun h => absurd h (by decide))
  s4641
  (fun k h => match k, h with
    | 0, _ => s4642
    | 1, _ => s4643
    | 2, _ => s4645
    | 3, _ => s4647
    | 4, _ => s4651
    | 5, _ => s4656
    | 6, _ => s4665
    | 7, _ => s4674
    | 8, _ => s4685
    | 9, _ => s4698
    | 10, _ => s4713
    | 11, _ => s4730
    | 12, _ => s4749
    | 13, _ => s4770
    | 14, _ => s4793
    | 15, _ => s4818
    | 16, _ => s4845
    | 17, _ => s4874
    | 18, _ => s4905
    | 19, _ => s4951
    | 20, _ => s4986
    | 21, _ => s5038
    | 22, _ => s5093
    | 23, _ => s5151
    | 24, _ => s5152
    | 25, _ => s5302
    | j+26, h => absurd h (by omega))
theorem s5320 : all 27 20 6 (pl (pl (pl (pl (pl (pl (good 500 cert))))))) = true :=
  all_split 26 20 6 _ (by omega)
  (fun h => absurd h (by decide))
  s5304
  (fun k h => match k, h with
    | 0, _ => s5305
    | 1, _ => s5306
    | 2, _ => s5307
    | 3, _ => s5308
    | 4, _ => s5309
    | 5, _ => s5310
    | 6, _ => s5311
    | 7, _ => s5312
    | 8, _ => s5313
    | 9, _ => s5314
    | 10, _ => s5315
    | 11, _ => s5316
    | 12, _ => s5317
    | 13, _ => s5318
    | 14, _ => s5319
    | j+15, h => absurd h (by omega))
theorem s5338 : all 28 22 5 (pl (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 27 22 5 _ (by omega)
  (fun h => absurd h (by decide))
  s5320
  (fun k h => match k, h with
    | 0, _ => s5321
    | 1, _ => s5322
    | 2, _ => s5323
    | 3, _ => s5324
    | 4, _ => s5325
    | 5, _ => s5326
    | 6, _ => s5327
    | 7, _ => s5328
    | 8, _ => s5329
    | 9, _ => s5330
    | 10, _ => s5331
    | 11, _ => s5332
    | 12, _ => s5333
    | 13, _ => s5334
    | 14, _ => s5335
    | 15, _ => s5336
    | 16, _ => s5337
    | j+17, h => absurd h (by omega))
theorem s5343 : all 28 4 4 (pf 28 18 4 (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 27 4 4 _ (by omega)
  (fun _ => (of_pf s5341))
  s5342
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s5371 : all 28 18 4 (pf 28 4 4 (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 27 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s5357
  (fun k h => match k, h with
    | 0, _ => s5358
    | 1, _ => s5359
    | 2, _ => s5360
    | 3, _ => s5361
    | 4, _ => s5362
    | 5, _ => s5363
    | 6, _ => s5364
    | 7, _ => s5365
    | 8, _ => s5366
    | 9, _ => s5367
    | 10, _ => s5368
    | 11, _ => s5369
    | 12, _ => s5370
    | j+13, h => absurd h (by omega))
theorem s5389 : all 28 20 4 (pf 28 2 4 (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 27 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s5373
  (fun k h => match k, h with
    | 0, _ => s5374
    | 1, _ => s5375
    | 2, _ => s5376
    | 3, _ => s5377
    | 4, _ => s5378
    | 5, _ => s5379
    | 6, _ => s5380
    | 7, _ => s5381
    | 8, _ => s5382
    | 9, _ => s5383
    | 10, _ => s5384
    | 11, _ => s5385
    | 12, _ => s5386
    | 13, _ => s5387
    | 14, _ => s5388
    | j+15, h => absurd h (by omega))
theorem s5390 : all 29 24 4 (pl (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 24 4 _ (by omega)
  (fun h => absurd h (by decide))
  s5338
  (fun k h => match k, h with
    | 0, _ => s5339
    | 1, _ => s5340
    | 2, _ => s5343
    | 3, _ => s5344
    | 4, _ => s5345
    | 5, _ => s5346
    | 6, _ => s5347
    | 7, _ => s5348
    | 8, _ => s5349
    | 9, _ => s5350
    | 10, _ => s5351
    | 11, _ => s5352
    | 12, _ => s5353
    | 13, _ => s5354
    | 14, _ => s5355
    | 15, _ => s5356
    | 16, _ => s5371
    | 17, _ => s5372
    | 18, _ => s5389
    | j+19, h => absurd h (by omega))
theorem s5409 : all 29 20 3 (pa (.var 2) (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5393
  (fun k h => match k, h with
    | 0, _ => s5394
    | 1, _ => s5395
    | 2, _ => s5396
    | 3, _ => s5397
    | 4, _ => s5398
    | 5, _ => s5399
    | 6, _ => s5400
    | 7, _ => s5401
    | 8, _ => s5402
    | 9, _ => s5403
    | 10, _ => s5404
    | 11, _ => s5405
    | 12, _ => s5406
    | 13, _ => s5407
    | 14, _ => s5408
    | j+15, h => absurd h (by omega))
theorem s5411 : all 29 4 3 (pf 29 20 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 4 3 _ (by omega)
  (fun _ => (of_pf s5409))
  s5410
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s5415 : all 29 6 3 (pf 29 18 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5413
  (fun k h => match k, h with
    | 0, _ => s5414
    | j+1, h => absurd h (by omega))
theorem s5421 : all 29 8 3 (pf 29 16 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5417
  (fun k h => match k, h with
    | 0, _ => s5418
    | 1, _ => s5419
    | 2, _ => s5420
    | j+3, h => absurd h (by omega))
theorem s5441 : all 29 16 3 (pf 29 8 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5429
  (fun k h => match k, h with
    | 0, _ => s5430
    | 1, _ => s5431
    | 2, _ => s5432
    | 3, _ => s5433
    | 4, _ => s5434
    | 5, _ => s5435
    | 6, _ => s5436
    | 7, _ => s5437
    | 8, _ => s5438
    | 9, _ => s5439
    | 10, _ => s5440
    | j+11, h => absurd h (by omega))
theorem s5457 : all 29 18 3 (pf 29 6 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5443
  (fun k h => match k, h with
    | 0, _ => s5444
    | 1, _ => s5445
    | 2, _ => s5446
    | 3, _ => s5447
    | 4, _ => s5448
    | 5, _ => s5449
    | 6, _ => s5450
    | 7, _ => s5451
    | 8, _ => s5452
    | 9, _ => s5453
    | 10, _ => s5454
    | 11, _ => s5455
    | 12, _ => s5456
    | j+13, h => absurd h (by omega))
theorem s5473 : all 28 18 4 (pl (pf 29 4 3 (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 27 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s5459
  (fun k h => match k, h with
    | 0, _ => s5460
    | 1, _ => s5461
    | 2, _ => s5462
    | 3, _ => s5463
    | 4, _ => s5464
    | 5, _ => s5465
    | 6, _ => s5466
    | 7, _ => s5467
    | 8, _ => s5468
    | 9, _ => s5469
    | 10, _ => s5470
    | 11, _ => s5471
    | 12, _ => s5472
    | j+13, h => absurd h (by omega))
theorem s5489 : all 29 20 3 (pf 29 4 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5473
  (fun k h => match k, h with
    | 0, _ => s5474
    | 1, _ => s5475
    | 2, _ => s5476
    | 3, _ => s5477
    | 4, _ => s5478
    | 5, _ => s5479
    | 6, _ => s5480
    | 7, _ => s5481
    | 8, _ => s5482
    | 9, _ => s5483
    | 10, _ => s5484
    | 11, _ => s5485
    | 12, _ => s5486
    | 13, _ => s5487
    | 14, _ => s5488
    | j+15, h => absurd h (by omega))
theorem s5507 : all 29 21 3 (pf 29 3 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5490
  (fun k h => match k, h with
    | 0, _ => s5491
    | 1, _ => s5492
    | 2, _ => s5493
    | 3, _ => s5494
    | 4, _ => s5495
    | 5, _ => s5496
    | 6, _ => s5497
    | 7, _ => s5498
    | 8, _ => s5499
    | 9, _ => s5500
    | 10, _ => s5501
    | 11, _ => s5502
    | 12, _ => s5503
    | 13, _ => s5504
    | 14, _ => s5505
    | 15, _ => s5506
    | j+16, h => absurd h (by omega))
theorem s5524 : all 28 20 4 (pl (pf 29 2 3 (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 27 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s5508
  (fun k h => match k, h with
    | 0, _ => s5509
    | 1, _ => s5510
    | 2, _ => s5511
    | 3, _ => s5512
    | 4, _ => s5513
    | 5, _ => s5514
    | 6, _ => s5515
    | 7, _ => s5516
    | 8, _ => s5517
    | 9, _ => s5518
    | 10, _ => s5519
    | 11, _ => s5520
    | 12, _ => s5521
    | 13, _ => s5522
    | 14, _ => s5523
    | j+15, h => absurd h (by omega))
theorem s5542 : all 29 22 3 (pf 29 2 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 28 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5524
  (fun k h => match k, h with
    | 0, _ => s5525
    | 1, _ => s5526
    | 2, _ => s5527
    | 3, _ => s5528
    | 4, _ => s5529
    | 5, _ => s5530
    | 6, _ => s5531
    | 7, _ => s5532
    | 8, _ => s5533
    | 9, _ => s5534
    | 10, _ => s5535
    | 11, _ => s5536
    | 12, _ => s5537
    | 13, _ => s5538
    | 14, _ => s5539
    | 15, _ => s5540
    | 16, _ => s5541
    | j+17, h => absurd h (by omega))
theorem s5543 : all 30 26 3 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 29 26 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5390
  (fun k h => match k, h with
    | 0, _ => s5391
    | 1, _ => s5392
    | 2, _ => s5411
    | 3, _ => s5412
    | 4, _ => s5415
    | 5, _ => s5416
    | 6, _ => s5421
    | 7, _ => s5422
    | 8, _ => s5423
    | 9, _ => s5424
    | 10, _ => s5425
    | 11, _ => s5426
    | 12, _ => s5427
    | 13, _ => s5428
    | 14, _ => s5441
    | 15, _ => s5442
    | 16, _ => s5457
    | 17, _ => s5458
    | 18, _ => s5489
    | 19, _ => s5507
    | 20, _ => s5542
    | j+21, h => absurd h (by omega))
theorem s5547 : all 30 4 2 (pf 30 22 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5546
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s5549 : all 30 5 2 (pf 30 21 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5548
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s5566 : all 30 20 2 (pa (.lam (.var 2)) (pl (pl (good 500 cert)))) = true :=
  all_split 29 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5550
  (fun k h => match k, h with
    | 0, _ => s5551
    | 1, _ => s5552
    | 2, _ => s5553
    | 3, _ => s5554
    | 4, _ => s5555
    | 5, _ => s5556
    | 6, _ => s5557
    | 7, _ => s5558
    | 8, _ => s5559
    | 9, _ => s5560
    | 10, _ => s5561
    | 11, _ => s5562
    | 12, _ => s5563
    | 13, _ => s5564
    | 14, _ => s5565
    | j+15, h => absurd h (by omega))
theorem s5568 : all 29 4 3 (pl (pf 30 20 2 (pl (pl (good 500 cert))))) = true :=
  all_split 28 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s5566)))
  s5567
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s5570 : all 30 6 2 (pf 30 20 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5568
  (fun k h => match k, h with
    | 0, _ => s5569
    | j+1, h => absurd h (by omega))
theorem s5574 : all 30 7 2 (pf 30 19 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 7 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5571
  (fun k h => match k, h with
    | 0, _ => s5572
    | 1, _ => s5573
    | j+2, h => absurd h (by omega))
theorem s5579 : all 30 8 2 (pf 30 18 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5575
  (fun k h => match k, h with
    | 0, _ => s5576
    | 1, _ => s5577
    | 2, _ => s5578
    | j+3, h => absurd h (by omega))
theorem s5585 : all 30 9 2 (pf 30 17 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 9 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5580
  (fun k h => match k, h with
    | 0, _ => s5581
    | 1, _ => s5582
    | 2, _ => s5583
    | 3, _ => s5584
    | j+4, h => absurd h (by omega))
theorem s5592 : all 30 10 2 (pf 30 16 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5586
  (fun k h => match k, h with
    | 0, _ => s5587
    | 1, _ => s5588
    | 2, _ => s5589
    | 3, _ => s5590
    | 4, _ => s5591
    | j+5, h => absurd h (by omega))
theorem s5600 : all 30 11 2 (pf 30 15 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 11 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5593
  (fun k h => match k, h with
    | 0, _ => s5594
    | 1, _ => s5595
    | 2, _ => s5596
    | 3, _ => s5597
    | 4, _ => s5598
    | 5, _ => s5599
    | j+6, h => absurd h (by omega))
theorem s5609 : all 30 12 2 (pf 30 14 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 12 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5601
  (fun k h => match k, h with
    | 0, _ => s5602
    | 1, _ => s5603
    | 2, _ => s5604
    | 3, _ => s5605
    | 4, _ => s5606
    | 5, _ => s5607
    | 6, _ => s5608
    | j+7, h => absurd h (by omega))
theorem s5619 : all 30 13 2 (pf 30 13 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 13 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5610
  (fun k h => match k, h with
    | 0, _ => s5611
    | 1, _ => s5612
    | 2, _ => s5613
    | 3, _ => s5614
    | 4, _ => s5615
    | 5, _ => s5616
    | 6, _ => s5617
    | 7, _ => s5618
    | j+8, h => absurd h (by omega))
theorem s5630 : all 30 14 2 (pf 30 12 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5620
  (fun k h => match k, h with
    | 0, _ => s5621
    | 1, _ => s5622
    | 2, _ => s5623
    | 3, _ => s5624
    | 4, _ => s5625
    | 5, _ => s5626
    | 6, _ => s5627
    | 7, _ => s5628
    | 8, _ => s5629
    | j+9, h => absurd h (by omega))
theorem s5642 : all 30 15 2 (pf 30 11 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 15 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5631
  (fun k h => match k, h with
    | 0, _ => s5632
    | 1, _ => s5633
    | 2, _ => s5634
    | 3, _ => s5635
    | 4, _ => s5636
    | 5, _ => s5637
    | 6, _ => s5638
    | 7, _ => s5639
    | 8, _ => s5640
    | 9, _ => s5641
    | j+10, h => absurd h (by omega))
theorem s5655 : all 30 16 2 (pf 30 10 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5643
  (fun k h => match k, h with
    | 0, _ => s5644
    | 1, _ => s5645
    | 2, _ => s5646
    | 3, _ => s5647
    | 4, _ => s5648
    | 5, _ => s5649
    | 6, _ => s5650
    | 7, _ => s5651
    | 8, _ => s5652
    | 9, _ => s5653
    | 10, _ => s5654
    | j+11, h => absurd h (by omega))
theorem s5669 : all 30 17 2 (pf 30 9 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5656
  (fun k h => match k, h with
    | 0, _ => s5657
    | 1, _ => s5658
    | 2, _ => s5659
    | 3, _ => s5660
    | 4, _ => s5661
    | 5, _ => s5662
    | 6, _ => s5663
    | 7, _ => s5664
    | 8, _ => s5665
    | 9, _ => s5666
    | 10, _ => s5667
    | 11, _ => s5668
    | j+12, h => absurd h (by omega))
theorem s5684 : all 30 18 2 (pf 30 8 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5670
  (fun k h => match k, h with
    | 0, _ => s5671
    | 1, _ => s5672
    | 2, _ => s5673
    | 3, _ => s5674
    | 4, _ => s5675
    | 5, _ => s5676
    | 6, _ => s5677
    | 7, _ => s5678
    | 8, _ => s5679
    | 9, _ => s5680
    | 10, _ => s5681
    | 11, _ => s5682
    | 12, _ => s5683
    | j+13, h => absurd h (by omega))
theorem s5700 : all 30 19 2 (pf 30 7 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5685
  (fun k h => match k, h with
    | 0, _ => s5686
    | 1, _ => s5687
    | 2, _ => s5688
    | 3, _ => s5689
    | 4, _ => s5690
    | 5, _ => s5691
    | 6, _ => s5692
    | 7, _ => s5693
    | 8, _ => s5694
    | 9, _ => s5695
    | 10, _ => s5696
    | 11, _ => s5697
    | 12, _ => s5698
    | 13, _ => s5699
    | j+14, h => absurd h (by omega))
theorem s5715 : all 29 18 3 (pl (pf 30 6 2 (pl (pl (good 500 cert))))) = true :=
  all_split 28 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5701
  (fun k h => match k, h with
    | 0, _ => s5702
    | 1, _ => s5703
    | 2, _ => s5704
    | 3, _ => s5705
    | 4, _ => s5706
    | 5, _ => s5707
    | 6, _ => s5708
    | 7, _ => s5709
    | 8, _ => s5710
    | 9, _ => s5711
    | 10, _ => s5712
    | 11, _ => s5713
    | 12, _ => s5714
    | j+13, h => absurd h (by omega))
theorem s5731 : all 30 20 2 (pf 30 6 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5715
  (fun k h => match k, h with
    | 0, _ => s5716
    | 1, _ => s5717
    | 2, _ => s5718
    | 3, _ => s5719
    | 4, _ => s5720
    | 5, _ => s5721
    | 6, _ => s5722
    | 7, _ => s5723
    | 8, _ => s5724
    | 9, _ => s5725
    | 10, _ => s5726
    | 11, _ => s5727
    | 12, _ => s5728
    | 13, _ => s5729
    | 14, _ => s5730
    | j+15, h => absurd h (by omega))
theorem s5749 : all 30 21 2 (pf 30 5 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5732
  (fun k h => match k, h with
    | 0, _ => s5733
    | 1, _ => s5734
    | 2, _ => s5735
    | 3, _ => s5736
    | 4, _ => s5737
    | 5, _ => s5738
    | 6, _ => s5739
    | 7, _ => s5740
    | 8, _ => s5741
    | 9, _ => s5742
    | 10, _ => s5743
    | 11, _ => s5744
    | 12, _ => s5745
    | 13, _ => s5746
    | 14, _ => s5747
    | 15, _ => s5748
    | j+16, h => absurd h (by omega))
theorem s5766 : all 29 20 3 (pl (pf 30 4 2 (pl (pl (good 500 cert))))) = true :=
  all_split 28 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5750
  (fun k h => match k, h with
    | 0, _ => s5751
    | 1, _ => s5752
    | 2, _ => s5753
    | 3, _ => s5754
    | 4, _ => s5755
    | 5, _ => s5756
    | 6, _ => s5757
    | 7, _ => s5758
    | 8, _ => s5759
    | 9, _ => s5760
    | 10, _ => s5761
    | 11, _ => s5762
    | 12, _ => s5763
    | 13, _ => s5764
    | 14, _ => s5765
    | j+15, h => absurd h (by omega))
theorem s5784 : all 30 22 2 (pf 30 4 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5766
  (fun k h => match k, h with
    | 0, _ => s5767
    | 1, _ => s5768
    | 2, _ => s5769
    | 3, _ => s5770
    | 4, _ => s5771
    | 5, _ => s5772
    | 6, _ => s5773
    | 7, _ => s5774
    | 8, _ => s5775
    | 9, _ => s5776
    | 10, _ => s5777
    | 11, _ => s5778
    | 12, _ => s5779
    | 13, _ => s5780
    | 14, _ => s5781
    | 15, _ => s5782
    | 16, _ => s5783
    | j+17, h => absurd h (by omega))
theorem s5802 : all 29 21 3 (pl (pf 30 3 2 (pl (pl (good 500 cert))))) = true :=
  all_split 28 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5785
  (fun k h => match k, h with
    | 0, _ => s5786
    | 1, _ => s5787
    | 2, _ => s5788
    | 3, _ => s5789
    | 4, _ => s5790
    | 5, _ => s5791
    | 6, _ => s5792
    | 7, _ => s5793
    | 8, _ => s5794
    | 9, _ => s5795
    | 10, _ => s5796
    | 11, _ => s5797
    | 12, _ => s5798
    | 13, _ => s5799
    | 14, _ => s5800
    | 15, _ => s5801
    | j+16, h => absurd h (by omega))
theorem s5821 : all 30 23 2 (pf 30 3 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5802
  (fun k h => match k, h with
    | 0, _ => s5803
    | 1, _ => s5804
    | 2, _ => s5805
    | 3, _ => s5806
    | 4, _ => s5807
    | 5, _ => s5808
    | 6, _ => s5809
    | 7, _ => s5810
    | 8, _ => s5811
    | 9, _ => s5812
    | 10, _ => s5813
    | 11, _ => s5814
    | 12, _ => s5815
    | 13, _ => s5816
    | 14, _ => s5817
    | 15, _ => s5818
    | 16, _ => s5819
    | 17, _ => s5820
    | j+18, h => absurd h (by omega))
theorem s5838 : all 28 20 4 (pl (pl (pf 30 2 2 (pl (pl (good 500 cert)))))) = true :=
  all_split 27 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s5822
  (fun k h => match k, h with
    | 0, _ => s5823
    | 1, _ => s5824
    | 2, _ => s5825
    | 3, _ => s5826
    | 4, _ => s5827
    | 5, _ => s5828
    | 6, _ => s5829
    | 7, _ => s5830
    | 8, _ => s5831
    | 9, _ => s5832
    | 10, _ => s5833
    | 11, _ => s5834
    | 12, _ => s5835
    | 13, _ => s5836
    | 14, _ => s5837
    | j+15, h => absurd h (by omega))
theorem s5856 : all 29 22 3 (pl (pf 30 2 2 (pl (pl (good 500 cert))))) = true :=
  all_split 28 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s5838
  (fun k h => match k, h with
    | 0, _ => s5839
    | 1, _ => s5840
    | 2, _ => s5841
    | 3, _ => s5842
    | 4, _ => s5843
    | 5, _ => s5844
    | 6, _ => s5845
    | 7, _ => s5846
    | 8, _ => s5847
    | 9, _ => s5848
    | 10, _ => s5849
    | 11, _ => s5850
    | 12, _ => s5851
    | 13, _ => s5852
    | 14, _ => s5853
    | 15, _ => s5854
    | 16, _ => s5855
    | j+17, h => absurd h (by omega))
theorem s5891 : all 29 20 2 (pf 29 2 2 (pf 30 2 2 (pl (pl (good 500 cert))))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5875
  (fun k h => match k, h with
    | 0, _ => s5876
    | 1, _ => s5877
    | 2, _ => s5878
    | 3, _ => s5879
    | 4, _ => s5880
    | 5, _ => s5881
    | 6, _ => s5882
    | 7, _ => s5883
    | 8, _ => s5884
    | 9, _ => s5885
    | 10, _ => s5886
    | 11, _ => s5887
    | 12, _ => s5888
    | 13, _ => s5889
    | 14, _ => s5890
    | j+15, h => absurd h (by omega))
theorem s5892 : all 30 24 2 (pf 30 2 2 (pl (pl (good 500 cert)))) = true :=
  all_split 29 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5856
  (fun k h => match k, h with
    | 0, _ => s5857
    | 1, _ => s5858
    | 2, _ => s5859
    | 3, _ => s5860
    | 4, _ => s5861
    | 5, _ => s5862
    | 6, _ => s5863
    | 7, _ => s5864
    | 8, _ => s5865
    | 9, _ => s5866
    | 10, _ => s5867
    | 11, _ => s5868
    | 12, _ => s5869
    | 13, _ => s5870
    | 14, _ => s5871
    | 15, _ => s5872
    | 16, _ => s5873
    | 17, _ => s5874
    | 18, _ => s5891
    | j+19, h => absurd h (by omega))
theorem s5893 : all 31 28 2 (pl (pl (good 500 cert))) = true :=
  all_split 30 28 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5543
  (fun k h => match k, h with
    | 0, _ => s5544
    | 1, _ => s5545
    | 2, _ => s5547
    | 3, _ => s5549
    | 4, _ => s5570
    | 5, _ => s5574
    | 6, _ => s5579
    | 7, _ => s5585
    | 8, _ => s5592
    | 9, _ => s5600
    | 10, _ => s5609
    | 11, _ => s5619
    | 12, _ => s5630
    | 13, _ => s5642
    | 14, _ => s5655
    | 15, _ => s5669
    | 16, _ => s5684
    | 17, _ => s5700
    | 18, _ => s5731
    | 19, _ => s5749
    | 20, _ => s5784
    | 21, _ => s5821
    | 22, _ => s5892
    | j+23, h => absurd h (by omega))
theorem s5897 : all 31 4 1 (pf 31 24 1 (pl (good 500 cert))) = true :=
  all_split 30 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5896
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s5899 : all 31 5 1 (pf 31 23 1 (pl (good 500 cert))) = true :=
  all_split 30 5 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5898
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s5901 : all 30 4 2 (pl (pf 31 22 1 (pl (good 500 cert)))) = true :=
  all_split 29 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5900
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s5903 : all 31 6 1 (pf 31 22 1 (pl (good 500 cert))) = true :=
  all_split 30 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5901
  (fun k h => match k, h with
    | 0, _ => s5902
    | j+1, h => absurd h (by omega))
theorem s5907 : all 29 4 3 (pl (pl (pf 31 20 1 (pl (good 500 cert))))) = true :=
  all_split 28 4 3 _ (by omega)
  (fun _ => (of_pl (of_pl (of_pf s5905))))
  s5906
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s5909 : all 30 6 2 (pl (pf 31 20 1 (pl (good 500 cert)))) = true :=
  all_split 29 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5907
  (fun k h => match k, h with
    | 0, _ => s5908
    | j+1, h => absurd h (by omega))
theorem s5913 : all 31 8 1 (pf 31 20 1 (pl (good 500 cert))) = true :=
  all_split 30 8 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5909
  (fun k h => match k, h with
    | 0, _ => s5910
    | 1, _ => s5911
    | 2, _ => s5912
    | j+3, h => absurd h (by omega))
theorem s5919 : all 31 9 1 (pf 31 19 1 (pl (good 500 cert))) = true :=
  all_split 30 9 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5914
  (fun k h => match k, h with
    | 0, _ => s5915
    | 1, _ => s5916
    | 2, _ => s5917
    | 3, _ => s5918
    | j+4, h => absurd h (by omega))
theorem s5924 : all 30 8 2 (pl (pf 31 18 1 (pl (good 500 cert)))) = true :=
  all_split 29 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5920
  (fun k h => match k, h with
    | 0, _ => s5921
    | 1, _ => s5922
    | 2, _ => s5923
    | j+3, h => absurd h (by omega))
theorem s5930 : all 31 10 1 (pf 31 18 1 (pl (good 500 cert))) = true :=
  all_split 30 10 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5924
  (fun k h => match k, h with
    | 0, _ => s5925
    | 1, _ => s5926
    | 2, _ => s5927
    | 3, _ => s5928
    | 4, _ => s5929
    | j+5, h => absurd h (by omega))
theorem s5938 : all 31 11 1 (pf 31 17 1 (pl (good 500 cert))) = true :=
  all_split 30 11 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5931
  (fun k h => match k, h with
    | 0, _ => s5932
    | 1, _ => s5933
    | 2, _ => s5934
    | 3, _ => s5935
    | 4, _ => s5936
    | 5, _ => s5937
    | j+6, h => absurd h (by omega))
theorem s5945 : all 30 10 2 (pl (pf 31 16 1 (pl (good 500 cert)))) = true :=
  all_split 29 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5939
  (fun k h => match k, h with
    | 0, _ => s5940
    | 1, _ => s5941
    | 2, _ => s5942
    | 3, _ => s5943
    | 4, _ => s5944
    | j+5, h => absurd h (by omega))
theorem s5953 : all 31 12 1 (pf 31 16 1 (pl (good 500 cert))) = true :=
  all_split 30 12 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5945
  (fun k h => match k, h with
    | 0, _ => s5946
    | 1, _ => s5947
    | 2, _ => s5948
    | 3, _ => s5949
    | 4, _ => s5950
    | 5, _ => s5951
    | 6, _ => s5952
    | j+7, h => absurd h (by omega))
theorem s5963 : all 31 13 1 (pf 31 15 1 (pl (good 500 cert))) = true :=
  all_split 30 13 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5954
  (fun k h => match k, h with
    | 0, _ => s5955
    | 1, _ => s5956
    | 2, _ => s5957
    | 3, _ => s5958
    | 4, _ => s5959
    | 5, _ => s5960
    | 6, _ => s5961
    | 7, _ => s5962
    | j+8, h => absurd h (by omega))
theorem s5974 : all 31 14 1 (pf 31 14 1 (pl (good 500 cert))) = true :=
  all_split 30 14 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5964
  (fun k h => match k, h with
    | 0, _ => s5965
    | 1, _ => s5966
    | 2, _ => s5967
    | 3, _ => s5968
    | 4, _ => s5969
    | 5, _ => s5970
    | 6, _ => s5971
    | 7, _ => s5972
    | 8, _ => s5973
    | j+9, h => absurd h (by omega))
theorem s5986 : all 31 15 1 (pf 31 13 1 (pl (good 500 cert))) = true :=
  all_split 30 15 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5975
  (fun k h => match k, h with
    | 0, _ => s5976
    | 1, _ => s5977
    | 2, _ => s5978
    | 3, _ => s5979
    | 4, _ => s5980
    | 5, _ => s5981
    | 6, _ => s5982
    | 7, _ => s5983
    | 8, _ => s5984
    | 9, _ => s5985
    | j+10, h => absurd h (by omega))
theorem s5997 : all 30 14 2 (pl (pf 31 12 1 (pl (good 500 cert)))) = true :=
  all_split 29 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s5987
  (fun k h => match k, h with
    | 0, _ => s5988
    | 1, _ => s5989
    | 2, _ => s5990
    | 3, _ => s5991
    | 4, _ => s5992
    | 5, _ => s5993
    | 6, _ => s5994
    | 7, _ => s5995
    | 8, _ => s5996
    | j+9, h => absurd h (by omega))
theorem s6009 : all 31 16 1 (pf 31 12 1 (pl (good 500 cert))) = true :=
  all_split 30 16 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5997
  (fun k h => match k, h with
    | 0, _ => s5998
    | 1, _ => s5999
    | 2, _ => s6000
    | 3, _ => s6001
    | 4, _ => s6002
    | 5, _ => s6003
    | 6, _ => s6004
    | 7, _ => s6005
    | 8, _ => s6006
    | 9, _ => s6007
    | 10, _ => s6008
    | j+11, h => absurd h (by omega))
theorem s6023 : all 31 17 1 (pf 31 11 1 (pl (good 500 cert))) = true :=
  all_split 30 17 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6010
  (fun k h => match k, h with
    | 0, _ => s6011
    | 1, _ => s6012
    | 2, _ => s6013
    | 3, _ => s6014
    | 4, _ => s6015
    | 5, _ => s6016
    | 6, _ => s6017
    | 7, _ => s6018
    | 8, _ => s6019
    | 9, _ => s6020
    | 10, _ => s6021
    | 11, _ => s6022
    | j+12, h => absurd h (by omega))
theorem s6036 : all 30 16 2 (pl (pf 31 10 1 (pl (good 500 cert)))) = true :=
  all_split 29 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s6024
  (fun k h => match k, h with
    | 0, _ => s6025
    | 1, _ => s6026
    | 2, _ => s6027
    | 3, _ => s6028
    | 4, _ => s6029
    | 5, _ => s6030
    | 6, _ => s6031
    | 7, _ => s6032
    | 8, _ => s6033
    | 9, _ => s6034
    | 10, _ => s6035
    | j+11, h => absurd h (by omega))
theorem s6050 : all 31 18 1 (pf 31 10 1 (pl (good 500 cert))) = true :=
  all_split 30 18 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6036
  (fun k h => match k, h with
    | 0, _ => s6037
    | 1, _ => s6038
    | 2, _ => s6039
    | 3, _ => s6040
    | 4, _ => s6041
    | 5, _ => s6042
    | 6, _ => s6043
    | 7, _ => s6044
    | 8, _ => s6045
    | 9, _ => s6046
    | 10, _ => s6047
    | 11, _ => s6048
    | 12, _ => s6049
    | j+13, h => absurd h (by omega))
theorem s6066 : all 31 19 1 (pf 31 9 1 (pl (good 500 cert))) = true :=
  all_split 30 19 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6051
  (fun k h => match k, h with
    | 0, _ => s6052
    | 1, _ => s6053
    | 2, _ => s6054
    | 3, _ => s6055
    | 4, _ => s6056
    | 5, _ => s6057
    | 6, _ => s6058
    | 7, _ => s6059
    | 8, _ => s6060
    | 9, _ => s6061
    | 10, _ => s6062
    | 11, _ => s6063
    | 12, _ => s6064
    | 13, _ => s6065
    | j+14, h => absurd h (by omega))
theorem s6081 : all 30 18 2 (pl (pf 31 8 1 (pl (good 500 cert)))) = true :=
  all_split 29 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s6067
  (fun k h => match k, h with
    | 0, _ => s6068
    | 1, _ => s6069
    | 2, _ => s6070
    | 3, _ => s6071
    | 4, _ => s6072
    | 5, _ => s6073
    | 6, _ => s6074
    | 7, _ => s6075
    | 8, _ => s6076
    | 9, _ => s6077
    | 10, _ => s6078
    | 11, _ => s6079
    | 12, _ => s6080
    | j+13, h => absurd h (by omega))
theorem s6097 : all 31 20 1 (pf 31 8 1 (pl (good 500 cert))) = true :=
  all_split 30 20 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6081
  (fun k h => match k, h with
    | 0, _ => s6082
    | 1, _ => s6083
    | 2, _ => s6084
    | 3, _ => s6085
    | 4, _ => s6086
    | 5, _ => s6087
    | 6, _ => s6088
    | 7, _ => s6089
    | 8, _ => s6090
    | 9, _ => s6091
    | 10, _ => s6092
    | 11, _ => s6093
    | 12, _ => s6094
    | 13, _ => s6095
    | 14, _ => s6096
    | j+15, h => absurd h (by omega))
theorem s6115 : all 30 20 2 (pl (pf 31 6 1 (pl (good 500 cert)))) = true :=
  all_split 29 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s6099
  (fun k h => match k, h with
    | 0, _ => s6100
    | 1, _ => s6101
    | 2, _ => s6102
    | 3, _ => s6103
    | 4, _ => s6104
    | 5, _ => s6105
    | 6, _ => s6106
    | 7, _ => s6107
    | 8, _ => s6108
    | 9, _ => s6109
    | 10, _ => s6110
    | 11, _ => s6111
    | 12, _ => s6112
    | 13, _ => s6113
    | 14, _ => s6114
    | j+15, h => absurd h (by omega))
theorem s6133 : all 31 22 1 (pf 31 6 1 (pl (good 500 cert))) = true :=
  all_split 30 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6115
  (fun k h => match k, h with
    | 0, _ => s6116
    | 1, _ => s6117
    | 2, _ => s6118
    | 3, _ => s6119
    | 4, _ => s6120
    | 5, _ => s6121
    | 6, _ => s6122
    | 7, _ => s6123
    | 8, _ => s6124
    | 9, _ => s6125
    | 10, _ => s6126
    | 11, _ => s6127
    | 12, _ => s6128
    | 13, _ => s6129
    | 14, _ => s6130
    | 15, _ => s6131
    | 16, _ => s6132
    | j+17, h => absurd h (by omega))
theorem s6151 : all 30 21 2 (pl (pf 31 5 1 (pl (good 500 cert)))) = true :=
  all_split 29 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s6134
  (fun k h => match k, h with
    | 0, _ => s6135
    | 1, _ => s6136
    | 2, _ => s6137
    | 3, _ => s6138
    | 4, _ => s6139
    | 5, _ => s6140
    | 6, _ => s6141
    | 7, _ => s6142
    | 8, _ => s6143
    | 9, _ => s6144
    | 10, _ => s6145
    | 11, _ => s6146
    | 12, _ => s6147
    | 13, _ => s6148
    | 14, _ => s6149
    | 15, _ => s6150
    | j+16, h => absurd h (by omega))
theorem s6170 : all 31 23 1 (pf 31 5 1 (pl (good 500 cert))) = true :=
  all_split 30 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6151
  (fun k h => match k, h with
    | 0, _ => s6152
    | 1, _ => s6153
    | 2, _ => s6154
    | 3, _ => s6155
    | 4, _ => s6156
    | 5, _ => s6157
    | 6, _ => s6158
    | 7, _ => s6159
    | 8, _ => s6160
    | 9, _ => s6161
    | 10, _ => s6162
    | 11, _ => s6163
    | 12, _ => s6164
    | 13, _ => s6165
    | 14, _ => s6166
    | 15, _ => s6167
    | 16, _ => s6168
    | 17, _ => s6169
    | j+18, h => absurd h (by omega))
theorem s6187 : all 29 20 3 (pl (pl (pf 31 4 1 (pl (good 500 cert))))) = true :=
  all_split 28 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6171
  (fun k h => match k, h with
    | 0, _ => s6172
    | 1, _ => s6173
    | 2, _ => s6174
    | 3, _ => s6175
    | 4, _ => s6176
    | 5, _ => s6177
    | 6, _ => s6178
    | 7, _ => s6179
    | 8, _ => s6180
    | 9, _ => s6181
    | 10, _ => s6182
    | 11, _ => s6183
    | 12, _ => s6184
    | 13, _ => s6185
    | 14, _ => s6186
    | j+15, h => absurd h (by omega))
theorem s6205 : all 30 22 2 (pl (pf 31 4 1 (pl (good 500 cert)))) = true :=
  all_split 29 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s6187
  (fun k h => match k, h with
    | 0, _ => s6188
    | 1, _ => s6189
    | 2, _ => s6190
    | 3, _ => s6191
    | 4, _ => s6192
    | 5, _ => s6193
    | 6, _ => s6194
    | 7, _ => s6195
    | 8, _ => s6196
    | 9, _ => s6197
    | 10, _ => s6198
    | 11, _ => s6199
    | 12, _ => s6200
    | 13, _ => s6201
    | 14, _ => s6202
    | 15, _ => s6203
    | 16, _ => s6204
    | j+17, h => absurd h (by omega))
theorem s6225 : all 31 24 1 (pf 31 4 1 (pl (good 500 cert))) = true :=
  all_split 30 24 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6205
  (fun k h => match k, h with
    | 0, _ => s6206
    | 1, _ => s6207
    | 2, _ => s6208
    | 3, _ => s6209
    | 4, _ => s6210
    | 5, _ => s6211
    | 6, _ => s6212
    | 7, _ => s6213
    | 8, _ => s6214
    | 9, _ => s6215
    | 10, _ => s6216
    | 11, _ => s6217
    | 12, _ => s6218
    | 13, _ => s6219
    | 14, _ => s6220
    | 15, _ => s6221
    | 16, _ => s6222
    | 17, _ => s6223
    | 18, _ => s6224
    | j+19, h => absurd h (by omega))
theorem s6243 : all 28 20 4 (pl (pl (pl (pf 31 2 1 (pl (good 500 cert)))))) = true :=
  all_split 27 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s6227
  (fun k h => match k, h with
    | 0, _ => s6228
    | 1, _ => s6229
    | 2, _ => s6230
    | 3, _ => s6231
    | 4, _ => s6232
    | 5, _ => s6233
    | 6, _ => s6234
    | 7, _ => s6235
    | 8, _ => s6236
    | 9, _ => s6237
    | 10, _ => s6238
    | 11, _ => s6239
    | 12, _ => s6240
    | 13, _ => s6241
    | 14, _ => s6242
    | j+15, h => absurd h (by omega))
theorem s6261 : all 29 22 3 (pl (pl (pf 31 2 1 (pl (good 500 cert))))) = true :=
  all_split 28 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6243
  (fun k h => match k, h with
    | 0, _ => s6244
    | 1, _ => s6245
    | 2, _ => s6246
    | 3, _ => s6247
    | 4, _ => s6248
    | 5, _ => s6249
    | 6, _ => s6250
    | 7, _ => s6251
    | 8, _ => s6252
    | 9, _ => s6253
    | 10, _ => s6254
    | 11, _ => s6255
    | 12, _ => s6256
    | 13, _ => s6257
    | 14, _ => s6258
    | 15, _ => s6259
    | 16, _ => s6260
    | j+17, h => absurd h (by omega))
theorem s6296 : all 29 20 2 (pf 29 2 2 (pl (pf 31 2 1 (pl (good 500 cert))))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s6280
  (fun k h => match k, h with
    | 0, _ => s6281
    | 1, _ => s6282
    | 2, _ => s6283
    | 3, _ => s6284
    | 4, _ => s6285
    | 5, _ => s6286
    | 6, _ => s6287
    | 7, _ => s6288
    | 8, _ => s6289
    | 9, _ => s6290
    | 10, _ => s6291
    | 11, _ => s6292
    | 12, _ => s6293
    | 13, _ => s6294
    | 14, _ => s6295
    | j+15, h => absurd h (by omega))
theorem s6297 : all 30 24 2 (pl (pf 31 2 1 (pl (good 500 cert)))) = true :=
  all_split 29 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s6261
  (fun k h => match k, h with
    | 0, _ => s6262
    | 1, _ => s6263
    | 2, _ => s6264
    | 3, _ => s6265
    | 4, _ => s6266
    | 5, _ => s6267
    | 6, _ => s6268
    | 7, _ => s6269
    | 8, _ => s6270
    | 9, _ => s6271
    | 10, _ => s6272
    | 11, _ => s6273
    | 12, _ => s6274
    | 13, _ => s6275
    | 14, _ => s6276
    | 15, _ => s6277
    | 16, _ => s6278
    | 17, _ => s6279
    | 18, _ => s6296
    | j+19, h => absurd h (by omega))
theorem s6334 : all 29 20 2 (pl (pf 30 2 1 (pf 31 2 1 (pl (good 500 cert))))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s6318
  (fun k h => match k, h with
    | 0, _ => s6319
    | 1, _ => s6320
    | 2, _ => s6321
    | 3, _ => s6322
    | 4, _ => s6323
    | 5, _ => s6324
    | 6, _ => s6325
    | 7, _ => s6326
    | 8, _ => s6327
    | 9, _ => s6328
    | 10, _ => s6329
    | 11, _ => s6330
    | 12, _ => s6331
    | 13, _ => s6332
    | 14, _ => s6333
    | j+15, h => absurd h (by omega))
theorem s6352 : all 30 22 1 (pf 30 2 1 (pf 31 2 1 (pl (good 500 cert)))) = true :=
  all_split 29 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6334
  (fun k h => match k, h with
    | 0, _ => s6335
    | 1, _ => s6336
    | 2, _ => s6337
    | 3, _ => s6338
    | 4, _ => s6339
    | 5, _ => s6340
    | 6, _ => s6341
    | 7, _ => s6342
    | 8, _ => s6343
    | 9, _ => s6344
    | 10, _ => s6345
    | 11, _ => s6346
    | 12, _ => s6347
    | 13, _ => s6348
    | 14, _ => s6349
    | 15, _ => s6350
    | 16, _ => s6351
    | j+17, h => absurd h (by omega))
theorem s6353 : all 31 26 1 (pf 31 2 1 (pl (good 500 cert))) = true :=
  all_split 30 26 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6297
  (fun k h => match k, h with
    | 0, _ => s6298
    | 1, _ => s6299
    | 2, _ => s6300
    | 3, _ => s6301
    | 4, _ => s6302
    | 5, _ => s6303
    | 6, _ => s6304
    | 7, _ => s6305
    | 8, _ => s6306
    | 9, _ => s6307
    | 10, _ => s6308
    | 11, _ => s6309
    | 12, _ => s6310
    | 13, _ => s6311
    | 14, _ => s6312
    | 15, _ => s6313
    | 16, _ => s6314
    | 17, _ => s6315
    | 18, _ => s6316
    | 19, _ => s6317
    | 20, _ => s6352
    | j+21, h => absurd h (by omega))
theorem s6354 : all 32 30 1 (pl (good 500 cert)) = true :=
  all_split 31 30 1 _ (by omega)
  (fun h => absurd h (by decide))
  s5893
  (fun k h => match k, h with
    | 0, _ => s5894
    | 1, _ => s5895
    | 2, _ => s5897
    | 3, _ => s5899
    | 4, _ => s5903
    | 5, _ => s5904
    | 6, _ => s5913
    | 7, _ => s5919
    | 8, _ => s5930
    | 9, _ => s5938
    | 10, _ => s5953
    | 11, _ => s5963
    | 12, _ => s5974
    | 13, _ => s5986
    | 14, _ => s6009
    | 15, _ => s6023
    | 16, _ => s6050
    | 17, _ => s6066
    | 18, _ => s6097
    | 19, _ => s6098
    | 20, _ => s6133
    | 21, _ => s6170
    | 22, _ => s6225
    | 23, _ => s6226
    | 24, _ => s6353
    | j+25, h => absurd h (by omega))
theorem s6358 : all 32 4 0 (pf 32 26 0 (good 500 cert)) = true :=
  all_split 31 4 0 _ (by omega)
  (fun h => absurd h (by decide))
  s6357
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s6361 : all 31 4 1 (pl (pf 32 24 0 (good 500 cert))) = true :=
  all_split 30 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6360
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s6363 : all 32 6 0 (pf 32 24 0 (good 500 cert)) = true :=
  all_split 31 6 0 _ (by omega)
  (fun h => absurd h (by decide))
  s6361
  (fun k h => match k, h with
    | 0, _ => s6362
    | j+1, h => absurd h (by omega))
theorem s6365 : all 31 5 1 (pl (pf 32 23 0 (good 500 cert))) = true :=
  all_split 30 5 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6364
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s6368 : all 32 7 0 (pf 32 23 0 (good 500 cert)) = true :=
  all_split 31 7 0 _ (by omega)
  (fun h => absurd h (by decide))
  s6365
  (fun k h => match k, h with
    | 0, _ => s6366
    | 1, _ => s6367
    | j+2, h => absurd h (by omega))
theorem s6371 : all 31 6 1 (pl (pf 32 22 0 (good 500 cert))) = true :=
  all_split 30 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6369
  (fun k h => match k, h with
    | 0, _ => s6370
    | j+1, h => absurd h (by omega))
theorem s6375 : all 32 8 0 (pf 32 22 0 (good 500 cert)) = true :=
  all_split 31 8 0 _ (by omega)
  (fun h => absurd h (by decide))
  s6371
  (fun k h => match k, h with
    | 0, _ => s6372
    | 1, _ => s6373
    | 2, _ => s6374
    | j+3, h => absurd h (by omega))
theorem s6381 : all 31 8 1 (pl (pf 32 20 0 (good 500 cert))) = true :=
  all_split 30 8 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6377
  (fun k h => match k, h with
    | 0, _ => s6378
    | 1, _ => s6379
    | 2, _ => s6380
    | j+3, h => absurd h (by omega))
theorem s6387 : all 32 10 0 (pf 32 20 0 (good 500 cert)) = true :=
  all_split 31 10 0 _ (by omega)
  (fun h => absurd h (by decide))
  s6381
  (fun k h => match k, h with
    | 0, _ => s6382
    | 1, _ => s6383
    | 2, _ => s6384
    | 3, _ => s6385
    | 4, _ => s6386
    | j+5, h => absurd h (by omega))
theorem s6411 : all 31 18 1 (pl (pf 32 10 0 (good 500 cert))) = true :=
  all_split 30 18 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6397
  (fun k h => match k, h with
    | 0, _ => s6398
    | 1, _ => s6399
    | 2, _ => s6400
    | 3, _ => s6401
    | 4, _ => s6402
    | 5, _ => s6403
    | 6, _ => s6404
    | 7, _ => s6405
    | 8, _ => s6406
    | 9, _ => s6407
    | 10, _ => s6408
    | 11, _ => s6409
    | 12, _ => s6410
    | j+13, h => absurd h (by omega))
theorem s6427 : all 32 20 0 (pf 32 10 0 (good 500 cert)) = true :=
  all_split 31 20 0 _ (by omega)
  (fun h => absurd h (by decide))
  s6411
  (fun k h => match k, h with
    | 0, _ => s6412
    | 1, _ => s6413
    | 2, _ => s6414
    | 3, _ => s6415
    | 4, _ => s6416
    | 5, _ => s6417
    | 6, _ => s6418
    | 7, _ => s6419
    | 8, _ => s6420
    | 9, _ => s6421
    | 10, _ => s6422
    | 11, _ => s6423
    | 12, _ => s6424
    | 13, _ => s6425
    | 14, _ => s6426
    | j+15, h => absurd h (by omega))
theorem s6445 : all 31 20 1 (pl (pf 32 8 0 (good 500 cert))) = true :=
  all_split 30 20 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6429
  (fun k h => match k, h with
    | 0, _ => s6430
    | 1, _ => s6431
    | 2, _ => s6432
    | 3, _ => s6433
    | 4, _ => s6434
    | 5, _ => s6435
    | 6, _ => s6436
    | 7, _ => s6437
    | 8, _ => s6438
    | 9, _ => s6439
    | 10, _ => s6440
    | 11, _ => s6441
    | 12, _ => s6442
    | 13, _ => s6443
    | 14, _ => s6444
    | j+15, h => absurd h (by omega))
theorem s6463 : all 32 22 0 (pf 32 8 0 (good 500 cert)) = true :=
  all_split 31 22 0 _ (by omega)
  (fun h => absurd h (by decide))
  s6445
  (fun k h => match k, h with
    | 0, _ => s6446
    | 1, _ => s6447
    | 2, _ => s6448
    | 3, _ => s6449
    | 4, _ => s6450
    | 5, _ => s6451
    | 6, _ => s6452
    | 7, _ => s6453
    | 8, _ => s6454
    | 9, _ => s6455
    | 10, _ => s6456
    | 11, _ => s6457
    | 12, _ => s6458
    | 13, _ => s6459
    | 14, _ => s6460
    | 15, _ => s6461
    | 16, _ => s6462
    | j+17, h => absurd h (by omega))
theorem s6483 : all 32 23 0 (pf 32 7 0 (good 500 cert)) = true :=
  all_split 31 23 0 _ (by omega)
  (fun h => absurd h (by decide))
  s6464
  (fun k h => match k, h with
    | 0, _ => s6465
    | 1, _ => s6466
    | 2, _ => s6467
    | 3, _ => s6468
    | 4, _ => s6469
    | 5, _ => s6470
    | 6, _ => s6471
    | 7, _ => s6472
    | 8, _ => s6473
    | 9, _ => s6474
    | 10, _ => s6475
    | 11, _ => s6476
    | 12, _ => s6477
    | 13, _ => s6478
    | 14, _ => s6479
    | 15, _ => s6480
    | 16, _ => s6481
    | 17, _ => s6482
    | j+18, h => absurd h (by omega))
theorem s6500 : all 30 20 2 (pl (pl (pf 32 6 0 (good 500 cert)))) = true :=
  all_split 29 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s6484
  (fun k h => match k, h with
    | 0, _ => s6485
    | 1, _ => s6486
    | 2, _ => s6487
    | 3, _ => s6488
    | 4, _ => s6489
    | 5, _ => s6490
    | 6, _ => s6491
    | 7, _ => s6492
    | 8, _ => s6493
    | 9, _ => s6494
    | 10, _ => s6495
    | 11, _ => s6496
    | 12, _ => s6497
    | 13, _ => s6498
    | 14, _ => s6499
    | j+15, h => absurd h (by omega))
theorem s6518 : all 31 22 1 (pl (pf 32 6 0 (good 500 cert))) = true :=
  all_split 30 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6500
  (fun k h => match k, h with
    | 0, _ => s6501
    | 1, _ => s6502
    | 2, _ => s6503
    | 3, _ => s6504
    | 4, _ => s6505
    | 5, _ => s6506
    | 6, _ => s6507
    | 7, _ => s6508
    | 8, _ => s6509
    | 9, _ => s6510
    | 10, _ => s6511
    | 11, _ => s6512
    | 12, _ => s6513
    | 13, _ => s6514
    | 14, _ => s6515
    | 15, _ => s6516
    | 16, _ => s6517
    | j+17, h => absurd h (by omega))
theorem s6538 : all 32 24 0 (pf 32 6 0 (good 500 cert)) = true :=
  all_split 31 24 0 _ (by omega)
  (fun h => absurd h (by decide))
  s6518
  (fun k h => match k, h with
    | 0, _ => s6519
    | 1, _ => s6520
    | 2, _ => s6521
    | 3, _ => s6522
    | 4, _ => s6523
    | 5, _ => s6524
    | 6, _ => s6525
    | 7, _ => s6526
    | 8, _ => s6527
    | 9, _ => s6528
    | 10, _ => s6529
    | 11, _ => s6530
    | 12, _ => s6531
    | 13, _ => s6532
    | 14, _ => s6533
    | 15, _ => s6534
    | 16, _ => s6535
    | 17, _ => s6536
    | 18, _ => s6537
    | j+19, h => absurd h (by omega))
theorem s6556 : all 29 20 3 (pl (pl (pl (pf 32 4 0 (good 500 cert))))) = true :=
  all_split 28 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6540
  (fun k h => match k, h with
    | 0, _ => s6541
    | 1, _ => s6542
    | 2, _ => s6543
    | 3, _ => s6544
    | 4, _ => s6545
    | 5, _ => s6546
    | 6, _ => s6547
    | 7, _ => s6548
    | 8, _ => s6549
    | 9, _ => s6550
    | 10, _ => s6551
    | 11, _ => s6552
    | 12, _ => s6553
    | 13, _ => s6554
    | 14, _ => s6555
    | j+15, h => absurd h (by omega))
theorem s6574 : all 30 22 2 (pl (pl (pf 32 4 0 (good 500 cert)))) = true :=
  all_split 29 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s6556
  (fun k h => match k, h with
    | 0, _ => s6557
    | 1, _ => s6558
    | 2, _ => s6559
    | 3, _ => s6560
    | 4, _ => s6561
    | 5, _ => s6562
    | 6, _ => s6563
    | 7, _ => s6564
    | 8, _ => s6565
    | 9, _ => s6566
    | 10, _ => s6567
    | 11, _ => s6568
    | 12, _ => s6569
    | 13, _ => s6570
    | 14, _ => s6571
    | 15, _ => s6572
    | 16, _ => s6573
    | j+17, h => absurd h (by omega))
theorem s6594 : all 31 24 1 (pl (pf 32 4 0 (good 500 cert))) = true :=
  all_split 30 24 1 _ (by omega)
  (fun h => absurd h (by decide))
  s6574
  (fun k h => match k, h with
    | 0, _ => s6575
    | 1, _ => s6576
    | 2, _ => s6577
    | 3, _ => s6578
    | 4, _ => s6579
    | 5, _ => s6580
    | 6, _ => s6581
    | 7, _ => s6582
    | 8, _ => s6583
    | 9, _ => s6584
    | 10, _ => s6585
    | 11, _ => s6586
    | 12, _ => s6587
    | 13, _ => s6588
    | 14, _ => s6589
    | 15, _ => s6590
    | 16, _ => s6591
    | 17, _ => s6592
    | 18, _ => s6593
    | j+19, h => absurd h (by omega))
theorem s6616 : all 32 26 0 (pf 32 4 0 (good 500 cert)) = true :=
  all_split 31 26 0 _ (by omega)
  (fun h => absurd h (by decide))
  s6594
  (fun k h => match k, h with
    | 0, _ => s6595
    | 1, _ => s6596
    | 2, _ => s6597
    | 3, _ => s6598
    | 4, _ => s6599
    | 5, _ => s6600
    | 6, _ => s6601
    | 7, _ => s6602
    | 8, _ => s6603
    | 9, _ => s6604
    | 10, _ => s6605
    | 11, _ => s6606
    | 12, _ => s6607
    | 13, _ => s6608
    | 14, _ => s6609
    | 15, _ => s6610
    | 16, _ => s6611
    | 17, _ => s6612
    | 18, _ => s6613
    | 19, _ => s6614
    | 20, _ => s6615
    | j+21, h => absurd h (by omega))
theorem s6619 : all 33 32 0 (good 500 cert) = true :=
  all_split 32 32 0 _ (by omega)
  (fun h => absurd h (by decide))
  s6354
  (fun k h => match k, h with
    | 0, _ => s6355
    | 1, _ => s6356
    | 2, _ => s6358
    | 3, _ => s6359
    | 4, _ => s6363
    | 5, _ => s6368
    | 6, _ => s6375
    | 7, _ => s6376
    | 8, _ => s6387
    | 9, _ => s6388
    | 10, _ => s6389
    | 11, _ => s6390
    | 12, _ => s6391
    | 13, _ => s6392
    | 14, _ => s6393
    | 15, _ => s6394
    | 16, _ => s6395
    | 17, _ => s6396
    | 18, _ => s6427
    | 19, _ => s6428
    | 20, _ => s6463
    | 21, _ => s6483
    | 22, _ => s6538
    | 23, _ => s6539
    | 24, _ => s6616
    | 25, _ => s6617
    | 26, _ => s6618
    | j+27, h => absurd h (by omega))
theorem s6635 : all 27 19 7 (pl (pl (pl (pl (pl (pl (pl (good 500 cert)))))))) = true :=
  all_split 26 19 7 _ (by omega)
  (fun h => absurd h (by decide))
  s6620
  (fun k h => match k, h with
    | 0, _ => s6621
    | 1, _ => s6622
    | 2, _ => s6623
    | 3, _ => s6624
    | 4, _ => s6625
    | 5, _ => s6626
    | 6, _ => s6627
    | 7, _ => s6628
    | 8, _ => s6629
    | 9, _ => s6630
    | 10, _ => s6631
    | 11, _ => s6632
    | 12, _ => s6633
    | 13, _ => s6634
    | j+14, h => absurd h (by omega))
theorem s6652 : all 28 21 6 (pl (pl (pl (pl (pl (pl (good 500 cert))))))) = true :=
  all_split 27 21 6 _ (by omega)
  (fun h => absurd h (by decide))
  s6635
  (fun k h => match k, h with
    | 0, _ => s6636
    | 1, _ => s6637
    | 2, _ => s6638
    | 3, _ => s6639
    | 4, _ => s6640
    | 5, _ => s6641
    | 6, _ => s6642
    | 7, _ => s6643
    | 8, _ => s6644
    | 9, _ => s6645
    | 10, _ => s6646
    | 11, _ => s6647
    | 12, _ => s6648
    | 13, _ => s6649
    | 14, _ => s6650
    | 15, _ => s6651
    | j+16, h => absurd h (by omega))
theorem s6671 : all 29 23 5 (pl (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 28 23 5 _ (by omega)
  (fun h => absurd h (by decide))
  s6652
  (fun k h => match k, h with
    | 0, _ => s6653
    | 1, _ => s6654
    | 2, _ => s6655
    | 3, _ => s6656
    | 4, _ => s6657
    | 5, _ => s6658
    | 6, _ => s6659
    | 7, _ => s6660
    | 8, _ => s6661
    | 9, _ => s6662
    | 10, _ => s6663
    | 11, _ => s6664
    | 12, _ => s6665
    | 13, _ => s6666
    | 14, _ => s6667
    | 15, _ => s6668
    | 16, _ => s6669
    | 17, _ => s6670
    | j+18, h => absurd h (by omega))
theorem s6676 : all 29 4 4 (pf 29 19 4 (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 28 4 4 _ (by omega)
  (fun _ => (of_pf s6674))
  s6675
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s6679 : all 29 5 4 (pf 29 18 4 (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 28 5 4 _ (by omega)
  (fun _ => (of_pf s6677))
  s6678
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s6706 : all 29 18 4 (pf 29 5 4 (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 28 18 4 _ (by omega)
  (fun h => absurd h (by decide))
  s6692
  (fun k h => match k, h with
    | 0, _ => s6693
    | 1, _ => s6694
    | 2, _ => s6695
    | 3, _ => s6696
    | 4, _ => s6697
    | 5, _ => s6698
    | 6, _ => s6699
    | 7, _ => s6700
    | 8, _ => s6701
    | 9, _ => s6702
    | 10, _ => s6703
    | 11, _ => s6704
    | 12, _ => s6705
    | j+13, h => absurd h (by omega))
theorem s6722 : all 29 19 4 (pf 29 4 4 (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 28 19 4 _ (by omega)
  (fun h => absurd h (by decide))
  s6707
  (fun k h => match k, h with
    | 0, _ => s6708
    | 1, _ => s6709
    | 2, _ => s6710
    | 3, _ => s6711
    | 4, _ => s6712
    | 5, _ => s6713
    | 6, _ => s6714
    | 7, _ => s6715
    | 8, _ => s6716
    | 9, _ => s6717
    | 10, _ => s6718
    | 11, _ => s6719
    | 12, _ => s6720
    | 13, _ => s6721
    | j+14, h => absurd h (by omega))
theorem s6739 : all 29 20 4 (pf 29 3 4 (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 28 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s6723
  (fun k h => match k, h with
    | 0, _ => s6724
    | 1, _ => s6725
    | 2, _ => s6726
    | 3, _ => s6727
    | 4, _ => s6728
    | 5, _ => s6729
    | 6, _ => s6730
    | 7, _ => s6731
    | 8, _ => s6732
    | 9, _ => s6733
    | 10, _ => s6734
    | 11, _ => s6735
    | 12, _ => s6736
    | 13, _ => s6737
    | 14, _ => s6738
    | j+15, h => absurd h (by omega))
theorem s6757 : all 29 21 4 (pf 29 2 4 (pl (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 28 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s6740
  (fun k h => match k, h with
    | 0, _ => s6741
    | 1, _ => s6742
    | 2, _ => s6743
    | 3, _ => s6744
    | 4, _ => s6745
    | 5, _ => s6746
    | 6, _ => s6747
    | 7, _ => s6748
    | 8, _ => s6749
    | 9, _ => s6750
    | 10, _ => s6751
    | 11, _ => s6752
    | 12, _ => s6753
    | 13, _ => s6754
    | 14, _ => s6755
    | 15, _ => s6756
    | j+16, h => absurd h (by omega))
theorem s6758 : all 30 25 4 (pl (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 25 4 _ (by omega)
  (fun h => absurd h (by decide))
  s6671
  (fun k h => match k, h with
    | 0, _ => s6672
    | 1, _ => s6673
    | 2, _ => s6676
    | 3, _ => s6679
    | 4, _ => s6680
    | 5, _ => s6681
    | 6, _ => s6682
    | 7, _ => s6683
    | 8, _ => s6684
    | 9, _ => s6685
    | 10, _ => s6686
    | 11, _ => s6687
    | 12, _ => s6688
    | 13, _ => s6689
    | 14, _ => s6690
    | 15, _ => s6691
    | 16, _ => s6706
    | 17, _ => s6722
    | 18, _ => s6739
    | 19, _ => s6757
    | j+20, h => absurd h (by omega))
theorem s6778 : all 30 21 3 (pa (.var 2) (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6761
  (fun k h => match k, h with
    | 0, _ => s6762
    | 1, _ => s6763
    | 2, _ => s6764
    | 3, _ => s6765
    | 4, _ => s6766
    | 5, _ => s6767
    | 6, _ => s6768
    | 7, _ => s6769
    | 8, _ => s6770
    | 9, _ => s6771
    | 10, _ => s6772
    | 11, _ => s6773
    | 12, _ => s6774
    | 13, _ => s6775
    | 14, _ => s6776
    | 15, _ => s6777
    | j+16, h => absurd h (by omega))
theorem s6780 : all 30 4 3 (pf 30 21 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 4 3 _ (by omega)
  (fun _ => (of_pf s6778))
  s6779
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s6782 : all 30 5 3 (pf 30 20 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 5 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6781
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s6785 : all 29 4 4 (pl (pf 30 19 3 (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 28 4 4 _ (by omega)
  (fun _ => (of_pl (of_pf s6783)))
  s6784
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s6787 : all 30 6 3 (pf 30 19 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6785
  (fun k h => match k, h with
    | 0, _ => s6786
    | j+1, h => absurd h (by omega))
theorem s6791 : all 30 7 3 (pf 30 18 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 7 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6788
  (fun k h => match k, h with
    | 0, _ => s6789
    | 1, _ => s6790
    | j+2, h => absurd h (by omega))
theorem s6796 : all 30 8 3 (pf 30 17 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6792
  (fun k h => match k, h with
    | 0, _ => s6793
    | 1, _ => s6794
    | 2, _ => s6795
    | j+3, h => absurd h (by omega))
theorem s6802 : all 30 9 3 (pf 30 16 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 9 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6797
  (fun k h => match k, h with
    | 0, _ => s6798
    | 1, _ => s6799
    | 2, _ => s6800
    | 3, _ => s6801
    | j+4, h => absurd h (by omega))
theorem s6809 : all 30 10 3 (pf 30 15 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 10 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6803
  (fun k h => match k, h with
    | 0, _ => s6804
    | 1, _ => s6805
    | 2, _ => s6806
    | 3, _ => s6807
    | 4, _ => s6808
    | j+5, h => absurd h (by omega))
theorem s6817 : all 30 11 3 (pf 30 14 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 11 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6810
  (fun k h => match k, h with
    | 0, _ => s6811
    | 1, _ => s6812
    | 2, _ => s6813
    | 3, _ => s6814
    | 4, _ => s6815
    | 5, _ => s6816
    | j+6, h => absurd h (by omega))
theorem s6826 : all 30 12 3 (pf 30 13 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 12 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6818
  (fun k h => match k, h with
    | 0, _ => s6819
    | 1, _ => s6820
    | 2, _ => s6821
    | 3, _ => s6822
    | 4, _ => s6823
    | 5, _ => s6824
    | 6, _ => s6825
    | j+7, h => absurd h (by omega))
theorem s6836 : all 30 13 3 (pf 30 12 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 13 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6827
  (fun k h => match k, h with
    | 0, _ => s6828
    | 1, _ => s6829
    | 2, _ => s6830
    | 3, _ => s6831
    | 4, _ => s6832
    | 5, _ => s6833
    | 6, _ => s6834
    | 7, _ => s6835
    | j+8, h => absurd h (by omega))
theorem s6847 : all 30 14 3 (pf 30 11 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 14 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6837
  (fun k h => match k, h with
    | 0, _ => s6838
    | 1, _ => s6839
    | 2, _ => s6840
    | 3, _ => s6841
    | 4, _ => s6842
    | 5, _ => s6843
    | 6, _ => s6844
    | 7, _ => s6845
    | 8, _ => s6846
    | j+9, h => absurd h (by omega))
theorem s6859 : all 30 15 3 (pf 30 10 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 15 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6848
  (fun k h => match k, h with
    | 0, _ => s6849
    | 1, _ => s6850
    | 2, _ => s6851
    | 3, _ => s6852
    | 4, _ => s6853
    | 5, _ => s6854
    | 6, _ => s6855
    | 7, _ => s6856
    | 8, _ => s6857
    | 9, _ => s6858
    | j+10, h => absurd h (by omega))
theorem s6872 : all 30 16 3 (pf 30 9 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6860
  (fun k h => match k, h with
    | 0, _ => s6861
    | 1, _ => s6862
    | 2, _ => s6863
    | 3, _ => s6864
    | 4, _ => s6865
    | 5, _ => s6866
    | 6, _ => s6867
    | 7, _ => s6868
    | 8, _ => s6869
    | 9, _ => s6870
    | 10, _ => s6871
    | j+11, h => absurd h (by omega))
theorem s6886 : all 30 17 3 (pf 30 8 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 17 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6873
  (fun k h => match k, h with
    | 0, _ => s6874
    | 1, _ => s6875
    | 2, _ => s6876
    | 3, _ => s6877
    | 4, _ => s6878
    | 5, _ => s6879
    | 6, _ => s6880
    | 7, _ => s6881
    | 8, _ => s6882
    | 9, _ => s6883
    | 10, _ => s6884
    | 11, _ => s6885
    | j+12, h => absurd h (by omega))
theorem s6901 : all 30 18 3 (pf 30 7 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6887
  (fun k h => match k, h with
    | 0, _ => s6888
    | 1, _ => s6889
    | 2, _ => s6890
    | 3, _ => s6891
    | 4, _ => s6892
    | 5, _ => s6893
    | 6, _ => s6894
    | 7, _ => s6895
    | 8, _ => s6896
    | 9, _ => s6897
    | 10, _ => s6898
    | 11, _ => s6899
    | 12, _ => s6900
    | j+13, h => absurd h (by omega))
theorem s6917 : all 30 19 3 (pf 30 6 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6902
  (fun k h => match k, h with
    | 0, _ => s6903
    | 1, _ => s6904
    | 2, _ => s6905
    | 3, _ => s6906
    | 4, _ => s6907
    | 5, _ => s6908
    | 6, _ => s6909
    | 7, _ => s6910
    | 8, _ => s6911
    | 9, _ => s6912
    | 10, _ => s6913
    | 11, _ => s6914
    | 12, _ => s6915
    | 13, _ => s6916
    | j+14, h => absurd h (by omega))
theorem s6934 : all 30 20 3 (pf 30 5 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6918
  (fun k h => match k, h with
    | 0, _ => s6919
    | 1, _ => s6920
    | 2, _ => s6921
    | 3, _ => s6922
    | 4, _ => s6923
    | 5, _ => s6924
    | 6, _ => s6925
    | 7, _ => s6926
    | 8, _ => s6927
    | 9, _ => s6928
    | 10, _ => s6929
    | 11, _ => s6930
    | 12, _ => s6931
    | 13, _ => s6932
    | 14, _ => s6933
    | j+15, h => absurd h (by omega))
theorem s6950 : all 29 19 4 (pl (pf 30 4 3 (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 28 19 4 _ (by omega)
  (fun h => absurd h (by decide))
  s6935
  (fun k h => match k, h with
    | 0, _ => s6936
    | 1, _ => s6937
    | 2, _ => s6938
    | 3, _ => s6939
    | 4, _ => s6940
    | 5, _ => s6941
    | 6, _ => s6942
    | 7, _ => s6943
    | 8, _ => s6944
    | 9, _ => s6945
    | 10, _ => s6946
    | 11, _ => s6947
    | 12, _ => s6948
    | 13, _ => s6949
    | j+14, h => absurd h (by omega))
theorem s6967 : all 30 21 3 (pf 30 4 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6950
  (fun k h => match k, h with
    | 0, _ => s6951
    | 1, _ => s6952
    | 2, _ => s6953
    | 3, _ => s6954
    | 4, _ => s6955
    | 5, _ => s6956
    | 6, _ => s6957
    | 7, _ => s6958
    | 8, _ => s6959
    | 9, _ => s6960
    | 10, _ => s6961
    | 11, _ => s6962
    | 12, _ => s6963
    | 13, _ => s6964
    | 14, _ => s6965
    | 15, _ => s6966
    | j+16, h => absurd h (by omega))
theorem s6984 : all 29 20 4 (pl (pf 30 3 3 (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 28 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s6968
  (fun k h => match k, h with
    | 0, _ => s6969
    | 1, _ => s6970
    | 2, _ => s6971
    | 3, _ => s6972
    | 4, _ => s6973
    | 5, _ => s6974
    | 6, _ => s6975
    | 7, _ => s6976
    | 8, _ => s6977
    | 9, _ => s6978
    | 10, _ => s6979
    | 11, _ => s6980
    | 12, _ => s6981
    | 13, _ => s6982
    | 14, _ => s6983
    | j+15, h => absurd h (by omega))
theorem s7002 : all 30 22 3 (pf 30 3 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6984
  (fun k h => match k, h with
    | 0, _ => s6985
    | 1, _ => s6986
    | 2, _ => s6987
    | 3, _ => s6988
    | 4, _ => s6989
    | 5, _ => s6990
    | 6, _ => s6991
    | 7, _ => s6992
    | 8, _ => s6993
    | 9, _ => s6994
    | 10, _ => s6995
    | 11, _ => s6996
    | 12, _ => s6997
    | 13, _ => s6998
    | 14, _ => s6999
    | 15, _ => s7000
    | 16, _ => s7001
    | j+17, h => absurd h (by omega))
theorem s7020 : all 29 21 4 (pl (pf 30 2 3 (pl (pl (pl (good 500 cert)))))) = true :=
  all_split 28 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s7003
  (fun k h => match k, h with
    | 0, _ => s7004
    | 1, _ => s7005
    | 2, _ => s7006
    | 3, _ => s7007
    | 4, _ => s7008
    | 5, _ => s7009
    | 6, _ => s7010
    | 7, _ => s7011
    | 8, _ => s7012
    | 9, _ => s7013
    | 10, _ => s7014
    | 11, _ => s7015
    | 12, _ => s7016
    | 13, _ => s7017
    | 14, _ => s7018
    | 15, _ => s7019
    | j+16, h => absurd h (by omega))
theorem s7039 : all 30 23 3 (pf 30 2 3 (pl (pl (pl (good 500 cert))))) = true :=
  all_split 29 23 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7020
  (fun k h => match k, h with
    | 0, _ => s7021
    | 1, _ => s7022
    | 2, _ => s7023
    | 3, _ => s7024
    | 4, _ => s7025
    | 5, _ => s7026
    | 6, _ => s7027
    | 7, _ => s7028
    | 8, _ => s7029
    | 9, _ => s7030
    | 10, _ => s7031
    | 11, _ => s7032
    | 12, _ => s7033
    | 13, _ => s7034
    | 14, _ => s7035
    | 15, _ => s7036
    | 16, _ => s7037
    | 17, _ => s7038
    | j+18, h => absurd h (by omega))
theorem s7040 : all 31 27 3 (pl (pl (pl (good 500 cert)))) = true :=
  all_split 30 27 3 _ (by omega)
  (fun h => absurd h (by decide))
  s6758
  (fun k h => match k, h with
    | 0, _ => s6759
    | 1, _ => s6760
    | 2, _ => s6780
    | 3, _ => s6782
    | 4, _ => s6787
    | 5, _ => s6791
    | 6, _ => s6796
    | 7, _ => s6802
    | 8, _ => s6809
    | 9, _ => s6817
    | 10, _ => s6826
    | 11, _ => s6836
    | 12, _ => s6847
    | 13, _ => s6859
    | 14, _ => s6872
    | 15, _ => s6886
    | 16, _ => s6901
    | 17, _ => s6917
    | 18, _ => s6934
    | 19, _ => s6967
    | 20, _ => s7002
    | 21, _ => s7039
    | j+22, h => absurd h (by omega))
theorem s7044 : all 31 4 2 (pf 31 23 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7043
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s7046 : all 31 5 2 (pf 31 22 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7045
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s7064 : all 31 21 2 (pa (.lam (.var 2)) (pl (pl (good 500 cert)))) = true :=
  all_split 30 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7047
  (fun k h => match k, h with
    | 0, _ => s7048
    | 1, _ => s7049
    | 2, _ => s7050
    | 3, _ => s7051
    | 4, _ => s7052
    | 5, _ => s7053
    | 6, _ => s7054
    | 7, _ => s7055
    | 8, _ => s7056
    | 9, _ => s7057
    | 10, _ => s7058
    | 11, _ => s7059
    | 12, _ => s7060
    | 13, _ => s7061
    | 14, _ => s7062
    | 15, _ => s7063
    | j+16, h => absurd h (by omega))
theorem s7066 : all 30 4 3 (pl (pf 31 21 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s7064)))
  s7065
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s7068 : all 31 6 2 (pf 31 21 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7066
  (fun k h => match k, h with
    | 0, _ => s7067
    | j+1, h => absurd h (by omega))
theorem s7070 : all 30 5 3 (pl (pf 31 20 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 5 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7069
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s7073 : all 31 7 2 (pf 31 20 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 7 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7070
  (fun k h => match k, h with
    | 0, _ => s7071
    | 1, _ => s7072
    | j+2, h => absurd h (by omega))
theorem s7076 : all 29 4 4 (pl (pl (pf 31 19 2 (pl (pl (good 500 cert)))))) = true :=
  all_split 28 4 4 _ (by omega)
  (fun _ => (of_pl (of_pl (of_pf s7074))))
  s7075
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s7078 : all 30 6 3 (pl (pf 31 19 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 6 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7076
  (fun k h => match k, h with
    | 0, _ => s7077
    | j+1, h => absurd h (by omega))
theorem s7082 : all 31 8 2 (pf 31 19 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7078
  (fun k h => match k, h with
    | 0, _ => s7079
    | 1, _ => s7080
    | 2, _ => s7081
    | j+3, h => absurd h (by omega))
theorem s7086 : all 30 7 3 (pl (pf 31 18 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 7 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7083
  (fun k h => match k, h with
    | 0, _ => s7084
    | 1, _ => s7085
    | j+2, h => absurd h (by omega))
theorem s7091 : all 31 9 2 (pf 31 18 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 9 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7086
  (fun k h => match k, h with
    | 0, _ => s7087
    | 1, _ => s7088
    | 2, _ => s7089
    | 3, _ => s7090
    | j+4, h => absurd h (by omega))
theorem s7096 : all 30 8 3 (pl (pf 31 17 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 8 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7092
  (fun k h => match k, h with
    | 0, _ => s7093
    | 1, _ => s7094
    | 2, _ => s7095
    | j+3, h => absurd h (by omega))
theorem s7102 : all 31 10 2 (pf 31 17 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7096
  (fun k h => match k, h with
    | 0, _ => s7097
    | 1, _ => s7098
    | 2, _ => s7099
    | 3, _ => s7100
    | 4, _ => s7101
    | j+5, h => absurd h (by omega))
theorem s7108 : all 30 9 3 (pl (pf 31 16 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 9 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7103
  (fun k h => match k, h with
    | 0, _ => s7104
    | 1, _ => s7105
    | 2, _ => s7106
    | 3, _ => s7107
    | j+4, h => absurd h (by omega))
theorem s7115 : all 31 11 2 (pf 31 16 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 11 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7108
  (fun k h => match k, h with
    | 0, _ => s7109
    | 1, _ => s7110
    | 2, _ => s7111
    | 3, _ => s7112
    | 4, _ => s7113
    | 5, _ => s7114
    | j+6, h => absurd h (by omega))
theorem s7122 : all 30 10 3 (pl (pf 31 15 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 10 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7116
  (fun k h => match k, h with
    | 0, _ => s7117
    | 1, _ => s7118
    | 2, _ => s7119
    | 3, _ => s7120
    | 4, _ => s7121
    | j+5, h => absurd h (by omega))
theorem s7130 : all 31 12 2 (pf 31 15 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 12 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7122
  (fun k h => match k, h with
    | 0, _ => s7123
    | 1, _ => s7124
    | 2, _ => s7125
    | 3, _ => s7126
    | 4, _ => s7127
    | 5, _ => s7128
    | 6, _ => s7129
    | j+7, h => absurd h (by omega))
theorem s7138 : all 30 11 3 (pl (pf 31 14 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 11 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7131
  (fun k h => match k, h with
    | 0, _ => s7132
    | 1, _ => s7133
    | 2, _ => s7134
    | 3, _ => s7135
    | 4, _ => s7136
    | 5, _ => s7137
    | j+6, h => absurd h (by omega))
theorem s7147 : all 31 13 2 (pf 31 14 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 13 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7138
  (fun k h => match k, h with
    | 0, _ => s7139
    | 1, _ => s7140
    | 2, _ => s7141
    | 3, _ => s7142
    | 4, _ => s7143
    | 5, _ => s7144
    | 6, _ => s7145
    | 7, _ => s7146
    | j+8, h => absurd h (by omega))
theorem s7156 : all 30 12 3 (pl (pf 31 13 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 12 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7148
  (fun k h => match k, h with
    | 0, _ => s7149
    | 1, _ => s7150
    | 2, _ => s7151
    | 3, _ => s7152
    | 4, _ => s7153
    | 5, _ => s7154
    | 6, _ => s7155
    | j+7, h => absurd h (by omega))
theorem s7166 : all 31 14 2 (pf 31 13 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7156
  (fun k h => match k, h with
    | 0, _ => s7157
    | 1, _ => s7158
    | 2, _ => s7159
    | 3, _ => s7160
    | 4, _ => s7161
    | 5, _ => s7162
    | 6, _ => s7163
    | 7, _ => s7164
    | 8, _ => s7165
    | j+9, h => absurd h (by omega))
theorem s7176 : all 30 13 3 (pl (pf 31 12 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 13 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7167
  (fun k h => match k, h with
    | 0, _ => s7168
    | 1, _ => s7169
    | 2, _ => s7170
    | 3, _ => s7171
    | 4, _ => s7172
    | 5, _ => s7173
    | 6, _ => s7174
    | 7, _ => s7175
    | j+8, h => absurd h (by omega))
theorem s7187 : all 31 15 2 (pf 31 12 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 15 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7176
  (fun k h => match k, h with
    | 0, _ => s7177
    | 1, _ => s7178
    | 2, _ => s7179
    | 3, _ => s7180
    | 4, _ => s7181
    | 5, _ => s7182
    | 6, _ => s7183
    | 7, _ => s7184
    | 8, _ => s7185
    | 9, _ => s7186
    | j+10, h => absurd h (by omega))
theorem s7198 : all 30 14 3 (pl (pf 31 11 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 14 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7188
  (fun k h => match k, h with
    | 0, _ => s7189
    | 1, _ => s7190
    | 2, _ => s7191
    | 3, _ => s7192
    | 4, _ => s7193
    | 5, _ => s7194
    | 6, _ => s7195
    | 7, _ => s7196
    | 8, _ => s7197
    | j+9, h => absurd h (by omega))
theorem s7210 : all 31 16 2 (pf 31 11 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7198
  (fun k h => match k, h with
    | 0, _ => s7199
    | 1, _ => s7200
    | 2, _ => s7201
    | 3, _ => s7202
    | 4, _ => s7203
    | 5, _ => s7204
    | 6, _ => s7205
    | 7, _ => s7206
    | 8, _ => s7207
    | 9, _ => s7208
    | 10, _ => s7209
    | j+11, h => absurd h (by omega))
theorem s7222 : all 30 15 3 (pl (pf 31 10 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 15 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7211
  (fun k h => match k, h with
    | 0, _ => s7212
    | 1, _ => s7213
    | 2, _ => s7214
    | 3, _ => s7215
    | 4, _ => s7216
    | 5, _ => s7217
    | 6, _ => s7218
    | 7, _ => s7219
    | 8, _ => s7220
    | 9, _ => s7221
    | j+10, h => absurd h (by omega))
theorem s7235 : all 31 17 2 (pf 31 10 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7222
  (fun k h => match k, h with
    | 0, _ => s7223
    | 1, _ => s7224
    | 2, _ => s7225
    | 3, _ => s7226
    | 4, _ => s7227
    | 5, _ => s7228
    | 6, _ => s7229
    | 7, _ => s7230
    | 8, _ => s7231
    | 9, _ => s7232
    | 10, _ => s7233
    | 11, _ => s7234
    | j+12, h => absurd h (by omega))
theorem s7248 : all 30 16 3 (pl (pf 31 9 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 16 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7236
  (fun k h => match k, h with
    | 0, _ => s7237
    | 1, _ => s7238
    | 2, _ => s7239
    | 3, _ => s7240
    | 4, _ => s7241
    | 5, _ => s7242
    | 6, _ => s7243
    | 7, _ => s7244
    | 8, _ => s7245
    | 9, _ => s7246
    | 10, _ => s7247
    | j+11, h => absurd h (by omega))
theorem s7262 : all 31 18 2 (pf 31 9 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7248
  (fun k h => match k, h with
    | 0, _ => s7249
    | 1, _ => s7250
    | 2, _ => s7251
    | 3, _ => s7252
    | 4, _ => s7253
    | 5, _ => s7254
    | 6, _ => s7255
    | 7, _ => s7256
    | 8, _ => s7257
    | 9, _ => s7258
    | 10, _ => s7259
    | 11, _ => s7260
    | 12, _ => s7261
    | j+13, h => absurd h (by omega))
theorem s7276 : all 30 17 3 (pl (pf 31 8 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 17 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7263
  (fun k h => match k, h with
    | 0, _ => s7264
    | 1, _ => s7265
    | 2, _ => s7266
    | 3, _ => s7267
    | 4, _ => s7268
    | 5, _ => s7269
    | 6, _ => s7270
    | 7, _ => s7271
    | 8, _ => s7272
    | 9, _ => s7273
    | 10, _ => s7274
    | 11, _ => s7275
    | j+12, h => absurd h (by omega))
theorem s7291 : all 31 19 2 (pf 31 8 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7276
  (fun k h => match k, h with
    | 0, _ => s7277
    | 1, _ => s7278
    | 2, _ => s7279
    | 3, _ => s7280
    | 4, _ => s7281
    | 5, _ => s7282
    | 6, _ => s7283
    | 7, _ => s7284
    | 8, _ => s7285
    | 9, _ => s7286
    | 10, _ => s7287
    | 11, _ => s7288
    | 12, _ => s7289
    | 13, _ => s7290
    | j+14, h => absurd h (by omega))
theorem s7306 : all 30 18 3 (pl (pf 31 7 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 18 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7292
  (fun k h => match k, h with
    | 0, _ => s7293
    | 1, _ => s7294
    | 2, _ => s7295
    | 3, _ => s7296
    | 4, _ => s7297
    | 5, _ => s7298
    | 6, _ => s7299
    | 7, _ => s7300
    | 8, _ => s7301
    | 9, _ => s7302
    | 10, _ => s7303
    | 11, _ => s7304
    | 12, _ => s7305
    | j+13, h => absurd h (by omega))
theorem s7322 : all 31 20 2 (pf 31 7 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7306
  (fun k h => match k, h with
    | 0, _ => s7307
    | 1, _ => s7308
    | 2, _ => s7309
    | 3, _ => s7310
    | 4, _ => s7311
    | 5, _ => s7312
    | 6, _ => s7313
    | 7, _ => s7314
    | 8, _ => s7315
    | 9, _ => s7316
    | 10, _ => s7317
    | 11, _ => s7318
    | 12, _ => s7319
    | 13, _ => s7320
    | 14, _ => s7321
    | j+15, h => absurd h (by omega))
theorem s7338 : all 30 19 3 (pl (pf 31 6 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7323
  (fun k h => match k, h with
    | 0, _ => s7324
    | 1, _ => s7325
    | 2, _ => s7326
    | 3, _ => s7327
    | 4, _ => s7328
    | 5, _ => s7329
    | 6, _ => s7330
    | 7, _ => s7331
    | 8, _ => s7332
    | 9, _ => s7333
    | 10, _ => s7334
    | 11, _ => s7335
    | 12, _ => s7336
    | 13, _ => s7337
    | j+14, h => absurd h (by omega))
theorem s7355 : all 31 21 2 (pf 31 6 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7338
  (fun k h => match k, h with
    | 0, _ => s7339
    | 1, _ => s7340
    | 2, _ => s7341
    | 3, _ => s7342
    | 4, _ => s7343
    | 5, _ => s7344
    | 6, _ => s7345
    | 7, _ => s7346
    | 8, _ => s7347
    | 9, _ => s7348
    | 10, _ => s7349
    | 11, _ => s7350
    | 12, _ => s7351
    | 13, _ => s7352
    | 14, _ => s7353
    | 15, _ => s7354
    | j+16, h => absurd h (by omega))
theorem s7372 : all 30 20 3 (pl (pf 31 5 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7356
  (fun k h => match k, h with
    | 0, _ => s7357
    | 1, _ => s7358
    | 2, _ => s7359
    | 3, _ => s7360
    | 4, _ => s7361
    | 5, _ => s7362
    | 6, _ => s7363
    | 7, _ => s7364
    | 8, _ => s7365
    | 9, _ => s7366
    | 10, _ => s7367
    | 11, _ => s7368
    | 12, _ => s7369
    | 13, _ => s7370
    | 14, _ => s7371
    | j+15, h => absurd h (by omega))
theorem s7390 : all 31 22 2 (pf 31 5 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7372
  (fun k h => match k, h with
    | 0, _ => s7373
    | 1, _ => s7374
    | 2, _ => s7375
    | 3, _ => s7376
    | 4, _ => s7377
    | 5, _ => s7378
    | 6, _ => s7379
    | 7, _ => s7380
    | 8, _ => s7381
    | 9, _ => s7382
    | 10, _ => s7383
    | 11, _ => s7384
    | 12, _ => s7385
    | 13, _ => s7386
    | 14, _ => s7387
    | 15, _ => s7388
    | 16, _ => s7389
    | j+17, h => absurd h (by omega))
theorem s7408 : all 30 21 3 (pl (pf 31 4 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7391
  (fun k h => match k, h with
    | 0, _ => s7392
    | 1, _ => s7393
    | 2, _ => s7394
    | 3, _ => s7395
    | 4, _ => s7396
    | 5, _ => s7397
    | 6, _ => s7398
    | 7, _ => s7399
    | 8, _ => s7400
    | 9, _ => s7401
    | 10, _ => s7402
    | 11, _ => s7403
    | 12, _ => s7404
    | 13, _ => s7405
    | 14, _ => s7406
    | 15, _ => s7407
    | j+16, h => absurd h (by omega))
theorem s7427 : all 31 23 2 (pf 31 4 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7408
  (fun k h => match k, h with
    | 0, _ => s7409
    | 1, _ => s7410
    | 2, _ => s7411
    | 3, _ => s7412
    | 4, _ => s7413
    | 5, _ => s7414
    | 6, _ => s7415
    | 7, _ => s7416
    | 8, _ => s7417
    | 9, _ => s7418
    | 10, _ => s7419
    | 11, _ => s7420
    | 12, _ => s7421
    | 13, _ => s7422
    | 14, _ => s7423
    | 15, _ => s7424
    | 16, _ => s7425
    | 17, _ => s7426
    | j+18, h => absurd h (by omega))
theorem s7444 : all 29 20 4 (pl (pl (pf 31 3 2 (pl (pl (good 500 cert)))))) = true :=
  all_split 28 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s7428
  (fun k h => match k, h with
    | 0, _ => s7429
    | 1, _ => s7430
    | 2, _ => s7431
    | 3, _ => s7432
    | 4, _ => s7433
    | 5, _ => s7434
    | 6, _ => s7435
    | 7, _ => s7436
    | 8, _ => s7437
    | 9, _ => s7438
    | 10, _ => s7439
    | 11, _ => s7440
    | 12, _ => s7441
    | 13, _ => s7442
    | 14, _ => s7443
    | j+15, h => absurd h (by omega))
theorem s7462 : all 30 22 3 (pl (pf 31 3 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7444
  (fun k h => match k, h with
    | 0, _ => s7445
    | 1, _ => s7446
    | 2, _ => s7447
    | 3, _ => s7448
    | 4, _ => s7449
    | 5, _ => s7450
    | 6, _ => s7451
    | 7, _ => s7452
    | 8, _ => s7453
    | 9, _ => s7454
    | 10, _ => s7455
    | 11, _ => s7456
    | 12, _ => s7457
    | 13, _ => s7458
    | 14, _ => s7459
    | 15, _ => s7460
    | 16, _ => s7461
    | j+17, h => absurd h (by omega))
theorem s7497 : all 30 20 2 (pf 30 2 2 (pf 31 3 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7481
  (fun k h => match k, h with
    | 0, _ => s7482
    | 1, _ => s7483
    | 2, _ => s7484
    | 3, _ => s7485
    | 4, _ => s7486
    | 5, _ => s7487
    | 6, _ => s7488
    | 7, _ => s7489
    | 8, _ => s7490
    | 9, _ => s7491
    | 10, _ => s7492
    | 11, _ => s7493
    | 12, _ => s7494
    | 13, _ => s7495
    | 14, _ => s7496
    | j+15, h => absurd h (by omega))
theorem s7498 : all 31 24 2 (pf 31 3 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7462
  (fun k h => match k, h with
    | 0, _ => s7463
    | 1, _ => s7464
    | 2, _ => s7465
    | 3, _ => s7466
    | 4, _ => s7467
    | 5, _ => s7468
    | 6, _ => s7469
    | 7, _ => s7470
    | 8, _ => s7471
    | 9, _ => s7472
    | 10, _ => s7473
    | 11, _ => s7474
    | 12, _ => s7475
    | 13, _ => s7476
    | 14, _ => s7477
    | 15, _ => s7478
    | 16, _ => s7479
    | 17, _ => s7480
    | 18, _ => s7497
    | j+19, h => absurd h (by omega))
theorem s7516 : all 29 21 4 (pl (pl (pf 31 2 2 (pl (pl (good 500 cert)))))) = true :=
  all_split 28 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s7499
  (fun k h => match k, h with
    | 0, _ => s7500
    | 1, _ => s7501
    | 2, _ => s7502
    | 3, _ => s7503
    | 4, _ => s7504
    | 5, _ => s7505
    | 6, _ => s7506
    | 7, _ => s7507
    | 8, _ => s7508
    | 9, _ => s7509
    | 10, _ => s7510
    | 11, _ => s7511
    | 12, _ => s7512
    | 13, _ => s7513
    | 14, _ => s7514
    | 15, _ => s7515
    | j+16, h => absurd h (by omega))
theorem s7535 : all 30 23 3 (pl (pf 31 2 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 23 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7516
  (fun k h => match k, h with
    | 0, _ => s7517
    | 1, _ => s7518
    | 2, _ => s7519
    | 3, _ => s7520
    | 4, _ => s7521
    | 5, _ => s7522
    | 6, _ => s7523
    | 7, _ => s7524
    | 8, _ => s7525
    | 9, _ => s7526
    | 10, _ => s7527
    | 11, _ => s7528
    | 12, _ => s7529
    | 13, _ => s7530
    | 14, _ => s7531
    | 15, _ => s7532
    | 16, _ => s7533
    | 17, _ => s7534
    | j+18, h => absurd h (by omega))
theorem s7570 : all 30 20 2 (pf 30 3 2 (pf 31 2 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7554
  (fun k h => match k, h with
    | 0, _ => s7555
    | 1, _ => s7556
    | 2, _ => s7557
    | 3, _ => s7558
    | 4, _ => s7559
    | 5, _ => s7560
    | 6, _ => s7561
    | 7, _ => s7562
    | 8, _ => s7563
    | 9, _ => s7564
    | 10, _ => s7565
    | 11, _ => s7566
    | 12, _ => s7567
    | 13, _ => s7568
    | 14, _ => s7569
    | j+15, h => absurd h (by omega))
theorem s7588 : all 30 21 2 (pf 30 2 2 (pf 31 2 2 (pl (pl (good 500 cert))))) = true :=
  all_split 29 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7571
  (fun k h => match k, h with
    | 0, _ => s7572
    | 1, _ => s7573
    | 2, _ => s7574
    | 3, _ => s7575
    | 4, _ => s7576
    | 5, _ => s7577
    | 6, _ => s7578
    | 7, _ => s7579
    | 8, _ => s7580
    | 9, _ => s7581
    | 10, _ => s7582
    | 11, _ => s7583
    | 12, _ => s7584
    | 13, _ => s7585
    | 14, _ => s7586
    | 15, _ => s7587
    | j+16, h => absurd h (by omega))
theorem s7589 : all 31 25 2 (pf 31 2 2 (pl (pl (good 500 cert)))) = true :=
  all_split 30 25 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7535
  (fun k h => match k, h with
    | 0, _ => s7536
    | 1, _ => s7537
    | 2, _ => s7538
    | 3, _ => s7539
    | 4, _ => s7540
    | 5, _ => s7541
    | 6, _ => s7542
    | 7, _ => s7543
    | 8, _ => s7544
    | 9, _ => s7545
    | 10, _ => s7546
    | 11, _ => s7547
    | 12, _ => s7548
    | 13, _ => s7549
    | 14, _ => s7550
    | 15, _ => s7551
    | 16, _ => s7552
    | 17, _ => s7553
    | 18, _ => s7570
    | 19, _ => s7588
    | j+20, h => absurd h (by omega))
theorem s7590 : all 32 29 2 (pl (pl (good 500 cert))) = true :=
  all_split 31 29 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7040
  (fun k h => match k, h with
    | 0, _ => s7041
    | 1, _ => s7042
    | 2, _ => s7044
    | 3, _ => s7046
    | 4, _ => s7068
    | 5, _ => s7073
    | 6, _ => s7082
    | 7, _ => s7091
    | 8, _ => s7102
    | 9, _ => s7115
    | 10, _ => s7130
    | 11, _ => s7147
    | 12, _ => s7166
    | 13, _ => s7187
    | 14, _ => s7210
    | 15, _ => s7235
    | 16, _ => s7262
    | 17, _ => s7291
    | 18, _ => s7322
    | 19, _ => s7355
    | 20, _ => s7390
    | 21, _ => s7427
    | 22, _ => s7498
    | 23, _ => s7589
    | j+24, h => absurd h (by omega))
theorem s7594 : all 32 4 1 (pf 32 25 1 (pl (good 500 cert))) = true :=
  all_split 31 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7593
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s7596 : all 32 5 1 (pf 32 24 1 (pl (good 500 cert))) = true :=
  all_split 31 5 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7595
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s7598 : all 31 4 2 (pl (pf 32 23 1 (pl (good 500 cert)))) = true :=
  all_split 30 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7597
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s7600 : all 32 6 1 (pf 32 23 1 (pl (good 500 cert))) = true :=
  all_split 31 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7598
  (fun k h => match k, h with
    | 0, _ => s7599
    | j+1, h => absurd h (by omega))
theorem s7602 : all 31 5 2 (pl (pf 32 22 1 (pl (good 500 cert)))) = true :=
  all_split 30 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7601
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s7605 : all 32 7 1 (pf 32 22 1 (pl (good 500 cert))) = true :=
  all_split 31 7 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7602
  (fun k h => match k, h with
    | 0, _ => s7603
    | 1, _ => s7604
    | j+2, h => absurd h (by omega))
theorem s7608 : all 30 4 3 (pl (pl (pf 32 21 1 (pl (good 500 cert))))) = true :=
  all_split 29 4 3 _ (by omega)
  (fun _ => (of_pl (of_pl (of_pf s7606))))
  s7607
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s7610 : all 31 6 2 (pl (pf 32 21 1 (pl (good 500 cert)))) = true :=
  all_split 30 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7608
  (fun k h => match k, h with
    | 0, _ => s7609
    | j+1, h => absurd h (by omega))
theorem s7614 : all 32 8 1 (pf 32 21 1 (pl (good 500 cert))) = true :=
  all_split 31 8 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7610
  (fun k h => match k, h with
    | 0, _ => s7611
    | 1, _ => s7612
    | 2, _ => s7613
    | j+3, h => absurd h (by omega))
theorem s7618 : all 31 7 2 (pl (pf 32 20 1 (pl (good 500 cert)))) = true :=
  all_split 30 7 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7615
  (fun k h => match k, h with
    | 0, _ => s7616
    | 1, _ => s7617
    | j+2, h => absurd h (by omega))
theorem s7623 : all 32 9 1 (pf 32 20 1 (pl (good 500 cert))) = true :=
  all_split 31 9 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7618
  (fun k h => match k, h with
    | 0, _ => s7619
    | 1, _ => s7620
    | 2, _ => s7621
    | 3, _ => s7622
    | j+4, h => absurd h (by omega))
theorem s7628 : all 31 8 2 (pl (pf 32 19 1 (pl (good 500 cert)))) = true :=
  all_split 30 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7624
  (fun k h => match k, h with
    | 0, _ => s7625
    | 1, _ => s7626
    | 2, _ => s7627
    | j+3, h => absurd h (by omega))
theorem s7634 : all 32 10 1 (pf 32 19 1 (pl (good 500 cert))) = true :=
  all_split 31 10 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7628
  (fun k h => match k, h with
    | 0, _ => s7629
    | 1, _ => s7630
    | 2, _ => s7631
    | 3, _ => s7632
    | 4, _ => s7633
    | j+5, h => absurd h (by omega))
theorem s7640 : all 31 9 2 (pl (pf 32 18 1 (pl (good 500 cert)))) = true :=
  all_split 30 9 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7635
  (fun k h => match k, h with
    | 0, _ => s7636
    | 1, _ => s7637
    | 2, _ => s7638
    | 3, _ => s7639
    | j+4, h => absurd h (by omega))
theorem s7647 : all 32 11 1 (pf 32 18 1 (pl (good 500 cert))) = true :=
  all_split 31 11 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7640
  (fun k h => match k, h with
    | 0, _ => s7641
    | 1, _ => s7642
    | 2, _ => s7643
    | 3, _ => s7644
    | 4, _ => s7645
    | 5, _ => s7646
    | j+6, h => absurd h (by omega))
theorem s7654 : all 31 10 2 (pl (pf 32 17 1 (pl (good 500 cert)))) = true :=
  all_split 30 10 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7648
  (fun k h => match k, h with
    | 0, _ => s7649
    | 1, _ => s7650
    | 2, _ => s7651
    | 3, _ => s7652
    | 4, _ => s7653
    | j+5, h => absurd h (by omega))
theorem s7662 : all 32 12 1 (pf 32 17 1 (pl (good 500 cert))) = true :=
  all_split 31 12 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7654
  (fun k h => match k, h with
    | 0, _ => s7655
    | 1, _ => s7656
    | 2, _ => s7657
    | 3, _ => s7658
    | 4, _ => s7659
    | 5, _ => s7660
    | 6, _ => s7661
    | j+7, h => absurd h (by omega))
theorem s7670 : all 31 11 2 (pl (pf 32 16 1 (pl (good 500 cert)))) = true :=
  all_split 30 11 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7663
  (fun k h => match k, h with
    | 0, _ => s7664
    | 1, _ => s7665
    | 2, _ => s7666
    | 3, _ => s7667
    | 4, _ => s7668
    | 5, _ => s7669
    | j+6, h => absurd h (by omega))
theorem s7679 : all 32 13 1 (pf 32 16 1 (pl (good 500 cert))) = true :=
  all_split 31 13 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7670
  (fun k h => match k, h with
    | 0, _ => s7671
    | 1, _ => s7672
    | 2, _ => s7673
    | 3, _ => s7674
    | 4, _ => s7675
    | 5, _ => s7676
    | 6, _ => s7677
    | 7, _ => s7678
    | j+8, h => absurd h (by omega))
theorem s7688 : all 31 12 2 (pl (pf 32 15 1 (pl (good 500 cert)))) = true :=
  all_split 30 12 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7680
  (fun k h => match k, h with
    | 0, _ => s7681
    | 1, _ => s7682
    | 2, _ => s7683
    | 3, _ => s7684
    | 4, _ => s7685
    | 5, _ => s7686
    | 6, _ => s7687
    | j+7, h => absurd h (by omega))
theorem s7698 : all 32 14 1 (pf 32 15 1 (pl (good 500 cert))) = true :=
  all_split 31 14 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7688
  (fun k h => match k, h with
    | 0, _ => s7689
    | 1, _ => s7690
    | 2, _ => s7691
    | 3, _ => s7692
    | 4, _ => s7693
    | 5, _ => s7694
    | 6, _ => s7695
    | 7, _ => s7696
    | 8, _ => s7697
    | j+9, h => absurd h (by omega))
theorem s7708 : all 31 13 2 (pl (pf 32 14 1 (pl (good 500 cert)))) = true :=
  all_split 30 13 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7699
  (fun k h => match k, h with
    | 0, _ => s7700
    | 1, _ => s7701
    | 2, _ => s7702
    | 3, _ => s7703
    | 4, _ => s7704
    | 5, _ => s7705
    | 6, _ => s7706
    | 7, _ => s7707
    | j+8, h => absurd h (by omega))
theorem s7719 : all 32 15 1 (pf 32 14 1 (pl (good 500 cert))) = true :=
  all_split 31 15 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7708
  (fun k h => match k, h with
    | 0, _ => s7709
    | 1, _ => s7710
    | 2, _ => s7711
    | 3, _ => s7712
    | 4, _ => s7713
    | 5, _ => s7714
    | 6, _ => s7715
    | 7, _ => s7716
    | 8, _ => s7717
    | 9, _ => s7718
    | j+10, h => absurd h (by omega))
theorem s7730 : all 31 14 2 (pl (pf 32 13 1 (pl (good 500 cert)))) = true :=
  all_split 30 14 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7720
  (fun k h => match k, h with
    | 0, _ => s7721
    | 1, _ => s7722
    | 2, _ => s7723
    | 3, _ => s7724
    | 4, _ => s7725
    | 5, _ => s7726
    | 6, _ => s7727
    | 7, _ => s7728
    | 8, _ => s7729
    | j+9, h => absurd h (by omega))
theorem s7742 : all 32 16 1 (pf 32 13 1 (pl (good 500 cert))) = true :=
  all_split 31 16 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7730
  (fun k h => match k, h with
    | 0, _ => s7731
    | 1, _ => s7732
    | 2, _ => s7733
    | 3, _ => s7734
    | 4, _ => s7735
    | 5, _ => s7736
    | 6, _ => s7737
    | 7, _ => s7738
    | 8, _ => s7739
    | 9, _ => s7740
    | 10, _ => s7741
    | j+11, h => absurd h (by omega))
theorem s7754 : all 31 15 2 (pl (pf 32 12 1 (pl (good 500 cert)))) = true :=
  all_split 30 15 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7743
  (fun k h => match k, h with
    | 0, _ => s7744
    | 1, _ => s7745
    | 2, _ => s7746
    | 3, _ => s7747
    | 4, _ => s7748
    | 5, _ => s7749
    | 6, _ => s7750
    | 7, _ => s7751
    | 8, _ => s7752
    | 9, _ => s7753
    | j+10, h => absurd h (by omega))
theorem s7767 : all 32 17 1 (pf 32 12 1 (pl (good 500 cert))) = true :=
  all_split 31 17 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7754
  (fun k h => match k, h with
    | 0, _ => s7755
    | 1, _ => s7756
    | 2, _ => s7757
    | 3, _ => s7758
    | 4, _ => s7759
    | 5, _ => s7760
    | 6, _ => s7761
    | 7, _ => s7762
    | 8, _ => s7763
    | 9, _ => s7764
    | 10, _ => s7765
    | 11, _ => s7766
    | j+12, h => absurd h (by omega))
theorem s7780 : all 31 16 2 (pl (pf 32 11 1 (pl (good 500 cert)))) = true :=
  all_split 30 16 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7768
  (fun k h => match k, h with
    | 0, _ => s7769
    | 1, _ => s7770
    | 2, _ => s7771
    | 3, _ => s7772
    | 4, _ => s7773
    | 5, _ => s7774
    | 6, _ => s7775
    | 7, _ => s7776
    | 8, _ => s7777
    | 9, _ => s7778
    | 10, _ => s7779
    | j+11, h => absurd h (by omega))
theorem s7794 : all 32 18 1 (pf 32 11 1 (pl (good 500 cert))) = true :=
  all_split 31 18 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7780
  (fun k h => match k, h with
    | 0, _ => s7781
    | 1, _ => s7782
    | 2, _ => s7783
    | 3, _ => s7784
    | 4, _ => s7785
    | 5, _ => s7786
    | 6, _ => s7787
    | 7, _ => s7788
    | 8, _ => s7789
    | 9, _ => s7790
    | 10, _ => s7791
    | 11, _ => s7792
    | 12, _ => s7793
    | j+13, h => absurd h (by omega))
theorem s7808 : all 31 17 2 (pl (pf 32 10 1 (pl (good 500 cert)))) = true :=
  all_split 30 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7795
  (fun k h => match k, h with
    | 0, _ => s7796
    | 1, _ => s7797
    | 2, _ => s7798
    | 3, _ => s7799
    | 4, _ => s7800
    | 5, _ => s7801
    | 6, _ => s7802
    | 7, _ => s7803
    | 8, _ => s7804
    | 9, _ => s7805
    | 10, _ => s7806
    | 11, _ => s7807
    | j+12, h => absurd h (by omega))
theorem s7823 : all 32 19 1 (pf 32 10 1 (pl (good 500 cert))) = true :=
  all_split 31 19 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7808
  (fun k h => match k, h with
    | 0, _ => s7809
    | 1, _ => s7810
    | 2, _ => s7811
    | 3, _ => s7812
    | 4, _ => s7813
    | 5, _ => s7814
    | 6, _ => s7815
    | 7, _ => s7816
    | 8, _ => s7817
    | 9, _ => s7818
    | 10, _ => s7819
    | 11, _ => s7820
    | 12, _ => s7821
    | 13, _ => s7822
    | j+14, h => absurd h (by omega))
theorem s7838 : all 31 18 2 (pl (pf 32 9 1 (pl (good 500 cert)))) = true :=
  all_split 30 18 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7824
  (fun k h => match k, h with
    | 0, _ => s7825
    | 1, _ => s7826
    | 2, _ => s7827
    | 3, _ => s7828
    | 4, _ => s7829
    | 5, _ => s7830
    | 6, _ => s7831
    | 7, _ => s7832
    | 8, _ => s7833
    | 9, _ => s7834
    | 10, _ => s7835
    | 11, _ => s7836
    | 12, _ => s7837
    | j+13, h => absurd h (by omega))
theorem s7854 : all 32 20 1 (pf 32 9 1 (pl (good 500 cert))) = true :=
  all_split 31 20 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7838
  (fun k h => match k, h with
    | 0, _ => s7839
    | 1, _ => s7840
    | 2, _ => s7841
    | 3, _ => s7842
    | 4, _ => s7843
    | 5, _ => s7844
    | 6, _ => s7845
    | 7, _ => s7846
    | 8, _ => s7847
    | 9, _ => s7848
    | 10, _ => s7849
    | 11, _ => s7850
    | 12, _ => s7851
    | 13, _ => s7852
    | 14, _ => s7853
    | j+15, h => absurd h (by omega))
theorem s7868 : all 30 17 3 (pl (pl (pf 32 8 1 (pl (good 500 cert))))) = true :=
  all_split 29 17 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7855
  (fun k h => match k, h with
    | 0, _ => s7856
    | 1, _ => s7857
    | 2, _ => s7858
    | 3, _ => s7859
    | 4, _ => s7860
    | 5, _ => s7861
    | 6, _ => s7862
    | 7, _ => s7863
    | 8, _ => s7864
    | 9, _ => s7865
    | 10, _ => s7866
    | 11, _ => s7867
    | j+12, h => absurd h (by omega))
theorem s7883 : all 31 19 2 (pl (pf 32 8 1 (pl (good 500 cert)))) = true :=
  all_split 30 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7868
  (fun k h => match k, h with
    | 0, _ => s7869
    | 1, _ => s7870
    | 2, _ => s7871
    | 3, _ => s7872
    | 4, _ => s7873
    | 5, _ => s7874
    | 6, _ => s7875
    | 7, _ => s7876
    | 8, _ => s7877
    | 9, _ => s7878
    | 10, _ => s7879
    | 11, _ => s7880
    | 12, _ => s7881
    | 13, _ => s7882
    | j+14, h => absurd h (by omega))
theorem s7900 : all 32 21 1 (pf 32 8 1 (pl (good 500 cert))) = true :=
  all_split 31 21 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7883
  (fun k h => match k, h with
    | 0, _ => s7884
    | 1, _ => s7885
    | 2, _ => s7886
    | 3, _ => s7887
    | 4, _ => s7888
    | 5, _ => s7889
    | 6, _ => s7890
    | 7, _ => s7891
    | 8, _ => s7892
    | 9, _ => s7893
    | 10, _ => s7894
    | 11, _ => s7895
    | 12, _ => s7896
    | 13, _ => s7897
    | 14, _ => s7898
    | 15, _ => s7899
    | j+16, h => absurd h (by omega))
theorem s7917 : all 31 20 2 (pl (pf 32 7 1 (pl (good 500 cert)))) = true :=
  all_split 30 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7901
  (fun k h => match k, h with
    | 0, _ => s7902
    | 1, _ => s7903
    | 2, _ => s7904
    | 3, _ => s7905
    | 4, _ => s7906
    | 5, _ => s7907
    | 6, _ => s7908
    | 7, _ => s7909
    | 8, _ => s7910
    | 9, _ => s7911
    | 10, _ => s7912
    | 11, _ => s7913
    | 12, _ => s7914
    | 13, _ => s7915
    | 14, _ => s7916
    | j+15, h => absurd h (by omega))
theorem s7935 : all 32 22 1 (pf 32 7 1 (pl (good 500 cert))) = true :=
  all_split 31 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7917
  (fun k h => match k, h with
    | 0, _ => s7918
    | 1, _ => s7919
    | 2, _ => s7920
    | 3, _ => s7921
    | 4, _ => s7922
    | 5, _ => s7923
    | 6, _ => s7924
    | 7, _ => s7925
    | 8, _ => s7926
    | 9, _ => s7927
    | 10, _ => s7928
    | 11, _ => s7929
    | 12, _ => s7930
    | 13, _ => s7931
    | 14, _ => s7932
    | 15, _ => s7933
    | 16, _ => s7934
    | j+17, h => absurd h (by omega))
theorem s7951 : all 30 19 3 (pl (pl (pf 32 6 1 (pl (good 500 cert))))) = true :=
  all_split 29 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7936
  (fun k h => match k, h with
    | 0, _ => s7937
    | 1, _ => s7938
    | 2, _ => s7939
    | 3, _ => s7940
    | 4, _ => s7941
    | 5, _ => s7942
    | 6, _ => s7943
    | 7, _ => s7944
    | 8, _ => s7945
    | 9, _ => s7946
    | 10, _ => s7947
    | 11, _ => s7948
    | 12, _ => s7949
    | 13, _ => s7950
    | j+14, h => absurd h (by omega))
theorem s7968 : all 31 21 2 (pl (pf 32 6 1 (pl (good 500 cert)))) = true :=
  all_split 30 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s7951
  (fun k h => match k, h with
    | 0, _ => s7952
    | 1, _ => s7953
    | 2, _ => s7954
    | 3, _ => s7955
    | 4, _ => s7956
    | 5, _ => s7957
    | 6, _ => s7958
    | 7, _ => s7959
    | 8, _ => s7960
    | 9, _ => s7961
    | 10, _ => s7962
    | 11, _ => s7963
    | 12, _ => s7964
    | 13, _ => s7965
    | 14, _ => s7966
    | 15, _ => s7967
    | j+16, h => absurd h (by omega))
theorem s7987 : all 32 23 1 (pf 32 6 1 (pl (good 500 cert))) = true :=
  all_split 31 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7968
  (fun k h => match k, h with
    | 0, _ => s7969
    | 1, _ => s7970
    | 2, _ => s7971
    | 3, _ => s7972
    | 4, _ => s7973
    | 5, _ => s7974
    | 6, _ => s7975
    | 7, _ => s7976
    | 8, _ => s7977
    | 9, _ => s7978
    | 10, _ => s7979
    | 11, _ => s7980
    | 12, _ => s7981
    | 13, _ => s7982
    | 14, _ => s7983
    | 15, _ => s7984
    | 16, _ => s7985
    | 17, _ => s7986
    | j+18, h => absurd h (by omega))
theorem s8004 : all 30 20 3 (pl (pl (pf 32 5 1 (pl (good 500 cert))))) = true :=
  all_split 29 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s7988
  (fun k h => match k, h with
    | 0, _ => s7989
    | 1, _ => s7990
    | 2, _ => s7991
    | 3, _ => s7992
    | 4, _ => s7993
    | 5, _ => s7994
    | 6, _ => s7995
    | 7, _ => s7996
    | 8, _ => s7997
    | 9, _ => s7998
    | 10, _ => s7999
    | 11, _ => s8000
    | 12, _ => s8001
    | 13, _ => s8002
    | 14, _ => s8003
    | j+15, h => absurd h (by omega))
theorem s8022 : all 31 22 2 (pl (pf 32 5 1 (pl (good 500 cert)))) = true :=
  all_split 30 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s8004
  (fun k h => match k, h with
    | 0, _ => s8005
    | 1, _ => s8006
    | 2, _ => s8007
    | 3, _ => s8008
    | 4, _ => s8009
    | 5, _ => s8010
    | 6, _ => s8011
    | 7, _ => s8012
    | 8, _ => s8013
    | 9, _ => s8014
    | 10, _ => s8015
    | 11, _ => s8016
    | 12, _ => s8017
    | 13, _ => s8018
    | 14, _ => s8019
    | 15, _ => s8020
    | 16, _ => s8021
    | j+17, h => absurd h (by omega))
theorem s8042 : all 32 24 1 (pf 32 5 1 (pl (good 500 cert))) = true :=
  all_split 31 24 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8022
  (fun k h => match k, h with
    | 0, _ => s8023
    | 1, _ => s8024
    | 2, _ => s8025
    | 3, _ => s8026
    | 4, _ => s8027
    | 5, _ => s8028
    | 6, _ => s8029
    | 7, _ => s8030
    | 8, _ => s8031
    | 9, _ => s8032
    | 10, _ => s8033
    | 11, _ => s8034
    | 12, _ => s8035
    | 13, _ => s8036
    | 14, _ => s8037
    | 15, _ => s8038
    | 16, _ => s8039
    | 17, _ => s8040
    | 18, _ => s8041
    | j+19, h => absurd h (by omega))
theorem s8060 : all 30 21 3 (pl (pl (pf 32 4 1 (pl (good 500 cert))))) = true :=
  all_split 29 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s8043
  (fun k h => match k, h with
    | 0, _ => s8044
    | 1, _ => s8045
    | 2, _ => s8046
    | 3, _ => s8047
    | 4, _ => s8048
    | 5, _ => s8049
    | 6, _ => s8050
    | 7, _ => s8051
    | 8, _ => s8052
    | 9, _ => s8053
    | 10, _ => s8054
    | 11, _ => s8055
    | 12, _ => s8056
    | 13, _ => s8057
    | 14, _ => s8058
    | 15, _ => s8059
    | j+16, h => absurd h (by omega))
theorem s8079 : all 31 23 2 (pl (pf 32 4 1 (pl (good 500 cert)))) = true :=
  all_split 30 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s8060
  (fun k h => match k, h with
    | 0, _ => s8061
    | 1, _ => s8062
    | 2, _ => s8063
    | 3, _ => s8064
    | 4, _ => s8065
    | 5, _ => s8066
    | 6, _ => s8067
    | 7, _ => s8068
    | 8, _ => s8069
    | 9, _ => s8070
    | 10, _ => s8071
    | 11, _ => s8072
    | 12, _ => s8073
    | 13, _ => s8074
    | 14, _ => s8075
    | 15, _ => s8076
    | 16, _ => s8077
    | 17, _ => s8078
    | j+18, h => absurd h (by omega))
theorem s8100 : all 32 25 1 (pf 32 4 1 (pl (good 500 cert))) = true :=
  all_split 31 25 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8079
  (fun k h => match k, h with
    | 0, _ => s8080
    | 1, _ => s8081
    | 2, _ => s8082
    | 3, _ => s8083
    | 4, _ => s8084
    | 5, _ => s8085
    | 6, _ => s8086
    | 7, _ => s8087
    | 8, _ => s8088
    | 9, _ => s8089
    | 10, _ => s8090
    | 11, _ => s8091
    | 12, _ => s8092
    | 13, _ => s8093
    | 14, _ => s8094
    | 15, _ => s8095
    | 16, _ => s8096
    | 17, _ => s8097
    | 18, _ => s8098
    | 19, _ => s8099
    | j+20, h => absurd h (by omega))
theorem s8119 : all 29 21 4 (pl (pl (pl (pf 32 2 1 (pl (good 500 cert)))))) = true :=
  all_split 28 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s8102
  (fun k h => match k, h with
    | 0, _ => s8103
    | 1, _ => s8104
    | 2, _ => s8105
    | 3, _ => s8106
    | 4, _ => s8107
    | 5, _ => s8108
    | 6, _ => s8109
    | 7, _ => s8110
    | 8, _ => s8111
    | 9, _ => s8112
    | 10, _ => s8113
    | 11, _ => s8114
    | 12, _ => s8115
    | 13, _ => s8116
    | 14, _ => s8117
    | 15, _ => s8118
    | j+16, h => absurd h (by omega))
theorem s8138 : all 30 23 3 (pl (pl (pf 32 2 1 (pl (good 500 cert))))) = true :=
  all_split 29 23 3 _ (by omega)
  (fun h => absurd h (by decide))
  s8119
  (fun k h => match k, h with
    | 0, _ => s8120
    | 1, _ => s8121
    | 2, _ => s8122
    | 3, _ => s8123
    | 4, _ => s8124
    | 5, _ => s8125
    | 6, _ => s8126
    | 7, _ => s8127
    | 8, _ => s8128
    | 9, _ => s8129
    | 10, _ => s8130
    | 11, _ => s8131
    | 12, _ => s8132
    | 13, _ => s8133
    | 14, _ => s8134
    | 15, _ => s8135
    | 16, _ => s8136
    | 17, _ => s8137
    | j+18, h => absurd h (by omega))
theorem s8173 : all 30 20 2 (pf 30 3 2 (pl (pf 32 2 1 (pl (good 500 cert))))) = true :=
  all_split 29 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s8157
  (fun k h => match k, h with
    | 0, _ => s8158
    | 1, _ => s8159
    | 2, _ => s8160
    | 3, _ => s8161
    | 4, _ => s8162
    | 5, _ => s8163
    | 6, _ => s8164
    | 7, _ => s8165
    | 8, _ => s8166
    | 9, _ => s8167
    | 10, _ => s8168
    | 11, _ => s8169
    | 12, _ => s8170
    | 13, _ => s8171
    | 14, _ => s8172
    | j+15, h => absurd h (by omega))
theorem s8191 : all 30 21 2 (pf 30 2 2 (pl (pf 32 2 1 (pl (good 500 cert))))) = true :=
  all_split 29 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s8174
  (fun k h => match k, h with
    | 0, _ => s8175
    | 1, _ => s8176
    | 2, _ => s8177
    | 3, _ => s8178
    | 4, _ => s8179
    | 5, _ => s8180
    | 6, _ => s8181
    | 7, _ => s8182
    | 8, _ => s8183
    | 9, _ => s8184
    | 10, _ => s8185
    | 11, _ => s8186
    | 12, _ => s8187
    | 13, _ => s8188
    | 14, _ => s8189
    | 15, _ => s8190
    | j+16, h => absurd h (by omega))
theorem s8192 : all 31 25 2 (pl (pf 32 2 1 (pl (good 500 cert)))) = true :=
  all_split 30 25 2 _ (by omega)
  (fun h => absurd h (by decide))
  s8138
  (fun k h => match k, h with
    | 0, _ => s8139
    | 1, _ => s8140
    | 2, _ => s8141
    | 3, _ => s8142
    | 4, _ => s8143
    | 5, _ => s8144
    | 6, _ => s8145
    | 7, _ => s8146
    | 8, _ => s8147
    | 9, _ => s8148
    | 10, _ => s8149
    | 11, _ => s8150
    | 12, _ => s8151
    | 13, _ => s8152
    | 14, _ => s8153
    | 15, _ => s8154
    | 16, _ => s8155
    | 17, _ => s8156
    | 18, _ => s8173
    | 19, _ => s8191
    | j+20, h => absurd h (by omega))
theorem s8231 : all 30 21 2 (pl (pf 31 2 1 (pf 32 2 1 (pl (good 500 cert))))) = true :=
  all_split 29 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s8214
  (fun k h => match k, h with
    | 0, _ => s8215
    | 1, _ => s8216
    | 2, _ => s8217
    | 3, _ => s8218
    | 4, _ => s8219
    | 5, _ => s8220
    | 6, _ => s8221
    | 7, _ => s8222
    | 8, _ => s8223
    | 9, _ => s8224
    | 10, _ => s8225
    | 11, _ => s8226
    | 12, _ => s8227
    | 13, _ => s8228
    | 14, _ => s8229
    | 15, _ => s8230
    | j+16, h => absurd h (by omega))
theorem s8250 : all 31 23 1 (pf 31 2 1 (pf 32 2 1 (pl (good 500 cert)))) = true :=
  all_split 30 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8231
  (fun k h => match k, h with
    | 0, _ => s8232
    | 1, _ => s8233
    | 2, _ => s8234
    | 3, _ => s8235
    | 4, _ => s8236
    | 5, _ => s8237
    | 6, _ => s8238
    | 7, _ => s8239
    | 8, _ => s8240
    | 9, _ => s8241
    | 10, _ => s8242
    | 11, _ => s8243
    | 12, _ => s8244
    | 13, _ => s8245
    | 14, _ => s8246
    | 15, _ => s8247
    | 16, _ => s8248
    | 17, _ => s8249
    | j+18, h => absurd h (by omega))
theorem s8251 : all 32 27 1 (pf 32 2 1 (pl (good 500 cert))) = true :=
  all_split 31 27 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8192
  (fun k h => match k, h with
    | 0, _ => s8193
    | 1, _ => s8194
    | 2, _ => s8195
    | 3, _ => s8196
    | 4, _ => s8197
    | 5, _ => s8198
    | 6, _ => s8199
    | 7, _ => s8200
    | 8, _ => s8201
    | 9, _ => s8202
    | 10, _ => s8203
    | 11, _ => s8204
    | 12, _ => s8205
    | 13, _ => s8206
    | 14, _ => s8207
    | 15, _ => s8208
    | 16, _ => s8209
    | 17, _ => s8210
    | 18, _ => s8211
    | 19, _ => s8212
    | 20, _ => s8213
    | 21, _ => s8250
    | j+22, h => absurd h (by omega))
theorem s8252 : all 33 31 1 (pl (good 500 cert)) = true :=
  all_split 32 31 1 _ (by omega)
  (fun h => absurd h (by decide))
  s7590
  (fun k h => match k, h with
    | 0, _ => s7591
    | 1, _ => s7592
    | 2, _ => s7594
    | 3, _ => s7596
    | 4, _ => s7600
    | 5, _ => s7605
    | 6, _ => s7614
    | 7, _ => s7623
    | 8, _ => s7634
    | 9, _ => s7647
    | 10, _ => s7662
    | 11, _ => s7679
    | 12, _ => s7698
    | 13, _ => s7719
    | 14, _ => s7742
    | 15, _ => s7767
    | 16, _ => s7794
    | 17, _ => s7823
    | 18, _ => s7854
    | 19, _ => s7900
    | 20, _ => s7935
    | 21, _ => s7987
    | 22, _ => s8042
    | 23, _ => s8100
    | 24, _ => s8101
    | 25, _ => s8251
    | j+26, h => absurd h (by omega))
theorem s8256 : all 33 4 0 (pf 33 27 0 (good 500 cert)) = true :=
  all_split 32 4 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8255
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s8259 : all 32 4 1 (pl (pf 33 25 0 (good 500 cert))) = true :=
  all_split 31 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8258
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s8261 : all 33 6 0 (pf 33 25 0 (good 500 cert)) = true :=
  all_split 32 6 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8259
  (fun k h => match k, h with
    | 0, _ => s8260
    | j+1, h => absurd h (by omega))
theorem s8263 : all 32 5 1 (pl (pf 33 24 0 (good 500 cert))) = true :=
  all_split 31 5 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8262
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s8266 : all 33 7 0 (pf 33 24 0 (good 500 cert)) = true :=
  all_split 32 7 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8263
  (fun k h => match k, h with
    | 0, _ => s8264
    | 1, _ => s8265
    | j+2, h => absurd h (by omega))
theorem s8268 : all 31 4 2 (pl (pl (pf 33 23 0 (good 500 cert)))) = true :=
  all_split 30 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s8267
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s8270 : all 32 6 1 (pl (pf 33 23 0 (good 500 cert))) = true :=
  all_split 31 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8268
  (fun k h => match k, h with
    | 0, _ => s8269
    | j+1, h => absurd h (by omega))
theorem s8274 : all 33 8 0 (pf 33 23 0 (good 500 cert)) = true :=
  all_split 32 8 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8270
  (fun k h => match k, h with
    | 0, _ => s8271
    | 1, _ => s8272
    | 2, _ => s8273
    | j+3, h => absurd h (by omega))
theorem s8278 : all 31 6 2 (pl (pl (pf 33 21 0 (good 500 cert)))) = true :=
  all_split 30 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s8276
  (fun k h => match k, h with
    | 0, _ => s8277
    | j+1, h => absurd h (by omega))
theorem s8282 : all 32 8 1 (pl (pf 33 21 0 (good 500 cert))) = true :=
  all_split 31 8 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8278
  (fun k h => match k, h with
    | 0, _ => s8279
    | 1, _ => s8280
    | 2, _ => s8281
    | j+3, h => absurd h (by omega))
theorem s8288 : all 33 10 0 (pf 33 21 0 (good 500 cert)) = true :=
  all_split 32 10 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8282
  (fun k h => match k, h with
    | 0, _ => s8283
    | 1, _ => s8284
    | 2, _ => s8285
    | 3, _ => s8286
    | 4, _ => s8287
    | j+5, h => absurd h (by omega))
theorem s8294 : all 32 9 1 (pl (pf 33 20 0 (good 500 cert))) = true :=
  all_split 31 9 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8289
  (fun k h => match k, h with
    | 0, _ => s8290
    | 1, _ => s8291
    | 2, _ => s8292
    | 3, _ => s8293
    | j+4, h => absurd h (by omega))
theorem s8301 : all 33 11 0 (pf 33 20 0 (good 500 cert)) = true :=
  all_split 32 11 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8294
  (fun k h => match k, h with
    | 0, _ => s8295
    | 1, _ => s8296
    | 2, _ => s8297
    | 3, _ => s8298
    | 4, _ => s8299
    | 5, _ => s8300
    | j+6, h => absurd h (by omega))
theorem s8308 : all 32 10 1 (pl (pf 33 19 0 (good 500 cert))) = true :=
  all_split 31 10 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8302
  (fun k h => match k, h with
    | 0, _ => s8303
    | 1, _ => s8304
    | 2, _ => s8305
    | 3, _ => s8306
    | 4, _ => s8307
    | j+5, h => absurd h (by omega))
theorem s8316 : all 33 12 0 (pf 33 19 0 (good 500 cert)) = true :=
  all_split 32 12 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8308
  (fun k h => match k, h with
    | 0, _ => s8309
    | 1, _ => s8310
    | 2, _ => s8311
    | 3, _ => s8312
    | 4, _ => s8313
    | 5, _ => s8314
    | 6, _ => s8315
    | j+7, h => absurd h (by omega))
theorem s8326 : all 33 13 0 (pf 33 18 0 (good 500 cert)) = true :=
  all_split 32 13 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8317
  (fun k h => match k, h with
    | 0, _ => s8318
    | 1, _ => s8319
    | 2, _ => s8320
    | 3, _ => s8321
    | 4, _ => s8322
    | 5, _ => s8323
    | 6, _ => s8324
    | 7, _ => s8325
    | j+8, h => absurd h (by omega))
theorem s8335 : all 32 12 1 (pl (pf 33 17 0 (good 500 cert))) = true :=
  all_split 31 12 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8327
  (fun k h => match k, h with
    | 0, _ => s8328
    | 1, _ => s8329
    | 2, _ => s8330
    | 3, _ => s8331
    | 4, _ => s8332
    | 5, _ => s8333
    | 6, _ => s8334
    | j+7, h => absurd h (by omega))
theorem s8345 : all 33 14 0 (pf 33 17 0 (good 500 cert)) = true :=
  all_split 32 14 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8335
  (fun k h => match k, h with
    | 0, _ => s8336
    | 1, _ => s8337
    | 2, _ => s8338
    | 3, _ => s8339
    | 4, _ => s8340
    | 5, _ => s8341
    | 6, _ => s8342
    | 7, _ => s8343
    | 8, _ => s8344
    | j+9, h => absurd h (by omega))
theorem s8355 : all 32 13 1 (pl (pf 33 16 0 (good 500 cert))) = true :=
  all_split 31 13 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8346
  (fun k h => match k, h with
    | 0, _ => s8347
    | 1, _ => s8348
    | 2, _ => s8349
    | 3, _ => s8350
    | 4, _ => s8351
    | 5, _ => s8352
    | 6, _ => s8353
    | 7, _ => s8354
    | j+8, h => absurd h (by omega))
theorem s8366 : all 33 15 0 (pf 33 16 0 (good 500 cert)) = true :=
  all_split 32 15 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8355
  (fun k h => match k, h with
    | 0, _ => s8356
    | 1, _ => s8357
    | 2, _ => s8358
    | 3, _ => s8359
    | 4, _ => s8360
    | 5, _ => s8361
    | 6, _ => s8362
    | 7, _ => s8363
    | 8, _ => s8364
    | 9, _ => s8365
    | j+10, h => absurd h (by omega))
theorem s8379 : all 33 16 0 (pf 33 15 0 (good 500 cert)) = true :=
  all_split 32 16 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8367
  (fun k h => match k, h with
    | 0, _ => s8368
    | 1, _ => s8369
    | 2, _ => s8370
    | 3, _ => s8371
    | 4, _ => s8372
    | 5, _ => s8373
    | 6, _ => s8374
    | 7, _ => s8375
    | 8, _ => s8376
    | 9, _ => s8377
    | 10, _ => s8378
    | j+11, h => absurd h (by omega))
theorem s8391 : all 32 15 1 (pl (pf 33 14 0 (good 500 cert))) = true :=
  all_split 31 15 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8380
  (fun k h => match k, h with
    | 0, _ => s8381
    | 1, _ => s8382
    | 2, _ => s8383
    | 3, _ => s8384
    | 4, _ => s8385
    | 5, _ => s8386
    | 6, _ => s8387
    | 7, _ => s8388
    | 8, _ => s8389
    | 9, _ => s8390
    | j+10, h => absurd h (by omega))
theorem s8404 : all 33 17 0 (pf 33 14 0 (good 500 cert)) = true :=
  all_split 32 17 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8391
  (fun k h => match k, h with
    | 0, _ => s8392
    | 1, _ => s8393
    | 2, _ => s8394
    | 3, _ => s8395
    | 4, _ => s8396
    | 5, _ => s8397
    | 6, _ => s8398
    | 7, _ => s8399
    | 8, _ => s8400
    | 9, _ => s8401
    | 10, _ => s8402
    | 11, _ => s8403
    | j+12, h => absurd h (by omega))
theorem s8419 : all 33 18 0 (pf 33 13 0 (good 500 cert)) = true :=
  all_split 32 18 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8405
  (fun k h => match k, h with
    | 0, _ => s8406
    | 1, _ => s8407
    | 2, _ => s8408
    | 3, _ => s8409
    | 4, _ => s8410
    | 5, _ => s8411
    | 6, _ => s8412
    | 7, _ => s8413
    | 8, _ => s8414
    | 9, _ => s8415
    | 10, _ => s8416
    | 11, _ => s8417
    | 12, _ => s8418
    | j+13, h => absurd h (by omega))
theorem s8433 : all 32 17 1 (pl (pf 33 12 0 (good 500 cert))) = true :=
  all_split 31 17 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8420
  (fun k h => match k, h with
    | 0, _ => s8421
    | 1, _ => s8422
    | 2, _ => s8423
    | 3, _ => s8424
    | 4, _ => s8425
    | 5, _ => s8426
    | 6, _ => s8427
    | 7, _ => s8428
    | 8, _ => s8429
    | 9, _ => s8430
    | 10, _ => s8431
    | 11, _ => s8432
    | j+12, h => absurd h (by omega))
theorem s8448 : all 33 19 0 (pf 33 12 0 (good 500 cert)) = true :=
  all_split 32 19 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8433
  (fun k h => match k, h with
    | 0, _ => s8434
    | 1, _ => s8435
    | 2, _ => s8436
    | 3, _ => s8437
    | 4, _ => s8438
    | 5, _ => s8439
    | 6, _ => s8440
    | 7, _ => s8441
    | 8, _ => s8442
    | 9, _ => s8443
    | 10, _ => s8444
    | 11, _ => s8445
    | 12, _ => s8446
    | 13, _ => s8447
    | j+14, h => absurd h (by omega))
theorem s8465 : all 33 20 0 (pf 33 11 0 (good 500 cert)) = true :=
  all_split 32 20 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8449
  (fun k h => match k, h with
    | 0, _ => s8450
    | 1, _ => s8451
    | 2, _ => s8452
    | 3, _ => s8453
    | 4, _ => s8454
    | 5, _ => s8455
    | 6, _ => s8456
    | 7, _ => s8457
    | 8, _ => s8458
    | 9, _ => s8459
    | 10, _ => s8460
    | 11, _ => s8461
    | 12, _ => s8462
    | 13, _ => s8463
    | 14, _ => s8464
    | j+15, h => absurd h (by omega))
theorem s8479 : all 31 17 2 (pl (pl (pf 33 10 0 (good 500 cert)))) = true :=
  all_split 30 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s8466
  (fun k h => match k, h with
    | 0, _ => s8467
    | 1, _ => s8468
    | 2, _ => s8469
    | 3, _ => s8470
    | 4, _ => s8471
    | 5, _ => s8472
    | 6, _ => s8473
    | 7, _ => s8474
    | 8, _ => s8475
    | 9, _ => s8476
    | 10, _ => s8477
    | 11, _ => s8478
    | j+12, h => absurd h (by omega))
theorem s8494 : all 32 19 1 (pl (pf 33 10 0 (good 500 cert))) = true :=
  all_split 31 19 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8479
  (fun k h => match k, h with
    | 0, _ => s8480
    | 1, _ => s8481
    | 2, _ => s8482
    | 3, _ => s8483
    | 4, _ => s8484
    | 5, _ => s8485
    | 6, _ => s8486
    | 7, _ => s8487
    | 8, _ => s8488
    | 9, _ => s8489
    | 10, _ => s8490
    | 11, _ => s8491
    | 12, _ => s8492
    | 13, _ => s8493
    | j+14, h => absurd h (by omega))
theorem s8511 : all 33 21 0 (pf 33 10 0 (good 500 cert)) = true :=
  all_split 32 21 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8494
  (fun k h => match k, h with
    | 0, _ => s8495
    | 1, _ => s8496
    | 2, _ => s8497
    | 3, _ => s8498
    | 4, _ => s8499
    | 5, _ => s8500
    | 6, _ => s8501
    | 7, _ => s8502
    | 8, _ => s8503
    | 9, _ => s8504
    | 10, _ => s8505
    | 11, _ => s8506
    | 12, _ => s8507
    | 13, _ => s8508
    | 14, _ => s8509
    | 15, _ => s8510
    | j+16, h => absurd h (by omega))
theorem s8528 : all 31 19 2 (pl (pl (pf 33 8 0 (good 500 cert)))) = true :=
  all_split 30 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s8513
  (fun k h => match k, h with
    | 0, _ => s8514
    | 1, _ => s8515
    | 2, _ => s8516
    | 3, _ => s8517
    | 4, _ => s8518
    | 5, _ => s8519
    | 6, _ => s8520
    | 7, _ => s8521
    | 8, _ => s8522
    | 9, _ => s8523
    | 10, _ => s8524
    | 11, _ => s8525
    | 12, _ => s8526
    | 13, _ => s8527
    | j+14, h => absurd h (by omega))
theorem s8545 : all 32 21 1 (pl (pf 33 8 0 (good 500 cert))) = true :=
  all_split 31 21 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8528
  (fun k h => match k, h with
    | 0, _ => s8529
    | 1, _ => s8530
    | 2, _ => s8531
    | 3, _ => s8532
    | 4, _ => s8533
    | 5, _ => s8534
    | 6, _ => s8535
    | 7, _ => s8536
    | 8, _ => s8537
    | 9, _ => s8538
    | 10, _ => s8539
    | 11, _ => s8540
    | 12, _ => s8541
    | 13, _ => s8542
    | 14, _ => s8543
    | 15, _ => s8544
    | j+16, h => absurd h (by omega))
theorem s8564 : all 33 23 0 (pf 33 8 0 (good 500 cert)) = true :=
  all_split 32 23 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8545
  (fun k h => match k, h with
    | 0, _ => s8546
    | 1, _ => s8547
    | 2, _ => s8548
    | 3, _ => s8549
    | 4, _ => s8550
    | 5, _ => s8551
    | 6, _ => s8552
    | 7, _ => s8553
    | 8, _ => s8554
    | 9, _ => s8555
    | 10, _ => s8556
    | 11, _ => s8557
    | 12, _ => s8558
    | 13, _ => s8559
    | 14, _ => s8560
    | 15, _ => s8561
    | 16, _ => s8562
    | 17, _ => s8563
    | j+18, h => absurd h (by omega))
theorem s8581 : all 31 20 2 (pl (pl (pf 33 7 0 (good 500 cert)))) = true :=
  all_split 30 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s8565
  (fun k h => match k, h with
    | 0, _ => s8566
    | 1, _ => s8567
    | 2, _ => s8568
    | 3, _ => s8569
    | 4, _ => s8570
    | 5, _ => s8571
    | 6, _ => s8572
    | 7, _ => s8573
    | 8, _ => s8574
    | 9, _ => s8575
    | 10, _ => s8576
    | 11, _ => s8577
    | 12, _ => s8578
    | 13, _ => s8579
    | 14, _ => s8580
    | j+15, h => absurd h (by omega))
theorem s8599 : all 32 22 1 (pl (pf 33 7 0 (good 500 cert))) = true :=
  all_split 31 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8581
  (fun k h => match k, h with
    | 0, _ => s8582
    | 1, _ => s8583
    | 2, _ => s8584
    | 3, _ => s8585
    | 4, _ => s8586
    | 5, _ => s8587
    | 6, _ => s8588
    | 7, _ => s8589
    | 8, _ => s8590
    | 9, _ => s8591
    | 10, _ => s8592
    | 11, _ => s8593
    | 12, _ => s8594
    | 13, _ => s8595
    | 14, _ => s8596
    | 15, _ => s8597
    | 16, _ => s8598
    | j+17, h => absurd h (by omega))
theorem s8619 : all 33 24 0 (pf 33 7 0 (good 500 cert)) = true :=
  all_split 32 24 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8599
  (fun k h => match k, h with
    | 0, _ => s8600
    | 1, _ => s8601
    | 2, _ => s8602
    | 3, _ => s8603
    | 4, _ => s8604
    | 5, _ => s8605
    | 6, _ => s8606
    | 7, _ => s8607
    | 8, _ => s8608
    | 9, _ => s8609
    | 10, _ => s8610
    | 11, _ => s8611
    | 12, _ => s8612
    | 13, _ => s8613
    | 14, _ => s8614
    | 15, _ => s8615
    | 16, _ => s8616
    | 17, _ => s8617
    | 18, _ => s8618
    | j+19, h => absurd h (by omega))
theorem s8637 : all 31 21 2 (pl (pl (pf 33 6 0 (good 500 cert)))) = true :=
  all_split 30 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s8620
  (fun k h => match k, h with
    | 0, _ => s8621
    | 1, _ => s8622
    | 2, _ => s8623
    | 3, _ => s8624
    | 4, _ => s8625
    | 5, _ => s8626
    | 6, _ => s8627
    | 7, _ => s8628
    | 8, _ => s8629
    | 9, _ => s8630
    | 10, _ => s8631
    | 11, _ => s8632
    | 12, _ => s8633
    | 13, _ => s8634
    | 14, _ => s8635
    | 15, _ => s8636
    | j+16, h => absurd h (by omega))
theorem s8656 : all 32 23 1 (pl (pf 33 6 0 (good 500 cert))) = true :=
  all_split 31 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8637
  (fun k h => match k, h with
    | 0, _ => s8638
    | 1, _ => s8639
    | 2, _ => s8640
    | 3, _ => s8641
    | 4, _ => s8642
    | 5, _ => s8643
    | 6, _ => s8644
    | 7, _ => s8645
    | 8, _ => s8646
    | 9, _ => s8647
    | 10, _ => s8648
    | 11, _ => s8649
    | 12, _ => s8650
    | 13, _ => s8651
    | 14, _ => s8652
    | 15, _ => s8653
    | 16, _ => s8654
    | 17, _ => s8655
    | j+18, h => absurd h (by omega))
theorem s8677 : all 33 25 0 (pf 33 6 0 (good 500 cert)) = true :=
  all_split 32 25 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8656
  (fun k h => match k, h with
    | 0, _ => s8657
    | 1, _ => s8658
    | 2, _ => s8659
    | 3, _ => s8660
    | 4, _ => s8661
    | 5, _ => s8662
    | 6, _ => s8663
    | 7, _ => s8664
    | 8, _ => s8665
    | 9, _ => s8666
    | 10, _ => s8667
    | 11, _ => s8668
    | 12, _ => s8669
    | 13, _ => s8670
    | 14, _ => s8671
    | 15, _ => s8672
    | 16, _ => s8673
    | 17, _ => s8674
    | 18, _ => s8675
    | 19, _ => s8676
    | j+20, h => absurd h (by omega))
theorem s8696 : all 30 21 3 (pl (pl (pl (pf 33 4 0 (good 500 cert))))) = true :=
  all_split 29 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s8679
  (fun k h => match k, h with
    | 0, _ => s8680
    | 1, _ => s8681
    | 2, _ => s8682
    | 3, _ => s8683
    | 4, _ => s8684
    | 5, _ => s8685
    | 6, _ => s8686
    | 7, _ => s8687
    | 8, _ => s8688
    | 9, _ => s8689
    | 10, _ => s8690
    | 11, _ => s8691
    | 12, _ => s8692
    | 13, _ => s8693
    | 14, _ => s8694
    | 15, _ => s8695
    | j+16, h => absurd h (by omega))
theorem s8715 : all 31 23 2 (pl (pl (pf 33 4 0 (good 500 cert)))) = true :=
  all_split 30 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s8696
  (fun k h => match k, h with
    | 0, _ => s8697
    | 1, _ => s8698
    | 2, _ => s8699
    | 3, _ => s8700
    | 4, _ => s8701
    | 5, _ => s8702
    | 6, _ => s8703
    | 7, _ => s8704
    | 8, _ => s8705
    | 9, _ => s8706
    | 10, _ => s8707
    | 11, _ => s8708
    | 12, _ => s8709
    | 13, _ => s8710
    | 14, _ => s8711
    | 15, _ => s8712
    | 16, _ => s8713
    | 17, _ => s8714
    | j+18, h => absurd h (by omega))
theorem s8736 : all 32 25 1 (pl (pf 33 4 0 (good 500 cert))) = true :=
  all_split 31 25 1 _ (by omega)
  (fun h => absurd h (by decide))
  s8715
  (fun k h => match k, h with
    | 0, _ => s8716
    | 1, _ => s8717
    | 2, _ => s8718
    | 3, _ => s8719
    | 4, _ => s8720
    | 5, _ => s8721
    | 6, _ => s8722
    | 7, _ => s8723
    | 8, _ => s8724
    | 9, _ => s8725
    | 10, _ => s8726
    | 11, _ => s8727
    | 12, _ => s8728
    | 13, _ => s8729
    | 14, _ => s8730
    | 15, _ => s8731
    | 16, _ => s8732
    | 17, _ => s8733
    | 18, _ => s8734
    | 19, _ => s8735
    | j+20, h => absurd h (by omega))
theorem s8759 : all 33 27 0 (pf 33 4 0 (good 500 cert)) = true :=
  all_split 32 27 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8736
  (fun k h => match k, h with
    | 0, _ => s8737
    | 1, _ => s8738
    | 2, _ => s8739
    | 3, _ => s8740
    | 4, _ => s8741
    | 5, _ => s8742
    | 6, _ => s8743
    | 7, _ => s8744
    | 8, _ => s8745
    | 9, _ => s8746
    | 10, _ => s8747
    | 11, _ => s8748
    | 12, _ => s8749
    | 13, _ => s8750
    | 14, _ => s8751
    | 15, _ => s8752
    | 16, _ => s8753
    | 17, _ => s8754
    | 18, _ => s8755
    | 19, _ => s8756
    | 20, _ => s8757
    | 21, _ => s8758
    | j+22, h => absurd h (by omega))
theorem s8762 : all 34 33 0 (good 500 cert) = true :=
  all_split 33 33 0 _ (by omega)
  (fun h => absurd h (by decide))
  s8252
  (fun k h => match k, h with
    | 0, _ => s8253
    | 1, _ => s8254
    | 2, _ => s8256
    | 3, _ => s8257
    | 4, _ => s8261
    | 5, _ => s8266
    | 6, _ => s8274
    | 7, _ => s8275
    | 8, _ => s8288
    | 9, _ => s8301
    | 10, _ => s8316
    | 11, _ => s8326
    | 12, _ => s8345
    | 13, _ => s8366
    | 14, _ => s8379
    | 15, _ => s8404
    | 16, _ => s8419
    | 17, _ => s8448
    | 18, _ => s8465
    | 19, _ => s8511
    | 20, _ => s8512
    | 21, _ => s8564
    | 22, _ => s8619
    | 23, _ => s8677
    | 24, _ => s8678
    | 25, _ => s8759
    | 26, _ => s8760
    | 27, _ => s8761
    | j+28, h => absurd h (by omega))

theorem checked (n : Nat) (h : n ≤ 33) : checkLen 500 cert 33 n = true :=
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
  | 25, _ => s397
  | 26, _ => s637
  | 27, _ => s1058
  | 28, _ => s1648
  | 29, _ => s2619
  | 30, _ => s3670
  | 31, _ => s5303
  | 32, _ => s6619
  | 33, _ => s8762
  | k+34, h => absurd h (by omega)

/-- Every closed program of at most 33 bits: the verdict is exactly existence of a beta-normal form. -/
theorem closed (t : Term) (hc : fvb t = 0) (h : size t ≤ 33) : diverges 500 t = false ↔ WN t :=
  verdict 500 33 cert (fun _ h => Tree.sound table table_ok _ _ h) checked t (by omega)

#print axioms closed

end BLC.Bound33
