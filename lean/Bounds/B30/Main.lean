import Bounds.B30.L0
import Bounds.B30.L1
import Bounds.B30.L2
import Bounds.B30.L3
import Bounds.B30.L4
import Bounds.B30.L5
import Bounds.B30.L6
import Bounds.B30.L7
import Bounds.B30.L8
import Bounds.B30.L9
import Bounds.B30.L10
import Bounds.B30.L11
import Bounds.B30.L12
import Bounds.B30.L13
import Bounds.B30.L14
import Bounds.B30.L15
import Bounds.B30.L16
import Bounds.B30.L17
import Bounds.B30.L18
import Bounds.B30.L19
import Bounds.B30.L20
import Bounds.B30.L21
import Bounds.B30.L22
import Bounds.B30.L23
import Bounds.B30.L24
import Bounds.B30.L25
import Bounds.B30.L26
import Bounds.B30.L27
import Bounds.B30.L28
import Bounds.B30.L29
import Bounds.B30.L30
import Bounds.B30.L31
import Bounds.B30.L32
import Bounds.B30.L33
import Bounds.B30.L34
import Bounds.B30.L35
import Bounds.B30.L36
import Bounds.B30.L37
import Bounds.B30.L38
import Bounds.B30.L39
import Bounds.B30.L40
import Bounds.B30.L41
import Bounds.B30.L42
import Bounds.B30.L43
import Bounds.B30.L44
import Bounds.B30.L45
import Bounds.B30.L46
import Bounds.B30.L47
import Bounds.B30.L48
import Bounds.B30.L49
import Bounds.B30.L50
import Bounds.B30.L51
import Bounds.B30.L52
namespace BLC.Bound30
open Term
set_option maxRecDepth 100000
theorem s36 : all 21 20 5 (good 200 cert) = true :=
  all_split 20 20 5 _ (by omega)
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
theorem s54 : all 22 21 4 (good 200 cert) = true :=
  all_split 21 21 4 _ (by omega)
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
theorem s71 : all 22 20 5 (pl (good 200 cert)) = true :=
  all_split 21 20 5 _ (by omega)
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
theorem s89 : all 23 22 4 (good 200 cert) = true :=
  all_split 22 22 4 _ (by omega)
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
theorem s107 : all 23 21 4 (pl (good 200 cert)) = true :=
  all_split 22 21 4 _ (by omega)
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
theorem s126 : all 24 23 3 (good 200 cert) = true :=
  all_split 23 23 3 _ (by omega)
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
theorem s143 : all 23 20 5 (pl (pl (good 200 cert))) = true :=
  all_split 22 20 5 _ (by omega)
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
theorem s161 : all 24 22 4 (pl (good 200 cert)) = true :=
  all_split 23 22 4 _ (by omega)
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
theorem s196 : all 24 20 3 (pf 24 2 3 (good 200 cert)) = true :=
  all_split 23 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s180
  (fun k h => match k, h with
    | 0, _ => s181
    | 1, _ => s182
    | 2, _ => s183
    | 3, _ => s184
    | 4, _ => s185
    | 5, _ => s186
    | 6, _ => s187
    | 7, _ => s188
    | 8, _ => s189
    | 9, _ => s190
    | 10, _ => s191
    | 11, _ => s192
    | 12, _ => s193
    | 13, _ => s194
    | 14, _ => s195
    | j+15, h => absurd h (by omega))
theorem s197 : all 25 24 3 (good 200 cert) = true :=
  all_split 24 24 3 _ (by omega)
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
    | 18, _ => s196
    | j+19, h => absurd h (by omega))
theorem s215 : all 24 21 4 (pl (pl (good 200 cert))) = true :=
  all_split 23 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s198
  (fun k h => match k, h with
    | 0, _ => s199
    | 1, _ => s200
    | 2, _ => s201
    | 3, _ => s202
    | 4, _ => s203
    | 5, _ => s204
    | 6, _ => s205
    | 7, _ => s206
    | 8, _ => s207
    | 9, _ => s208
    | 10, _ => s209
    | 11, _ => s210
    | 12, _ => s211
    | 13, _ => s212
    | 14, _ => s213
    | 15, _ => s214
    | j+16, h => absurd h (by omega))
theorem s234 : all 25 23 3 (pl (good 200 cert)) = true :=
  all_split 24 23 3 _ (by omega)
  (fun h => absurd h (by decide))
  s215
  (fun k h => match k, h with
    | 0, _ => s216
    | 1, _ => s217
    | 2, _ => s218
    | 3, _ => s219
    | 4, _ => s220
    | 5, _ => s221
    | 6, _ => s222
    | 7, _ => s223
    | 8, _ => s224
    | 9, _ => s225
    | 10, _ => s226
    | 11, _ => s227
    | 12, _ => s228
    | 13, _ => s229
    | 14, _ => s230
    | 15, _ => s231
    | 16, _ => s232
    | 17, _ => s233
    | j+18, h => absurd h (by omega))
theorem s269 : all 25 20 2 (pf 25 3 2 (good 200 cert)) = true :=
  all_split 24 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s253
  (fun k h => match k, h with
    | 0, _ => s254
    | 1, _ => s255
    | 2, _ => s256
    | 3, _ => s257
    | 4, _ => s258
    | 5, _ => s259
    | 6, _ => s260
    | 7, _ => s261
    | 8, _ => s262
    | 9, _ => s263
    | 10, _ => s264
    | 11, _ => s265
    | 12, _ => s266
    | 13, _ => s267
    | 14, _ => s268
    | j+15, h => absurd h (by omega))
theorem s287 : all 25 21 2 (pf 25 2 2 (good 200 cert)) = true :=
  all_split 24 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s270
  (fun k h => match k, h with
    | 0, _ => s271
    | 1, _ => s272
    | 2, _ => s273
    | 3, _ => s274
    | 4, _ => s275
    | 5, _ => s276
    | 6, _ => s277
    | 7, _ => s278
    | 8, _ => s279
    | 9, _ => s280
    | 10, _ => s281
    | 11, _ => s282
    | 12, _ => s283
    | 13, _ => s284
    | 14, _ => s285
    | 15, _ => s286
    | j+16, h => absurd h (by omega))
theorem s288 : all 26 25 2 (good 200 cert) = true :=
  all_split 25 25 2 _ (by omega)
  (fun h => absurd h (by decide))
  s234
  (fun k h => match k, h with
    | 0, _ => s235
    | 1, _ => s236
    | 2, _ => s237
    | 3, _ => s238
    | 4, _ => s239
    | 5, _ => s240
    | 6, _ => s241
    | 7, _ => s242
    | 8, _ => s243
    | 9, _ => s244
    | 10, _ => s245
    | 11, _ => s246
    | 12, _ => s247
    | 13, _ => s248
    | 14, _ => s249
    | 15, _ => s250
    | 16, _ => s251
    | 17, _ => s252
    | 18, _ => s269
    | 19, _ => s287
    | j+20, h => absurd h (by omega))
theorem s305 : all 24 20 5 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 23 20 5 _ (by omega)
  (fun h => absurd h (by decide))
  s289
  (fun k h => match k, h with
    | 0, _ => s290
    | 1, _ => s291
    | 2, _ => s292
    | 3, _ => s293
    | 4, _ => s294
    | 5, _ => s295
    | 6, _ => s296
    | 7, _ => s297
    | 8, _ => s298
    | 9, _ => s299
    | 10, _ => s300
    | 11, _ => s301
    | 12, _ => s302
    | 13, _ => s303
    | 14, _ => s304
    | j+15, h => absurd h (by omega))
theorem s323 : all 25 22 4 (pl (pl (good 200 cert))) = true :=
  all_split 24 22 4 _ (by omega)
  (fun h => absurd h (by decide))
  s305
  (fun k h => match k, h with
    | 0, _ => s306
    | 1, _ => s307
    | 2, _ => s308
    | 3, _ => s309
    | 4, _ => s310
    | 5, _ => s311
    | 6, _ => s312
    | 7, _ => s313
    | 8, _ => s314
    | 9, _ => s315
    | 10, _ => s316
    | 11, _ => s317
    | 12, _ => s318
    | 13, _ => s319
    | 14, _ => s320
    | 15, _ => s321
    | 16, _ => s322
    | j+17, h => absurd h (by omega))
theorem s358 : all 25 20 3 (pf 25 2 3 (pl (good 200 cert))) = true :=
  all_split 24 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s342
  (fun k h => match k, h with
    | 0, _ => s343
    | 1, _ => s344
    | 2, _ => s345
    | 3, _ => s346
    | 4, _ => s347
    | 5, _ => s348
    | 6, _ => s349
    | 7, _ => s350
    | 8, _ => s351
    | 9, _ => s352
    | 10, _ => s353
    | 11, _ => s354
    | 12, _ => s355
    | 13, _ => s356
    | 14, _ => s357
    | j+15, h => absurd h (by omega))
theorem s359 : all 26 24 3 (pl (good 200 cert)) = true :=
  all_split 25 24 3 _ (by omega)
  (fun h => absurd h (by decide))
  s323
  (fun k h => match k, h with
    | 0, _ => s324
    | 1, _ => s325
    | 2, _ => s326
    | 3, _ => s327
    | 4, _ => s328
    | 5, _ => s329
    | 6, _ => s330
    | 7, _ => s331
    | 8, _ => s332
    | 9, _ => s333
    | 10, _ => s334
    | 11, _ => s335
    | 12, _ => s336
    | 13, _ => s337
    | 14, _ => s338
    | 15, _ => s339
    | 16, _ => s340
    | 17, _ => s341
    | 18, _ => s358
    | j+19, h => absurd h (by omega))
theorem s363 : all 26 4 2 (pf 26 20 2 (good 200 cert)) = true :=
  all_split 25 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s362
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s395 : all 26 20 2 (pf 26 4 2 (good 200 cert)) = true :=
  all_split 25 20 2 _ (by omega)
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
    | j+15, h => absurd h (by omega))
theorem s413 : all 26 21 2 (pf 26 3 2 (good 200 cert)) = true :=
  all_split 25 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s396
  (fun k h => match k, h with
    | 0, _ => s397
    | 1, _ => s398
    | 2, _ => s399
    | 3, _ => s400
    | 4, _ => s401
    | 5, _ => s402
    | 6, _ => s403
    | 7, _ => s404
    | 8, _ => s405
    | 9, _ => s406
    | 10, _ => s407
    | 11, _ => s408
    | 12, _ => s409
    | 13, _ => s410
    | 14, _ => s411
    | 15, _ => s412
    | j+16, h => absurd h (by omega))
theorem s430 : all 25 20 3 (pl (pf 26 2 2 (good 200 cert))) = true :=
  all_split 24 20 3 _ (by omega)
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
    | j+15, h => absurd h (by omega))
theorem s448 : all 26 22 2 (pf 26 2 2 (good 200 cert)) = true :=
  all_split 25 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s430
  (fun k h => match k, h with
    | 0, _ => s431
    | 1, _ => s432
    | 2, _ => s433
    | 3, _ => s434
    | 4, _ => s435
    | 5, _ => s436
    | 6, _ => s437
    | 7, _ => s438
    | 8, _ => s439
    | 9, _ => s440
    | 10, _ => s441
    | 11, _ => s442
    | 12, _ => s443
    | 13, _ => s444
    | 14, _ => s445
    | 15, _ => s446
    | 16, _ => s447
    | j+17, h => absurd h (by omega))
theorem s449 : all 27 26 2 (good 200 cert) = true :=
  all_split 26 26 2 _ (by omega)
  (fun h => absurd h (by decide))
  s359
  (fun k h => match k, h with
    | 0, _ => s360
    | 1, _ => s361
    | 2, _ => s363
    | 3, _ => s364
    | 4, _ => s365
    | 5, _ => s366
    | 6, _ => s367
    | 7, _ => s368
    | 8, _ => s369
    | 9, _ => s370
    | 10, _ => s371
    | 11, _ => s372
    | 12, _ => s373
    | 13, _ => s374
    | 14, _ => s375
    | 15, _ => s376
    | 16, _ => s377
    | 17, _ => s378
    | 18, _ => s395
    | 19, _ => s413
    | 20, _ => s448
    | j+21, h => absurd h (by omega))
theorem s467 : all 25 21 4 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 24 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s450
  (fun k h => match k, h with
    | 0, _ => s451
    | 1, _ => s452
    | 2, _ => s453
    | 3, _ => s454
    | 4, _ => s455
    | 5, _ => s456
    | 6, _ => s457
    | 7, _ => s458
    | 8, _ => s459
    | 9, _ => s460
    | 10, _ => s461
    | 11, _ => s462
    | 12, _ => s463
    | 13, _ => s464
    | 14, _ => s465
    | 15, _ => s466
    | j+16, h => absurd h (by omega))
theorem s486 : all 26 23 3 (pl (pl (good 200 cert))) = true :=
  all_split 25 23 3 _ (by omega)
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
    | 15, _ => s483
    | 16, _ => s484
    | 17, _ => s485
    | j+18, h => absurd h (by omega))
theorem s521 : all 26 20 2 (pf 26 3 2 (pl (good 200 cert))) = true :=
  all_split 25 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s505
  (fun k h => match k, h with
    | 0, _ => s506
    | 1, _ => s507
    | 2, _ => s508
    | 3, _ => s509
    | 4, _ => s510
    | 5, _ => s511
    | 6, _ => s512
    | 7, _ => s513
    | 8, _ => s514
    | 9, _ => s515
    | 10, _ => s516
    | 11, _ => s517
    | 12, _ => s518
    | 13, _ => s519
    | 14, _ => s520
    | j+15, h => absurd h (by omega))
theorem s539 : all 26 21 2 (pf 26 2 2 (pl (good 200 cert))) = true :=
  all_split 25 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s522
  (fun k h => match k, h with
    | 0, _ => s523
    | 1, _ => s524
    | 2, _ => s525
    | 3, _ => s526
    | 4, _ => s527
    | 5, _ => s528
    | 6, _ => s529
    | 7, _ => s530
    | 8, _ => s531
    | 9, _ => s532
    | 10, _ => s533
    | 11, _ => s534
    | 12, _ => s535
    | 13, _ => s536
    | 14, _ => s537
    | 15, _ => s538
    | j+16, h => absurd h (by omega))
theorem s540 : all 27 25 2 (pl (good 200 cert)) = true :=
  all_split 26 25 2 _ (by omega)
  (fun h => absurd h (by decide))
  s486
  (fun k h => match k, h with
    | 0, _ => s487
    | 1, _ => s488
    | 2, _ => s489
    | 3, _ => s490
    | 4, _ => s491
    | 5, _ => s492
    | 6, _ => s493
    | 7, _ => s494
    | 8, _ => s495
    | 9, _ => s496
    | 10, _ => s497
    | 11, _ => s498
    | 12, _ => s499
    | 13, _ => s500
    | 14, _ => s501
    | 15, _ => s502
    | 16, _ => s503
    | 17, _ => s504
    | 18, _ => s521
    | 19, _ => s539
    | j+20, h => absurd h (by omega))
theorem s579 : all 26 21 2 (pl (pf 27 2 1 (good 200 cert))) = true :=
  all_split 25 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s562
  (fun k h => match k, h with
    | 0, _ => s563
    | 1, _ => s564
    | 2, _ => s565
    | 3, _ => s566
    | 4, _ => s567
    | 5, _ => s568
    | 6, _ => s569
    | 7, _ => s570
    | 8, _ => s571
    | 9, _ => s572
    | 10, _ => s573
    | 11, _ => s574
    | 12, _ => s575
    | 13, _ => s576
    | 14, _ => s577
    | 15, _ => s578
    | j+16, h => absurd h (by omega))
theorem s598 : all 27 23 1 (pf 27 2 1 (good 200 cert)) = true :=
  all_split 26 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s579
  (fun k h => match k, h with
    | 0, _ => s580
    | 1, _ => s581
    | 2, _ => s582
    | 3, _ => s583
    | 4, _ => s584
    | 5, _ => s585
    | 6, _ => s586
    | 7, _ => s587
    | 8, _ => s588
    | 9, _ => s589
    | 10, _ => s590
    | 11, _ => s591
    | 12, _ => s592
    | 13, _ => s593
    | 14, _ => s594
    | 15, _ => s595
    | 16, _ => s596
    | 17, _ => s597
    | j+18, h => absurd h (by omega))
theorem s599 : all 28 27 1 (good 200 cert) = true :=
  all_split 27 27 1 _ (by omega)
  (fun h => absurd h (by decide))
  s540
  (fun k h => match k, h with
    | 0, _ => s541
    | 1, _ => s542
    | 2, _ => s543
    | 3, _ => s544
    | 4, _ => s545
    | 5, _ => s546
    | 6, _ => s547
    | 7, _ => s548
    | 8, _ => s549
    | 9, _ => s550
    | 10, _ => s551
    | 11, _ => s552
    | 12, _ => s553
    | 13, _ => s554
    | 14, _ => s555
    | 15, _ => s556
    | 16, _ => s557
    | 17, _ => s558
    | 18, _ => s559
    | 19, _ => s560
    | 20, _ => s561
    | 21, _ => s598
    | j+22, h => absurd h (by omega))
theorem s616 : all 25 20 5 (pl (pl (pl (pl (good 200 cert))))) = true :=
  all_split 24 20 5 _ (by omega)
  (fun h => absurd h (by decide))
  s600
  (fun k h => match k, h with
    | 0, _ => s601
    | 1, _ => s602
    | 2, _ => s603
    | 3, _ => s604
    | 4, _ => s605
    | 5, _ => s606
    | 6, _ => s607
    | 7, _ => s608
    | 8, _ => s609
    | 9, _ => s610
    | 10, _ => s611
    | 11, _ => s612
    | 12, _ => s613
    | 13, _ => s614
    | 14, _ => s615
    | j+15, h => absurd h (by omega))
theorem s634 : all 26 22 4 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 25 22 4 _ (by omega)
  (fun h => absurd h (by decide))
  s616
  (fun k h => match k, h with
    | 0, _ => s617
    | 1, _ => s618
    | 2, _ => s619
    | 3, _ => s620
    | 4, _ => s621
    | 5, _ => s622
    | 6, _ => s623
    | 7, _ => s624
    | 8, _ => s625
    | 9, _ => s626
    | 10, _ => s627
    | 11, _ => s628
    | 12, _ => s629
    | 13, _ => s630
    | 14, _ => s631
    | 15, _ => s632
    | 16, _ => s633
    | j+17, h => absurd h (by omega))
theorem s669 : all 26 20 3 (pf 26 2 3 (pl (pl (good 200 cert)))) = true :=
  all_split 25 20 3 _ (by omega)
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
    | j+15, h => absurd h (by omega))
theorem s670 : all 27 24 3 (pl (pl (good 200 cert))) = true :=
  all_split 26 24 3 _ (by omega)
  (fun h => absurd h (by decide))
  s634
  (fun k h => match k, h with
    | 0, _ => s635
    | 1, _ => s636
    | 2, _ => s637
    | 3, _ => s638
    | 4, _ => s639
    | 5, _ => s640
    | 6, _ => s641
    | 7, _ => s642
    | 8, _ => s643
    | 9, _ => s644
    | 10, _ => s645
    | 11, _ => s646
    | 12, _ => s647
    | 13, _ => s648
    | 14, _ => s649
    | 15, _ => s650
    | 16, _ => s651
    | 17, _ => s652
    | 18, _ => s669
    | j+19, h => absurd h (by omega))
theorem s674 : all 27 4 2 (pf 27 20 2 (pl (good 200 cert))) = true :=
  all_split 26 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s673
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s706 : all 27 20 2 (pf 27 4 2 (pl (good 200 cert))) = true :=
  all_split 26 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s690
  (fun k h => match k, h with
    | 0, _ => s691
    | 1, _ => s692
    | 2, _ => s693
    | 3, _ => s694
    | 4, _ => s695
    | 5, _ => s696
    | 6, _ => s697
    | 7, _ => s698
    | 8, _ => s699
    | 9, _ => s700
    | 10, _ => s701
    | 11, _ => s702
    | 12, _ => s703
    | 13, _ => s704
    | 14, _ => s705
    | j+15, h => absurd h (by omega))
theorem s724 : all 27 21 2 (pf 27 3 2 (pl (good 200 cert))) = true :=
  all_split 26 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s707
  (fun k h => match k, h with
    | 0, _ => s708
    | 1, _ => s709
    | 2, _ => s710
    | 3, _ => s711
    | 4, _ => s712
    | 5, _ => s713
    | 6, _ => s714
    | 7, _ => s715
    | 8, _ => s716
    | 9, _ => s717
    | 10, _ => s718
    | 11, _ => s719
    | 12, _ => s720
    | 13, _ => s721
    | 14, _ => s722
    | 15, _ => s723
    | j+16, h => absurd h (by omega))
theorem s741 : all 26 20 3 (pl (pf 27 2 2 (pl (good 200 cert)))) = true :=
  all_split 25 20 3 _ (by omega)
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
    | 14, _ => s740
    | j+15, h => absurd h (by omega))
theorem s759 : all 27 22 2 (pf 27 2 2 (pl (good 200 cert))) = true :=
  all_split 26 22 2 _ (by omega)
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
    | 15, _ => s757
    | 16, _ => s758
    | j+17, h => absurd h (by omega))
theorem s760 : all 28 26 2 (pl (good 200 cert)) = true :=
  all_split 27 26 2 _ (by omega)
  (fun h => absurd h (by decide))
  s670
  (fun k h => match k, h with
    | 0, _ => s671
    | 1, _ => s672
    | 2, _ => s674
    | 3, _ => s675
    | 4, _ => s676
    | 5, _ => s677
    | 6, _ => s678
    | 7, _ => s679
    | 8, _ => s680
    | 9, _ => s681
    | 10, _ => s682
    | 11, _ => s683
    | 12, _ => s684
    | 13, _ => s685
    | 14, _ => s686
    | 15, _ => s687
    | 16, _ => s688
    | 17, _ => s689
    | 18, _ => s706
    | 19, _ => s724
    | 20, _ => s759
    | j+21, h => absurd h (by omega))
theorem s764 : all 28 4 1 (pf 28 22 1 (good 200 cert)) = true :=
  all_split 27 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s763
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s768 : all 28 6 1 (pf 28 20 1 (good 200 cert)) = true :=
  all_split 27 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s766
  (fun k h => match k, h with
    | 0, _ => s767
    | j+1, h => absurd h (by omega))
theorem s798 : all 28 20 1 (pf 28 6 1 (good 200 cert)) = true :=
  all_split 27 20 1 _ (by omega)
  (fun h => absurd h (by decide))
  s782
  (fun k h => match k, h with
    | 0, _ => s783
    | 1, _ => s784
    | 2, _ => s785
    | 3, _ => s786
    | 4, _ => s787
    | 5, _ => s788
    | 6, _ => s789
    | 7, _ => s790
    | 8, _ => s791
    | 9, _ => s792
    | 10, _ => s793
    | 11, _ => s794
    | 12, _ => s795
    | 13, _ => s796
    | 14, _ => s797
    | j+15, h => absurd h (by omega))
theorem s816 : all 27 20 2 (pl (pf 28 4 1 (good 200 cert))) = true :=
  all_split 26 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s800
  (fun k h => match k, h with
    | 0, _ => s801
    | 1, _ => s802
    | 2, _ => s803
    | 3, _ => s804
    | 4, _ => s805
    | 5, _ => s806
    | 6, _ => s807
    | 7, _ => s808
    | 8, _ => s809
    | 9, _ => s810
    | 10, _ => s811
    | 11, _ => s812
    | 12, _ => s813
    | 13, _ => s814
    | 14, _ => s815
    | j+15, h => absurd h (by omega))
theorem s834 : all 28 22 1 (pf 28 4 1 (good 200 cert)) = true :=
  all_split 27 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s816
  (fun k h => match k, h with
    | 0, _ => s817
    | 1, _ => s818
    | 2, _ => s819
    | 3, _ => s820
    | 4, _ => s821
    | 5, _ => s822
    | 6, _ => s823
    | 7, _ => s824
    | 8, _ => s825
    | 9, _ => s826
    | 10, _ => s827
    | 11, _ => s828
    | 12, _ => s829
    | 13, _ => s830
    | 14, _ => s831
    | 15, _ => s832
    | 16, _ => s833
    | j+17, h => absurd h (by omega))
theorem s852 : all 26 20 3 (pl (pl (pf 28 2 1 (good 200 cert)))) = true :=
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
theorem s870 : all 27 22 2 (pl (pf 28 2 1 (good 200 cert))) = true :=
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
theorem s890 : all 28 24 1 (pf 28 2 1 (good 200 cert)) = true :=
  all_split 27 24 1 _ (by omega)
  (fun h => absurd h (by decide))
  s870
  (fun k h => match k, h with
    | 0, _ => s871
    | 1, _ => s872
    | 2, _ => s873
    | 3, _ => s874
    | 4, _ => s875
    | 5, _ => s876
    | 6, _ => s877
    | 7, _ => s878
    | 8, _ => s879
    | 9, _ => s880
    | 10, _ => s881
    | 11, _ => s882
    | 12, _ => s883
    | 13, _ => s884
    | 14, _ => s885
    | 15, _ => s886
    | 16, _ => s887
    | 17, _ => s888
    | 18, _ => s889
    | j+19, h => absurd h (by omega))
theorem s891 : all 29 28 1 (good 200 cert) = true :=
  all_split 28 28 1 _ (by omega)
  (fun h => absurd h (by decide))
  s760
  (fun k h => match k, h with
    | 0, _ => s761
    | 1, _ => s762
    | 2, _ => s764
    | 3, _ => s765
    | 4, _ => s768
    | 5, _ => s769
    | 6, _ => s770
    | 7, _ => s771
    | 8, _ => s772
    | 9, _ => s773
    | 10, _ => s774
    | 11, _ => s775
    | 12, _ => s776
    | 13, _ => s777
    | 14, _ => s778
    | 15, _ => s779
    | 16, _ => s780
    | 17, _ => s781
    | 18, _ => s798
    | 19, _ => s799
    | 20, _ => s834
    | 21, _ => s835
    | 22, _ => s890
    | j+23, h => absurd h (by omega))
theorem s909 : all 26 21 4 (pl (pl (pl (pl (good 200 cert))))) = true :=
  all_split 25 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s892
  (fun k h => match k, h with
    | 0, _ => s893
    | 1, _ => s894
    | 2, _ => s895
    | 3, _ => s896
    | 4, _ => s897
    | 5, _ => s898
    | 6, _ => s899
    | 7, _ => s900
    | 8, _ => s901
    | 9, _ => s902
    | 10, _ => s903
    | 11, _ => s904
    | 12, _ => s905
    | 13, _ => s906
    | 14, _ => s907
    | 15, _ => s908
    | j+16, h => absurd h (by omega))
theorem s928 : all 27 23 3 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 26 23 3 _ (by omega)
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
    | 15, _ => s925
    | 16, _ => s926
    | 17, _ => s927
    | j+18, h => absurd h (by omega))
theorem s963 : all 27 20 2 (pf 27 3 2 (pl (pl (good 200 cert)))) = true :=
  all_split 26 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s947
  (fun k h => match k, h with
    | 0, _ => s948
    | 1, _ => s949
    | 2, _ => s950
    | 3, _ => s951
    | 4, _ => s952
    | 5, _ => s953
    | 6, _ => s954
    | 7, _ => s955
    | 8, _ => s956
    | 9, _ => s957
    | 10, _ => s958
    | 11, _ => s959
    | 12, _ => s960
    | 13, _ => s961
    | 14, _ => s962
    | j+15, h => absurd h (by omega))
theorem s981 : all 27 21 2 (pf 27 2 2 (pl (pl (good 200 cert)))) = true :=
  all_split 26 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s964
  (fun k h => match k, h with
    | 0, _ => s965
    | 1, _ => s966
    | 2, _ => s967
    | 3, _ => s968
    | 4, _ => s969
    | 5, _ => s970
    | 6, _ => s971
    | 7, _ => s972
    | 8, _ => s973
    | 9, _ => s974
    | 10, _ => s975
    | 11, _ => s976
    | 12, _ => s977
    | 13, _ => s978
    | 14, _ => s979
    | 15, _ => s980
    | j+16, h => absurd h (by omega))
theorem s982 : all 28 25 2 (pl (pl (good 200 cert))) = true :=
  all_split 27 25 2 _ (by omega)
  (fun h => absurd h (by decide))
  s928
  (fun k h => match k, h with
    | 0, _ => s929
    | 1, _ => s930
    | 2, _ => s931
    | 3, _ => s932
    | 4, _ => s933
    | 5, _ => s934
    | 6, _ => s935
    | 7, _ => s936
    | 8, _ => s937
    | 9, _ => s938
    | 10, _ => s939
    | 11, _ => s940
    | 12, _ => s941
    | 13, _ => s942
    | 14, _ => s943
    | 15, _ => s944
    | 16, _ => s945
    | 17, _ => s946
    | 18, _ => s963
    | 19, _ => s981
    | j+20, h => absurd h (by omega))
theorem s1021 : all 27 21 2 (pl (pf 28 2 1 (pl (good 200 cert)))) = true :=
  all_split 26 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1004
  (fun k h => match k, h with
    | 0, _ => s1005
    | 1, _ => s1006
    | 2, _ => s1007
    | 3, _ => s1008
    | 4, _ => s1009
    | 5, _ => s1010
    | 6, _ => s1011
    | 7, _ => s1012
    | 8, _ => s1013
    | 9, _ => s1014
    | 10, _ => s1015
    | 11, _ => s1016
    | 12, _ => s1017
    | 13, _ => s1018
    | 14, _ => s1019
    | 15, _ => s1020
    | j+16, h => absurd h (by omega))
theorem s1040 : all 28 23 1 (pf 28 2 1 (pl (good 200 cert))) = true :=
  all_split 27 23 1 _ (by omega)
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
    | 16, _ => s1038
    | 17, _ => s1039
    | j+18, h => absurd h (by omega))
theorem s1041 : all 29 27 1 (pl (good 200 cert)) = true :=
  all_split 28 27 1 _ (by omega)
  (fun h => absurd h (by decide))
  s982
  (fun k h => match k, h with
    | 0, _ => s983
    | 1, _ => s984
    | 2, _ => s985
    | 3, _ => s986
    | 4, _ => s987
    | 5, _ => s988
    | 6, _ => s989
    | 7, _ => s990
    | 8, _ => s991
    | 9, _ => s992
    | 10, _ => s993
    | 11, _ => s994
    | 12, _ => s995
    | 13, _ => s996
    | 14, _ => s997
    | 15, _ => s998
    | 16, _ => s999
    | 17, _ => s1000
    | 18, _ => s1001
    | 19, _ => s1002
    | 20, _ => s1003
    | 21, _ => s1040
    | j+22, h => absurd h (by omega))
theorem s1045 : all 29 4 0 (pf 29 23 0 (good 200 cert)) = true :=
  all_split 28 4 0 _ (by omega)
  (fun h => absurd h (by decide))
  s1044
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1083 : all 29 23 0 (pf 29 4 0 (good 200 cert)) = true :=
  all_split 28 23 0 _ (by omega)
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
    | 13, _ => s1078
    | 14, _ => s1079
    | 15, _ => s1080
    | 16, _ => s1081
    | 17, _ => s1082
    | j+18, h => absurd h (by omega))
theorem s1086 : all 30 29 0 (good 200 cert) = true :=
  all_split 29 29 0 _ (by omega)
  (fun h => absurd h (by decide))
  s1041
  (fun k h => match k, h with
    | 0, _ => s1042
    | 1, _ => s1043
    | 2, _ => s1045
    | 3, _ => s1046
    | 4, _ => s1047
    | 5, _ => s1048
    | 6, _ => s1049
    | 7, _ => s1050
    | 8, _ => s1051
    | 9, _ => s1052
    | 10, _ => s1053
    | 11, _ => s1054
    | 12, _ => s1055
    | 13, _ => s1056
    | 14, _ => s1057
    | 15, _ => s1058
    | 16, _ => s1059
    | 17, _ => s1060
    | 18, _ => s1061
    | 19, _ => s1062
    | 20, _ => s1063
    | 21, _ => s1083
    | 22, _ => s1084
    | 23, _ => s1085
    | j+24, h => absurd h (by omega))
theorem s1103 : all 26 20 5 (pl (pl (pl (pl (pl (good 200 cert)))))) = true :=
  all_split 25 20 5 _ (by omega)
  (fun h => absurd h (by decide))
  s1087
  (fun k h => match k, h with
    | 0, _ => s1088
    | 1, _ => s1089
    | 2, _ => s1090
    | 3, _ => s1091
    | 4, _ => s1092
    | 5, _ => s1093
    | 6, _ => s1094
    | 7, _ => s1095
    | 8, _ => s1096
    | 9, _ => s1097
    | 10, _ => s1098
    | 11, _ => s1099
    | 12, _ => s1100
    | 13, _ => s1101
    | 14, _ => s1102
    | j+15, h => absurd h (by omega))
theorem s1121 : all 27 22 4 (pl (pl (pl (pl (good 200 cert))))) = true :=
  all_split 26 22 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1103
  (fun k h => match k, h with
    | 0, _ => s1104
    | 1, _ => s1105
    | 2, _ => s1106
    | 3, _ => s1107
    | 4, _ => s1108
    | 5, _ => s1109
    | 6, _ => s1110
    | 7, _ => s1111
    | 8, _ => s1112
    | 9, _ => s1113
    | 10, _ => s1114
    | 11, _ => s1115
    | 12, _ => s1116
    | 13, _ => s1117
    | 14, _ => s1118
    | 15, _ => s1119
    | 16, _ => s1120
    | j+17, h => absurd h (by omega))
theorem s1156 : all 27 20 3 (pf 27 2 3 (pl (pl (pl (good 200 cert))))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1140
  (fun k h => match k, h with
    | 0, _ => s1141
    | 1, _ => s1142
    | 2, _ => s1143
    | 3, _ => s1144
    | 4, _ => s1145
    | 5, _ => s1146
    | 6, _ => s1147
    | 7, _ => s1148
    | 8, _ => s1149
    | 9, _ => s1150
    | 10, _ => s1151
    | 11, _ => s1152
    | 12, _ => s1153
    | 13, _ => s1154
    | 14, _ => s1155
    | j+15, h => absurd h (by omega))
theorem s1157 : all 28 24 3 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 27 24 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1121
  (fun k h => match k, h with
    | 0, _ => s1122
    | 1, _ => s1123
    | 2, _ => s1124
    | 3, _ => s1125
    | 4, _ => s1126
    | 5, _ => s1127
    | 6, _ => s1128
    | 7, _ => s1129
    | 8, _ => s1130
    | 9, _ => s1131
    | 10, _ => s1132
    | 11, _ => s1133
    | 12, _ => s1134
    | 13, _ => s1135
    | 14, _ => s1136
    | 15, _ => s1137
    | 16, _ => s1138
    | 17, _ => s1139
    | 18, _ => s1156
    | j+19, h => absurd h (by omega))
theorem s1161 : all 28 4 2 (pf 28 20 2 (pl (pl (good 200 cert)))) = true :=
  all_split 27 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1160
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1193 : all 28 20 2 (pf 28 4 2 (pl (pl (good 200 cert)))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1177
  (fun k h => match k, h with
    | 0, _ => s1178
    | 1, _ => s1179
    | 2, _ => s1180
    | 3, _ => s1181
    | 4, _ => s1182
    | 5, _ => s1183
    | 6, _ => s1184
    | 7, _ => s1185
    | 8, _ => s1186
    | 9, _ => s1187
    | 10, _ => s1188
    | 11, _ => s1189
    | 12, _ => s1190
    | 13, _ => s1191
    | 14, _ => s1192
    | j+15, h => absurd h (by omega))
theorem s1211 : all 28 21 2 (pf 28 3 2 (pl (pl (good 200 cert)))) = true :=
  all_split 27 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1194
  (fun k h => match k, h with
    | 0, _ => s1195
    | 1, _ => s1196
    | 2, _ => s1197
    | 3, _ => s1198
    | 4, _ => s1199
    | 5, _ => s1200
    | 6, _ => s1201
    | 7, _ => s1202
    | 8, _ => s1203
    | 9, _ => s1204
    | 10, _ => s1205
    | 11, _ => s1206
    | 12, _ => s1207
    | 13, _ => s1208
    | 14, _ => s1209
    | 15, _ => s1210
    | j+16, h => absurd h (by omega))
theorem s1228 : all 27 20 3 (pl (pf 28 2 2 (pl (pl (good 200 cert))))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1212
  (fun k h => match k, h with
    | 0, _ => s1213
    | 1, _ => s1214
    | 2, _ => s1215
    | 3, _ => s1216
    | 4, _ => s1217
    | 5, _ => s1218
    | 6, _ => s1219
    | 7, _ => s1220
    | 8, _ => s1221
    | 9, _ => s1222
    | 10, _ => s1223
    | 11, _ => s1224
    | 12, _ => s1225
    | 13, _ => s1226
    | 14, _ => s1227
    | j+15, h => absurd h (by omega))
theorem s1246 : all 28 22 2 (pf 28 2 2 (pl (pl (good 200 cert)))) = true :=
  all_split 27 22 2 _ (by omega)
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
    | 15, _ => s1244
    | 16, _ => s1245
    | j+17, h => absurd h (by omega))
theorem s1247 : all 29 26 2 (pl (pl (good 200 cert))) = true :=
  all_split 28 26 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1157
  (fun k h => match k, h with
    | 0, _ => s1158
    | 1, _ => s1159
    | 2, _ => s1161
    | 3, _ => s1162
    | 4, _ => s1163
    | 5, _ => s1164
    | 6, _ => s1165
    | 7, _ => s1166
    | 8, _ => s1167
    | 9, _ => s1168
    | 10, _ => s1169
    | 11, _ => s1170
    | 12, _ => s1171
    | 13, _ => s1172
    | 14, _ => s1173
    | 15, _ => s1174
    | 16, _ => s1175
    | 17, _ => s1176
    | 18, _ => s1193
    | 19, _ => s1211
    | 20, _ => s1246
    | j+21, h => absurd h (by omega))
theorem s1251 : all 29 4 1 (pf 29 22 1 (pl (good 200 cert))) = true :=
  all_split 28 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1250
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1255 : all 29 6 1 (pf 29 20 1 (pl (good 200 cert))) = true :=
  all_split 28 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1253
  (fun k h => match k, h with
    | 0, _ => s1254
    | j+1, h => absurd h (by omega))
theorem s1285 : all 29 20 1 (pf 29 6 1 (pl (good 200 cert))) = true :=
  all_split 28 20 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1269
  (fun k h => match k, h with
    | 0, _ => s1270
    | 1, _ => s1271
    | 2, _ => s1272
    | 3, _ => s1273
    | 4, _ => s1274
    | 5, _ => s1275
    | 6, _ => s1276
    | 7, _ => s1277
    | 8, _ => s1278
    | 9, _ => s1279
    | 10, _ => s1280
    | 11, _ => s1281
    | 12, _ => s1282
    | 13, _ => s1283
    | 14, _ => s1284
    | j+15, h => absurd h (by omega))
theorem s1303 : all 28 20 2 (pl (pf 29 4 1 (pl (good 200 cert)))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1287
  (fun k h => match k, h with
    | 0, _ => s1288
    | 1, _ => s1289
    | 2, _ => s1290
    | 3, _ => s1291
    | 4, _ => s1292
    | 5, _ => s1293
    | 6, _ => s1294
    | 7, _ => s1295
    | 8, _ => s1296
    | 9, _ => s1297
    | 10, _ => s1298
    | 11, _ => s1299
    | 12, _ => s1300
    | 13, _ => s1301
    | 14, _ => s1302
    | j+15, h => absurd h (by omega))
theorem s1321 : all 29 22 1 (pf 29 4 1 (pl (good 200 cert))) = true :=
  all_split 28 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1303
  (fun k h => match k, h with
    | 0, _ => s1304
    | 1, _ => s1305
    | 2, _ => s1306
    | 3, _ => s1307
    | 4, _ => s1308
    | 5, _ => s1309
    | 6, _ => s1310
    | 7, _ => s1311
    | 8, _ => s1312
    | 9, _ => s1313
    | 10, _ => s1314
    | 11, _ => s1315
    | 12, _ => s1316
    | 13, _ => s1317
    | 14, _ => s1318
    | 15, _ => s1319
    | 16, _ => s1320
    | j+17, h => absurd h (by omega))
theorem s1339 : all 27 20 3 (pl (pl (pf 29 2 1 (pl (good 200 cert))))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1323
  (fun k h => match k, h with
    | 0, _ => s1324
    | 1, _ => s1325
    | 2, _ => s1326
    | 3, _ => s1327
    | 4, _ => s1328
    | 5, _ => s1329
    | 6, _ => s1330
    | 7, _ => s1331
    | 8, _ => s1332
    | 9, _ => s1333
    | 10, _ => s1334
    | 11, _ => s1335
    | 12, _ => s1336
    | 13, _ => s1337
    | 14, _ => s1338
    | j+15, h => absurd h (by omega))
theorem s1357 : all 28 22 2 (pl (pf 29 2 1 (pl (good 200 cert)))) = true :=
  all_split 27 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1339
  (fun k h => match k, h with
    | 0, _ => s1340
    | 1, _ => s1341
    | 2, _ => s1342
    | 3, _ => s1343
    | 4, _ => s1344
    | 5, _ => s1345
    | 6, _ => s1346
    | 7, _ => s1347
    | 8, _ => s1348
    | 9, _ => s1349
    | 10, _ => s1350
    | 11, _ => s1351
    | 12, _ => s1352
    | 13, _ => s1353
    | 14, _ => s1354
    | 15, _ => s1355
    | 16, _ => s1356
    | j+17, h => absurd h (by omega))
theorem s1377 : all 29 24 1 (pf 29 2 1 (pl (good 200 cert))) = true :=
  all_split 28 24 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1357
  (fun k h => match k, h with
    | 0, _ => s1358
    | 1, _ => s1359
    | 2, _ => s1360
    | 3, _ => s1361
    | 4, _ => s1362
    | 5, _ => s1363
    | 6, _ => s1364
    | 7, _ => s1365
    | 8, _ => s1366
    | 9, _ => s1367
    | 10, _ => s1368
    | 11, _ => s1369
    | 12, _ => s1370
    | 13, _ => s1371
    | 14, _ => s1372
    | 15, _ => s1373
    | 16, _ => s1374
    | 17, _ => s1375
    | 18, _ => s1376
    | j+19, h => absurd h (by omega))
theorem s1378 : all 30 28 1 (pl (good 200 cert)) = true :=
  all_split 29 28 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1247
  (fun k h => match k, h with
    | 0, _ => s1248
    | 1, _ => s1249
    | 2, _ => s1251
    | 3, _ => s1252
    | 4, _ => s1255
    | 5, _ => s1256
    | 6, _ => s1257
    | 7, _ => s1258
    | 8, _ => s1259
    | 9, _ => s1260
    | 10, _ => s1261
    | 11, _ => s1262
    | 12, _ => s1263
    | 13, _ => s1264
    | 14, _ => s1265
    | 15, _ => s1266
    | 16, _ => s1267
    | 17, _ => s1268
    | 18, _ => s1285
    | 19, _ => s1286
    | 20, _ => s1321
    | 21, _ => s1322
    | 22, _ => s1377
    | j+23, h => absurd h (by omega))
theorem s1382 : all 30 4 0 (pf 30 24 0 (good 200 cert)) = true :=
  all_split 29 4 0 _ (by omega)
  (fun h => absurd h (by decide))
  s1381
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1418 : all 28 20 2 (pl (pl (pf 30 4 0 (good 200 cert)))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1402
  (fun k h => match k, h with
    | 0, _ => s1403
    | 1, _ => s1404
    | 2, _ => s1405
    | 3, _ => s1406
    | 4, _ => s1407
    | 5, _ => s1408
    | 6, _ => s1409
    | 7, _ => s1410
    | 8, _ => s1411
    | 9, _ => s1412
    | 10, _ => s1413
    | 11, _ => s1414
    | 12, _ => s1415
    | 13, _ => s1416
    | 14, _ => s1417
    | j+15, h => absurd h (by omega))
theorem s1436 : all 29 22 1 (pl (pf 30 4 0 (good 200 cert))) = true :=
  all_split 28 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1418
  (fun k h => match k, h with
    | 0, _ => s1419
    | 1, _ => s1420
    | 2, _ => s1421
    | 3, _ => s1422
    | 4, _ => s1423
    | 5, _ => s1424
    | 6, _ => s1425
    | 7, _ => s1426
    | 8, _ => s1427
    | 9, _ => s1428
    | 10, _ => s1429
    | 11, _ => s1430
    | 12, _ => s1431
    | 13, _ => s1432
    | 14, _ => s1433
    | 15, _ => s1434
    | 16, _ => s1435
    | j+17, h => absurd h (by omega))
theorem s1456 : all 30 24 0 (pf 30 4 0 (good 200 cert)) = true :=
  all_split 29 24 0 _ (by omega)
  (fun h => absurd h (by decide))
  s1436
  (fun k h => match k, h with
    | 0, _ => s1437
    | 1, _ => s1438
    | 2, _ => s1439
    | 3, _ => s1440
    | 4, _ => s1441
    | 5, _ => s1442
    | 6, _ => s1443
    | 7, _ => s1444
    | 8, _ => s1445
    | 9, _ => s1446
    | 10, _ => s1447
    | 11, _ => s1448
    | 12, _ => s1449
    | 13, _ => s1450
    | 14, _ => s1451
    | 15, _ => s1452
    | 16, _ => s1453
    | 17, _ => s1454
    | 18, _ => s1455
    | j+19, h => absurd h (by omega))
theorem s1459 : all 31 30 0 (good 200 cert) = true :=
  all_split 30 30 0 _ (by omega)
  (fun h => absurd h (by decide))
  s1378
  (fun k h => match k, h with
    | 0, _ => s1379
    | 1, _ => s1380
    | 2, _ => s1382
    | 3, _ => s1383
    | 4, _ => s1384
    | 5, _ => s1385
    | 6, _ => s1386
    | 7, _ => s1387
    | 8, _ => s1388
    | 9, _ => s1389
    | 10, _ => s1390
    | 11, _ => s1391
    | 12, _ => s1392
    | 13, _ => s1393
    | 14, _ => s1394
    | 15, _ => s1395
    | 16, _ => s1396
    | 17, _ => s1397
    | 18, _ => s1398
    | 19, _ => s1399
    | 20, _ => s1400
    | 21, _ => s1401
    | 22, _ => s1456
    | 23, _ => s1457
    | 24, _ => s1458
    | j+25, h => absurd h (by omega))

theorem checked (n : Nat) (h : n ≤ 30) : checkLen 200 cert 30 n = true :=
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
  | 24, _ => s197
  | 25, _ => s288
  | 26, _ => s449
  | 27, _ => s599
  | 28, _ => s891
  | 29, _ => s1086
  | 30, _ => s1459
  | k+31, h => absurd h (by omega)

/-- Every closed program of at most 30 bits: the verdict is exactly existence of a beta-normal form. -/
theorem closed (t : Term) (hc : fvb t = 0) (h : size t ≤ 30) : diverges 200 t = false ↔ WN t :=
  verdict 200 30 cert (fun _ h => Tree.sound table table_ok _ _ h) checked t (by omega)

#print axioms closed

end BLC.Bound30
