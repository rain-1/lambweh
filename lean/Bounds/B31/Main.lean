import Bounds.B31.L0
import Bounds.B31.L1
import Bounds.B31.L2
import Bounds.B31.L3
import Bounds.B31.L4
import Bounds.B31.L5
import Bounds.B31.L6
import Bounds.B31.L7
import Bounds.B31.L8
import Bounds.B31.L9
import Bounds.B31.L10
import Bounds.B31.L11
import Bounds.B31.L12
import Bounds.B31.L13
import Bounds.B31.L14
import Bounds.B31.L15
import Bounds.B31.L16
import Bounds.B31.L17
import Bounds.B31.L18
import Bounds.B31.L19
import Bounds.B31.L20
import Bounds.B31.L21
import Bounds.B31.L22
import Bounds.B31.L23
import Bounds.B31.L24
import Bounds.B31.L25
import Bounds.B31.L26
import Bounds.B31.L27
import Bounds.B31.L28
import Bounds.B31.L29
import Bounds.B31.L30
import Bounds.B31.L31
import Bounds.B31.L32
import Bounds.B31.L33
import Bounds.B31.L34
import Bounds.B31.L35
import Bounds.B31.L36
import Bounds.B31.L37
import Bounds.B31.L38
import Bounds.B31.L39
import Bounds.B31.L40
import Bounds.B31.L41
import Bounds.B31.L42
import Bounds.B31.L43
import Bounds.B31.L44
import Bounds.B31.L45
import Bounds.B31.L46
import Bounds.B31.L47
import Bounds.B31.L48
import Bounds.B31.L49
import Bounds.B31.L50
import Bounds.B31.L51
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s34 : all 20 19 6 (good 200 cert) = true :=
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
theorem s51 : all 21 20 5 (good 200 cert) = true :=
  all_split 20 20 5 _ (by omega)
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
theorem s67 : all 21 19 6 (pl (good 200 cert)) = true :=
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
theorem s84 : all 22 21 5 (good 200 cert) = true :=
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
theorem s101 : all 22 20 5 (pl (good 200 cert)) = true :=
  all_split 21 20 5 _ (by omega)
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
theorem s119 : all 23 22 4 (good 200 cert) = true :=
  all_split 22 22 4 _ (by omega)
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
theorem s135 : all 22 19 6 (pl (pl (good 200 cert))) = true :=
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
theorem s152 : all 23 21 5 (pl (good 200 cert)) = true :=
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
theorem s171 : all 24 23 4 (good 200 cert) = true :=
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
theorem s188 : all 23 20 5 (pl (pl (good 200 cert))) = true :=
  all_split 22 20 5 _ (by omega)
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
theorem s206 : all 24 22 4 (pl (good 200 cert)) = true :=
  all_split 23 22 4 _ (by omega)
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
theorem s241 : all 24 20 3 (pf 24 2 3 (good 200 cert)) = true :=
  all_split 23 20 3 _ (by omega)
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
    | 13, _ => s239
    | 14, _ => s240
    | j+15, h => absurd h (by omega))
theorem s242 : all 25 24 3 (good 200 cert) = true :=
  all_split 24 24 3 _ (by omega)
  (fun h => absurd h (by decide))
  s206
  (fun k h => match k, h with
    | 0, _ => s207
    | 1, _ => s208
    | 2, _ => s209
    | 3, _ => s210
    | 4, _ => s211
    | 5, _ => s212
    | 6, _ => s213
    | 7, _ => s214
    | 8, _ => s215
    | 9, _ => s216
    | 10, _ => s217
    | 11, _ => s218
    | 12, _ => s219
    | 13, _ => s220
    | 14, _ => s221
    | 15, _ => s222
    | 16, _ => s223
    | 17, _ => s224
    | 18, _ => s241
    | j+19, h => absurd h (by omega))
theorem s258 : all 23 19 6 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 22 19 6 _ (by omega)
  (fun h => absurd h (by decide))
  s243
  (fun k h => match k, h with
    | 0, _ => s244
    | 1, _ => s245
    | 2, _ => s246
    | 3, _ => s247
    | 4, _ => s248
    | 5, _ => s249
    | 6, _ => s250
    | 7, _ => s251
    | 8, _ => s252
    | 9, _ => s253
    | 10, _ => s254
    | 11, _ => s255
    | 12, _ => s256
    | 13, _ => s257
    | j+14, h => absurd h (by omega))
theorem s275 : all 24 21 5 (pl (pl (good 200 cert))) = true :=
  all_split 23 21 5 _ (by omega)
  (fun h => absurd h (by decide))
  s258
  (fun k h => match k, h with
    | 0, _ => s259
    | 1, _ => s260
    | 2, _ => s261
    | 3, _ => s262
    | 4, _ => s263
    | 5, _ => s264
    | 6, _ => s265
    | 7, _ => s266
    | 8, _ => s267
    | 9, _ => s268
    | 10, _ => s269
    | 11, _ => s270
    | 12, _ => s271
    | 13, _ => s272
    | 14, _ => s273
    | 15, _ => s274
    | j+16, h => absurd h (by omega))
theorem s294 : all 25 23 4 (pl (good 200 cert)) = true :=
  all_split 24 23 4 _ (by omega)
  (fun h => absurd h (by decide))
  s275
  (fun k h => match k, h with
    | 0, _ => s276
    | 1, _ => s277
    | 2, _ => s278
    | 3, _ => s279
    | 4, _ => s280
    | 5, _ => s281
    | 6, _ => s282
    | 7, _ => s283
    | 8, _ => s284
    | 9, _ => s285
    | 10, _ => s286
    | 11, _ => s287
    | 12, _ => s288
    | 13, _ => s289
    | 14, _ => s290
    | 15, _ => s291
    | 16, _ => s292
    | 17, _ => s293
    | j+18, h => absurd h (by omega))
theorem s299 : all 25 4 3 (pf 25 19 3 (good 200 cert)) = true :=
  all_split 24 4 3 _ (by omega)
  (fun _ => (of_pf s297))
  s298
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s329 : all 25 19 3 (pf 25 4 3 (good 200 cert)) = true :=
  all_split 24 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s314
  (fun k h => match k, h with
    | 0, _ => s315
    | 1, _ => s316
    | 2, _ => s317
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
    | j+14, h => absurd h (by omega))
theorem s346 : all 25 20 3 (pf 25 3 3 (good 200 cert)) = true :=
  all_split 24 20 3 _ (by omega)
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
    | 14, _ => s345
    | j+15, h => absurd h (by omega))
theorem s364 : all 25 21 3 (pf 25 2 3 (good 200 cert)) = true :=
  all_split 24 21 3 _ (by omega)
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
    | 15, _ => s363
    | j+16, h => absurd h (by omega))
theorem s365 : all 26 25 3 (good 200 cert) = true :=
  all_split 25 25 3 _ (by omega)
  (fun h => absurd h (by decide))
  s294
  (fun k h => match k, h with
    | 0, _ => s295
    | 1, _ => s296
    | 2, _ => s299
    | 3, _ => s300
    | 4, _ => s301
    | 5, _ => s302
    | 6, _ => s303
    | 7, _ => s304
    | 8, _ => s305
    | 9, _ => s306
    | 10, _ => s307
    | 11, _ => s308
    | 12, _ => s309
    | 13, _ => s310
    | 14, _ => s311
    | 15, _ => s312
    | 16, _ => s313
    | 17, _ => s329
    | 18, _ => s346
    | 19, _ => s364
    | j+20, h => absurd h (by omega))
theorem s382 : all 24 20 5 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 23 20 5 _ (by omega)
  (fun h => absurd h (by decide))
  s366
  (fun k h => match k, h with
    | 0, _ => s367
    | 1, _ => s368
    | 2, _ => s369
    | 3, _ => s370
    | 4, _ => s371
    | 5, _ => s372
    | 6, _ => s373
    | 7, _ => s374
    | 8, _ => s375
    | 9, _ => s376
    | 10, _ => s377
    | 11, _ => s378
    | 12, _ => s379
    | 13, _ => s380
    | 14, _ => s381
    | j+15, h => absurd h (by omega))
theorem s400 : all 25 22 4 (pl (pl (good 200 cert))) = true :=
  all_split 24 22 4 _ (by omega)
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
    | 15, _ => s398
    | 16, _ => s399
    | j+17, h => absurd h (by omega))
theorem s435 : all 25 20 3 (pf 25 2 3 (pl (good 200 cert))) = true :=
  all_split 24 20 3 _ (by omega)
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
    | j+15, h => absurd h (by omega))
theorem s436 : all 26 24 3 (pl (good 200 cert)) = true :=
  all_split 25 24 3 _ (by omega)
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
    | 18, _ => s435
    | j+19, h => absurd h (by omega))
theorem s440 : all 26 4 2 (pf 26 20 2 (good 200 cert)) = true :=
  all_split 25 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s439
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s472 : all 26 20 2 (pf 26 4 2 (good 200 cert)) = true :=
  all_split 25 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s456
  (fun k h => match k, h with
    | 0, _ => s457
    | 1, _ => s458
    | 2, _ => s459
    | 3, _ => s460
    | 4, _ => s461
    | 5, _ => s462
    | 6, _ => s463
    | 7, _ => s464
    | 8, _ => s465
    | 9, _ => s466
    | 10, _ => s467
    | 11, _ => s468
    | 12, _ => s469
    | 13, _ => s470
    | 14, _ => s471
    | j+15, h => absurd h (by omega))
theorem s490 : all 26 21 2 (pf 26 3 2 (good 200 cert)) = true :=
  all_split 25 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s473
  (fun k h => match k, h with
    | 0, _ => s474
    | 1, _ => s475
    | 2, _ => s476
    | 3, _ => s477
    | 4, _ => s478
    | 5, _ => s479
    | 6, _ => s480
    | 7, _ => s481
    | 8, _ => s482
    | 9, _ => s483
    | 10, _ => s484
    | 11, _ => s485
    | 12, _ => s486
    | 13, _ => s487
    | 14, _ => s488
    | 15, _ => s489
    | j+16, h => absurd h (by omega))
theorem s507 : all 25 20 3 (pl (pf 26 2 2 (good 200 cert))) = true :=
  all_split 24 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s491
  (fun k h => match k, h with
    | 0, _ => s492
    | 1, _ => s493
    | 2, _ => s494
    | 3, _ => s495
    | 4, _ => s496
    | 5, _ => s497
    | 6, _ => s498
    | 7, _ => s499
    | 8, _ => s500
    | 9, _ => s501
    | 10, _ => s502
    | 11, _ => s503
    | 12, _ => s504
    | 13, _ => s505
    | 14, _ => s506
    | j+15, h => absurd h (by omega))
theorem s525 : all 26 22 2 (pf 26 2 2 (good 200 cert)) = true :=
  all_split 25 22 2 _ (by omega)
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
    | 11, _ => s519
    | 12, _ => s520
    | 13, _ => s521
    | 14, _ => s522
    | 15, _ => s523
    | 16, _ => s524
    | j+17, h => absurd h (by omega))
theorem s526 : all 27 26 2 (good 200 cert) = true :=
  all_split 26 26 2 _ (by omega)
  (fun h => absurd h (by decide))
  s436
  (fun k h => match k, h with
    | 0, _ => s437
    | 1, _ => s438
    | 2, _ => s440
    | 3, _ => s441
    | 4, _ => s442
    | 5, _ => s443
    | 6, _ => s444
    | 7, _ => s445
    | 8, _ => s446
    | 9, _ => s447
    | 10, _ => s448
    | 11, _ => s449
    | 12, _ => s450
    | 13, _ => s451
    | 14, _ => s452
    | 15, _ => s453
    | 16, _ => s454
    | 17, _ => s455
    | 18, _ => s472
    | 19, _ => s490
    | 20, _ => s525
    | j+21, h => absurd h (by omega))
theorem s542 : all 24 19 6 (pl (pl (pl (pl (good 200 cert))))) = true :=
  all_split 23 19 6 _ (by omega)
  (fun h => absurd h (by decide))
  s527
  (fun k h => match k, h with
    | 0, _ => s528
    | 1, _ => s529
    | 2, _ => s530
    | 3, _ => s531
    | 4, _ => s532
    | 5, _ => s533
    | 6, _ => s534
    | 7, _ => s535
    | 8, _ => s536
    | 9, _ => s537
    | 10, _ => s538
    | 11, _ => s539
    | 12, _ => s540
    | 13, _ => s541
    | j+14, h => absurd h (by omega))
theorem s559 : all 25 21 5 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 24 21 5 _ (by omega)
  (fun h => absurd h (by decide))
  s542
  (fun k h => match k, h with
    | 0, _ => s543
    | 1, _ => s544
    | 2, _ => s545
    | 3, _ => s546
    | 4, _ => s547
    | 5, _ => s548
    | 6, _ => s549
    | 7, _ => s550
    | 8, _ => s551
    | 9, _ => s552
    | 10, _ => s553
    | 11, _ => s554
    | 12, _ => s555
    | 13, _ => s556
    | 14, _ => s557
    | 15, _ => s558
    | j+16, h => absurd h (by omega))
theorem s578 : all 26 23 4 (pl (pl (good 200 cert))) = true :=
  all_split 25 23 4 _ (by omega)
  (fun h => absurd h (by decide))
  s559
  (fun k h => match k, h with
    | 0, _ => s560
    | 1, _ => s561
    | 2, _ => s562
    | 3, _ => s563
    | 4, _ => s564
    | 5, _ => s565
    | 6, _ => s566
    | 7, _ => s567
    | 8, _ => s568
    | 9, _ => s569
    | 10, _ => s570
    | 11, _ => s571
    | 12, _ => s572
    | 13, _ => s573
    | 14, _ => s574
    | 15, _ => s575
    | 16, _ => s576
    | 17, _ => s577
    | j+18, h => absurd h (by omega))
theorem s583 : all 26 4 3 (pf 26 19 3 (pl (good 200 cert))) = true :=
  all_split 25 4 3 _ (by omega)
  (fun _ => (of_pf s581))
  s582
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s613 : all 26 19 3 (pf 26 4 3 (pl (good 200 cert))) = true :=
  all_split 25 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s598
  (fun k h => match k, h with
    | 0, _ => s599
    | 1, _ => s600
    | 2, _ => s601
    | 3, _ => s602
    | 4, _ => s603
    | 5, _ => s604
    | 6, _ => s605
    | 7, _ => s606
    | 8, _ => s607
    | 9, _ => s608
    | 10, _ => s609
    | 11, _ => s610
    | 12, _ => s611
    | 13, _ => s612
    | j+14, h => absurd h (by omega))
theorem s630 : all 26 20 3 (pf 26 3 3 (pl (good 200 cert))) = true :=
  all_split 25 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s614
  (fun k h => match k, h with
    | 0, _ => s615
    | 1, _ => s616
    | 2, _ => s617
    | 3, _ => s618
    | 4, _ => s619
    | 5, _ => s620
    | 6, _ => s621
    | 7, _ => s622
    | 8, _ => s623
    | 9, _ => s624
    | 10, _ => s625
    | 11, _ => s626
    | 12, _ => s627
    | 13, _ => s628
    | 14, _ => s629
    | j+15, h => absurd h (by omega))
theorem s648 : all 26 21 3 (pf 26 2 3 (pl (good 200 cert))) = true :=
  all_split 25 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s631
  (fun k h => match k, h with
    | 0, _ => s632
    | 1, _ => s633
    | 2, _ => s634
    | 3, _ => s635
    | 4, _ => s636
    | 5, _ => s637
    | 6, _ => s638
    | 7, _ => s639
    | 8, _ => s640
    | 9, _ => s641
    | 10, _ => s642
    | 11, _ => s643
    | 12, _ => s644
    | 13, _ => s645
    | 14, _ => s646
    | 15, _ => s647
    | j+16, h => absurd h (by omega))
theorem s649 : all 27 25 3 (pl (good 200 cert)) = true :=
  all_split 26 25 3 _ (by omega)
  (fun h => absurd h (by decide))
  s578
  (fun k h => match k, h with
    | 0, _ => s579
    | 1, _ => s580
    | 2, _ => s583
    | 3, _ => s584
    | 4, _ => s585
    | 5, _ => s586
    | 6, _ => s587
    | 7, _ => s588
    | 8, _ => s589
    | 9, _ => s590
    | 10, _ => s591
    | 11, _ => s592
    | 12, _ => s593
    | 13, _ => s594
    | 14, _ => s595
    | 15, _ => s596
    | 16, _ => s597
    | 17, _ => s613
    | 18, _ => s630
    | 19, _ => s648
    | j+20, h => absurd h (by omega))
theorem s653 : all 27 4 2 (pf 27 21 2 (good 200 cert)) = true :=
  all_split 26 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s652
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s655 : all 27 5 2 (pf 27 20 2 (good 200 cert)) = true :=
  all_split 26 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s654
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s658 : all 26 4 3 (pl (pf 27 19 2 (good 200 cert))) = true :=
  all_split 25 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s656)))
  s657
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s660 : all 27 6 2 (pf 27 19 2 (good 200 cert)) = true :=
  all_split 26 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s658
  (fun k h => match k, h with
    | 0, _ => s659
    | j+1, h => absurd h (by omega))
theorem s666 : all 27 8 2 (pf 27 17 2 (good 200 cert)) = true :=
  all_split 26 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s662
  (fun k h => match k, h with
    | 0, _ => s663
    | 1, _ => s664
    | 2, _ => s665
    | j+3, h => absurd h (by omega))
theorem s688 : all 27 17 2 (pf 27 8 2 (good 200 cert)) = true :=
  all_split 26 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s675
  (fun k h => match k, h with
    | 0, _ => s676
    | 1, _ => s677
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
    | j+12, h => absurd h (by omega))
theorem s705 : all 27 19 2 (pf 27 6 2 (good 200 cert)) = true :=
  all_split 26 19 2 _ (by omega)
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
    | j+14, h => absurd h (by omega))
theorem s722 : all 27 20 2 (pf 27 5 2 (good 200 cert)) = true :=
  all_split 26 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s706
  (fun k h => match k, h with
    | 0, _ => s707
    | 1, _ => s708
    | 2, _ => s709
    | 3, _ => s710
    | 4, _ => s711
    | 5, _ => s712
    | 6, _ => s713
    | 7, _ => s714
    | 8, _ => s715
    | 9, _ => s716
    | 10, _ => s717
    | 11, _ => s718
    | 12, _ => s719
    | 13, _ => s720
    | 14, _ => s721
    | j+15, h => absurd h (by omega))
theorem s740 : all 27 21 2 (pf 27 4 2 (good 200 cert)) = true :=
  all_split 26 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s723
  (fun k h => match k, h with
    | 0, _ => s724
    | 1, _ => s725
    | 2, _ => s726
    | 3, _ => s727
    | 4, _ => s728
    | 5, _ => s729
    | 6, _ => s730
    | 7, _ => s731
    | 8, _ => s732
    | 9, _ => s733
    | 10, _ => s734
    | 11, _ => s735
    | 12, _ => s736
    | 13, _ => s737
    | 14, _ => s738
    | 15, _ => s739
    | j+16, h => absurd h (by omega))
theorem s757 : all 26 20 3 (pl (pf 27 3 2 (good 200 cert))) = true :=
  all_split 25 20 3 _ (by omega)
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
theorem s775 : all 27 22 2 (pf 27 3 2 (good 200 cert)) = true :=
  all_split 26 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s757
  (fun k h => match k, h with
    | 0, _ => s758
    | 1, _ => s759
    | 2, _ => s760
    | 3, _ => s761
    | 4, _ => s762
    | 5, _ => s763
    | 6, _ => s764
    | 7, _ => s765
    | 8, _ => s766
    | 9, _ => s767
    | 10, _ => s768
    | 11, _ => s769
    | 12, _ => s770
    | 13, _ => s771
    | 14, _ => s772
    | 15, _ => s773
    | 16, _ => s774
    | j+17, h => absurd h (by omega))
theorem s793 : all 26 21 3 (pl (pf 27 2 2 (good 200 cert))) = true :=
  all_split 25 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s776
  (fun k h => match k, h with
    | 0, _ => s777
    | 1, _ => s778
    | 2, _ => s779
    | 3, _ => s780
    | 4, _ => s781
    | 5, _ => s782
    | 6, _ => s783
    | 7, _ => s784
    | 8, _ => s785
    | 9, _ => s786
    | 10, _ => s787
    | 11, _ => s788
    | 12, _ => s789
    | 13, _ => s790
    | 14, _ => s791
    | 15, _ => s792
    | j+16, h => absurd h (by omega))
theorem s812 : all 27 23 2 (pf 27 2 2 (good 200 cert)) = true :=
  all_split 26 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s793
  (fun k h => match k, h with
    | 0, _ => s794
    | 1, _ => s795
    | 2, _ => s796
    | 3, _ => s797
    | 4, _ => s798
    | 5, _ => s799
    | 6, _ => s800
    | 7, _ => s801
    | 8, _ => s802
    | 9, _ => s803
    | 10, _ => s804
    | 11, _ => s805
    | 12, _ => s806
    | 13, _ => s807
    | 14, _ => s808
    | 15, _ => s809
    | 16, _ => s810
    | 17, _ => s811
    | j+18, h => absurd h (by omega))
theorem s813 : all 28 27 2 (good 200 cert) = true :=
  all_split 27 27 2 _ (by omega)
  (fun h => absurd h (by decide))
  s649
  (fun k h => match k, h with
    | 0, _ => s650
    | 1, _ => s651
    | 2, _ => s653
    | 3, _ => s655
    | 4, _ => s660
    | 5, _ => s661
    | 6, _ => s666
    | 7, _ => s667
    | 8, _ => s668
    | 9, _ => s669
    | 10, _ => s670
    | 11, _ => s671
    | 12, _ => s672
    | 13, _ => s673
    | 14, _ => s674
    | 15, _ => s688
    | 16, _ => s689
    | 17, _ => s705
    | 18, _ => s722
    | 19, _ => s740
    | 20, _ => s775
    | 21, _ => s812
    | j+22, h => absurd h (by omega))
theorem s830 : all 25 20 5 (pl (pl (pl (pl (good 200 cert))))) = true :=
  all_split 24 20 5 _ (by omega)
  (fun h => absurd h (by decide))
  s814
  (fun k h => match k, h with
    | 0, _ => s815
    | 1, _ => s816
    | 2, _ => s817
    | 3, _ => s818
    | 4, _ => s819
    | 5, _ => s820
    | 6, _ => s821
    | 7, _ => s822
    | 8, _ => s823
    | 9, _ => s824
    | 10, _ => s825
    | 11, _ => s826
    | 12, _ => s827
    | 13, _ => s828
    | 14, _ => s829
    | j+15, h => absurd h (by omega))
theorem s848 : all 26 22 4 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 25 22 4 _ (by omega)
  (fun h => absurd h (by decide))
  s830
  (fun k h => match k, h with
    | 0, _ => s831
    | 1, _ => s832
    | 2, _ => s833
    | 3, _ => s834
    | 4, _ => s835
    | 5, _ => s836
    | 6, _ => s837
    | 7, _ => s838
    | 8, _ => s839
    | 9, _ => s840
    | 10, _ => s841
    | 11, _ => s842
    | 12, _ => s843
    | 13, _ => s844
    | 14, _ => s845
    | 15, _ => s846
    | 16, _ => s847
    | j+17, h => absurd h (by omega))
theorem s883 : all 26 20 3 (pf 26 2 3 (pl (pl (good 200 cert)))) = true :=
  all_split 25 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s867
  (fun k h => match k, h with
    | 0, _ => s868
    | 1, _ => s869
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
    | j+15, h => absurd h (by omega))
theorem s884 : all 27 24 3 (pl (pl (good 200 cert))) = true :=
  all_split 26 24 3 _ (by omega)
  (fun h => absurd h (by decide))
  s848
  (fun k h => match k, h with
    | 0, _ => s849
    | 1, _ => s850
    | 2, _ => s851
    | 3, _ => s852
    | 4, _ => s853
    | 5, _ => s854
    | 6, _ => s855
    | 7, _ => s856
    | 8, _ => s857
    | 9, _ => s858
    | 10, _ => s859
    | 11, _ => s860
    | 12, _ => s861
    | 13, _ => s862
    | 14, _ => s863
    | 15, _ => s864
    | 16, _ => s865
    | 17, _ => s866
    | 18, _ => s883
    | j+19, h => absurd h (by omega))
theorem s888 : all 27 4 2 (pf 27 20 2 (pl (good 200 cert))) = true :=
  all_split 26 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s887
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s920 : all 27 20 2 (pf 27 4 2 (pl (good 200 cert))) = true :=
  all_split 26 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s904
  (fun k h => match k, h with
    | 0, _ => s905
    | 1, _ => s906
    | 2, _ => s907
    | 3, _ => s908
    | 4, _ => s909
    | 5, _ => s910
    | 6, _ => s911
    | 7, _ => s912
    | 8, _ => s913
    | 9, _ => s914
    | 10, _ => s915
    | 11, _ => s916
    | 12, _ => s917
    | 13, _ => s918
    | 14, _ => s919
    | j+15, h => absurd h (by omega))
theorem s938 : all 27 21 2 (pf 27 3 2 (pl (good 200 cert))) = true :=
  all_split 26 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s921
  (fun k h => match k, h with
    | 0, _ => s922
    | 1, _ => s923
    | 2, _ => s924
    | 3, _ => s925
    | 4, _ => s926
    | 5, _ => s927
    | 6, _ => s928
    | 7, _ => s929
    | 8, _ => s930
    | 9, _ => s931
    | 10, _ => s932
    | 11, _ => s933
    | 12, _ => s934
    | 13, _ => s935
    | 14, _ => s936
    | 15, _ => s937
    | j+16, h => absurd h (by omega))
theorem s955 : all 26 20 3 (pl (pf 27 2 2 (pl (good 200 cert)))) = true :=
  all_split 25 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s939
  (fun k h => match k, h with
    | 0, _ => s940
    | 1, _ => s941
    | 2, _ => s942
    | 3, _ => s943
    | 4, _ => s944
    | 5, _ => s945
    | 6, _ => s946
    | 7, _ => s947
    | 8, _ => s948
    | 9, _ => s949
    | 10, _ => s950
    | 11, _ => s951
    | 12, _ => s952
    | 13, _ => s953
    | 14, _ => s954
    | j+15, h => absurd h (by omega))
theorem s973 : all 27 22 2 (pf 27 2 2 (pl (good 200 cert))) = true :=
  all_split 26 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s955
  (fun k h => match k, h with
    | 0, _ => s956
    | 1, _ => s957
    | 2, _ => s958
    | 3, _ => s959
    | 4, _ => s960
    | 5, _ => s961
    | 6, _ => s962
    | 7, _ => s963
    | 8, _ => s964
    | 9, _ => s965
    | 10, _ => s966
    | 11, _ => s967
    | 12, _ => s968
    | 13, _ => s969
    | 14, _ => s970
    | 15, _ => s971
    | 16, _ => s972
    | j+17, h => absurd h (by omega))
theorem s974 : all 28 26 2 (pl (good 200 cert)) = true :=
  all_split 27 26 2 _ (by omega)
  (fun h => absurd h (by decide))
  s884
  (fun k h => match k, h with
    | 0, _ => s885
    | 1, _ => s886
    | 2, _ => s888
    | 3, _ => s889
    | 4, _ => s890
    | 5, _ => s891
    | 6, _ => s892
    | 7, _ => s893
    | 8, _ => s894
    | 9, _ => s895
    | 10, _ => s896
    | 11, _ => s897
    | 12, _ => s898
    | 13, _ => s899
    | 14, _ => s900
    | 15, _ => s901
    | 16, _ => s902
    | 17, _ => s903
    | 18, _ => s920
    | 19, _ => s938
    | 20, _ => s973
    | j+21, h => absurd h (by omega))
theorem s978 : all 28 4 1 (pf 28 22 1 (good 200 cert)) = true :=
  all_split 27 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s977
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s982 : all 28 6 1 (pf 28 20 1 (good 200 cert)) = true :=
  all_split 27 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s980
  (fun k h => match k, h with
    | 0, _ => s981
    | j+1, h => absurd h (by omega))
theorem s1012 : all 28 20 1 (pf 28 6 1 (good 200 cert)) = true :=
  all_split 27 20 1 _ (by omega)
  (fun h => absurd h (by decide))
  s996
  (fun k h => match k, h with
    | 0, _ => s997
    | 1, _ => s998
    | 2, _ => s999
    | 3, _ => s1000
    | 4, _ => s1001
    | 5, _ => s1002
    | 6, _ => s1003
    | 7, _ => s1004
    | 8, _ => s1005
    | 9, _ => s1006
    | 10, _ => s1007
    | 11, _ => s1008
    | 12, _ => s1009
    | 13, _ => s1010
    | 14, _ => s1011
    | j+15, h => absurd h (by omega))
theorem s1030 : all 27 20 2 (pl (pf 28 4 1 (good 200 cert))) = true :=
  all_split 26 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1014
  (fun k h => match k, h with
    | 0, _ => s1015
    | 1, _ => s1016
    | 2, _ => s1017
    | 3, _ => s1018
    | 4, _ => s1019
    | 5, _ => s1020
    | 6, _ => s1021
    | 7, _ => s1022
    | 8, _ => s1023
    | 9, _ => s1024
    | 10, _ => s1025
    | 11, _ => s1026
    | 12, _ => s1027
    | 13, _ => s1028
    | 14, _ => s1029
    | j+15, h => absurd h (by omega))
theorem s1048 : all 28 22 1 (pf 28 4 1 (good 200 cert)) = true :=
  all_split 27 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1030
  (fun k h => match k, h with
    | 0, _ => s1031
    | 1, _ => s1032
    | 2, _ => s1033
    | 3, _ => s1034
    | 4, _ => s1035
    | 5, _ => s1036
    | 6, _ => s1037
    | 7, _ => s1038
    | 8, _ => s1039
    | 9, _ => s1040
    | 10, _ => s1041
    | 11, _ => s1042
    | 12, _ => s1043
    | 13, _ => s1044
    | 14, _ => s1045
    | 15, _ => s1046
    | 16, _ => s1047
    | j+17, h => absurd h (by omega))
theorem s1066 : all 26 20 3 (pl (pl (pf 28 2 1 (good 200 cert)))) = true :=
  all_split 25 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1050
  (fun k h => match k, h with
    | 0, _ => s1051
    | 1, _ => s1052
    | 2, _ => s1053
    | 3, _ => s1054
    | 4, _ => s1055
    | 5, _ => s1056
    | 6, _ => s1057
    | 7, _ => s1058
    | 8, _ => s1059
    | 9, _ => s1060
    | 10, _ => s1061
    | 11, _ => s1062
    | 12, _ => s1063
    | 13, _ => s1064
    | 14, _ => s1065
    | j+15, h => absurd h (by omega))
theorem s1084 : all 27 22 2 (pl (pf 28 2 1 (good 200 cert))) = true :=
  all_split 26 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1066
  (fun k h => match k, h with
    | 0, _ => s1067
    | 1, _ => s1068
    | 2, _ => s1069
    | 3, _ => s1070
    | 4, _ => s1071
    | 5, _ => s1072
    | 6, _ => s1073
    | 7, _ => s1074
    | 8, _ => s1075
    | 9, _ => s1076
    | 10, _ => s1077
    | 11, _ => s1078
    | 12, _ => s1079
    | 13, _ => s1080
    | 14, _ => s1081
    | 15, _ => s1082
    | 16, _ => s1083
    | j+17, h => absurd h (by omega))
theorem s1104 : all 28 24 1 (pf 28 2 1 (good 200 cert)) = true :=
  all_split 27 24 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1084
  (fun k h => match k, h with
    | 0, _ => s1085
    | 1, _ => s1086
    | 2, _ => s1087
    | 3, _ => s1088
    | 4, _ => s1089
    | 5, _ => s1090
    | 6, _ => s1091
    | 7, _ => s1092
    | 8, _ => s1093
    | 9, _ => s1094
    | 10, _ => s1095
    | 11, _ => s1096
    | 12, _ => s1097
    | 13, _ => s1098
    | 14, _ => s1099
    | 15, _ => s1100
    | 16, _ => s1101
    | 17, _ => s1102
    | 18, _ => s1103
    | j+19, h => absurd h (by omega))
theorem s1105 : all 29 28 1 (good 200 cert) = true :=
  all_split 28 28 1 _ (by omega)
  (fun h => absurd h (by decide))
  s974
  (fun k h => match k, h with
    | 0, _ => s975
    | 1, _ => s976
    | 2, _ => s978
    | 3, _ => s979
    | 4, _ => s982
    | 5, _ => s983
    | 6, _ => s984
    | 7, _ => s985
    | 8, _ => s986
    | 9, _ => s987
    | 10, _ => s988
    | 11, _ => s989
    | 12, _ => s990
    | 13, _ => s991
    | 14, _ => s992
    | 15, _ => s993
    | 16, _ => s994
    | 17, _ => s995
    | 18, _ => s1012
    | 19, _ => s1013
    | 20, _ => s1048
    | 21, _ => s1049
    | 22, _ => s1104
    | j+23, h => absurd h (by omega))
theorem s1121 : all 25 19 6 (pl (pl (pl (pl (pl (good 200 cert)))))) = true :=
  all_split 24 19 6 _ (by omega)
  (fun h => absurd h (by decide))
  s1106
  (fun k h => match k, h with
    | 0, _ => s1107
    | 1, _ => s1108
    | 2, _ => s1109
    | 3, _ => s1110
    | 4, _ => s1111
    | 5, _ => s1112
    | 6, _ => s1113
    | 7, _ => s1114
    | 8, _ => s1115
    | 9, _ => s1116
    | 10, _ => s1117
    | 11, _ => s1118
    | 12, _ => s1119
    | 13, _ => s1120
    | j+14, h => absurd h (by omega))
theorem s1138 : all 26 21 5 (pl (pl (pl (pl (good 200 cert))))) = true :=
  all_split 25 21 5 _ (by omega)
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
    | j+16, h => absurd h (by omega))
theorem s1157 : all 27 23 4 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 26 23 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1138
  (fun k h => match k, h with
    | 0, _ => s1139
    | 1, _ => s1140
    | 2, _ => s1141
    | 3, _ => s1142
    | 4, _ => s1143
    | 5, _ => s1144
    | 6, _ => s1145
    | 7, _ => s1146
    | 8, _ => s1147
    | 9, _ => s1148
    | 10, _ => s1149
    | 11, _ => s1150
    | 12, _ => s1151
    | 13, _ => s1152
    | 14, _ => s1153
    | 15, _ => s1154
    | 16, _ => s1155
    | 17, _ => s1156
    | j+18, h => absurd h (by omega))
theorem s1162 : all 27 4 3 (pf 27 19 3 (pl (pl (good 200 cert)))) = true :=
  all_split 26 4 3 _ (by omega)
  (fun _ => (of_pf s1160))
  s1161
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1192 : all 27 19 3 (pf 27 4 3 (pl (pl (good 200 cert)))) = true :=
  all_split 26 19 3 _ (by omega)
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
    | j+14, h => absurd h (by omega))
theorem s1209 : all 27 20 3 (pf 27 3 3 (pl (pl (good 200 cert)))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1193
  (fun k h => match k, h with
    | 0, _ => s1194
    | 1, _ => s1195
    | 2, _ => s1196
    | 3, _ => s1197
    | 4, _ => s1198
    | 5, _ => s1199
    | 6, _ => s1200
    | 7, _ => s1201
    | 8, _ => s1202
    | 9, _ => s1203
    | 10, _ => s1204
    | 11, _ => s1205
    | 12, _ => s1206
    | 13, _ => s1207
    | 14, _ => s1208
    | j+15, h => absurd h (by omega))
theorem s1227 : all 27 21 3 (pf 27 2 3 (pl (pl (good 200 cert)))) = true :=
  all_split 26 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1210
  (fun k h => match k, h with
    | 0, _ => s1211
    | 1, _ => s1212
    | 2, _ => s1213
    | 3, _ => s1214
    | 4, _ => s1215
    | 5, _ => s1216
    | 6, _ => s1217
    | 7, _ => s1218
    | 8, _ => s1219
    | 9, _ => s1220
    | 10, _ => s1221
    | 11, _ => s1222
    | 12, _ => s1223
    | 13, _ => s1224
    | 14, _ => s1225
    | 15, _ => s1226
    | j+16, h => absurd h (by omega))
theorem s1228 : all 28 25 3 (pl (pl (good 200 cert))) = true :=
  all_split 27 25 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1157
  (fun k h => match k, h with
    | 0, _ => s1158
    | 1, _ => s1159
    | 2, _ => s1162
    | 3, _ => s1163
    | 4, _ => s1164
    | 5, _ => s1165
    | 6, _ => s1166
    | 7, _ => s1167
    | 8, _ => s1168
    | 9, _ => s1169
    | 10, _ => s1170
    | 11, _ => s1171
    | 12, _ => s1172
    | 13, _ => s1173
    | 14, _ => s1174
    | 15, _ => s1175
    | 16, _ => s1176
    | 17, _ => s1192
    | 18, _ => s1209
    | 19, _ => s1227
    | j+20, h => absurd h (by omega))
theorem s1232 : all 28 4 2 (pf 28 21 2 (pl (good 200 cert))) = true :=
  all_split 27 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1231
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1234 : all 28 5 2 (pf 28 20 2 (pl (good 200 cert))) = true :=
  all_split 27 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1233
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1237 : all 27 4 3 (pl (pf 28 19 2 (pl (good 200 cert)))) = true :=
  all_split 26 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s1235)))
  s1236
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1239 : all 28 6 2 (pf 28 19 2 (pl (good 200 cert))) = true :=
  all_split 27 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1237
  (fun k h => match k, h with
    | 0, _ => s1238
    | j+1, h => absurd h (by omega))
theorem s1245 : all 28 8 2 (pf 28 17 2 (pl (good 200 cert))) = true :=
  all_split 27 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1241
  (fun k h => match k, h with
    | 0, _ => s1242
    | 1, _ => s1243
    | 2, _ => s1244
    | j+3, h => absurd h (by omega))
theorem s1267 : all 28 17 2 (pf 28 8 2 (pl (good 200 cert))) = true :=
  all_split 27 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1254
  (fun k h => match k, h with
    | 0, _ => s1255
    | 1, _ => s1256
    | 2, _ => s1257
    | 3, _ => s1258
    | 4, _ => s1259
    | 5, _ => s1260
    | 6, _ => s1261
    | 7, _ => s1262
    | 8, _ => s1263
    | 9, _ => s1264
    | 10, _ => s1265
    | 11, _ => s1266
    | j+12, h => absurd h (by omega))
theorem s1284 : all 28 19 2 (pf 28 6 2 (pl (good 200 cert))) = true :=
  all_split 27 19 2 _ (by omega)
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
    | j+14, h => absurd h (by omega))
theorem s1301 : all 28 20 2 (pf 28 5 2 (pl (good 200 cert))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1285
  (fun k h => match k, h with
    | 0, _ => s1286
    | 1, _ => s1287
    | 2, _ => s1288
    | 3, _ => s1289
    | 4, _ => s1290
    | 5, _ => s1291
    | 6, _ => s1292
    | 7, _ => s1293
    | 8, _ => s1294
    | 9, _ => s1295
    | 10, _ => s1296
    | 11, _ => s1297
    | 12, _ => s1298
    | 13, _ => s1299
    | 14, _ => s1300
    | j+15, h => absurd h (by omega))
theorem s1319 : all 28 21 2 (pf 28 4 2 (pl (good 200 cert))) = true :=
  all_split 27 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1302
  (fun k h => match k, h with
    | 0, _ => s1303
    | 1, _ => s1304
    | 2, _ => s1305
    | 3, _ => s1306
    | 4, _ => s1307
    | 5, _ => s1308
    | 6, _ => s1309
    | 7, _ => s1310
    | 8, _ => s1311
    | 9, _ => s1312
    | 10, _ => s1313
    | 11, _ => s1314
    | 12, _ => s1315
    | 13, _ => s1316
    | 14, _ => s1317
    | 15, _ => s1318
    | j+16, h => absurd h (by omega))
theorem s1336 : all 27 20 3 (pl (pf 28 3 2 (pl (good 200 cert)))) = true :=
  all_split 26 20 3 _ (by omega)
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
theorem s1354 : all 28 22 2 (pf 28 3 2 (pl (good 200 cert))) = true :=
  all_split 27 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1336
  (fun k h => match k, h with
    | 0, _ => s1337
    | 1, _ => s1338
    | 2, _ => s1339
    | 3, _ => s1340
    | 4, _ => s1341
    | 5, _ => s1342
    | 6, _ => s1343
    | 7, _ => s1344
    | 8, _ => s1345
    | 9, _ => s1346
    | 10, _ => s1347
    | 11, _ => s1348
    | 12, _ => s1349
    | 13, _ => s1350
    | 14, _ => s1351
    | 15, _ => s1352
    | 16, _ => s1353
    | j+17, h => absurd h (by omega))
theorem s1372 : all 27 21 3 (pl (pf 28 2 2 (pl (good 200 cert)))) = true :=
  all_split 26 21 3 _ (by omega)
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
    | 15, _ => s1371
    | j+16, h => absurd h (by omega))
theorem s1391 : all 28 23 2 (pf 28 2 2 (pl (good 200 cert))) = true :=
  all_split 27 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1372
  (fun k h => match k, h with
    | 0, _ => s1373
    | 1, _ => s1374
    | 2, _ => s1375
    | 3, _ => s1376
    | 4, _ => s1377
    | 5, _ => s1378
    | 6, _ => s1379
    | 7, _ => s1380
    | 8, _ => s1381
    | 9, _ => s1382
    | 10, _ => s1383
    | 11, _ => s1384
    | 12, _ => s1385
    | 13, _ => s1386
    | 14, _ => s1387
    | 15, _ => s1388
    | 16, _ => s1389
    | 17, _ => s1390
    | j+18, h => absurd h (by omega))
theorem s1392 : all 29 27 2 (pl (good 200 cert)) = true :=
  all_split 28 27 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1228
  (fun k h => match k, h with
    | 0, _ => s1229
    | 1, _ => s1230
    | 2, _ => s1232
    | 3, _ => s1234
    | 4, _ => s1239
    | 5, _ => s1240
    | 6, _ => s1245
    | 7, _ => s1246
    | 8, _ => s1247
    | 9, _ => s1248
    | 10, _ => s1249
    | 11, _ => s1250
    | 12, _ => s1251
    | 13, _ => s1252
    | 14, _ => s1253
    | 15, _ => s1267
    | 16, _ => s1268
    | 17, _ => s1284
    | 18, _ => s1301
    | 19, _ => s1319
    | 20, _ => s1354
    | 21, _ => s1391
    | j+22, h => absurd h (by omega))
theorem s1396 : all 29 4 1 (pf 29 23 1 (good 200 cert)) = true :=
  all_split 28 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1395
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1398 : all 29 5 1 (pf 29 22 1 (good 200 cert)) = true :=
  all_split 28 5 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1397
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1401 : all 29 6 1 (pf 29 21 1 (good 200 cert)) = true :=
  all_split 28 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1399
  (fun k h => match k, h with
    | 0, _ => s1400
    | j+1, h => absurd h (by omega))
theorem s1407 : all 29 8 1 (pf 29 19 1 (good 200 cert)) = true :=
  all_split 28 8 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1403
  (fun k h => match k, h with
    | 0, _ => s1404
    | 1, _ => s1405
    | 2, _ => s1406
    | j+3, h => absurd h (by omega))
theorem s1415 : all 29 10 1 (pf 29 17 1 (good 200 cert)) = true :=
  all_split 28 10 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1409
  (fun k h => match k, h with
    | 0, _ => s1410
    | 1, _ => s1411
    | 2, _ => s1412
    | 3, _ => s1413
    | 4, _ => s1414
    | j+5, h => absurd h (by omega))
theorem s1435 : all 29 17 1 (pf 29 10 1 (good 200 cert)) = true :=
  all_split 28 17 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1422
  (fun k h => match k, h with
    | 0, _ => s1423
    | 1, _ => s1424
    | 2, _ => s1425
    | 3, _ => s1426
    | 4, _ => s1427
    | 5, _ => s1428
    | 6, _ => s1429
    | 7, _ => s1430
    | 8, _ => s1431
    | 9, _ => s1432
    | 10, _ => s1433
    | 11, _ => s1434
    | j+12, h => absurd h (by omega))
theorem s1452 : all 29 19 1 (pf 29 8 1 (good 200 cert)) = true :=
  all_split 28 19 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1437
  (fun k h => match k, h with
    | 0, _ => s1438
    | 1, _ => s1439
    | 2, _ => s1440
    | 3, _ => s1441
    | 4, _ => s1442
    | 5, _ => s1443
    | 6, _ => s1444
    | 7, _ => s1445
    | 8, _ => s1446
    | 9, _ => s1447
    | 10, _ => s1448
    | 11, _ => s1449
    | 12, _ => s1450
    | 13, _ => s1451
    | j+14, h => absurd h (by omega))
theorem s1469 : all 28 19 2 (pl (pf 29 6 1 (good 200 cert))) = true :=
  all_split 27 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1454
  (fun k h => match k, h with
    | 0, _ => s1455
    | 1, _ => s1456
    | 2, _ => s1457
    | 3, _ => s1458
    | 4, _ => s1459
    | 5, _ => s1460
    | 6, _ => s1461
    | 7, _ => s1462
    | 8, _ => s1463
    | 9, _ => s1464
    | 10, _ => s1465
    | 11, _ => s1466
    | 12, _ => s1467
    | 13, _ => s1468
    | j+14, h => absurd h (by omega))
theorem s1486 : all 29 21 1 (pf 29 6 1 (good 200 cert)) = true :=
  all_split 28 21 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1469
  (fun k h => match k, h with
    | 0, _ => s1470
    | 1, _ => s1471
    | 2, _ => s1472
    | 3, _ => s1473
    | 4, _ => s1474
    | 5, _ => s1475
    | 6, _ => s1476
    | 7, _ => s1477
    | 8, _ => s1478
    | 9, _ => s1479
    | 10, _ => s1480
    | 11, _ => s1481
    | 12, _ => s1482
    | 13, _ => s1483
    | 14, _ => s1484
    | 15, _ => s1485
    | j+16, h => absurd h (by omega))
theorem s1503 : all 28 20 2 (pl (pf 29 5 1 (good 200 cert))) = true :=
  all_split 27 20 2 _ (by omega)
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
    | j+15, h => absurd h (by omega))
theorem s1521 : all 29 22 1 (pf 29 5 1 (good 200 cert)) = true :=
  all_split 28 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1503
  (fun k h => match k, h with
    | 0, _ => s1504
    | 1, _ => s1505
    | 2, _ => s1506
    | 3, _ => s1507
    | 4, _ => s1508
    | 5, _ => s1509
    | 6, _ => s1510
    | 7, _ => s1511
    | 8, _ => s1512
    | 9, _ => s1513
    | 10, _ => s1514
    | 11, _ => s1515
    | 12, _ => s1516
    | 13, _ => s1517
    | 14, _ => s1518
    | 15, _ => s1519
    | 16, _ => s1520
    | j+17, h => absurd h (by omega))
theorem s1539 : all 28 21 2 (pl (pf 29 4 1 (good 200 cert))) = true :=
  all_split 27 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1522
  (fun k h => match k, h with
    | 0, _ => s1523
    | 1, _ => s1524
    | 2, _ => s1525
    | 3, _ => s1526
    | 4, _ => s1527
    | 5, _ => s1528
    | 6, _ => s1529
    | 7, _ => s1530
    | 8, _ => s1531
    | 9, _ => s1532
    | 10, _ => s1533
    | 11, _ => s1534
    | 12, _ => s1535
    | 13, _ => s1536
    | 14, _ => s1537
    | 15, _ => s1538
    | j+16, h => absurd h (by omega))
theorem s1558 : all 29 23 1 (pf 29 4 1 (good 200 cert)) = true :=
  all_split 28 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1539
  (fun k h => match k, h with
    | 0, _ => s1540
    | 1, _ => s1541
    | 2, _ => s1542
    | 3, _ => s1543
    | 4, _ => s1544
    | 5, _ => s1545
    | 6, _ => s1546
    | 7, _ => s1547
    | 8, _ => s1548
    | 9, _ => s1549
    | 10, _ => s1550
    | 11, _ => s1551
    | 12, _ => s1552
    | 13, _ => s1553
    | 14, _ => s1554
    | 15, _ => s1555
    | 16, _ => s1556
    | 17, _ => s1557
    | j+18, h => absurd h (by omega))
theorem s1577 : all 27 21 3 (pl (pl (pf 29 2 1 (good 200 cert)))) = true :=
  all_split 26 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1560
  (fun k h => match k, h with
    | 0, _ => s1561
    | 1, _ => s1562
    | 2, _ => s1563
    | 3, _ => s1564
    | 4, _ => s1565
    | 5, _ => s1566
    | 6, _ => s1567
    | 7, _ => s1568
    | 8, _ => s1569
    | 9, _ => s1570
    | 10, _ => s1571
    | 11, _ => s1572
    | 12, _ => s1573
    | 13, _ => s1574
    | 14, _ => s1575
    | 15, _ => s1576
    | j+16, h => absurd h (by omega))
theorem s1596 : all 28 23 2 (pl (pf 29 2 1 (good 200 cert))) = true :=
  all_split 27 23 2 _ (by omega)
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
    | 15, _ => s1593
    | 16, _ => s1594
    | 17, _ => s1595
    | j+18, h => absurd h (by omega))
theorem s1617 : all 29 25 1 (pf 29 2 1 (good 200 cert)) = true :=
  all_split 28 25 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1596
  (fun k h => match k, h with
    | 0, _ => s1597
    | 1, _ => s1598
    | 2, _ => s1599
    | 3, _ => s1600
    | 4, _ => s1601
    | 5, _ => s1602
    | 6, _ => s1603
    | 7, _ => s1604
    | 8, _ => s1605
    | 9, _ => s1606
    | 10, _ => s1607
    | 11, _ => s1608
    | 12, _ => s1609
    | 13, _ => s1610
    | 14, _ => s1611
    | 15, _ => s1612
    | 16, _ => s1613
    | 17, _ => s1614
    | 18, _ => s1615
    | 19, _ => s1616
    | j+20, h => absurd h (by omega))
theorem s1618 : all 30 29 1 (good 200 cert) = true :=
  all_split 29 29 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1392
  (fun k h => match k, h with
    | 0, _ => s1393
    | 1, _ => s1394
    | 2, _ => s1396
    | 3, _ => s1398
    | 4, _ => s1401
    | 5, _ => s1402
    | 6, _ => s1407
    | 7, _ => s1408
    | 8, _ => s1415
    | 9, _ => s1416
    | 10, _ => s1417
    | 11, _ => s1418
    | 12, _ => s1419
    | 13, _ => s1420
    | 14, _ => s1421
    | 15, _ => s1435
    | 16, _ => s1436
    | 17, _ => s1452
    | 18, _ => s1453
    | 19, _ => s1486
    | 20, _ => s1521
    | 21, _ => s1558
    | 22, _ => s1559
    | 23, _ => s1617
    | j+24, h => absurd h (by omega))
theorem s1635 : all 26 20 5 (pl (pl (pl (pl (pl (good 200 cert)))))) = true :=
  all_split 25 20 5 _ (by omega)
  (fun h => absurd h (by decide))
  s1619
  (fun k h => match k, h with
    | 0, _ => s1620
    | 1, _ => s1621
    | 2, _ => s1622
    | 3, _ => s1623
    | 4, _ => s1624
    | 5, _ => s1625
    | 6, _ => s1626
    | 7, _ => s1627
    | 8, _ => s1628
    | 9, _ => s1629
    | 10, _ => s1630
    | 11, _ => s1631
    | 12, _ => s1632
    | 13, _ => s1633
    | 14, _ => s1634
    | j+15, h => absurd h (by omega))
theorem s1653 : all 27 22 4 (pl (pl (pl (pl (good 200 cert))))) = true :=
  all_split 26 22 4 _ (by omega)
  (fun h => absurd h (by decide))
  s1635
  (fun k h => match k, h with
    | 0, _ => s1636
    | 1, _ => s1637
    | 2, _ => s1638
    | 3, _ => s1639
    | 4, _ => s1640
    | 5, _ => s1641
    | 6, _ => s1642
    | 7, _ => s1643
    | 8, _ => s1644
    | 9, _ => s1645
    | 10, _ => s1646
    | 11, _ => s1647
    | 12, _ => s1648
    | 13, _ => s1649
    | 14, _ => s1650
    | 15, _ => s1651
    | 16, _ => s1652
    | j+17, h => absurd h (by omega))
theorem s1688 : all 27 20 3 (pf 27 2 3 (pl (pl (pl (good 200 cert))))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1672
  (fun k h => match k, h with
    | 0, _ => s1673
    | 1, _ => s1674
    | 2, _ => s1675
    | 3, _ => s1676
    | 4, _ => s1677
    | 5, _ => s1678
    | 6, _ => s1679
    | 7, _ => s1680
    | 8, _ => s1681
    | 9, _ => s1682
    | 10, _ => s1683
    | 11, _ => s1684
    | 12, _ => s1685
    | 13, _ => s1686
    | 14, _ => s1687
    | j+15, h => absurd h (by omega))
theorem s1689 : all 28 24 3 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 27 24 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1653
  (fun k h => match k, h with
    | 0, _ => s1654
    | 1, _ => s1655
    | 2, _ => s1656
    | 3, _ => s1657
    | 4, _ => s1658
    | 5, _ => s1659
    | 6, _ => s1660
    | 7, _ => s1661
    | 8, _ => s1662
    | 9, _ => s1663
    | 10, _ => s1664
    | 11, _ => s1665
    | 12, _ => s1666
    | 13, _ => s1667
    | 14, _ => s1668
    | 15, _ => s1669
    | 16, _ => s1670
    | 17, _ => s1671
    | 18, _ => s1688
    | j+19, h => absurd h (by omega))
theorem s1693 : all 28 4 2 (pf 28 20 2 (pl (pl (good 200 cert)))) = true :=
  all_split 27 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1692
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1725 : all 28 20 2 (pf 28 4 2 (pl (pl (good 200 cert)))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1709
  (fun k h => match k, h with
    | 0, _ => s1710
    | 1, _ => s1711
    | 2, _ => s1712
    | 3, _ => s1713
    | 4, _ => s1714
    | 5, _ => s1715
    | 6, _ => s1716
    | 7, _ => s1717
    | 8, _ => s1718
    | 9, _ => s1719
    | 10, _ => s1720
    | 11, _ => s1721
    | 12, _ => s1722
    | 13, _ => s1723
    | 14, _ => s1724
    | j+15, h => absurd h (by omega))
theorem s1743 : all 28 21 2 (pf 28 3 2 (pl (pl (good 200 cert)))) = true :=
  all_split 27 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1726
  (fun k h => match k, h with
    | 0, _ => s1727
    | 1, _ => s1728
    | 2, _ => s1729
    | 3, _ => s1730
    | 4, _ => s1731
    | 5, _ => s1732
    | 6, _ => s1733
    | 7, _ => s1734
    | 8, _ => s1735
    | 9, _ => s1736
    | 10, _ => s1737
    | 11, _ => s1738
    | 12, _ => s1739
    | 13, _ => s1740
    | 14, _ => s1741
    | 15, _ => s1742
    | j+16, h => absurd h (by omega))
theorem s1760 : all 27 20 3 (pl (pf 28 2 2 (pl (pl (good 200 cert))))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1744
  (fun k h => match k, h with
    | 0, _ => s1745
    | 1, _ => s1746
    | 2, _ => s1747
    | 3, _ => s1748
    | 4, _ => s1749
    | 5, _ => s1750
    | 6, _ => s1751
    | 7, _ => s1752
    | 8, _ => s1753
    | 9, _ => s1754
    | 10, _ => s1755
    | 11, _ => s1756
    | 12, _ => s1757
    | 13, _ => s1758
    | 14, _ => s1759
    | j+15, h => absurd h (by omega))
theorem s1778 : all 28 22 2 (pf 28 2 2 (pl (pl (good 200 cert)))) = true :=
  all_split 27 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1760
  (fun k h => match k, h with
    | 0, _ => s1761
    | 1, _ => s1762
    | 2, _ => s1763
    | 3, _ => s1764
    | 4, _ => s1765
    | 5, _ => s1766
    | 6, _ => s1767
    | 7, _ => s1768
    | 8, _ => s1769
    | 9, _ => s1770
    | 10, _ => s1771
    | 11, _ => s1772
    | 12, _ => s1773
    | 13, _ => s1774
    | 14, _ => s1775
    | 15, _ => s1776
    | 16, _ => s1777
    | j+17, h => absurd h (by omega))
theorem s1779 : all 29 26 2 (pl (pl (good 200 cert))) = true :=
  all_split 28 26 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1689
  (fun k h => match k, h with
    | 0, _ => s1690
    | 1, _ => s1691
    | 2, _ => s1693
    | 3, _ => s1694
    | 4, _ => s1695
    | 5, _ => s1696
    | 6, _ => s1697
    | 7, _ => s1698
    | 8, _ => s1699
    | 9, _ => s1700
    | 10, _ => s1701
    | 11, _ => s1702
    | 12, _ => s1703
    | 13, _ => s1704
    | 14, _ => s1705
    | 15, _ => s1706
    | 16, _ => s1707
    | 17, _ => s1708
    | 18, _ => s1725
    | 19, _ => s1743
    | 20, _ => s1778
    | j+21, h => absurd h (by omega))
theorem s1783 : all 29 4 1 (pf 29 22 1 (pl (good 200 cert))) = true :=
  all_split 28 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1782
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1787 : all 29 6 1 (pf 29 20 1 (pl (good 200 cert))) = true :=
  all_split 28 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1785
  (fun k h => match k, h with
    | 0, _ => s1786
    | j+1, h => absurd h (by omega))
theorem s1817 : all 29 20 1 (pf 29 6 1 (pl (good 200 cert))) = true :=
  all_split 28 20 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1801
  (fun k h => match k, h with
    | 0, _ => s1802
    | 1, _ => s1803
    | 2, _ => s1804
    | 3, _ => s1805
    | 4, _ => s1806
    | 5, _ => s1807
    | 6, _ => s1808
    | 7, _ => s1809
    | 8, _ => s1810
    | 9, _ => s1811
    | 10, _ => s1812
    | 11, _ => s1813
    | 12, _ => s1814
    | 13, _ => s1815
    | 14, _ => s1816
    | j+15, h => absurd h (by omega))
theorem s1835 : all 28 20 2 (pl (pf 29 4 1 (pl (good 200 cert)))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1819
  (fun k h => match k, h with
    | 0, _ => s1820
    | 1, _ => s1821
    | 2, _ => s1822
    | 3, _ => s1823
    | 4, _ => s1824
    | 5, _ => s1825
    | 6, _ => s1826
    | 7, _ => s1827
    | 8, _ => s1828
    | 9, _ => s1829
    | 10, _ => s1830
    | 11, _ => s1831
    | 12, _ => s1832
    | 13, _ => s1833
    | 14, _ => s1834
    | j+15, h => absurd h (by omega))
theorem s1853 : all 29 22 1 (pf 29 4 1 (pl (good 200 cert))) = true :=
  all_split 28 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1835
  (fun k h => match k, h with
    | 0, _ => s1836
    | 1, _ => s1837
    | 2, _ => s1838
    | 3, _ => s1839
    | 4, _ => s1840
    | 5, _ => s1841
    | 6, _ => s1842
    | 7, _ => s1843
    | 8, _ => s1844
    | 9, _ => s1845
    | 10, _ => s1846
    | 11, _ => s1847
    | 12, _ => s1848
    | 13, _ => s1849
    | 14, _ => s1850
    | 15, _ => s1851
    | 16, _ => s1852
    | j+17, h => absurd h (by omega))
theorem s1871 : all 27 20 3 (pl (pl (pf 29 2 1 (pl (good 200 cert))))) = true :=
  all_split 26 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s1855
  (fun k h => match k, h with
    | 0, _ => s1856
    | 1, _ => s1857
    | 2, _ => s1858
    | 3, _ => s1859
    | 4, _ => s1860
    | 5, _ => s1861
    | 6, _ => s1862
    | 7, _ => s1863
    | 8, _ => s1864
    | 9, _ => s1865
    | 10, _ => s1866
    | 11, _ => s1867
    | 12, _ => s1868
    | 13, _ => s1869
    | 14, _ => s1870
    | j+15, h => absurd h (by omega))
theorem s1889 : all 28 22 2 (pl (pf 29 2 1 (pl (good 200 cert)))) = true :=
  all_split 27 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1871
  (fun k h => match k, h with
    | 0, _ => s1872
    | 1, _ => s1873
    | 2, _ => s1874
    | 3, _ => s1875
    | 4, _ => s1876
    | 5, _ => s1877
    | 6, _ => s1878
    | 7, _ => s1879
    | 8, _ => s1880
    | 9, _ => s1881
    | 10, _ => s1882
    | 11, _ => s1883
    | 12, _ => s1884
    | 13, _ => s1885
    | 14, _ => s1886
    | 15, _ => s1887
    | 16, _ => s1888
    | j+17, h => absurd h (by omega))
theorem s1909 : all 29 24 1 (pf 29 2 1 (pl (good 200 cert))) = true :=
  all_split 28 24 1 _ (by omega)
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
    | 11, _ => s1901
    | 12, _ => s1902
    | 13, _ => s1903
    | 14, _ => s1904
    | 15, _ => s1905
    | 16, _ => s1906
    | 17, _ => s1907
    | 18, _ => s1908
    | j+19, h => absurd h (by omega))
theorem s1910 : all 30 28 1 (pl (good 200 cert)) = true :=
  all_split 29 28 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1779
  (fun k h => match k, h with
    | 0, _ => s1780
    | 1, _ => s1781
    | 2, _ => s1783
    | 3, _ => s1784
    | 4, _ => s1787
    | 5, _ => s1788
    | 6, _ => s1789
    | 7, _ => s1790
    | 8, _ => s1791
    | 9, _ => s1792
    | 10, _ => s1793
    | 11, _ => s1794
    | 12, _ => s1795
    | 13, _ => s1796
    | 14, _ => s1797
    | 15, _ => s1798
    | 16, _ => s1799
    | 17, _ => s1800
    | 18, _ => s1817
    | 19, _ => s1818
    | 20, _ => s1853
    | 21, _ => s1854
    | 22, _ => s1909
    | j+23, h => absurd h (by omega))
theorem s1914 : all 30 4 0 (pf 30 24 0 (good 200 cert)) = true :=
  all_split 29 4 0 _ (by omega)
  (fun h => absurd h (by decide))
  s1913
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s1950 : all 28 20 2 (pl (pl (pf 30 4 0 (good 200 cert)))) = true :=
  all_split 27 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s1934
  (fun k h => match k, h with
    | 0, _ => s1935
    | 1, _ => s1936
    | 2, _ => s1937
    | 3, _ => s1938
    | 4, _ => s1939
    | 5, _ => s1940
    | 6, _ => s1941
    | 7, _ => s1942
    | 8, _ => s1943
    | 9, _ => s1944
    | 10, _ => s1945
    | 11, _ => s1946
    | 12, _ => s1947
    | 13, _ => s1948
    | 14, _ => s1949
    | j+15, h => absurd h (by omega))
theorem s1968 : all 29 22 1 (pl (pf 30 4 0 (good 200 cert))) = true :=
  all_split 28 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s1950
  (fun k h => match k, h with
    | 0, _ => s1951
    | 1, _ => s1952
    | 2, _ => s1953
    | 3, _ => s1954
    | 4, _ => s1955
    | 5, _ => s1956
    | 6, _ => s1957
    | 7, _ => s1958
    | 8, _ => s1959
    | 9, _ => s1960
    | 10, _ => s1961
    | 11, _ => s1962
    | 12, _ => s1963
    | 13, _ => s1964
    | 14, _ => s1965
    | 15, _ => s1966
    | 16, _ => s1967
    | j+17, h => absurd h (by omega))
theorem s1988 : all 30 24 0 (pf 30 4 0 (good 200 cert)) = true :=
  all_split 29 24 0 _ (by omega)
  (fun h => absurd h (by decide))
  s1968
  (fun k h => match k, h with
    | 0, _ => s1969
    | 1, _ => s1970
    | 2, _ => s1971
    | 3, _ => s1972
    | 4, _ => s1973
    | 5, _ => s1974
    | 6, _ => s1975
    | 7, _ => s1976
    | 8, _ => s1977
    | 9, _ => s1978
    | 10, _ => s1979
    | 11, _ => s1980
    | 12, _ => s1981
    | 13, _ => s1982
    | 14, _ => s1983
    | 15, _ => s1984
    | 16, _ => s1985
    | 17, _ => s1986
    | 18, _ => s1987
    | j+19, h => absurd h (by omega))
theorem s1991 : all 31 30 0 (good 200 cert) = true :=
  all_split 30 30 0 _ (by omega)
  (fun h => absurd h (by decide))
  s1910
  (fun k h => match k, h with
    | 0, _ => s1911
    | 1, _ => s1912
    | 2, _ => s1914
    | 3, _ => s1915
    | 4, _ => s1916
    | 5, _ => s1917
    | 6, _ => s1918
    | 7, _ => s1919
    | 8, _ => s1920
    | 9, _ => s1921
    | 10, _ => s1922
    | 11, _ => s1923
    | 12, _ => s1924
    | 13, _ => s1925
    | 14, _ => s1926
    | 15, _ => s1927
    | 16, _ => s1928
    | 17, _ => s1929
    | 18, _ => s1930
    | 19, _ => s1931
    | 20, _ => s1932
    | 21, _ => s1933
    | 22, _ => s1988
    | 23, _ => s1989
    | 24, _ => s1990
    | j+25, h => absurd h (by omega))
theorem s2007 : all 26 19 6 (pl (pl (pl (pl (pl (pl (good 200 cert))))))) = true :=
  all_split 25 19 6 _ (by omega)
  (fun h => absurd h (by decide))
  s1992
  (fun k h => match k, h with
    | 0, _ => s1993
    | 1, _ => s1994
    | 2, _ => s1995
    | 3, _ => s1996
    | 4, _ => s1997
    | 5, _ => s1998
    | 6, _ => s1999
    | 7, _ => s2000
    | 8, _ => s2001
    | 9, _ => s2002
    | 10, _ => s2003
    | 11, _ => s2004
    | 12, _ => s2005
    | 13, _ => s2006
    | j+14, h => absurd h (by omega))
theorem s2024 : all 27 21 5 (pl (pl (pl (pl (pl (good 200 cert)))))) = true :=
  all_split 26 21 5 _ (by omega)
  (fun h => absurd h (by decide))
  s2007
  (fun k h => match k, h with
    | 0, _ => s2008
    | 1, _ => s2009
    | 2, _ => s2010
    | 3, _ => s2011
    | 4, _ => s2012
    | 5, _ => s2013
    | 6, _ => s2014
    | 7, _ => s2015
    | 8, _ => s2016
    | 9, _ => s2017
    | 10, _ => s2018
    | 11, _ => s2019
    | 12, _ => s2020
    | 13, _ => s2021
    | 14, _ => s2022
    | 15, _ => s2023
    | j+16, h => absurd h (by omega))
theorem s2043 : all 28 23 4 (pl (pl (pl (pl (good 200 cert))))) = true :=
  all_split 27 23 4 _ (by omega)
  (fun h => absurd h (by decide))
  s2024
  (fun k h => match k, h with
    | 0, _ => s2025
    | 1, _ => s2026
    | 2, _ => s2027
    | 3, _ => s2028
    | 4, _ => s2029
    | 5, _ => s2030
    | 6, _ => s2031
    | 7, _ => s2032
    | 8, _ => s2033
    | 9, _ => s2034
    | 10, _ => s2035
    | 11, _ => s2036
    | 12, _ => s2037
    | 13, _ => s2038
    | 14, _ => s2039
    | 15, _ => s2040
    | 16, _ => s2041
    | 17, _ => s2042
    | j+18, h => absurd h (by omega))
theorem s2048 : all 28 4 3 (pf 28 19 3 (pl (pl (pl (good 200 cert))))) = true :=
  all_split 27 4 3 _ (by omega)
  (fun _ => (of_pf s2046))
  s2047
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2078 : all 28 19 3 (pf 28 4 3 (pl (pl (pl (good 200 cert))))) = true :=
  all_split 27 19 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2063
  (fun k h => match k, h with
    | 0, _ => s2064
    | 1, _ => s2065
    | 2, _ => s2066
    | 3, _ => s2067
    | 4, _ => s2068
    | 5, _ => s2069
    | 6, _ => s2070
    | 7, _ => s2071
    | 8, _ => s2072
    | 9, _ => s2073
    | 10, _ => s2074
    | 11, _ => s2075
    | 12, _ => s2076
    | 13, _ => s2077
    | j+14, h => absurd h (by omega))
theorem s2095 : all 28 20 3 (pf 28 3 3 (pl (pl (pl (good 200 cert))))) = true :=
  all_split 27 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2079
  (fun k h => match k, h with
    | 0, _ => s2080
    | 1, _ => s2081
    | 2, _ => s2082
    | 3, _ => s2083
    | 4, _ => s2084
    | 5, _ => s2085
    | 6, _ => s2086
    | 7, _ => s2087
    | 8, _ => s2088
    | 9, _ => s2089
    | 10, _ => s2090
    | 11, _ => s2091
    | 12, _ => s2092
    | 13, _ => s2093
    | 14, _ => s2094
    | j+15, h => absurd h (by omega))
theorem s2113 : all 28 21 3 (pf 28 2 3 (pl (pl (pl (good 200 cert))))) = true :=
  all_split 27 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2096
  (fun k h => match k, h with
    | 0, _ => s2097
    | 1, _ => s2098
    | 2, _ => s2099
    | 3, _ => s2100
    | 4, _ => s2101
    | 5, _ => s2102
    | 6, _ => s2103
    | 7, _ => s2104
    | 8, _ => s2105
    | 9, _ => s2106
    | 10, _ => s2107
    | 11, _ => s2108
    | 12, _ => s2109
    | 13, _ => s2110
    | 14, _ => s2111
    | 15, _ => s2112
    | j+16, h => absurd h (by omega))
theorem s2114 : all 29 25 3 (pl (pl (pl (good 200 cert)))) = true :=
  all_split 28 25 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2043
  (fun k h => match k, h with
    | 0, _ => s2044
    | 1, _ => s2045
    | 2, _ => s2048
    | 3, _ => s2049
    | 4, _ => s2050
    | 5, _ => s2051
    | 6, _ => s2052
    | 7, _ => s2053
    | 8, _ => s2054
    | 9, _ => s2055
    | 10, _ => s2056
    | 11, _ => s2057
    | 12, _ => s2058
    | 13, _ => s2059
    | 14, _ => s2060
    | 15, _ => s2061
    | 16, _ => s2062
    | 17, _ => s2078
    | 18, _ => s2095
    | 19, _ => s2113
    | j+20, h => absurd h (by omega))
theorem s2118 : all 29 4 2 (pf 29 21 2 (pl (pl (good 200 cert)))) = true :=
  all_split 28 4 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2117
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2120 : all 29 5 2 (pf 29 20 2 (pl (pl (good 200 cert)))) = true :=
  all_split 28 5 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2119
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2123 : all 28 4 3 (pl (pf 29 19 2 (pl (pl (good 200 cert))))) = true :=
  all_split 27 4 3 _ (by omega)
  (fun _ => (of_pl (of_pf s2121)))
  s2122
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2125 : all 29 6 2 (pf 29 19 2 (pl (pl (good 200 cert)))) = true :=
  all_split 28 6 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2123
  (fun k h => match k, h with
    | 0, _ => s2124
    | j+1, h => absurd h (by omega))
theorem s2131 : all 29 8 2 (pf 29 17 2 (pl (pl (good 200 cert)))) = true :=
  all_split 28 8 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2127
  (fun k h => match k, h with
    | 0, _ => s2128
    | 1, _ => s2129
    | 2, _ => s2130
    | j+3, h => absurd h (by omega))
theorem s2153 : all 29 17 2 (pf 29 8 2 (pl (pl (good 200 cert)))) = true :=
  all_split 28 17 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2140
  (fun k h => match k, h with
    | 0, _ => s2141
    | 1, _ => s2142
    | 2, _ => s2143
    | 3, _ => s2144
    | 4, _ => s2145
    | 5, _ => s2146
    | 6, _ => s2147
    | 7, _ => s2148
    | 8, _ => s2149
    | 9, _ => s2150
    | 10, _ => s2151
    | 11, _ => s2152
    | j+12, h => absurd h (by omega))
theorem s2170 : all 29 19 2 (pf 29 6 2 (pl (pl (good 200 cert)))) = true :=
  all_split 28 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2155
  (fun k h => match k, h with
    | 0, _ => s2156
    | 1, _ => s2157
    | 2, _ => s2158
    | 3, _ => s2159
    | 4, _ => s2160
    | 5, _ => s2161
    | 6, _ => s2162
    | 7, _ => s2163
    | 8, _ => s2164
    | 9, _ => s2165
    | 10, _ => s2166
    | 11, _ => s2167
    | 12, _ => s2168
    | 13, _ => s2169
    | j+14, h => absurd h (by omega))
theorem s2187 : all 29 20 2 (pf 29 5 2 (pl (pl (good 200 cert)))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2171
  (fun k h => match k, h with
    | 0, _ => s2172
    | 1, _ => s2173
    | 2, _ => s2174
    | 3, _ => s2175
    | 4, _ => s2176
    | 5, _ => s2177
    | 6, _ => s2178
    | 7, _ => s2179
    | 8, _ => s2180
    | 9, _ => s2181
    | 10, _ => s2182
    | 11, _ => s2183
    | 12, _ => s2184
    | 13, _ => s2185
    | 14, _ => s2186
    | j+15, h => absurd h (by omega))
theorem s2205 : all 29 21 2 (pf 29 4 2 (pl (pl (good 200 cert)))) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2188
  (fun k h => match k, h with
    | 0, _ => s2189
    | 1, _ => s2190
    | 2, _ => s2191
    | 3, _ => s2192
    | 4, _ => s2193
    | 5, _ => s2194
    | 6, _ => s2195
    | 7, _ => s2196
    | 8, _ => s2197
    | 9, _ => s2198
    | 10, _ => s2199
    | 11, _ => s2200
    | 12, _ => s2201
    | 13, _ => s2202
    | 14, _ => s2203
    | 15, _ => s2204
    | j+16, h => absurd h (by omega))
theorem s2222 : all 28 20 3 (pl (pf 29 3 2 (pl (pl (good 200 cert))))) = true :=
  all_split 27 20 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2206
  (fun k h => match k, h with
    | 0, _ => s2207
    | 1, _ => s2208
    | 2, _ => s2209
    | 3, _ => s2210
    | 4, _ => s2211
    | 5, _ => s2212
    | 6, _ => s2213
    | 7, _ => s2214
    | 8, _ => s2215
    | 9, _ => s2216
    | 10, _ => s2217
    | 11, _ => s2218
    | 12, _ => s2219
    | 13, _ => s2220
    | 14, _ => s2221
    | j+15, h => absurd h (by omega))
theorem s2240 : all 29 22 2 (pf 29 3 2 (pl (pl (good 200 cert)))) = true :=
  all_split 28 22 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2222
  (fun k h => match k, h with
    | 0, _ => s2223
    | 1, _ => s2224
    | 2, _ => s2225
    | 3, _ => s2226
    | 4, _ => s2227
    | 5, _ => s2228
    | 6, _ => s2229
    | 7, _ => s2230
    | 8, _ => s2231
    | 9, _ => s2232
    | 10, _ => s2233
    | 11, _ => s2234
    | 12, _ => s2235
    | 13, _ => s2236
    | 14, _ => s2237
    | 15, _ => s2238
    | 16, _ => s2239
    | j+17, h => absurd h (by omega))
theorem s2258 : all 28 21 3 (pl (pf 29 2 2 (pl (pl (good 200 cert))))) = true :=
  all_split 27 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2241
  (fun k h => match k, h with
    | 0, _ => s2242
    | 1, _ => s2243
    | 2, _ => s2244
    | 3, _ => s2245
    | 4, _ => s2246
    | 5, _ => s2247
    | 6, _ => s2248
    | 7, _ => s2249
    | 8, _ => s2250
    | 9, _ => s2251
    | 10, _ => s2252
    | 11, _ => s2253
    | 12, _ => s2254
    | 13, _ => s2255
    | 14, _ => s2256
    | 15, _ => s2257
    | j+16, h => absurd h (by omega))
theorem s2277 : all 29 23 2 (pf 29 2 2 (pl (pl (good 200 cert)))) = true :=
  all_split 28 23 2 _ (by omega)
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
    | 15, _ => s2274
    | 16, _ => s2275
    | 17, _ => s2276
    | j+18, h => absurd h (by omega))
theorem s2278 : all 30 27 2 (pl (pl (good 200 cert))) = true :=
  all_split 29 27 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2114
  (fun k h => match k, h with
    | 0, _ => s2115
    | 1, _ => s2116
    | 2, _ => s2118
    | 3, _ => s2120
    | 4, _ => s2125
    | 5, _ => s2126
    | 6, _ => s2131
    | 7, _ => s2132
    | 8, _ => s2133
    | 9, _ => s2134
    | 10, _ => s2135
    | 11, _ => s2136
    | 12, _ => s2137
    | 13, _ => s2138
    | 14, _ => s2139
    | 15, _ => s2153
    | 16, _ => s2154
    | 17, _ => s2170
    | 18, _ => s2187
    | 19, _ => s2205
    | 20, _ => s2240
    | 21, _ => s2277
    | j+22, h => absurd h (by omega))
theorem s2282 : all 30 4 1 (pf 30 23 1 (pl (good 200 cert))) = true :=
  all_split 29 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2281
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2284 : all 30 5 1 (pf 30 22 1 (pl (good 200 cert))) = true :=
  all_split 29 5 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2283
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2287 : all 30 6 1 (pf 30 21 1 (pl (good 200 cert))) = true :=
  all_split 29 6 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2285
  (fun k h => match k, h with
    | 0, _ => s2286
    | j+1, h => absurd h (by omega))
theorem s2293 : all 30 8 1 (pf 30 19 1 (pl (good 200 cert))) = true :=
  all_split 29 8 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2289
  (fun k h => match k, h with
    | 0, _ => s2290
    | 1, _ => s2291
    | 2, _ => s2292
    | j+3, h => absurd h (by omega))
theorem s2301 : all 30 10 1 (pf 30 17 1 (pl (good 200 cert))) = true :=
  all_split 29 10 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2295
  (fun k h => match k, h with
    | 0, _ => s2296
    | 1, _ => s2297
    | 2, _ => s2298
    | 3, _ => s2299
    | 4, _ => s2300
    | j+5, h => absurd h (by omega))
theorem s2321 : all 30 17 1 (pf 30 10 1 (pl (good 200 cert))) = true :=
  all_split 29 17 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2308
  (fun k h => match k, h with
    | 0, _ => s2309
    | 1, _ => s2310
    | 2, _ => s2311
    | 3, _ => s2312
    | 4, _ => s2313
    | 5, _ => s2314
    | 6, _ => s2315
    | 7, _ => s2316
    | 8, _ => s2317
    | 9, _ => s2318
    | 10, _ => s2319
    | 11, _ => s2320
    | j+12, h => absurd h (by omega))
theorem s2338 : all 30 19 1 (pf 30 8 1 (pl (good 200 cert))) = true :=
  all_split 29 19 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2323
  (fun k h => match k, h with
    | 0, _ => s2324
    | 1, _ => s2325
    | 2, _ => s2326
    | 3, _ => s2327
    | 4, _ => s2328
    | 5, _ => s2329
    | 6, _ => s2330
    | 7, _ => s2331
    | 8, _ => s2332
    | 9, _ => s2333
    | 10, _ => s2334
    | 11, _ => s2335
    | 12, _ => s2336
    | 13, _ => s2337
    | j+14, h => absurd h (by omega))
theorem s2355 : all 29 19 2 (pl (pf 30 6 1 (pl (good 200 cert)))) = true :=
  all_split 28 19 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2340
  (fun k h => match k, h with
    | 0, _ => s2341
    | 1, _ => s2342
    | 2, _ => s2343
    | 3, _ => s2344
    | 4, _ => s2345
    | 5, _ => s2346
    | 6, _ => s2347
    | 7, _ => s2348
    | 8, _ => s2349
    | 9, _ => s2350
    | 10, _ => s2351
    | 11, _ => s2352
    | 12, _ => s2353
    | 13, _ => s2354
    | j+14, h => absurd h (by omega))
theorem s2372 : all 30 21 1 (pf 30 6 1 (pl (good 200 cert))) = true :=
  all_split 29 21 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2355
  (fun k h => match k, h with
    | 0, _ => s2356
    | 1, _ => s2357
    | 2, _ => s2358
    | 3, _ => s2359
    | 4, _ => s2360
    | 5, _ => s2361
    | 6, _ => s2362
    | 7, _ => s2363
    | 8, _ => s2364
    | 9, _ => s2365
    | 10, _ => s2366
    | 11, _ => s2367
    | 12, _ => s2368
    | 13, _ => s2369
    | 14, _ => s2370
    | 15, _ => s2371
    | j+16, h => absurd h (by omega))
theorem s2389 : all 29 20 2 (pl (pf 30 5 1 (pl (good 200 cert)))) = true :=
  all_split 28 20 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2373
  (fun k h => match k, h with
    | 0, _ => s2374
    | 1, _ => s2375
    | 2, _ => s2376
    | 3, _ => s2377
    | 4, _ => s2378
    | 5, _ => s2379
    | 6, _ => s2380
    | 7, _ => s2381
    | 8, _ => s2382
    | 9, _ => s2383
    | 10, _ => s2384
    | 11, _ => s2385
    | 12, _ => s2386
    | 13, _ => s2387
    | 14, _ => s2388
    | j+15, h => absurd h (by omega))
theorem s2407 : all 30 22 1 (pf 30 5 1 (pl (good 200 cert))) = true :=
  all_split 29 22 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2389
  (fun k h => match k, h with
    | 0, _ => s2390
    | 1, _ => s2391
    | 2, _ => s2392
    | 3, _ => s2393
    | 4, _ => s2394
    | 5, _ => s2395
    | 6, _ => s2396
    | 7, _ => s2397
    | 8, _ => s2398
    | 9, _ => s2399
    | 10, _ => s2400
    | 11, _ => s2401
    | 12, _ => s2402
    | 13, _ => s2403
    | 14, _ => s2404
    | 15, _ => s2405
    | 16, _ => s2406
    | j+17, h => absurd h (by omega))
theorem s2425 : all 29 21 2 (pl (pf 30 4 1 (pl (good 200 cert)))) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2408
  (fun k h => match k, h with
    | 0, _ => s2409
    | 1, _ => s2410
    | 2, _ => s2411
    | 3, _ => s2412
    | 4, _ => s2413
    | 5, _ => s2414
    | 6, _ => s2415
    | 7, _ => s2416
    | 8, _ => s2417
    | 9, _ => s2418
    | 10, _ => s2419
    | 11, _ => s2420
    | 12, _ => s2421
    | 13, _ => s2422
    | 14, _ => s2423
    | 15, _ => s2424
    | j+16, h => absurd h (by omega))
theorem s2444 : all 30 23 1 (pf 30 4 1 (pl (good 200 cert))) = true :=
  all_split 29 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2425
  (fun k h => match k, h with
    | 0, _ => s2426
    | 1, _ => s2427
    | 2, _ => s2428
    | 3, _ => s2429
    | 4, _ => s2430
    | 5, _ => s2431
    | 6, _ => s2432
    | 7, _ => s2433
    | 8, _ => s2434
    | 9, _ => s2435
    | 10, _ => s2436
    | 11, _ => s2437
    | 12, _ => s2438
    | 13, _ => s2439
    | 14, _ => s2440
    | 15, _ => s2441
    | 16, _ => s2442
    | 17, _ => s2443
    | j+18, h => absurd h (by omega))
theorem s2463 : all 28 21 3 (pl (pl (pf 30 2 1 (pl (good 200 cert))))) = true :=
  all_split 27 21 3 _ (by omega)
  (fun h => absurd h (by decide))
  s2446
  (fun k h => match k, h with
    | 0, _ => s2447
    | 1, _ => s2448
    | 2, _ => s2449
    | 3, _ => s2450
    | 4, _ => s2451
    | 5, _ => s2452
    | 6, _ => s2453
    | 7, _ => s2454
    | 8, _ => s2455
    | 9, _ => s2456
    | 10, _ => s2457
    | 11, _ => s2458
    | 12, _ => s2459
    | 13, _ => s2460
    | 14, _ => s2461
    | 15, _ => s2462
    | j+16, h => absurd h (by omega))
theorem s2482 : all 29 23 2 (pl (pf 30 2 1 (pl (good 200 cert)))) = true :=
  all_split 28 23 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2463
  (fun k h => match k, h with
    | 0, _ => s2464
    | 1, _ => s2465
    | 2, _ => s2466
    | 3, _ => s2467
    | 4, _ => s2468
    | 5, _ => s2469
    | 6, _ => s2470
    | 7, _ => s2471
    | 8, _ => s2472
    | 9, _ => s2473
    | 10, _ => s2474
    | 11, _ => s2475
    | 12, _ => s2476
    | 13, _ => s2477
    | 14, _ => s2478
    | 15, _ => s2479
    | 16, _ => s2480
    | 17, _ => s2481
    | j+18, h => absurd h (by omega))
theorem s2503 : all 30 25 1 (pf 30 2 1 (pl (good 200 cert))) = true :=
  all_split 29 25 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2482
  (fun k h => match k, h with
    | 0, _ => s2483
    | 1, _ => s2484
    | 2, _ => s2485
    | 3, _ => s2486
    | 4, _ => s2487
    | 5, _ => s2488
    | 6, _ => s2489
    | 7, _ => s2490
    | 8, _ => s2491
    | 9, _ => s2492
    | 10, _ => s2493
    | 11, _ => s2494
    | 12, _ => s2495
    | 13, _ => s2496
    | 14, _ => s2497
    | 15, _ => s2498
    | 16, _ => s2499
    | 17, _ => s2500
    | 18, _ => s2501
    | 19, _ => s2502
    | j+20, h => absurd h (by omega))
theorem s2504 : all 31 29 1 (pl (good 200 cert)) = true :=
  all_split 30 29 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2278
  (fun k h => match k, h with
    | 0, _ => s2279
    | 1, _ => s2280
    | 2, _ => s2282
    | 3, _ => s2284
    | 4, _ => s2287
    | 5, _ => s2288
    | 6, _ => s2293
    | 7, _ => s2294
    | 8, _ => s2301
    | 9, _ => s2302
    | 10, _ => s2303
    | 11, _ => s2304
    | 12, _ => s2305
    | 13, _ => s2306
    | 14, _ => s2307
    | 15, _ => s2321
    | 16, _ => s2322
    | 17, _ => s2338
    | 18, _ => s2339
    | 19, _ => s2372
    | 20, _ => s2407
    | 21, _ => s2444
    | 22, _ => s2445
    | 23, _ => s2503
    | j+24, h => absurd h (by omega))
theorem s2508 : all 31 4 0 (pf 31 25 0 (good 200 cert)) = true :=
  all_split 30 4 0 _ (by omega)
  (fun h => absurd h (by decide))
  s2507
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2511 : all 30 4 1 (pl (pf 31 23 0 (good 200 cert))) = true :=
  all_split 29 4 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2510
  (fun k h => match k, h with
    | j+0, h => absurd h (by omega))
theorem s2513 : all 31 6 0 (pf 31 23 0 (good 200 cert)) = true :=
  all_split 30 6 0 _ (by omega)
  (fun h => absurd h (by decide))
  s2511
  (fun k h => match k, h with
    | 0, _ => s2512
    | j+1, h => absurd h (by omega))
theorem s2549 : all 31 23 0 (pf 31 6 0 (good 200 cert)) = true :=
  all_split 30 23 0 _ (by omega)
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
    | 15, _ => s2546
    | 16, _ => s2547
    | 17, _ => s2548
    | j+18, h => absurd h (by omega))
theorem s2568 : all 29 21 2 (pl (pl (pf 31 4 0 (good 200 cert)))) = true :=
  all_split 28 21 2 _ (by omega)
  (fun h => absurd h (by decide))
  s2551
  (fun k h => match k, h with
    | 0, _ => s2552
    | 1, _ => s2553
    | 2, _ => s2554
    | 3, _ => s2555
    | 4, _ => s2556
    | 5, _ => s2557
    | 6, _ => s2558
    | 7, _ => s2559
    | 8, _ => s2560
    | 9, _ => s2561
    | 10, _ => s2562
    | 11, _ => s2563
    | 12, _ => s2564
    | 13, _ => s2565
    | 14, _ => s2566
    | 15, _ => s2567
    | j+16, h => absurd h (by omega))
theorem s2587 : all 30 23 1 (pl (pf 31 4 0 (good 200 cert))) = true :=
  all_split 29 23 1 _ (by omega)
  (fun h => absurd h (by decide))
  s2568
  (fun k h => match k, h with
    | 0, _ => s2569
    | 1, _ => s2570
    | 2, _ => s2571
    | 3, _ => s2572
    | 4, _ => s2573
    | 5, _ => s2574
    | 6, _ => s2575
    | 7, _ => s2576
    | 8, _ => s2577
    | 9, _ => s2578
    | 10, _ => s2579
    | 11, _ => s2580
    | 12, _ => s2581
    | 13, _ => s2582
    | 14, _ => s2583
    | 15, _ => s2584
    | 16, _ => s2585
    | 17, _ => s2586
    | j+18, h => absurd h (by omega))
theorem s2608 : all 31 25 0 (pf 31 4 0 (good 200 cert)) = true :=
  all_split 30 25 0 _ (by omega)
  (fun h => absurd h (by decide))
  s2587
  (fun k h => match k, h with
    | 0, _ => s2588
    | 1, _ => s2589
    | 2, _ => s2590
    | 3, _ => s2591
    | 4, _ => s2592
    | 5, _ => s2593
    | 6, _ => s2594
    | 7, _ => s2595
    | 8, _ => s2596
    | 9, _ => s2597
    | 10, _ => s2598
    | 11, _ => s2599
    | 12, _ => s2600
    | 13, _ => s2601
    | 14, _ => s2602
    | 15, _ => s2603
    | 16, _ => s2604
    | 17, _ => s2605
    | 18, _ => s2606
    | 19, _ => s2607
    | j+20, h => absurd h (by omega))
theorem s2611 : all 32 31 0 (good 200 cert) = true :=
  all_split 31 31 0 _ (by omega)
  (fun h => absurd h (by decide))
  s2504
  (fun k h => match k, h with
    | 0, _ => s2505
    | 1, _ => s2506
    | 2, _ => s2508
    | 3, _ => s2509
    | 4, _ => s2513
    | 5, _ => s2514
    | 6, _ => s2515
    | 7, _ => s2516
    | 8, _ => s2517
    | 9, _ => s2518
    | 10, _ => s2519
    | 11, _ => s2520
    | 12, _ => s2521
    | 13, _ => s2522
    | 14, _ => s2523
    | 15, _ => s2524
    | 16, _ => s2525
    | 17, _ => s2526
    | 18, _ => s2527
    | 19, _ => s2528
    | 20, _ => s2529
    | 21, _ => s2549
    | 22, _ => s2550
    | 23, _ => s2608
    | 24, _ => s2609
    | 25, _ => s2610
    | j+26, h => absurd h (by omega))

theorem checked (n : Nat) (h : n ≤ 31) : checkLen 200 cert 31 n = true :=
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
  | 24, _ => s242
  | 25, _ => s365
  | 26, _ => s526
  | 27, _ => s813
  | 28, _ => s1105
  | 29, _ => s1618
  | 30, _ => s1991
  | 31, _ => s2611
  | k+32, h => absurd h (by omega)

/-- Every closed program of at most 31 bits: the verdict is exactly existence of a beta-normal form. -/
theorem closed (t : Term) (hc : fvb t = 0) (h : size t ≤ 31) : diverges 200 t = false ↔ WN t :=
  verdict 200 31 cert (fun _ h => Tree.sound table table_ok _ _ h) checked t (by omega)

#print axioms closed

end BLC.Bound31
