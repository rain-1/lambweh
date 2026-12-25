import Bounds.B28.L0
import Bounds.B28.L1
import Bounds.B28.L2
import Bounds.B28.L3
import Bounds.B28.L4
import Bounds.B28.L5
import Bounds.B28.L6
import Bounds.B28.L7
import Bounds.B28.L8
import Bounds.B28.L9
import Bounds.B28.L10
import Bounds.B28.L11
import Bounds.B28.L12
import Bounds.B28.L13
import Bounds.B28.L14
import Bounds.B28.L15
import Bounds.B28.L16
import Bounds.B28.L17
import Bounds.B28.L18
import Bounds.B28.L19
import Bounds.B28.L20
import Bounds.B28.L21
import Bounds.B28.L22
import Bounds.B28.L23
import Bounds.B28.L24
import Bounds.B28.L25
import Bounds.B28.L26
import Bounds.B28.L27
import Bounds.B28.L28
import Bounds.B28.L29
import Bounds.B28.L30
import Bounds.B28.L31
import Bounds.B28.L32
import Bounds.B28.L33
import Bounds.B28.L34
import Bounds.B28.L35
import Bounds.B28.L36
import Bounds.B28.L37
import Bounds.B28.L38
import Bounds.B28.L39
import Bounds.B28.L40
import Bounds.B28.L41
import Bounds.B28.L42
import Bounds.B28.L43
import Bounds.B28.L44
import Bounds.B28.L45
import Bounds.B28.L46
import Bounds.B28.L47
import Bounds.B28.L48
import Bounds.B28.L49
import Bounds.B28.L50
import Bounds.B28.L51
import Bounds.B28.L52
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s36 : all 21 20 4 (good 200 cert) = true :=
  all_split 20 20 4 _ (by omega)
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
theorem s54 : all 22 21 3 (good 200 cert) = true :=
  all_split 21 21 3 _ (by omega)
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
theorem s71 : all 22 20 4 (pl (good 200 cert)) = true :=
  all_split 21 20 4 _ (by omega)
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
theorem s89 : all 23 22 3 (good 200 cert) = true :=
  all_split 22 22 3 _ (by omega)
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
theorem s107 : all 23 21 3 (pl (good 200 cert)) = true :=
  all_split 22 21 3 _ (by omega)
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
theorem s126 : all 24 23 2 (good 200 cert) = true :=
  all_split 23 23 2 _ (by omega)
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
theorem s143 : all 23 20 4 (pl (pl (good 200 cert))) = true :=
  all_split 22 20 4 _ (by omega)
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
theorem s161 : all 24 22 3 (pl (good 200 cert)) = true :=
  all_split 23 22 3 _ (by omega)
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
theorem s196 : all 24 20 2 (pf 24 2 2 (good 200 cert)) = true :=
  all_split 23 20 2 _ (by omega)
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
theorem s197 : all 25 24 2 (good 200 cert) = true :=
  all_split 24 24 2 _ (by omega)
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
theorem s215 : all 24 21 3 (pl (pl (good 200 cert))) = true :=
  all_split 23 21 3 _ (by omega)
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
theorem s234 : all 25 23 2 (pl (good 200 cert)) = true :=
  all_split 24 23 2 _ (by omega)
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
theorem s255 : all 26 25 1 (good 200 cert) = true :=
  all_split 25 25 1 _ (by omega)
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
    | 18, _ => s253
    | 19, _ => s254
    | j+20, h => absurd h (by omega))
theorem s272 : all 24 20 4 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 23 20 4 _ (by omega)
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
    | j+15, h => absurd h (by omega))
theorem s290 : all 25 22 3 (pl (pl (good 200 cert))) = true :=
  all_split 24 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s272
  (fun k h => match k, h with
    | 0, _ => s273
    | 1, _ => s274
    | 2, _ => s275
    | 3, _ => s276
    | 4, _ => s277
    | 5, _ => s278
    | 6, _ => s279
    | 7, _ => s280
    | 8, _ => s281
    | 9, _ => s282
    | 10, _ => s283
    | 11, _ => s284
    | 12, _ => s285
    | 13, _ => s286
    | 14, _ => s287
    | 15, _ => s288
    | 16, _ => s289
    | j+17, h => absurd h (by omega))
theorem s325 : all 25 20 2 (pf 25 2 2 (pl (good 200 cert))) = true :=
  all_split 24 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s309
  (fun k h => match k, h with
    | 0, _ => s310
    | 1, _ => s311
    | 2, _ => s312
    | 3, _ => s313
    | 4, _ => s314
    | 5, _ => s315
    | 6, _ => s316
    | 7, _ => s317
    | 8, _ => s318
    | 9, _ => s319
    | 10, _ => s320
    | 11, _ => s321
    | 12, _ => s322
    | 13, _ => s323
    | 14, _ => s324
    | j+15, h => absurd h (by omega))
theorem s326 : all 26 24 2 (pl (good 200 cert)) = true :=
  all_split 25 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s290
  (fun k h => match k, h with
    | 0, _ => s291
    | 1, _ => s292
    | 2, _ => s293
    | 3, _ => s294
    | 4, _ => s295
    | 5, _ => s296
    | 6, _ => s297
    | 7, _ => s298
    | 8, _ => s299
    | 9, _ => s300
    | 10, _ => s301
    | 11, _ => s302
    | 12, _ => s303
    | 13, _ => s304
    | 14, _ => s305
    | 15, _ => s306
    | 16, _ => s307
    | 17, _ => s308
    | 18, _ => s325
    | j+19, h => absurd h (by omega))
theorem s363 : all 25 20 2 (pl (pf 26 2 1 (good 200 cert))) = true :=
  all_split 24 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s347
  (fun k h => match k, h with
    | 0, _ => s348
    | 1, _ => s349
    | 2, _ => s350
    | 3, _ => s351
    | 4, _ => s352
    | 5, _ => s353
    | 6, _ => s354
    | 7, _ => s355
    | 8, _ => s356
    | 9, _ => s357
    | 10, _ => s358
    | 11, _ => s359
    | 12, _ => s360
    | 13, _ => s361
    | 14, _ => s362
    | j+15, h => absurd h (by omega))
theorem s381 : all 26 22 1 (pf 26 2 1 (good 200 cert)) = true :=
  all_split 25 22 1 _ (by omega)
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
    | 16, _ => s380
    | j+17, h => absurd h (by omega))
theorem s382 : all 27 26 1 (good 200 cert) = true :=
  all_split 26 26 1 _ (by omega)
  (fun h => absurd h (by decide))
  s326
  (fun k h => match k, h with
    | 0, _ => s327
    | 1, _ => s328
    | 2, _ => s329
    | 3, _ => s330
    | 4, _ => s331
    | 5, _ => s332
    | 6, _ => s333
    | 7, _ => s334
    | 8, _ => s335
    | 9, _ => s336
    | 10, _ => s337
    | 11, _ => s338
    | 12, _ => s339
    | 13, _ => s340
    | 14, _ => s341
    | 15, _ => s342
    | 16, _ => s343
    | 17, _ => s344
    | 18, _ => s345
    | 19, _ => s346
    | 20, _ => s381
    | j+21, h => absurd h (by omega))
theorem s400 : all 25 21 3 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 24 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s383
  (fun k h => match k, h with
    | 0, _ => s384
    | 1, _ => s385
    | 2, _ => s386
    | 3, _ => s387
    | 4, _ => s388
    | 5, _ => s389
    | 6, _ => s390
    | 7, _ => s391
    | 8, _ => s392
    | 9, _ => s393
    | 10, _ => s394
    | 11, _ => s395
    | 12, _ => s396
    | 13, _ => s397
    | 14, _ => s398
    | 15, _ => s399
    | j+16, h => absurd h (by omega))
theorem s419 : all 26 23 2 (pl (pl (good 200 cert))) = true :=
  all_split 25 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s400
  (fun k h => match k, h with
    | 0, _ => s401
    | 1, _ => s402
    | 2, _ => s403
    | 3, _ => s404
    | 4, _ => s405
    | 5, _ => s406
    | 6, _ => s407
    | 7, _ => s408
    | 8, _ => s409
    | 9, _ => s410
    | 10, _ => s411
    | 11, _ => s412
    | 12, _ => s413
    | 13, _ => s414
    | 14, _ => s415
    | 15, _ => s416
    | 16, _ => s417
    | 17, _ => s418
    | j+18, h => absurd h (by omega))
theorem s440 : all 27 25 1 (pl (good 200 cert)) = true :=
  all_split 26 25 1 _ (by omega)
  (fun h => absurd h (by decide))
  s419
  (fun k h => match k, h with
    | 0, _ => s420
    | 1, _ => s421
    | 2, _ => s422
    | 3, _ => s423
    | 4, _ => s424
    | 5, _ => s425
    | 6, _ => s426
    | 7, _ => s427
    | 8, _ => s428
    | 9, _ => s429
    | 10, _ => s430
    | 11, _ => s431
    | 12, _ => s432
    | 13, _ => s433
    | 14, _ => s434
    | 15, _ => s435
    | 16, _ => s436
    | 17, _ => s437
    | 18, _ => s438
    | 19, _ => s439
    | j+20, h => absurd h (by omega))
theorem s463 : all 28 27 0 (good 200 cert) = true :=
  all_split 27 27 0 _ (by omega)
  (fun h => absurd h (by decide))
  s440
  (fun k h => match k, h with
    | 0, _ => s441
    | 1, _ => s442
    | 2, _ => s443
    | 3, _ => s444
    | 4, _ => s445
    | 5, _ => s446
    | 6, _ => s447
    | 7, _ => s448
    | 8, _ => s449
    | 9, _ => s450
    | 10, _ => s451
    | 11, _ => s452
    | 12, _ => s453
    | 13, _ => s454
    | 14, _ => s455
    | 15, _ => s456
    | 16, _ => s457
    | 17, _ => s458
    | 18, _ => s459
    | 19, _ => s460
    | 20, _ => s461
    | 21, _ => s462
    | j+22, h => absurd h (by omega))
theorem s480 : all 25 20 4 (pl (pl (pl (pl (good 200 cert))))) = true :=
  all_split 24 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s464
  (fun k h => match k, h with
    | 0, _ => s465
    | 1, _ => s466
    | 2, _ => s467
    | 3, _ => s468
    | 4, _ => s469
    | 5, _ => s470
    | 6, _ => s471
    | 7, _ => s472
    | 8, _ => s473
    | 9, _ => s474
    | 10, _ => s475
    | 11, _ => s476
    | 12, _ => s477
    | 13, _ => s478
    | 14, _ => s479
    | j+15, h => absurd h (by omega))
theorem s498 : all 26 22 3 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 25 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s480
  (fun k h => match k, h with
    | 0, _ => s481
    | 1, _ => s482
    | 2, _ => s483
    | 3, _ => s484
    | 4, _ => s485
    | 5, _ => s486
    | 6, _ => s487
    | 7, _ => s488
    | 8, _ => s489
    | 9, _ => s490
    | 10, _ => s491
    | 11, _ => s492
    | 12, _ => s493
    | 13, _ => s494
    | 14, _ => s495
    | 15, _ => s496
    | 16, _ => s497
    | j+17, h => absurd h (by omega))
theorem s533 : all 26 20 2 (pf 26 2 2 (pl (pl (good 200 cert)))) = true :=
  all_split 25 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s517
  (fun k h => match k, h with
    | 0, _ => s518
    | 1, _ => s519
    | 2, _ => s520
    | 3, _ => s521
    | 4, _ => s522
    | 5, _ => s523
    | 6, _ => s524
    | 7, _ => s525
    | 8, _ => s526
    | 9, _ => s527
    | 10, _ => s528
    | 11, _ => s529
    | 12, _ => s530
    | 13, _ => s531
    | 14, _ => s532
    | j+15, h => absurd h (by omega))
theorem s534 : all 27 24 2 (pl (pl (good 200 cert))) = true :=
  all_split 26 24 2 _ (by omega)
  (fun h => absurd h (by decide))
  s498
  (fun k h => match k, h with
    | 0, _ => s499
    | 1, _ => s500
    | 2, _ => s501
    | 3, _ => s502
    | 4, _ => s503
    | 5, _ => s504
    | 6, _ => s505
    | 7, _ => s506
    | 8, _ => s507
    | 9, _ => s508
    | 10, _ => s509
    | 11, _ => s510
    | 12, _ => s511
    | 13, _ => s512
    | 14, _ => s513
    | 15, _ => s514
    | 16, _ => s515
    | 17, _ => s516
    | 18, _ => s533
    | j+19, h => absurd h (by omega))
theorem s571 : all 26 20 2 (pl (pf 27 2 1 (pl (good 200 cert)))) = true :=
  all_split 25 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s555
  (fun k h => match k, h with
    | 0, _ => s556
    | 1, _ => s557
    | 2, _ => s558
    | 3, _ => s559
    | 4, _ => s560
    | 5, _ => s561
    | 6, _ => s562
    | 7, _ => s563
    | 8, _ => s564
    | 9, _ => s565
    | 10, _ => s566
    | 11, _ => s567
    | 12, _ => s568
    | 13, _ => s569
    | 14, _ => s570
    | j+15, h => absurd h (by omega))
theorem s589 : all 27 22 1 (pf 27 2 1 (pl (good 200 cert))) = true :=
  all_split 26 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s571
  (fun k h => match k, h with
    | 0, _ => s572
    | 1, _ => s573
    | 2, _ => s574
    | 3, _ => s575
    | 4, _ => s576
    | 5, _ => s577
    | 6, _ => s578
    | 7, _ => s579
    | 8, _ => s580
    | 9, _ => s581
    | 10, _ => s582
    | 11, _ => s583
    | 12, _ => s584
    | 13, _ => s585
    | 14, _ => s586
    | 15, _ => s587
    | 16, _ => s588
    | j+17, h => absurd h (by omega))
theorem s590 : all 28 26 1 (pl (good 200 cert)) = true :=
  all_split 27 26 1 _ (by omega)
  (fun h => absurd h (by decide))
  s534
  (fun k h => match k, h with
    | 0, _ => s535
    | 1, _ => s536
    | 2, _ => s537
    | 3, _ => s538
    | 4, _ => s539
    | 5, _ => s540
    | 6, _ => s541
    | 7, _ => s542
    | 8, _ => s543
    | 9, _ => s544
    | 10, _ => s545
    | 11, _ => s546
    | 12, _ => s547
    | 13, _ => s548
    | 14, _ => s549
    | 15, _ => s550
    | 16, _ => s551
    | 17, _ => s552
    | 18, _ => s553
    | 19, _ => s554
    | 20, _ => s589
    | j+21, h => absurd h (by omega))
theorem s614 : all 29 28 0 (good 200 cert) = true :=
  all_split 28 28 0 _ (by omega)
  (fun h => absurd h (by decide))
  s590
  (fun k h => match k, h with
    | 0, _ => s591
    | 1, _ => s592
    | 2, _ => s593
    | 3, _ => s594
    | 4, _ => s595
    | 5, _ => s596
    | 6, _ => s597
    | 7, _ => s598
    | 8, _ => s599
    | 9, _ => s600
    | 10, _ => s601
    | 11, _ => s602
    | 12, _ => s603
    | 13, _ => s604
    | 14, _ => s605
    | 15, _ => s606
    | 16, _ => s607
    | 17, _ => s608
    | 18, _ => s609
    | 19, _ => s610
    | 20, _ => s611
    | 21, _ => s612
    | 22, _ => s613
    | j+23, h => absurd h (by omega))

theorem checked (n : Nat) (h : n ≤ 28) : checkLen 200 cert 28 n = true :=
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
  | 25, _ => s255
  | 26, _ => s382
  | 27, _ => s463
  | 28, _ => s614
  | k+29, h => absurd h (by omega)

/-- Every closed program of at most 28 bits: the verdict is exactly existence of a beta-normal form. -/
theorem closed (t : Term) (hc : fvb t = 0) (h : size t ≤ 28) : diverges 200 t = false ↔ WN t :=
  verdict 200 28 cert (fun _ h => Tree.sound table table_ok _ _ h) checked t (by omega)

#print axioms closed

end BLC.Bound28
