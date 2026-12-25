import Bounds.B29.L0
import Bounds.B29.L1
import Bounds.B29.L2
import Bounds.B29.L3
import Bounds.B29.L4
import Bounds.B29.L5
import Bounds.B29.L6
import Bounds.B29.L7
import Bounds.B29.L8
import Bounds.B29.L9
import Bounds.B29.L10
import Bounds.B29.L11
import Bounds.B29.L12
import Bounds.B29.L13
import Bounds.B29.L14
import Bounds.B29.L15
import Bounds.B29.L16
import Bounds.B29.L17
import Bounds.B29.L18
import Bounds.B29.L19
import Bounds.B29.L20
import Bounds.B29.L21
import Bounds.B29.L22
import Bounds.B29.L23
import Bounds.B29.L24
import Bounds.B29.L25
import Bounds.B29.L26
import Bounds.B29.L27
import Bounds.B29.L28
import Bounds.B29.L29
import Bounds.B29.L30
import Bounds.B29.L31
import Bounds.B29.L32
import Bounds.B29.L33
import Bounds.B29.L34
import Bounds.B29.L35
import Bounds.B29.L36
import Bounds.B29.L37
import Bounds.B29.L38
import Bounds.B29.L39
import Bounds.B29.L40
import Bounds.B29.L41
import Bounds.B29.L42
import Bounds.B29.L43
import Bounds.B29.L44
import Bounds.B29.L45
import Bounds.B29.L46
import Bounds.B29.L47
import Bounds.B29.L48
import Bounds.B29.L49
import Bounds.B29.L50
import Bounds.B29.L51
namespace BLC.Bound29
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
theorem s305 : all 24 20 4 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 23 20 4 _ (by omega)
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
theorem s323 : all 25 22 3 (pl (pl (good 200 cert))) = true :=
  all_split 24 22 3 _ (by omega)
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
theorem s358 : all 25 20 2 (pf 25 2 2 (pl (good 200 cert))) = true :=
  all_split 24 20 2 _ (by omega)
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
theorem s359 : all 26 24 2 (pl (good 200 cert)) = true :=
  all_split 25 24 2 _ (by omega)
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
theorem s396 : all 25 20 2 (pl (pf 26 2 1 (good 200 cert))) = true :=
  all_split 24 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s380
  (fun k h => match k, h with
    | 0, _ => s381
    | 1, _ => s382
    | 2, _ => s383
    | 3, _ => s384
    | 4, _ => s385
    | 5, _ => s386
    | 6, _ => s387
    | 7, _ => s388
    | 8, _ => s389
    | 9, _ => s390
    | 10, _ => s391
    | 11, _ => s392
    | 12, _ => s393
    | 13, _ => s394
    | 14, _ => s395
    | j+15, h => absurd h (by omega))
theorem s414 : all 26 22 1 (pf 26 2 1 (good 200 cert)) = true :=
  all_split 25 22 1 _ (by omega)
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
    | 16, _ => s413
    | j+17, h => absurd h (by omega))
theorem s415 : all 27 26 1 (good 200 cert) = true :=
  all_split 26 26 1 _ (by omega)
  (fun h => absurd h (by decide))
  s359
  (fun k h => match k, h with
    | 0, _ => s360
    | 1, _ => s361
    | 2, _ => s362
    | 3, _ => s363
    | 4, _ => s364
    | 5, _ => s365
    | 6, _ => s366
    | 7, _ => s367
    | 8, _ => s368
    | 9, _ => s369
    | 10, _ => s370
    | 11, _ => s371
    | 12, _ => s372
    | 13, _ => s373
    | 14, _ => s374
    | 15, _ => s375
    | 16, _ => s376
    | 17, _ => s377
    | 18, _ => s378
    | 19, _ => s379
    | 20, _ => s414
    | j+21, h => absurd h (by omega))
theorem s433 : all 25 21 4 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 24 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s416
  (fun k h => match k, h with
    | 0, _ => s417
    | 1, _ => s418
    | 2, _ => s419
    | 3, _ => s420
    | 4, _ => s421
    | 5, _ => s422
    | 6, _ => s423
    | 7, _ => s424
    | 8, _ => s425
    | 9, _ => s426
    | 10, _ => s427
    | 11, _ => s428
    | 12, _ => s429
    | 13, _ => s430
    | 14, _ => s431
    | 15, _ => s432
    | j+16, h => absurd h (by omega))
theorem s452 : all 26 23 3 (pl (pl (good 200 cert))) = true :=
  all_split 25 23 3 _ (by omega)
  (fun h => absurd h (by decide))
  s433
  (fun k h => match k, h with
    | 0, _ => s434
    | 1, _ => s435
    | 2, _ => s436
    | 3, _ => s437
    | 4, _ => s438
    | 5, _ => s439
    | 6, _ => s440
    | 7, _ => s441
    | 8, _ => s442
    | 9, _ => s443
    | 10, _ => s444
    | 11, _ => s445
    | 12, _ => s446
    | 13, _ => s447
    | 14, _ => s448
    | 15, _ => s449
    | 16, _ => s450
    | 17, _ => s451
    | j+18, h => absurd h (by omega))
theorem s487 : all 26 20 2 (pf 26 3 2 (pl (good 200 cert))) = true :=
  all_split 25 20 2 _ (by omega)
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
theorem s505 : all 26 21 2 (pf 26 2 2 (pl (good 200 cert))) = true :=
  all_split 25 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s488
  (fun k h => match k, h with
    | 0, _ => s489
    | 1, _ => s490
    | 2, _ => s491
    | 3, _ => s492
    | 4, _ => s493
    | 5, _ => s494
    | 6, _ => s495
    | 7, _ => s496
    | 8, _ => s497
    | 9, _ => s498
    | 10, _ => s499
    | 11, _ => s500
    | 12, _ => s501
    | 13, _ => s502
    | 14, _ => s503
    | 15, _ => s504
    | j+16, h => absurd h (by omega))
theorem s506 : all 27 25 2 (pl (good 200 cert)) = true :=
  all_split 26 25 2 _ (by omega)
  (fun h => absurd h (by decide))
  s452
  (fun k h => match k, h with
    | 0, _ => s453
    | 1, _ => s454
    | 2, _ => s455
    | 3, _ => s456
    | 4, _ => s457
    | 5, _ => s458
    | 6, _ => s459
    | 7, _ => s460
    | 8, _ => s461
    | 9, _ => s462
    | 10, _ => s463
    | 11, _ => s464
    | 12, _ => s465
    | 13, _ => s466
    | 14, _ => s467
    | 15, _ => s468
    | 16, _ => s469
    | 17, _ => s470
    | 18, _ => s487
    | 19, _ => s505
    | j+20, h => absurd h (by omega))
theorem s545 : all 26 21 2 (pl (pf 27 2 1 (good 200 cert))) = true :=
  all_split 25 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s528
  (fun k h => match k, h with
    | 0, _ => s529
    | 1, _ => s530
    | 2, _ => s531
    | 3, _ => s532
    | 4, _ => s533
    | 5, _ => s534
    | 6, _ => s535
    | 7, _ => s536
    | 8, _ => s537
    | 9, _ => s538
    | 10, _ => s539
    | 11, _ => s540
    | 12, _ => s541
    | 13, _ => s542
    | 14, _ => s543
    | 15, _ => s544
    | j+16, h => absurd h (by omega))
theorem s564 : all 27 23 1 (pf 27 2 1 (good 200 cert)) = true :=
  all_split 26 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s545
  (fun k h => match k, h with
    | 0, _ => s546
    | 1, _ => s547
    | 2, _ => s548
    | 3, _ => s549
    | 4, _ => s550
    | 5, _ => s551
    | 6, _ => s552
    | 7, _ => s553
    | 8, _ => s554
    | 9, _ => s555
    | 10, _ => s556
    | 11, _ => s557
    | 12, _ => s558
    | 13, _ => s559
    | 14, _ => s560
    | 15, _ => s561
    | 16, _ => s562
    | 17, _ => s563
    | j+18, h => absurd h (by omega))
theorem s565 : all 28 27 1 (good 200 cert) = true :=
  all_split 27 27 1 _ (by omega)
  (fun h => absurd h (by decide))
  s506
  (fun k h => match k, h with
    | 0, _ => s507
    | 1, _ => s508
    | 2, _ => s509
    | 3, _ => s510
    | 4, _ => s511
    | 5, _ => s512
    | 6, _ => s513
    | 7, _ => s514
    | 8, _ => s515
    | 9, _ => s516
    | 10, _ => s517
    | 11, _ => s518
    | 12, _ => s519
    | 13, _ => s520
    | 14, _ => s521
    | 15, _ => s522
    | 16, _ => s523
    | 17, _ => s524
    | 18, _ => s525
    | 19, _ => s526
    | 20, _ => s527
    | 21, _ => s564
    | j+22, h => absurd h (by omega))
theorem s582 : all 25 20 4 (pl (pl (pl (pl (good 200 cert))))) = true :=
  all_split 24 20 4 _ (by omega)
  (fun h => absurd h (by decide))
  s566
  (fun k h => match k, h with
    | 0, _ => s567
    | 1, _ => s568
    | 2, _ => s569
    | 3, _ => s570
    | 4, _ => s571
    | 5, _ => s572
    | 6, _ => s573
    | 7, _ => s574
    | 8, _ => s575
    | 9, _ => s576
    | 10, _ => s577
    | 11, _ => s578
    | 12, _ => s579
    | 13, _ => s580
    | 14, _ => s581
    | j+15, h => absurd h (by omega))
theorem s600 : all 26 22 3 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 25 22 3 _ (by omega)
  (fun h => absurd h (by decide))
  s582
  (fun k h => match k, h with
    | 0, _ => s583
    | 1, _ => s584
    | 2, _ => s585
    | 3, _ => s586
    | 4, _ => s587
    | 5, _ => s588
    | 6, _ => s589
    | 7, _ => s590
    | 8, _ => s591
    | 9, _ => s592
    | 10, _ => s593
    | 11, _ => s594
    | 12, _ => s595
    | 13, _ => s596
    | 14, _ => s597
    | 15, _ => s598
    | 16, _ => s599
    | j+17, h => absurd h (by omega))
theorem s635 : all 26 20 2 (pf 26 2 2 (pl (pl (good 200 cert)))) = true :=
  all_split 25 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s619
  (fun k h => match k, h with
    | 0, _ => s620
    | 1, _ => s621
    | 2, _ => s622
    | 3, _ => s623
    | 4, _ => s624
    | 5, _ => s625
    | 6, _ => s626
    | 7, _ => s627
    | 8, _ => s628
    | 9, _ => s629
    | 10, _ => s630
    | 11, _ => s631
    | 12, _ => s632
    | 13, _ => s633
    | 14, _ => s634
    | j+15, h => absurd h (by omega))
theorem s636 : all 27 24 2 (pl (pl (good 200 cert))) = true :=
  all_split 26 24 2 _ (by omega)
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
    | 15, _ => s616
    | 16, _ => s617
    | 17, _ => s618
    | 18, _ => s635
    | j+19, h => absurd h (by omega))
theorem s673 : all 26 20 2 (pl (pf 27 2 1 (pl (good 200 cert)))) = true :=
  all_split 25 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s657
  (fun k h => match k, h with
    | 0, _ => s658
    | 1, _ => s659
    | 2, _ => s660
    | 3, _ => s661
    | 4, _ => s662
    | 5, _ => s663
    | 6, _ => s664
    | 7, _ => s665
    | 8, _ => s666
    | 9, _ => s667
    | 10, _ => s668
    | 11, _ => s669
    | 12, _ => s670
    | 13, _ => s671
    | 14, _ => s672
    | j+15, h => absurd h (by omega))
theorem s691 : all 27 22 1 (pf 27 2 1 (pl (good 200 cert))) = true :=
  all_split 26 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s673
  (fun k h => match k, h with
    | 0, _ => s674
    | 1, _ => s675
    | 2, _ => s676
    | 3, _ => s677
    | 4, _ => s678
    | 5, _ => s679
    | 6, _ => s680
    | 7, _ => s681
    | 8, _ => s682
    | 9, _ => s683
    | 10, _ => s684
    | 11, _ => s685
    | 12, _ => s686
    | 13, _ => s687
    | 14, _ => s688
    | 15, _ => s689
    | 16, _ => s690
    | j+17, h => absurd h (by omega))
theorem s692 : all 28 26 1 (pl (good 200 cert)) = true :=
  all_split 27 26 1 _ (by omega)
  (fun h => absurd h (by decide))
  s636
  (fun k h => match k, h with
    | 0, _ => s637
    | 1, _ => s638
    | 2, _ => s639
    | 3, _ => s640
    | 4, _ => s641
    | 5, _ => s642
    | 6, _ => s643
    | 7, _ => s644
    | 8, _ => s645
    | 9, _ => s646
    | 10, _ => s647
    | 11, _ => s648
    | 12, _ => s649
    | 13, _ => s650
    | 14, _ => s651
    | 15, _ => s652
    | 16, _ => s653
    | 17, _ => s654
    | 18, _ => s655
    | 19, _ => s656
    | 20, _ => s691
    | j+21, h => absurd h (by omega))
theorem s716 : all 29 28 0 (good 200 cert) = true :=
  all_split 28 28 0 _ (by omega)
  (fun h => absurd h (by decide))
  s692
  (fun k h => match k, h with
    | 0, _ => s693
    | 1, _ => s694
    | 2, _ => s695
    | 3, _ => s696
    | 4, _ => s697
    | 5, _ => s698
    | 6, _ => s699
    | 7, _ => s700
    | 8, _ => s701
    | 9, _ => s702
    | 10, _ => s703
    | 11, _ => s704
    | 12, _ => s705
    | 13, _ => s706
    | 14, _ => s707
    | 15, _ => s708
    | 16, _ => s709
    | 17, _ => s710
    | 18, _ => s711
    | 19, _ => s712
    | 20, _ => s713
    | 21, _ => s714
    | 22, _ => s715
    | j+23, h => absurd h (by omega))
theorem s734 : all 26 21 4 (pl (pl (pl (pl (good 200 cert))))) = true :=
  all_split 25 21 4 _ (by omega)
  (fun h => absurd h (by decide))
  s717
  (fun k h => match k, h with
    | 0, _ => s718
    | 1, _ => s719
    | 2, _ => s720
    | 3, _ => s721
    | 4, _ => s722
    | 5, _ => s723
    | 6, _ => s724
    | 7, _ => s725
    | 8, _ => s726
    | 9, _ => s727
    | 10, _ => s728
    | 11, _ => s729
    | 12, _ => s730
    | 13, _ => s731
    | 14, _ => s732
    | 15, _ => s733
    | j+16, h => absurd h (by omega))
theorem s753 : all 27 23 3 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 26 23 3 _ (by omega)
  (fun h => absurd h (by decide))
  s734
  (fun k h => match k, h with
    | 0, _ => s735
    | 1, _ => s736
    | 2, _ => s737
    | 3, _ => s738
    | 4, _ => s739
    | 5, _ => s740
    | 6, _ => s741
    | 7, _ => s742
    | 8, _ => s743
    | 9, _ => s744
    | 10, _ => s745
    | 11, _ => s746
    | 12, _ => s747
    | 13, _ => s748
    | 14, _ => s749
    | 15, _ => s750
    | 16, _ => s751
    | 17, _ => s752
    | j+18, h => absurd h (by omega))
theorem s788 : all 27 20 2 (pf 27 3 2 (pl (pl (good 200 cert)))) = true :=
  all_split 26 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s772
  (fun k h => match k, h with
    | 0, _ => s773
    | 1, _ => s774
    | 2, _ => s775
    | 3, _ => s776
    | 4, _ => s777
    | 5, _ => s778
    | 6, _ => s779
    | 7, _ => s780
    | 8, _ => s781
    | 9, _ => s782
    | 10, _ => s783
    | 11, _ => s784
    | 12, _ => s785
    | 13, _ => s786
    | 14, _ => s787
    | j+15, h => absurd h (by omega))
theorem s806 : all 27 21 2 (pf 27 2 2 (pl (pl (good 200 cert)))) = true :=
  all_split 26 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s789
  (fun k h => match k, h with
    | 0, _ => s790
    | 1, _ => s791
    | 2, _ => s792
    | 3, _ => s793
    | 4, _ => s794
    | 5, _ => s795
    | 6, _ => s796
    | 7, _ => s797
    | 8, _ => s798
    | 9, _ => s799
    | 10, _ => s800
    | 11, _ => s801
    | 12, _ => s802
    | 13, _ => s803
    | 14, _ => s804
    | 15, _ => s805
    | j+16, h => absurd h (by omega))
theorem s807 : all 28 25 2 (pl (pl (good 200 cert))) = true :=
  all_split 27 25 2 _ (by omega)
  (fun h => absurd h (by decide))
  s753
  (fun k h => match k, h with
    | 0, _ => s754
    | 1, _ => s755
    | 2, _ => s756
    | 3, _ => s757
    | 4, _ => s758
    | 5, _ => s759
    | 6, _ => s760
    | 7, _ => s761
    | 8, _ => s762
    | 9, _ => s763
    | 10, _ => s764
    | 11, _ => s765
    | 12, _ => s766
    | 13, _ => s767
    | 14, _ => s768
    | 15, _ => s769
    | 16, _ => s770
    | 17, _ => s771
    | 18, _ => s788
    | 19, _ => s806
    | j+20, h => absurd h (by omega))
theorem s846 : all 27 21 2 (pl (pf 28 2 1 (pl (good 200 cert)))) = true :=
  all_split 26 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s829
  (fun k h => match k, h with
    | 0, _ => s830
    | 1, _ => s831
    | 2, _ => s832
    | 3, _ => s833
    | 4, _ => s834
    | 5, _ => s835
    | 6, _ => s836
    | 7, _ => s837
    | 8, _ => s838
    | 9, _ => s839
    | 10, _ => s840
    | 11, _ => s841
    | 12, _ => s842
    | 13, _ => s843
    | 14, _ => s844
    | 15, _ => s845
    | j+16, h => absurd h (by omega))
theorem s865 : all 28 23 1 (pf 28 2 1 (pl (good 200 cert))) = true :=
  all_split 27 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s846
  (fun k h => match k, h with
    | 0, _ => s847
    | 1, _ => s848
    | 2, _ => s849
    | 3, _ => s850
    | 4, _ => s851
    | 5, _ => s852
    | 6, _ => s853
    | 7, _ => s854
    | 8, _ => s855
    | 9, _ => s856
    | 10, _ => s857
    | 11, _ => s858
    | 12, _ => s859
    | 13, _ => s860
    | 14, _ => s861
    | 15, _ => s862
    | 16, _ => s863
    | 17, _ => s864
    | j+18, h => absurd h (by omega))
theorem s866 : all 29 27 1 (pl (good 200 cert)) = true :=
  all_split 28 27 1 _ (by omega)
  (fun h => absurd h (by decide))
  s807
  (fun k h => match k, h with
    | 0, _ => s808
    | 1, _ => s809
    | 2, _ => s810
    | 3, _ => s811
    | 4, _ => s812
    | 5, _ => s813
    | 6, _ => s814
    | 7, _ => s815
    | 8, _ => s816
    | 9, _ => s817
    | 10, _ => s818
    | 11, _ => s819
    | 12, _ => s820
    | 13, _ => s821
    | 14, _ => s822
    | 15, _ => s823
    | 16, _ => s824
    | 17, _ => s825
    | 18, _ => s826
    | 19, _ => s827
    | 20, _ => s828
    | 21, _ => s865
    | j+22, h => absurd h (by omega))
theorem s870 : all 29 4 0 (pf 29 23 0 (good 200 cert)) = true :=
  all_split 28 4 0 _ (by omega)
  (fun h => absurd h (by decide))
  s869
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s908 : all 29 23 0 (pf 29 4 0 (good 200 cert)) = true :=
  all_split 28 23 0 _ (by omega)
  (fun h => absurd h (by decide))
  s889
  (fun k h => match k, h with
    | 0, _ => s890
    | 1, _ => s891
    | 2, _ => s892
    | 3, _ => s893
    | 4, _ => s894
    | 5, _ => s895
    | 6, _ => s896
    | 7, _ => s897
    | 8, _ => s898
    | 9, _ => s899
    | 10, _ => s900
    | 11, _ => s901
    | 12, _ => s902
    | 13, _ => s903
    | 14, _ => s904
    | 15, _ => s905
    | 16, _ => s906
    | 17, _ => s907
    | j+18, h => absurd h (by omega))
theorem s911 : all 30 29 0 (good 200 cert) = true :=
  all_split 29 29 0 _ (by omega)
  (fun h => absurd h (by decide))
  s866
  (fun k h => match k, h with
    | 0, _ => s867
    | 1, _ => s868
    | 2, _ => s870
    | 3, _ => s871
    | 4, _ => s872
    | 5, _ => s873
    | 6, _ => s874
    | 7, _ => s875
    | 8, _ => s876
    | 9, _ => s877
    | 10, _ => s878
    | 11, _ => s879
    | 12, _ => s880
    | 13, _ => s881
    | 14, _ => s882
    | 15, _ => s883
    | 16, _ => s884
    | 17, _ => s885
    | 18, _ => s886
    | 19, _ => s887
    | 20, _ => s888
    | 21, _ => s908
    | 22, _ => s909
    | 23, _ => s910
    | j+24, h => absurd h (by omega))

theorem checked (n : Nat) (h : n ≤ 29) : checkLen 200 cert 29 n = true :=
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
  | 26, _ => s415
  | 27, _ => s565
  | 28, _ => s716
  | 29, _ => s911
  | k+30, h => absurd h (by omega)

/-- Every closed program of at most 29 bits: the verdict is exactly existence of a beta-normal form. -/
theorem closed (t : Term) (hc : fvb t = 0) (h : size t ≤ 29) : diverges 200 t = false ↔ WN t :=
  verdict 200 29 cert (fun _ h => Tree.sound table table_ok _ _ h) checked t (by omega)

#print axioms closed

end BLC.Bound29
