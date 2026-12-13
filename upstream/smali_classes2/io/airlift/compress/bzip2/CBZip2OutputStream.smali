.class Lio/airlift/compress/bzip2/CBZip2OutputStream;
.super Ljava/io/OutputStream;
.source "CBZip2OutputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;
    }
.end annotation


# static fields
.field private static final CLEAR_MASK:I = -0x200001

.field private static final DEPTH_THRESH:I = 0xa

.field private static final GREATER_ICOST:I = 0xf

.field private static final INCS:[I

.field private static final LESSER_ICOST:I = 0x0

.field private static final MAX_BLOCK_SIZE:I = 0x9

.field private static final NUM_OVERSHOOT_BYTES:I = 0x14

.field private static final N_ITERS:I = 0x4

.field private static final QSORT_STACK_SIZE:I = 0x3e8

.field private static final R_NUMS:[I

.field private static final SET_MASK:I = 0x200000

.field private static final SMALL_THRESH:I = 0x14

.field private static final WORK_FACTOR:I = 0x1e


# instance fields
.field private allowableBlockSize:I

.field private blockRandomised:Z

.field private final blockSize100k:I

.field private bsBuff:I

.field private bsLive:I

.field private combinedCRC:I

.field private final crc32:Lio/airlift/compress/bzip2/Crc32;

.field private currentChar:I

.field private data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

.field private firstAttempt:Z

.field private last:I

.field private nInUse:I

.field private nMTF:I

.field private origPtr:I

.field private out:Ljava/io/OutputStream;

.field private runLength:I

.field private workDone:I

.field private workLimit:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x200

    .line 139
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->R_NUMS:[I

    const/16 v0, 0xe

    .line 241
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->INCS:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x26b
        0x2d0
        0x7f
        0x1e1
        0x3a3
        0x330
        0x32d
        0xe9
        0x236
        0xf7
        0x3d9
        0x2d4
        0xcd
        0x1c6
        0x35f
        0x1eb
        0x2e5
        0xf2
        0x3b5
        0xd6
        0x2dd
        0x35b
        0x14f
        0x2c4
        0x26d
        0x23e
        0x49
        0x28e
        0x2da
        0x1d8
        0x1a3
        0x1b4
        0x116
        0x1f0
        0x363
        0xd2
        0x18f
        0x2a8
        0x1e0
        0x33
        0x36e
        0x1d1
        0x32b
        0xa9
        0x365
        0x2a3
        0x263
        0x2b9
        0x363
        0x231
        0x35e
        0x2af
        0x1fb
        0x11b
        0x1e2
        0x81
        0x327
        0x24f
        0x2dd
        0x26f
        0x96
        0xee
        0x3b
        0x17b
        0x2ac
        0x36d
        0x271
        0xa9
        0x283
        0x69
        0xaa
        0x25f
        0x208
        0x3a4
        0x2d7
        0x1dc
        0x2b5
        0x1a9
        0xae
        0x287
        0x49
        0x7a
        0x14f
        0x212
        0x1ba
        0x355
        0x2b7
        0xf9
        0x1bd
        0x203
        0x38d
        0x221
        0x2bf
        0x397
        0x36a
        0x1da
        0x372
        0x1f4
        0x252
        0x264
        0x281
        0x321
        0xdc
        0xa2
        0x333
        0x3d8
        0x24d
        0x201
        0x1ef
        0x31f
        0xa1
        0x25c
        0x3be
        0x215
        0xdd
        0x190
        0x182
        0x363
        0x258
        0x30e
        0x17e
        0x254
        0x19e
        0xab
        0x204
        0x177
        0x2aa
        0x1e5
        0x38f
        0x114
        0x62
        0x229
        0xa3
        0x162
        0x29a
        0x3a5
        0x1a8
        0x155
        0x215
        0x366
        0xe3
        0x2da
        0x1db
        0xba
        0x107
        0x287
        0x219
        0x2ae
        0x258
        0xe0
        0x1d5
        0x44
        0x302
        0x397
        0xbe
        0x175
        0x126
        0x336
        0x328
        0xce
        0xb8
        0x3af
        0x31b
        0x180
        0x17f
        0x1cd
        0x194
        0x2f6
        0x347
        0x377
        0x2cb
        0x43
        0x26a
        0x114
        0xcc
        0x396
        0x369
        0x309
        0x25c
        0x230
        0x3b7
        0xa0
        0x242
        0x2d2
        0x4f
        0x324
        0x60
        0x199
        0x2c9
        0x3ac
        0x28c
        0x3a6
        0x3ca
        0x1bf
        0x13e
        0x161
        0x35b
        0x2a0
        0x70
        0x311
        0x285
        0x35f
        0x323
        0x15e
        0x8b
        0x5d
        0x162
        0x63
        0x334
        0x38c
        0x261
        0x304
        0x9a
        0x112
        0x244
        0xb8
        0x4f
        0x272
        0x276
        0x2e6
        0x28d
        0x11a
        0x2fa
        0x26f
        0x2a8
        0x51
        0x39f
        0x272
        0x315
        0x7d
        0x19b
        0x209
        0x3aa
        0x12c
        0x335
        0x4e
        0x157
        0xaf
        0x80
        0xfa
        0xaa
        0x306
        0x3cc
        0x113
        0x3e7
        0x27f
        0x1ef
        0x4e
        0x160
        0x7e
        0x359
        0x3bc
        0x166
        0x26b
        0x244
        0x7c
        0x2e1
        0x252
        0x2bd
        0x264
        0x29d
        0x70
        0x86
        0x2b6
        0x16b
        0x3e0
        0x329
        0x2e7
        0xa8
        0x3ce
        0x3b0
        0x177
        0x2ec
        0x34
        0x258
        0x2eb
        0x282
        0xb6
        0x35e
        0x51
        0x158
        0x325
        0x3dc
        0x2e3
        0x1ff
        0x28f
        0x32e
        0x14e
        0xf9
        0x203
        0x381
        0x3bb
        0x298
        0x3d5
        0x289
        0x71
        0x3ce
        0x1cb
        0x37d
        0xe4
        0x1b1
        0x345
        0x229
        0x10c
        0x39e
        0xf0
        0x66
        0x28e
        0x1cb
        0x33
        0x2ae
        0x2f2
        0x326
        0x2f8
        0x1ed
        0x193
        0x19f
        0x18a
        0x2af
        0x2bc
        0x3b2
        0x29e
        0x290
        0x262
        0x2e2
        0x188
        0x2f8
        0x31f
        0x377
        0x28d
        0x3d2
        0x141
        0x240
        0x269
        0x272
        0x1f6
        0x37e
        0x2a7
        0xf3
        0x1b8
        0x2a8
        0x36f
        0xc2
        0x23c
        0x280
        0x2d4
        0x39e
        0x38
        0xcc
        0x2bc
        0x2c3
        0x97
        0x1c9
        0x1c1
        0x31d
        0xc3
        0x317
        0x22e
        0x3b1
        0x2a7
        0x129
        0x3b
        0x57
        0x338
        0x2c9
        0x297
        0x19c
        0x2b5
        0x156
        0x25e
        0x86
        0x6c
        0x23b
        0x16c
        0x277
        0xd4
        0xae
        0x283
        0x130
        0x149
        0x157
        0x61
        0x1ae
        0x2ef
        0x1f1
        0x13a
        0x3d7
        0x176
        0x336
        0x3a0
        0x8c
        0xce
        0x49
        0x107
        0x3d4
        0x2e0
        0x36c
        0x1de
        0x1ae
        0x131
        0xaa
        0x202
        0x16c
        0x2b4
        0x33d
        0x52
        0x357
        0x3b9
        0x2a4
        0xf6
        0x171
        0x3ca
        0x126
        0x2ee
        0x327
        0x33b
        0x96
        0x316
        0x120
        0x39b
        0x324
        0x17a
        0xd7
        0x33c
        0x250
        0x119
        0x235
        0x22b
        0x2c6
        0x52
        0x380
        0x33f
        0x223
        0x105
        0x20c
        0x1ce
        0x125
        0x1d1
        0x1f6
        0x38
        0x295
        0x335
        0x3d0
        0x3df
        0x292
        0x365
        0x389
        0x2f6
        0x2e9
        0xc1
        0x300
        0x226
        0x260
        0x3a5
        0x17a
        0x11e
        0xd7
        0x3d3
        0x318
        0x3c1
        0x3d
        0x2b0
        0x319
        0x284
        0x3da
        0x193
        0x6a
        0x16e
        0x389
        0x284
        0x174
        0x237
        0x1d2
        0x1b2
        0x285
        0xd2
        0x185
        0x226
        0x397
        0x87
        0x30c
        0x305
        0x27b
        0x185
        0x2c3
        0x64
        0x272
        0x3be
        0xa5
        0x1f8
        0x398
        0xb0
        0xc1
        0x2c9
        0x359
        0x109
        0xcb
        0x32
        0x29c
        0x6c
        0x285
        0x3de
        0x272
        0xc5
        0x1fe
        0x165
        0x166
        0x352
        0x35a
        0x16c
        0x3a8
        0x27e
    .end array-data

    :array_1
    .array-data 4
        0x1
        0x4
        0xd
        0x28
        0x79
        0x16c
        0x445
        0xcd0
        0x2671
        0x7354
        0x159fd
        0x40df8
        0xc29e9
        0x247dbc
    .end array-data
.end method

.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "out"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x9

    .line 452
    invoke-direct {p0, p1, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;-><init>(Ljava/io/OutputStream;I)V

    return-void
.end method

.method private constructor <init>(Ljava/io/OutputStream;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "out",
            "blockSize"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 473
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 408
    new-instance v0, Lio/airlift/compress/bzip2/Crc32;

    invoke-direct {v0}, Lio/airlift/compress/bzip2/Crc32;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->crc32:Lio/airlift/compress/bzip2/Crc32;

    const/4 v0, -0x1

    .line 422
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->currentChar:I

    const/4 v0, 0x1

    .line 474
    const-string v1, "blockSize("

    if-lt p2, v0, :cond_1

    const/16 v0, 0x9

    if-gt p2, v0, :cond_0

    .line 483
    iput p2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->blockSize100k:I

    .line 484
    iput-object p1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    .line 485
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->init()V

    return-void

    .line 479
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ") > 9"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 475
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ") < 1"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private blockSort()V
    .locals 4

    .line 1519
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->last:I

    mul-int/lit8 v0, v0, 0x1e

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->workLimit:I

    const/4 v0, 0x0

    .line 1520
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->workDone:I

    .line 1521
    iput-boolean v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->blockRandomised:Z

    const/4 v1, 0x1

    .line 1522
    iput-boolean v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->firstAttempt:Z

    .line 1523
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->mainSort()V

    .line 1525
    iget-boolean v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->firstAttempt:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->workDone:I

    iget v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->workLimit:I

    if-le v1, v2, :cond_0

    .line 1526
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->randomiseBlock()V

    .line 1527
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->workLimit:I

    .line 1528
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->workDone:I

    .line 1529
    iput-boolean v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->firstAttempt:Z

    .line 1530
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->mainSort()V

    .line 1533
    :cond_0
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget-object v1, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->fmap:[I

    const/4 v2, -0x1

    .line 1534
    iput v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->origPtr:I

    .line 1535
    iget v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->last:I

    :goto_0
    if-gt v0, v2, :cond_2

    .line 1536
    aget v3, v1, v0

    if-nez v3, :cond_1

    .line 1537
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->origPtr:I

    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private bsFinishedWithStream()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 783
    :goto_0
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsLive:I

    if-lez v0, :cond_0

    .line 784
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsBuff:I

    shr-int/lit8 v0, v0, 0x18

    .line 785
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 786
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsBuff:I

    shl-int/lit8 v0, v0, 0x8

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsBuff:I

    .line 787
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsLive:I

    add-int/lit8 v0, v0, -0x8

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsLive:I

    goto :goto_0

    :cond_0
    return-void
.end method

.method private bsPutInt(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "u"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x8

    .line 817
    invoke-direct {p0, v1, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsW(II)V

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 818
    invoke-direct {p0, v1, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsW(II)V

    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    .line 819
    invoke-direct {p0, v1, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsW(II)V

    and-int/lit16 p1, p1, 0xff

    .line 820
    invoke-direct {p0, v1, p1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsW(II)V

    return-void
.end method

.method private bsPutUByte(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "c"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    .line 811
    invoke-direct {p0, v0, p1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsW(II)V

    return-void
.end method

.method private bsW(II)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "n",
            "v"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 794
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    .line 795
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsLive:I

    .line 796
    iget v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsBuff:I

    :goto_0
    const/16 v3, 0x8

    if-lt v1, v3, :cond_0

    shr-int/lit8 v3, v2, 0x18

    .line 799
    invoke-virtual {v0, v3}, Ljava/io/OutputStream;->write(I)V

    shl-int/lit8 v2, v2, 0x8

    add-int/lit8 v1, v1, -0x8

    goto :goto_0

    :cond_0
    rsub-int/lit8 v0, v1, 0x20

    sub-int/2addr v0, p1

    shl-int/2addr p2, v0

    or-int/2addr p2, v2

    .line 804
    iput p2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsBuff:I

    add-int/2addr v1, p1

    .line 805
    iput v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsLive:I

    return-void
.end method

.method private endBlock()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 652
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->crc32:Lio/airlift/compress/bzip2/Crc32;

    invoke-virtual {v0}, Lio/airlift/compress/bzip2/Crc32;->getFinalCRC()I

    move-result v0

    .line 653
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->combinedCRC:I

    shl-int/lit8 v2, v1, 0x1

    ushr-int/lit8 v1, v1, 0x1f

    or-int/2addr v1, v2

    xor-int/2addr v1, v0

    .line 654
    iput v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->combinedCRC:I

    .line 657
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->last:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    return-void

    .line 662
    :cond_0
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->blockSort()V

    const/16 v1, 0x31

    .line 675
    invoke-direct {p0, v1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    const/16 v1, 0x41

    .line 676
    invoke-direct {p0, v1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    const/16 v1, 0x59

    .line 677
    invoke-direct {p0, v1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    const/16 v2, 0x26

    .line 678
    invoke-direct {p0, v2}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    const/16 v2, 0x53

    .line 679
    invoke-direct {p0, v2}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    .line 680
    invoke-direct {p0, v1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    .line 683
    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutInt(I)V

    .line 686
    iget-boolean v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->blockRandomised:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 687
    invoke-direct {p0, v1, v1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsW(II)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 690
    invoke-direct {p0, v1, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsW(II)V

    .line 694
    :goto_0
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->moveToFrontCodeAndSend()V

    return-void
.end method

.method private endCompression()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x17

    .line 706
    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    const/16 v0, 0x72

    .line 707
    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    const/16 v0, 0x45

    .line 708
    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    const/16 v0, 0x38

    .line 709
    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    const/16 v0, 0x50

    .line 710
    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    const/16 v0, 0x90

    .line 711
    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    .line 713
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->combinedCRC:I

    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutInt(I)V

    .line 714
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsFinishedWithStream()V

    return-void
.end method

.method private generateMTFValues()V
    .locals 19

    move-object/from16 v0, p0

    .line 1850
    iget v1, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->last:I

    .line 1851
    iget-object v2, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    .line 1852
    iget-object v3, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->inUse:[Z

    .line 1853
    iget-object v4, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->block:[B

    .line 1854
    iget-object v5, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->fmap:[I

    .line 1855
    iget-object v6, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sfmap:[C

    .line 1856
    iget-object v7, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->mtfFreq:[I

    .line 1857
    iget-object v8, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->unseqToSeq:[B

    .line 1858
    iget-object v2, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->generateMTFValuesYy:[B

    const/4 v9, 0x0

    move v10, v9

    move v11, v10

    :goto_0
    const/16 v12, 0x100

    if-ge v10, v12, :cond_1

    .line 1863
    aget-boolean v12, v3, v10

    if-eqz v12, :cond_0

    int-to-byte v12, v11

    .line 1864
    aput-byte v12, v8, v10

    add-int/lit8 v11, v11, 0x1

    :cond_0
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 1868
    :cond_1
    iput v11, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->nInUse:I

    add-int/lit8 v3, v11, 0x1

    move v10, v3

    :goto_1
    if-ltz v10, :cond_2

    .line 1873
    aput v9, v7, v10

    add-int/lit8 v10, v10, -0x1

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v11, v11, -0x1

    if-ltz v11, :cond_3

    int-to-byte v10, v11

    .line 1877
    aput-byte v10, v2, v11

    goto :goto_2

    :cond_3
    move v10, v9

    move v11, v10

    move v12, v11

    :goto_3
    const/4 v13, 0x2

    const/4 v14, 0x1

    if-gt v10, v1, :cond_9

    .line 1884
    aget v15, v5, v10

    aget-byte v15, v4, v15

    and-int/lit16 v15, v15, 0xff

    aget-byte v15, v8, v15

    .line 1885
    aget-byte v16, v2, v9

    move/from16 v17, v9

    move/from16 v9, v16

    move/from16 v16, v17

    :goto_4
    if-eq v15, v9, :cond_4

    add-int/lit8 v16, v16, 0x1

    .line 1891
    aget-byte v18, v2, v16

    .line 1892
    aput-byte v9, v2, v16

    move/from16 v9, v18

    goto :goto_4

    .line 1894
    :cond_4
    aput-byte v9, v2, v17

    if-nez v16, :cond_5

    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    :cond_5
    if-lez v11, :cond_8

    add-int/lit8 v11, v11, -0x1

    :goto_5
    and-int/lit8 v9, v11, 0x1

    if-nez v9, :cond_6

    .line 1904
    aput-char v17, v6, v12

    add-int/lit8 v12, v12, 0x1

    .line 1906
    aget v9, v7, v17

    add-int/2addr v9, v14

    aput v9, v7, v17

    goto :goto_6

    .line 1909
    :cond_6
    aput-char v14, v6, v12

    add-int/lit8 v12, v12, 0x1

    .line 1911
    aget v9, v7, v14

    add-int/2addr v9, v14

    aput v9, v7, v14

    :goto_6
    if-lt v11, v13, :cond_7

    add-int/lit8 v11, v11, -0x2

    shr-int/2addr v11, v14

    goto :goto_5

    :cond_7
    move/from16 v11, v17

    :cond_8
    add-int/lit8 v9, v16, 0x1

    int-to-char v13, v9

    .line 1923
    aput-char v13, v6, v12

    add-int/2addr v12, v14

    .line 1925
    aget v13, v7, v9

    add-int/2addr v13, v14

    aput v13, v7, v9

    :goto_7
    add-int/lit8 v10, v10, 0x1

    move/from16 v9, v17

    goto :goto_3

    :cond_9
    move/from16 v17, v9

    if-lez v11, :cond_b

    add-int/lit8 v11, v11, -0x1

    :goto_8
    and-int/lit8 v1, v11, 0x1

    if-nez v1, :cond_a

    .line 1933
    aput-char v17, v6, v12

    add-int/lit8 v12, v12, 0x1

    .line 1935
    aget v1, v7, v17

    add-int/2addr v1, v14

    aput v1, v7, v17

    goto :goto_9

    .line 1938
    :cond_a
    aput-char v14, v6, v12

    add-int/lit8 v12, v12, 0x1

    .line 1940
    aget v1, v7, v14

    add-int/2addr v1, v14

    aput v1, v7, v14

    :goto_9
    if-lt v11, v13, :cond_b

    add-int/lit8 v11, v11, -0x2

    shr-int/2addr v11, v14

    goto :goto_8

    :cond_b
    int-to-char v1, v3

    .line 1952
    aput-char v1, v6, v12

    .line 1953
    aget v1, v7, v3

    add-int/2addr v1, v14

    aput v1, v7, v3

    add-int/2addr v12, v14

    .line 1954
    iput v12, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->nMTF:I

    return-void
.end method

.method private static hbAssignCodes([I[BIII)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "code",
            "length",
            "minLen",
            "maxLen",
            "alphaSize"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-gt p2, p3, :cond_2

    move v2, v0

    :goto_1
    if-ge v2, p4, :cond_1

    .line 771
    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    if-ne v3, p2, :cond_0

    .line 772
    aput v1, p0, v2

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    shl-int/lit8 v1, v1, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static hbMakeCodeLengths([B[ILio/airlift/compress/bzip2/CBZip2OutputStream$Data;II)V
    .locals 17
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "len",
            "freq",
            "dat",
            "alphaSize",
            "maxLen"
        }
    .end annotation

    move-object/from16 v0, p2

    move/from16 v1, p3

    .line 250
    iget-object v2, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->heap:[I

    .line 251
    iget-object v3, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->weight:[I

    .line 252
    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->parent:[I

    move v4, v1

    :goto_0
    add-int/lit8 v5, v4, -0x1

    const/4 v6, 0x1

    if-ltz v5, :cond_1

    .line 255
    aget v7, p1, v5

    if-nez v7, :cond_0

    goto :goto_1

    :cond_0
    move v6, v7

    :goto_1
    shl-int/lit8 v6, v6, 0x8

    aput v6, v3, v4

    move v4, v5

    goto :goto_0

    :cond_1
    move v4, v6

    :goto_2
    if-eqz v4, :cond_11

    const/4 v4, 0x0

    .line 263
    aput v4, v2, v4

    .line 264
    aput v4, v3, v4

    const/4 v5, -0x2

    .line 265
    aput v5, v0, v4

    move v7, v4

    move v5, v6

    :goto_3
    const/4 v8, -0x1

    if-gt v5, v1, :cond_3

    .line 268
    aput v8, v0, v5

    add-int/lit8 v7, v7, 0x1

    .line 270
    aput v5, v2, v7

    move v8, v7

    .line 274
    :goto_4
    aget v9, v3, v5

    shr-int/lit8 v10, v8, 0x1

    aget v11, v2, v10

    aget v12, v3, v11

    if-ge v9, v12, :cond_2

    .line 275
    aput v11, v2, v8

    move v8, v10

    goto :goto_4

    .line 278
    :cond_2
    aput v5, v2, v8

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_3
    move v5, v1

    :goto_5
    if-le v7, v6, :cond_c

    .line 282
    aget v9, v2, v6

    .line 283
    aget v10, v2, v7

    aput v10, v2, v6

    add-int/lit8 v11, v7, -0x1

    move v12, v6

    :goto_6
    shl-int/lit8 v13, v12, 0x1

    if-le v13, v11, :cond_4

    goto :goto_7

    :cond_4
    if-ge v13, v11, :cond_5

    add-int/lit8 v14, v13, 0x1

    .line 297
    aget v15, v2, v14

    aget v15, v3, v15

    aget v16, v2, v13

    aget v4, v3, v16

    if-ge v15, v4, :cond_5

    move v13, v14

    .line 302
    :cond_5
    aget v4, v3, v10

    aget v14, v2, v13

    aget v15, v3, v14

    if-ge v4, v15, :cond_b

    .line 310
    :goto_7
    aput v10, v2, v12

    .line 312
    aget v4, v2, v6

    .line 313
    aget v15, v2, v11

    aput v15, v2, v6

    add-int/lit8 v10, v7, -0x2

    move v11, v6

    :goto_8
    shl-int/lit8 v12, v11, 0x1

    if-le v12, v10, :cond_6

    move/from16 p2, v6

    goto :goto_a

    :cond_6
    if-ge v12, v10, :cond_7

    add-int/lit8 v13, v12, 0x1

    .line 326
    aget v14, v2, v13

    aget v14, v3, v14

    aget v16, v2, v12

    move/from16 p2, v6

    aget v6, v3, v16

    if-ge v14, v6, :cond_8

    move v12, v13

    goto :goto_9

    :cond_7
    move/from16 p2, v6

    .line 331
    :cond_8
    :goto_9
    aget v6, v3, v15

    aget v13, v2, v12

    aget v14, v3, v13

    if-ge v6, v14, :cond_a

    .line 339
    :goto_a
    aput v15, v2, v11

    add-int/lit8 v5, v5, 0x1

    .line 341
    aput v5, v0, v9

    .line 342
    aput v5, v0, v4

    .line 344
    aget v6, v3, v9

    .line 345
    aget v4, v3, v4

    and-int/lit16 v9, v6, -0x100

    and-int/lit16 v10, v4, -0x100

    add-int/2addr v9, v10

    and-int/lit16 v6, v6, 0xff

    and-int/lit16 v4, v4, 0xff

    .line 347
    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    or-int/2addr v4, v9

    aput v4, v3, v5

    .line 349
    aput v8, v0, v5

    add-int/lit8 v7, v7, -0x1

    .line 351
    aput v5, v2, v7

    .line 355
    aget v4, v3, v5

    move v6, v7

    :goto_b
    shr-int/lit8 v9, v6, 0x1

    .line 356
    aget v10, v2, v9

    aget v11, v3, v10

    if-ge v4, v11, :cond_9

    .line 357
    aput v10, v2, v6

    move v6, v9

    goto :goto_b

    .line 360
    :cond_9
    aput v5, v2, v6

    move/from16 v6, p2

    const/4 v4, 0x0

    goto/16 :goto_5

    .line 335
    :cond_a
    aput v13, v2, v11

    move/from16 v6, p2

    move v11, v12

    goto :goto_8

    :cond_b
    move/from16 p2, v6

    .line 306
    aput v14, v2, v12

    move v12, v13

    const/4 v4, 0x0

    goto/16 :goto_6

    :cond_c
    move/from16 p2, v6

    move/from16 v5, p2

    const/4 v4, 0x0

    :goto_c
    if-gt v5, v1, :cond_f

    move v6, v5

    const/4 v7, 0x0

    .line 367
    :goto_d
    aget v6, v0, v6

    if-ltz v6, :cond_d

    add-int/lit8 v7, v7, 0x1

    goto :goto_d

    :cond_d
    add-int/lit8 v6, v5, -0x1

    int-to-byte v8, v7

    .line 372
    aput-byte v8, p0, v6

    move/from16 v6, p4

    if-le v7, v6, :cond_e

    move/from16 v4, p2

    :cond_e
    add-int/lit8 v5, v5, 0x1

    goto :goto_c

    :cond_f
    move/from16 v6, p4

    if-eqz v4, :cond_10

    move/from16 v5, p2

    :goto_e
    if-ge v5, v1, :cond_10

    .line 380
    aget v7, v3, v5

    shr-int/lit8 v7, v7, 0x9

    add-int/lit8 v7, v7, 0x1

    shl-int/lit8 v7, v7, 0x8

    .line 382
    aput v7, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_e

    :cond_10
    move/from16 v6, p2

    goto/16 :goto_2

    :cond_11
    return-void
.end method

.method private init()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 620
    new-instance v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->blockSize100k:I

    invoke-direct {v0, v1}, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;-><init>(I)V

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    const/16 v0, 0x68

    .line 626
    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    .line 627
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->blockSize100k:I

    add-int/lit8 v0, v0, 0x30

    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsPutUByte(I)V

    const/4 v0, 0x0

    .line 629
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->combinedCRC:I

    .line 630
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->initBlock()V

    return-void
.end method

.method private initBlock()V
    .locals 4

    .line 636
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->crc32:Lio/airlift/compress/bzip2/Crc32;

    invoke-virtual {v0}, Lio/airlift/compress/bzip2/Crc32;->initialiseCRC()V

    const/4 v0, -0x1

    .line 637
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->last:I

    .line 640
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget-object v1, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->inUse:[Z

    const/16 v2, 0x100

    :goto_0
    add-int/2addr v2, v0

    if-ltz v2, :cond_0

    const/4 v3, 0x0

    .line 642
    aput-boolean v3, v1, v2

    goto :goto_0

    .line 646
    :cond_0
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->blockSize100k:I

    const v1, 0x186a0

    mul-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x14

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->allowableBlockSize:I

    return-void
.end method

.method private mainQSort3(Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;III)V
    .locals 20
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "dataShadow",
            "loSt",
            "hiSt",
            "dSt"
        }
    .end annotation

    move-object/from16 v0, p1

    .line 1548
    iget-object v1, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->stackLl:[I

    .line 1549
    iget-object v2, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->stackHh:[I

    .line 1550
    iget-object v3, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->stackDd:[I

    .line 1551
    iget-object v4, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->fmap:[I

    .line 1552
    iget-object v5, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->block:[B

    const/4 v6, 0x0

    .line 1554
    aput p2, v1, v6

    .line 1555
    aput p3, v2, v6

    .line 1556
    aput p4, v3, v6

    const/4 v6, 0x1

    move v7, v6

    :goto_0
    add-int/lit8 v8, v7, -0x1

    if-ltz v8, :cond_b

    .line 1559
    aget v9, v1, v8

    .line 1560
    aget v10, v2, v8

    .line 1561
    aget v11, v3, v8

    sub-int v12, v10, v9

    const/16 v13, 0x14

    if-lt v12, v13, :cond_9

    const/16 v12, 0xa

    if-le v11, v12, :cond_0

    goto/16 :goto_6

    :cond_0
    add-int/lit8 v12, v11, 0x1

    .line 1570
    aget v13, v4, v9

    add-int/2addr v13, v12

    aget-byte v13, v5, v13

    aget v14, v4, v10

    add-int/2addr v14, v12

    aget-byte v14, v5, v14

    add-int v15, v9, v10

    ushr-int/2addr v15, v6

    aget v15, v4, v15

    add-int/2addr v15, v12

    aget-byte v15, v5, v15

    invoke-static {v13, v14, v15}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->med3(BBB)B

    move-result v13

    and-int/lit16 v13, v13, 0xff

    move/from16 p2, v6

    move v6, v9

    move v14, v6

    move v15, v10

    move/from16 v16, v15

    :goto_1
    if-gt v14, v15, :cond_2

    .line 1579
    aget v17, v4, v14

    add-int v18, v17, v12

    move-object/from16 v19, v1

    aget-byte v1, v5, v18

    and-int/lit16 v1, v1, 0xff

    sub-int/2addr v1, v13

    if-nez v1, :cond_1

    add-int/lit8 v1, v14, 0x1

    .line 1582
    aget v18, v4, v6

    aput v18, v4, v14

    add-int/lit8 v14, v6, 0x1

    .line 1583
    aput v17, v4, v6

    move v6, v14

    move v14, v1

    goto :goto_4

    :cond_1
    if-gez v1, :cond_3

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    :cond_2
    move-object/from16 v19, v1

    :cond_3
    move/from16 v1, v16

    :goto_2
    if-gt v14, v15, :cond_5

    .line 1594
    aget v16, v4, v15

    add-int v17, v16, v12

    move-object/from16 v18, v2

    aget-byte v2, v5, v17

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v2, v13

    if-nez v2, :cond_4

    add-int/lit8 v2, v15, -0x1

    .line 1597
    aget v17, v4, v1

    aput v17, v4, v15

    add-int/lit8 v15, v1, -0x1

    .line 1598
    aput v16, v4, v1

    move v1, v15

    move v15, v2

    goto :goto_3

    :cond_4
    if-lez v2, :cond_6

    add-int/lit8 v15, v15, -0x1

    :goto_3
    move-object/from16 v2, v18

    goto :goto_2

    :cond_5
    move-object/from16 v18, v2

    :cond_6
    if-gt v14, v15, :cond_7

    .line 1609
    aget v2, v4, v14

    add-int/lit8 v16, v14, 0x1

    .line 1610
    aget v17, v4, v15

    aput v17, v4, v14

    add-int/lit8 v14, v15, -0x1

    .line 1611
    aput v2, v4, v15

    move v15, v14

    move/from16 v14, v16

    move-object/from16 v2, v18

    move/from16 v16, v1

    :goto_4
    move-object/from16 v1, v19

    goto :goto_1

    :cond_7
    if-ge v1, v6, :cond_8

    .line 1619
    aput v9, v19, v8

    .line 1620
    aput v10, v18, v8

    .line 1621
    aput v12, v3, v8

    goto :goto_5

    :cond_8
    sub-int v2, v6, v9

    sub-int v13, v14, v6

    .line 1625
    invoke-static {v2, v13}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int v13, v14, v2

    .line 1626
    invoke-static {v4, v9, v13, v2}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->vswap([IIII)V

    sub-int v2, v10, v1

    sub-int/2addr v1, v15

    .line 1627
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int v13, v10, v2

    add-int/lit8 v13, v13, 0x1

    .line 1628
    invoke-static {v4, v14, v13, v2}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->vswap([IIII)V

    add-int/2addr v14, v9

    sub-int/2addr v14, v6

    add-int/lit8 v2, v14, -0x1

    sub-int v1, v10, v1

    add-int/lit8 v6, v1, 0x1

    .line 1633
    aput v9, v19, v8

    .line 1634
    aput v2, v18, v8

    .line 1635
    aput v11, v3, v8

    .line 1638
    aput v14, v19, v7

    .line 1639
    aput v1, v18, v7

    .line 1640
    aput v12, v3, v7

    add-int/lit8 v1, v7, 0x1

    .line 1643
    aput v6, v19, v1

    .line 1644
    aput v10, v18, v1

    .line 1645
    aput v11, v3, v1

    add-int/lit8 v7, v7, 0x2

    :goto_5
    move-object/from16 v1, p0

    goto :goto_7

    :cond_9
    :goto_6
    move-object/from16 v19, v1

    move-object/from16 v18, v2

    move/from16 p2, v6

    move-object/from16 v1, p0

    .line 1564
    invoke-direct {v1, v0, v9, v10, v11}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->mainSimpleSort(Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;III)Z

    move-result v2

    if-eqz v2, :cond_a

    goto :goto_8

    :cond_a
    move v7, v8

    :goto_7
    move/from16 v6, p2

    move-object/from16 v2, v18

    move-object/from16 v1, v19

    goto/16 :goto_0

    :cond_b
    move-object/from16 v1, p0

    :goto_8
    return-void
.end method

.method private mainSimpleSort(Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;III)Z
    .locals 30
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "dataShadow",
            "lo",
            "hi",
            "d"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    sub-int v3, v2, p2

    const/4 v4, 0x1

    add-int/2addr v3, v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-ge v3, v5, :cond_1

    .line 1299
    iget-boolean v1, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->firstAttempt:Z

    if-eqz v1, :cond_0

    iget v1, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->workDone:I

    iget v2, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->workLimit:I

    if-le v1, v2, :cond_0

    return v4

    :cond_0
    return v6

    :cond_1
    move v5, v6

    .line 1303
    :goto_0
    sget-object v7, Lio/airlift/compress/bzip2/CBZip2OutputStream;->INCS:[I

    aget v7, v7, v5

    if-ge v7, v3, :cond_2

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1307
    :cond_2
    iget-object v3, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->fmap:[I

    .line 1308
    iget-object v7, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->quadrant:[C

    .line 1309
    iget-object v1, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->block:[B

    .line 1310
    iget v8, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->last:I

    add-int/lit8 v9, v8, 0x1

    .line 1312
    iget-boolean v10, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->firstAttempt:Z

    .line 1313
    iget v11, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->workLimit:I

    .line 1314
    iget v12, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->workDone:I

    :cond_3
    add-int/lit8 v5, v5, -0x1

    if-ltz v5, :cond_1a

    .line 1321
    sget-object v13, Lio/airlift/compress/bzip2/CBZip2OutputStream;->INCS:[I

    aget v13, v13, v5

    add-int v14, p2, v13

    add-int/lit8 v15, v14, -0x1

    :goto_1
    if-gt v14, v2, :cond_3

    const/16 v16, 0x3

    :goto_2
    if-gt v14, v2, :cond_18

    add-int/lit8 v16, v16, -0x1

    if-ltz v16, :cond_18

    .line 1327
    aget v17, v3, v14

    add-int v18, v17, p4

    move/from16 v19, v6

    move/from16 v21, v19

    move/from16 v20, v14

    :goto_3
    if-eqz v19, :cond_5

    .line 1347
    aput v21, v3, v20

    move/from16 v21, v4

    sub-int v4, v20, v13

    if-gt v4, v15, :cond_4

    move-object/from16 p1, v1

    move-object/from16 v23, v3

    move/from16 v24, v6

    goto/16 :goto_9

    :cond_4
    move/from16 v20, v4

    goto :goto_4

    :cond_5
    move/from16 v21, v4

    move/from16 v19, v21

    :goto_4
    sub-int v4, v20, v13

    .line 1356
    aget v4, v3, v4

    add-int v22, v4, p4

    add-int/lit8 v23, v22, 0x1

    move/from16 v24, v6

    .line 1362
    aget-byte v6, v1, v23

    add-int/lit8 v23, v18, 0x1

    move-object/from16 p1, v1

    aget-byte v1, p1, v23

    if-ne v6, v1, :cond_15

    add-int/lit8 v1, v22, 0x2

    .line 1363
    aget-byte v1, p1, v1

    add-int/lit8 v6, v18, 0x2

    aget-byte v6, p1, v6

    if-ne v1, v6, :cond_14

    add-int/lit8 v1, v22, 0x3

    .line 1364
    aget-byte v1, p1, v1

    add-int/lit8 v6, v18, 0x3

    aget-byte v6, p1, v6

    if-ne v1, v6, :cond_13

    add-int/lit8 v1, v22, 0x4

    .line 1365
    aget-byte v1, p1, v1

    add-int/lit8 v6, v18, 0x4

    aget-byte v6, p1, v6

    if-ne v1, v6, :cond_12

    add-int/lit8 v1, v22, 0x5

    .line 1366
    aget-byte v1, p1, v1

    add-int/lit8 v6, v18, 0x5

    aget-byte v6, p1, v6

    if-ne v1, v6, :cond_11

    add-int/lit8 v22, v22, 0x6

    .line 1367
    aget-byte v1, p1, v22

    add-int/lit8 v6, v18, 0x6

    move-object/from16 v23, v3

    aget-byte v3, p1, v6

    if-ne v1, v3, :cond_10

    move v1, v8

    :goto_5
    if-lez v1, :cond_17

    add-int/lit8 v1, v1, -0x4

    add-int/lit8 v3, v22, 0x1

    move/from16 v25, v1

    .line 1372
    aget-byte v1, p1, v3

    add-int/lit8 v26, v6, 0x1

    move/from16 v27, v3

    aget-byte v3, p1, v26

    if-ne v1, v3, :cond_f

    .line 1373
    aget-char v1, v7, v22

    aget-char v3, v7, v6

    if-ne v1, v3, :cond_e

    add-int/lit8 v1, v22, 0x2

    .line 1374
    aget-byte v3, p1, v1

    add-int/lit8 v28, v6, 0x2

    move/from16 v29, v1

    aget-byte v1, p1, v28

    if-ne v3, v1, :cond_d

    .line 1375
    aget-char v1, v7, v27

    aget-char v3, v7, v26

    if-ne v1, v3, :cond_c

    add-int/lit8 v1, v22, 0x3

    .line 1376
    aget-byte v3, p1, v1

    add-int/lit8 v26, v6, 0x3

    move/from16 v27, v1

    aget-byte v1, p1, v26

    if-ne v3, v1, :cond_b

    .line 1377
    aget-char v1, v7, v29

    aget-char v3, v7, v28

    if-ne v1, v3, :cond_a

    add-int/lit8 v1, v22, 0x4

    .line 1378
    aget-byte v3, p1, v1

    add-int/lit8 v6, v6, 0x4

    move/from16 v22, v4

    aget-byte v4, p1, v6

    if-ne v3, v4, :cond_9

    .line 1379
    aget-char v3, v7, v27

    aget-char v4, v7, v26

    if-ne v3, v4, :cond_8

    if-lt v1, v9, :cond_6

    sub-int/2addr v1, v9

    :cond_6
    if-lt v6, v9, :cond_7

    sub-int/2addr v6, v9

    :cond_7
    add-int/lit8 v12, v12, 0x1

    move/from16 v4, v22

    move/from16 v22, v1

    move/from16 v1, v25

    goto :goto_5

    :cond_8
    if-le v3, v4, :cond_17

    goto :goto_6

    :cond_9
    and-int/lit16 v1, v3, 0xff

    and-int/lit16 v3, v4, 0xff

    if-le v1, v3, :cond_17

    goto :goto_6

    :cond_a
    move/from16 v22, v4

    if-le v1, v3, :cond_17

    goto :goto_6

    :cond_b
    move/from16 v22, v4

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 v1, v1, 0xff

    if-le v3, v1, :cond_17

    goto :goto_6

    :cond_c
    move/from16 v22, v4

    if-le v1, v3, :cond_17

    goto :goto_6

    :cond_d
    move/from16 v22, v4

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 v1, v1, 0xff

    if-le v3, v1, :cond_17

    goto :goto_6

    :cond_e
    move/from16 v22, v4

    if-le v1, v3, :cond_17

    goto :goto_6

    :cond_f
    move/from16 v22, v4

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 v3, v3, 0xff

    if-le v1, v3, :cond_17

    :goto_6
    goto :goto_7

    :cond_10
    move/from16 v22, v4

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 v3, v3, 0xff

    if-gt v1, v3, :cond_16

    goto :goto_8

    :cond_11
    move-object/from16 v23, v3

    move/from16 v22, v4

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 v3, v6, 0xff

    if-le v1, v3, :cond_17

    goto :goto_7

    :cond_12
    move-object/from16 v23, v3

    move/from16 v22, v4

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 v3, v6, 0xff

    if-le v1, v3, :cond_17

    goto :goto_7

    :cond_13
    move-object/from16 v23, v3

    move/from16 v22, v4

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 v3, v6, 0xff

    if-le v1, v3, :cond_17

    goto :goto_7

    :cond_14
    move-object/from16 v23, v3

    move/from16 v22, v4

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 v3, v6, 0xff

    if-le v1, v3, :cond_17

    goto :goto_7

    :cond_15
    move-object/from16 v23, v3

    move/from16 v22, v4

    and-int/lit16 v3, v6, 0xff

    and-int/lit16 v1, v1, 0xff

    if-le v3, v1, :cond_17

    :cond_16
    :goto_7
    move-object/from16 v1, p1

    move/from16 v4, v21

    move/from16 v21, v22

    move-object/from16 v3, v23

    move/from16 v6, v24

    goto/16 :goto_3

    :cond_17
    :goto_8
    move/from16 v4, v20

    .line 1488
    :goto_9
    aput v17, v23, v4

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p1

    move/from16 v4, v21

    move-object/from16 v3, v23

    move/from16 v6, v24

    goto/16 :goto_2

    :cond_18
    move-object/from16 p1, v1

    move-object/from16 v23, v3

    move/from16 v21, v4

    move/from16 v24, v6

    if-eqz v10, :cond_19

    if-gt v14, v2, :cond_19

    if-le v12, v11, :cond_19

    goto :goto_a

    :cond_19
    move-object/from16 v1, p1

    move/from16 v4, v21

    move-object/from16 v3, v23

    move/from16 v6, v24

    goto/16 :goto_1

    :cond_1a
    move/from16 v21, v4

    move/from16 v24, v6

    .line 1498
    :goto_a
    iput v12, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->workDone:I

    if-eqz v10, :cond_1b

    if-le v12, v11, :cond_1b

    return v21

    :cond_1b
    return v24
.end method

.method private mainSort()V
    .locals 26

    move-object/from16 v0, p0

    .line 1654
    iget-object v1, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    .line 1655
    iget-object v2, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->mainSortRunningOrder:[I

    .line 1656
    iget-object v3, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->mainSortCopy:[I

    .line 1657
    iget-object v4, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->mainSortBigDone:[Z

    .line 1658
    iget-object v5, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->ftab:[I

    .line 1659
    iget-object v6, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->block:[B

    .line 1660
    iget-object v7, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->fmap:[I

    .line 1661
    iget-object v8, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->quadrant:[C

    .line 1662
    iget v9, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->last:I

    .line 1663
    iget v10, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->workLimit:I

    .line 1664
    iget-boolean v11, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->firstAttempt:Z

    const v12, 0x10001

    :goto_0
    add-int/lit8 v12, v12, -0x1

    const/4 v13, 0x0

    if-ltz v12, :cond_0

    .line 1668
    aput v13, v5, v12

    goto :goto_0

    :cond_0
    move v12, v13

    :goto_1
    const/16 v14, 0x14

    const/4 v15, 0x2

    move/from16 v16, v13

    const/4 v13, 0x1

    if-ge v12, v14, :cond_1

    add-int v14, v9, v12

    add-int/2addr v14, v15

    add-int/lit8 v15, v9, 0x1

    .line 1677
    rem-int v15, v12, v15

    add-int/2addr v15, v13

    aget-byte v13, v6, v15

    aput-byte v13, v6, v14

    add-int/lit8 v12, v12, 0x1

    move/from16 v13, v16

    goto :goto_1

    :cond_1
    add-int/lit8 v12, v9, 0x15

    :goto_2
    add-int/lit8 v12, v12, -0x1

    if-ltz v12, :cond_2

    .line 1680
    aput-char v16, v8, v12

    goto :goto_2

    :cond_2
    add-int/lit8 v12, v9, 0x1

    .line 1682
    aget-byte v14, v6, v12

    aput-byte v14, v6, v16

    const/16 v15, 0xff

    and-int/2addr v14, v15

    move/from16 v18, v13

    move/from16 v13, v16

    :goto_3
    if-gt v13, v9, :cond_3

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v19, v2

    .line 1688
    aget-byte v2, v6, v13

    and-int/2addr v2, v15

    shl-int/lit8 v14, v14, 0x8

    add-int/2addr v14, v2

    .line 1689
    aget v20, v5, v14

    add-int/lit8 v20, v20, 0x1

    aput v20, v5, v14

    move v14, v2

    move-object/from16 v2, v19

    goto :goto_3

    :cond_3
    move-object/from16 v19, v2

    move/from16 v2, v18

    :goto_4
    const/high16 v13, 0x10000

    if-gt v2, v13, :cond_4

    .line 1694
    aget v13, v5, v2

    add-int/lit8 v14, v2, -0x1

    aget v14, v5, v14

    add-int/2addr v13, v14

    aput v13, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 1697
    :cond_4
    aget-byte v2, v6, v18

    and-int/2addr v2, v15

    move/from16 v13, v16

    :goto_5
    if-ge v13, v9, :cond_5

    add-int/lit8 v14, v13, 0x2

    .line 1699
    aget-byte v14, v6, v14

    and-int/2addr v14, v15

    shl-int/lit8 v2, v2, 0x8

    add-int/2addr v2, v14

    .line 1700
    aget v20, v5, v2

    add-int/lit8 v20, v20, -0x1

    aput v20, v5, v2

    aput v13, v7, v20

    add-int/lit8 v13, v13, 0x1

    move v2, v14

    goto :goto_5

    .line 1704
    :cond_5
    aget-byte v2, v6, v12

    and-int/2addr v2, v15

    shl-int/lit8 v2, v2, 0x8

    aget-byte v12, v6, v18

    and-int/2addr v12, v15

    add-int/2addr v2, v12

    aget v12, v5, v2

    add-int/lit8 v12, v12, -0x1

    aput v12, v5, v2

    aput v9, v7, v12

    const/16 v12, 0x100

    :goto_6
    add-int/lit8 v12, v12, -0x1

    if-ltz v12, :cond_6

    .line 1711
    aput-boolean v16, v4, v12

    .line 1712
    aput v12, v19, v12

    goto :goto_6

    :cond_6
    const/16 v12, 0x16c

    move/from16 v13, v18

    :goto_7
    if-eq v12, v13, :cond_a

    .line 1716
    div-int/lit8 v12, v12, 0x3

    move v13, v12

    :goto_8
    if-gt v13, v15, :cond_9

    .line 1718
    aget v14, v19, v13

    add-int/lit8 v20, v14, 0x1

    shl-int/lit8 v20, v20, 0x8

    .line 1719
    aget v20, v5, v20

    shl-int/lit8 v21, v14, 0x8

    aget v21, v5, v21

    sub-int v2, v20, v21

    add-int/lit8 v15, v12, -0x1

    sub-int v21, v13, v12

    .line 1722
    aget v21, v19, v21

    move/from16 v22, v13

    :goto_9
    add-int/lit8 v23, v21, 0x1

    shl-int/lit8 v23, v23, 0x8

    aget v23, v5, v23

    shl-int/lit8 v24, v21, 0x8

    aget v24, v5, v24

    move-object/from16 v25, v3

    sub-int v3, v23, v24

    if-le v3, v2, :cond_8

    .line 1723
    aput v21, v19, v22

    sub-int v3, v22, v12

    if-gt v3, v15, :cond_7

    move/from16 v22, v3

    goto :goto_a

    :cond_7
    sub-int v21, v3, v12

    .line 1722
    aget v21, v19, v21

    move/from16 v22, v3

    move-object/from16 v3, v25

    goto :goto_9

    .line 1729
    :cond_8
    :goto_a
    aput v14, v19, v22

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v3, v25

    const/16 v15, 0xff

    goto :goto_8

    :cond_9
    const/4 v13, 0x1

    goto :goto_7

    :cond_a
    move-object/from16 v25, v3

    move v3, v15

    move/from16 v2, v16

    :goto_b
    if-gt v2, v3, :cond_16

    .line 1740
    aget v12, v19, v2

    move/from16 v13, v16

    :goto_c
    const/high16 v14, 0x200000

    if-gt v13, v3, :cond_d

    shl-int/lit8 v3, v12, 0x8

    add-int/2addr v3, v13

    .line 1751
    aget v21, v5, v3

    const v22, -0x200001

    and-int v15, v21, v14

    if-eq v15, v14, :cond_c

    and-int v15, v21, v22

    add-int/lit8 v23, v3, 0x1

    .line 1754
    aget v23, v5, v23

    and-int v22, v23, v22

    move/from16 v23, v14

    const/16 v18, 0x1

    add-int/lit8 v14, v22, -0x1

    move/from16 v24, v3

    const/4 v3, 0x2

    if-le v14, v15, :cond_b

    .line 1756
    invoke-direct {v0, v1, v15, v14, v3}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->mainQSort3(Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;III)V

    if-eqz v11, :cond_b

    .line 1757
    iget v14, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->workDone:I

    if-le v14, v10, :cond_b

    goto/16 :goto_15

    :cond_b
    or-int v14, v21, v23

    .line 1762
    aput v14, v5, v24

    goto :goto_d

    :cond_c
    const/4 v3, 0x2

    :goto_d
    add-int/lit8 v13, v13, 0x1

    const/16 v3, 0xff

    goto :goto_c

    :cond_d
    move/from16 v23, v14

    const/4 v3, 0x2

    const v22, -0x200001

    move/from16 v13, v16

    :goto_e
    const/16 v14, 0xff

    if-gt v13, v14, :cond_e

    shl-int/lit8 v14, v13, 0x8

    add-int/2addr v14, v12

    .line 1771
    aget v14, v5, v14

    and-int v14, v14, v22

    aput v14, v25, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_e

    :cond_e
    shl-int/lit8 v13, v12, 0x8

    .line 1774
    aget v14, v5, v13

    and-int v14, v14, v22

    add-int/lit8 v15, v12, 0x1

    shl-int/lit8 v15, v15, 0x8

    aget v17, v5, v15

    and-int v3, v17, v22

    :goto_f
    if-ge v14, v3, :cond_11

    .line 1775
    aget v17, v7, v14

    .line 1776
    aget-byte v0, v6, v17

    move-object/from16 v24, v1

    const/16 v1, 0xff

    and-int/2addr v0, v1

    .line 1777
    aget-boolean v1, v4, v0

    if-nez v1, :cond_10

    .line 1778
    aget v1, v25, v0

    if-nez v17, :cond_f

    move/from16 v17, v9

    goto :goto_10

    :cond_f
    add-int/lit8 v17, v17, -0x1

    :goto_10
    aput v17, v7, v1

    .line 1779
    aget v1, v25, v0

    const/16 v18, 0x1

    add-int/lit8 v1, v1, 0x1

    aput v1, v25, v0

    :cond_10
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    goto :goto_f

    :cond_11
    move-object/from16 v24, v1

    const/16 v0, 0x100

    :goto_11
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_12

    shl-int/lit8 v1, v0, 0x8

    add-int/2addr v1, v12

    .line 1784
    aget v3, v5, v1

    or-int v3, v3, v23

    aput v3, v5, v1

    goto :goto_11

    :cond_12
    const/16 v18, 0x1

    .line 1795
    aput-boolean v18, v4, v12

    const/16 v1, 0xff

    if-ge v2, v1, :cond_15

    .line 1798
    aget v0, v5, v13

    and-int v0, v0, v22

    .line 1799
    aget v3, v5, v15

    and-int v3, v3, v22

    sub-int/2addr v3, v0

    move/from16 v12, v16

    :goto_12
    shr-int v13, v3, v12

    const v14, 0xfffe

    if-le v13, v14, :cond_13

    add-int/lit8 v12, v12, 0x1

    goto :goto_12

    :cond_13
    move/from16 v13, v16

    :goto_13
    if-ge v13, v3, :cond_15

    add-int v14, v0, v13

    .line 1807
    aget v14, v7, v14

    shr-int v15, v13, v12

    int-to-char v15, v15

    .line 1809
    aput-char v15, v8, v14

    const/16 v1, 0x14

    if-ge v14, v1, :cond_14

    add-int/2addr v14, v9

    const/16 v18, 0x1

    add-int/lit8 v14, v14, 0x1

    .line 1811
    aput-char v15, v8, v14

    goto :goto_14

    :cond_14
    const/16 v18, 0x1

    :goto_14
    add-int/lit8 v13, v13, 0x1

    const/16 v1, 0xff

    goto :goto_13

    :cond_15
    const/16 v1, 0x14

    const/16 v18, 0x1

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    const/16 v3, 0xff

    goto/16 :goto_b

    :cond_16
    :goto_15
    return-void
.end method

.method private static med3(BBB)B
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "a",
            "b",
            "c"
        }
    .end annotation

    if-ge p0, p1, :cond_1

    if-ge p1, p2, :cond_0

    goto :goto_0

    :cond_0
    if-ge p0, p2, :cond_3

    goto :goto_1

    :cond_1
    if-le p1, p2, :cond_2

    :goto_0
    return p1

    :cond_2
    if-le p0, p2, :cond_3

    :goto_1
    return p2

    :cond_3
    return p0
.end method

.method private moveToFrontCodeAndSend()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x18

    .line 1278
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->origPtr:I

    invoke-direct {p0, v0, v1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsW(II)V

    .line 1279
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->generateMTFValues()V

    .line 1280
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->sendMTFValues()V

    return-void
.end method

.method private randomiseBlock()V
    .locals 11

    .line 1820
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->inUse:[Z

    .line 1821
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget-object v1, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->block:[B

    .line 1822
    iget v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->last:I

    const/16 v3, 0x100

    :goto_0
    add-int/lit8 v3, v3, -0x1

    const/4 v4, 0x0

    if-ltz v3, :cond_0

    .line 1825
    aput-boolean v4, v0, v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    move v8, v3

    move v5, v4

    move v6, v5

    move v7, v6

    :goto_1
    if-gt v5, v2, :cond_3

    if-nez v6, :cond_1

    .line 1832
    sget-object v5, Lio/airlift/compress/bzip2/CBZip2OutputStream;->R_NUMS:[I

    aget v5, v5, v7

    int-to-char v6, v5

    add-int/lit8 v7, v7, 0x1

    const/16 v5, 0x200

    if-ne v7, v5, :cond_1

    move v7, v4

    :cond_1
    add-int/lit8 v6, v6, -0x1

    .line 1839
    aget-byte v5, v1, v8

    if-ne v6, v3, :cond_2

    move v9, v3

    goto :goto_2

    :cond_2
    move v9, v4

    :goto_2
    xor-int/2addr v5, v9

    int-to-byte v5, v5

    aput-byte v5, v1, v8

    and-int/lit16 v5, v5, 0xff

    .line 1842
    aput-boolean v3, v0, v5

    add-int/lit8 v5, v8, 0x1

    move v10, v8

    move v8, v5

    move v5, v10

    goto :goto_1

    .line 1845
    :cond_3
    iput-boolean v3, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->blockRandomised:Z

    return-void
.end method

.method private sendMTFValues()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 826
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesLen:[[B

    .line 827
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->nInUse:I

    const/4 v2, 0x2

    add-int/2addr v1, v2

    const/4 v3, 0x6

    move v4, v3

    :cond_0
    add-int/lit8 v4, v4, -0x1

    if-ltz v4, :cond_1

    .line 830
    aget-object v5, v0, v4

    move v6, v1

    :goto_0
    add-int/lit8 v6, v6, -0x1

    if-ltz v6, :cond_0

    const/16 v7, 0xf

    .line 832
    aput-byte v7, v5, v6

    goto :goto_0

    .line 838
    :cond_1
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->nMTF:I

    const/16 v4, 0xc8

    if-ge v0, v4, :cond_2

    goto :goto_1

    :cond_2
    const/16 v2, 0x258

    if-ge v0, v2, :cond_3

    const/4 v2, 0x3

    goto :goto_1

    :cond_3
    const/16 v2, 0x4b0

    if-ge v0, v2, :cond_4

    const/4 v2, 0x4

    goto :goto_1

    :cond_4
    const/16 v2, 0x960

    if-ge v0, v2, :cond_5

    const/4 v2, 0x5

    goto :goto_1

    :cond_5
    move v2, v3

    .line 842
    :goto_1
    invoke-direct {p0, v2, v1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->sendMTFValues0(II)V

    .line 847
    invoke-direct {p0, v2, v1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->sendMTFValues1(II)I

    move-result v0

    .line 850
    invoke-direct {p0, v2, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->sendMTFValues2(II)V

    .line 853
    invoke-direct {p0, v2, v1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->sendMTFValues3(II)V

    .line 856
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->sendMTFValues4()V

    .line 859
    invoke-direct {p0, v2, v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->sendMTFValues5(II)V

    .line 862
    invoke-direct {p0, v2, v1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->sendMTFValues6(II)V

    .line 865
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->sendMTFValues7()V

    return-void
.end method

.method private sendMTFValues0(II)V
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "nGroups",
            "alphaSize"
        }
    .end annotation

    .line 870
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesLen:[[B

    .line 871
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget-object v1, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->mtfFreq:[I

    .line 873
    iget v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->nMTF:I

    const/4 v3, 0x0

    move v4, p1

    move v5, v3

    :goto_0
    if-lez v4, :cond_4

    .line 877
    div-int v6, v2, v4

    add-int/lit8 v7, v5, -0x1

    add-int/lit8 v8, p2, -0x1

    move v9, v3

    :goto_1
    if-ge v9, v6, :cond_0

    if-ge v7, v8, :cond_0

    add-int/lit8 v7, v7, 0x1

    .line 882
    aget v10, v1, v7

    add-int/2addr v9, v10

    goto :goto_1

    :cond_0
    if-le v7, v5, :cond_1

    if-eq v4, p1, :cond_1

    const/4 v6, 0x1

    if-eq v4, v6, :cond_1

    sub-int v8, p1, v4

    and-int/2addr v6, v8

    if-eqz v6, :cond_1

    add-int/lit8 v6, v7, -0x1

    .line 887
    aget v7, v1, v7

    sub-int/2addr v9, v7

    move v7, v6

    :cond_1
    add-int/lit8 v6, v4, -0x1

    .line 890
    aget-object v6, v0, v6

    move v8, p2

    :goto_2
    add-int/lit8 v8, v8, -0x1

    if-ltz v8, :cond_3

    if-lt v8, v5, :cond_2

    if-gt v8, v7, :cond_2

    .line 893
    aput-byte v3, v6, v8

    goto :goto_2

    :cond_2
    const/16 v10, 0xf

    .line 896
    aput-byte v10, v6, v8

    goto :goto_2

    :cond_3
    add-int/lit8 v5, v7, 0x1

    sub-int/2addr v2, v9

    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private sendMTFValues1(II)I
    .locals 35
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "nGroups",
            "alphaSize"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 907
    iget-object v2, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    .line 908
    iget-object v3, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesRfreq:[[I

    .line 909
    iget-object v4, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesFave:[I

    .line 910
    iget-object v5, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesCost:[S

    .line 911
    iget-object v6, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sfmap:[C

    .line 912
    iget-object v7, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->selector:[B

    .line 913
    iget-object v2, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesLen:[[B

    const/4 v8, 0x0

    .line 914
    aget-object v9, v2, v8

    const/4 v10, 0x1

    .line 915
    aget-object v11, v2, v10

    const/4 v12, 0x2

    .line 916
    aget-object v13, v2, v12

    const/4 v14, 0x3

    .line 917
    aget-object v15, v2, v14

    move/from16 v16, v8

    const/4 v8, 0x4

    .line 918
    aget-object v17, v2, v8

    const/16 v18, 0x5

    .line 919
    aget-object v19, v2, v18

    move/from16 v20, v10

    .line 920
    iget v10, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->nMTF:I

    move/from16 v21, v12

    move/from16 v12, v16

    move/from16 v22, v12

    :goto_0
    if-ge v12, v8, :cond_c

    move/from16 v22, v1

    :cond_0
    const/16 v23, -0x1

    add-int/lit8 v22, v22, -0x1

    if-ltz v22, :cond_1

    .line 926
    aput v16, v4, v22

    .line 927
    aget-object v24, v3, v22

    move/from16 v25, p2

    :goto_1
    add-int/lit8 v25, v25, -0x1

    if-ltz v25, :cond_0

    .line 929
    aput v16, v24, v25

    goto :goto_1

    :cond_1
    move/from16 v24, v8

    move/from16 v25, v14

    move/from16 v8, v16

    move/from16 v22, v8

    .line 935
    :goto_2
    iget v14, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->nMTF:I

    if-ge v8, v14, :cond_a

    add-int/lit8 v14, v8, 0x31

    move-object/from16 v26, v2

    add-int/lit8 v2, v10, -0x1

    .line 943
    invoke-static {v14, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v14, 0x6

    if-ne v1, v14, :cond_3

    move v14, v8

    move/from16 v27, v16

    move/from16 v28, v27

    move/from16 v29, v28

    move/from16 v30, v29

    move/from16 v31, v30

    move/from16 v32, v31

    :goto_3
    if-gt v14, v2, :cond_2

    .line 956
    aget-char v33, v6, v14

    move-object/from16 v34, v3

    .line 957
    aget-byte v3, v9, v33

    and-int/lit16 v3, v3, 0xff

    add-int v3, v27, v3

    int-to-short v3, v3

    move/from16 v27, v3

    .line 958
    aget-byte v3, v11, v33

    and-int/lit16 v3, v3, 0xff

    add-int v3, v28, v3

    int-to-short v3, v3

    move/from16 v28, v3

    .line 959
    aget-byte v3, v13, v33

    and-int/lit16 v3, v3, 0xff

    add-int v3, v29, v3

    int-to-short v3, v3

    move/from16 v29, v3

    .line 960
    aget-byte v3, v15, v33

    and-int/lit16 v3, v3, 0xff

    add-int v3, v30, v3

    int-to-short v3, v3

    move/from16 v30, v3

    .line 961
    aget-byte v3, v17, v33

    and-int/lit16 v3, v3, 0xff

    add-int v3, v31, v3

    int-to-short v3, v3

    move/from16 v31, v3

    .line 962
    aget-byte v3, v19, v33

    and-int/lit16 v3, v3, 0xff

    add-int v3, v32, v3

    int-to-short v3, v3

    add-int/lit8 v14, v14, 0x1

    move/from16 v32, v3

    move-object/from16 v3, v34

    goto :goto_3

    :cond_2
    move-object/from16 v34, v3

    .line 965
    aput-short v27, v5, v16

    .line 966
    aput-short v28, v5, v20

    .line 967
    aput-short v29, v5, v21

    .line 968
    aput-short v30, v5, v25

    .line 969
    aput-short v31, v5, v24

    .line 970
    aput-short v32, v5, v18

    goto :goto_7

    :cond_3
    move-object/from16 v34, v3

    move v3, v1

    :goto_4
    add-int/lit8 v3, v3, -0x1

    if-ltz v3, :cond_4

    .line 974
    aput-short v16, v5, v3

    goto :goto_4

    :cond_4
    move v3, v8

    :goto_5
    if-gt v3, v2, :cond_6

    .line 978
    aget-char v14, v6, v3

    move/from16 v27, v1

    :goto_6
    add-int/lit8 v27, v27, -0x1

    if-ltz v27, :cond_5

    .line 980
    aget-short v28, v5, v27

    aget-object v29, v26, v27

    move/from16 v30, v3

    aget-byte v3, v29, v14

    and-int/lit16 v3, v3, 0xff

    add-int v3, v28, v3

    int-to-short v3, v3

    aput-short v3, v5, v27

    move/from16 v3, v30

    goto :goto_6

    :cond_5
    move/from16 v30, v3

    add-int/lit8 v3, v30, 0x1

    goto :goto_5

    :cond_6
    :goto_7
    const v3, 0x3b9ac9ff

    move v14, v1

    move-object/from16 v27, v4

    move/from16 v4, v23

    :goto_8
    add-int/lit8 v14, v14, -0x1

    if-ltz v14, :cond_8

    move-object/from16 v28, v5

    .line 991
    aget-short v5, v28, v14

    if-ge v5, v3, :cond_7

    move v3, v5

    move v4, v14

    :cond_7
    move-object/from16 v5, v28

    goto :goto_8

    :cond_8
    move-object/from16 v28, v5

    .line 998
    aget v3, v27, v4

    add-int/lit8 v3, v3, 0x1

    aput v3, v27, v4

    int-to-byte v3, v4

    .line 999
    aput-byte v3, v7, v22

    add-int/lit8 v22, v22, 0x1

    .line 1005
    aget-object v3, v34, v4

    :goto_9
    if-gt v8, v2, :cond_9

    .line 1007
    aget-char v4, v6, v8

    aget v5, v3, v4

    add-int/lit8 v5, v5, 0x1

    aput v5, v3, v4

    add-int/lit8 v8, v8, 0x1

    goto :goto_9

    :cond_9
    add-int/lit8 v8, v2, 0x1

    move-object/from16 v2, v26

    move-object/from16 v4, v27

    move-object/from16 v5, v28

    move-object/from16 v3, v34

    goto/16 :goto_2

    :cond_a
    move-object/from16 v26, v2

    move-object/from16 v34, v3

    move-object/from16 v27, v4

    move-object/from16 v28, v5

    move/from16 v2, v16

    :goto_a
    if-ge v2, v1, :cond_b

    .line 1017
    aget-object v3, v26, v2

    aget-object v4, v34, v2

    iget-object v5, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    const/16 v8, 0x14

    move/from16 v14, p2

    invoke-static {v3, v4, v5, v14, v8}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->hbMakeCodeLengths([B[ILio/airlift/compress/bzip2/CBZip2OutputStream$Data;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_b
    move/from16 v14, p2

    add-int/lit8 v12, v12, 0x1

    move/from16 v8, v24

    move/from16 v14, v25

    move-object/from16 v2, v26

    move-object/from16 v4, v27

    move-object/from16 v5, v28

    move-object/from16 v3, v34

    goto/16 :goto_0

    :cond_c
    return v22
.end method

.method private sendMTFValues2(II)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "nGroups",
            "nSelectors"
        }
    .end annotation

    .line 1028
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    .line 1029
    iget-object v1, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValues2Pos:[B

    :goto_0
    add-int/lit8 p1, p1, -0x1

    if-ltz p1, :cond_0

    int-to-byte v2, p1

    .line 1032
    aput-byte v2, v1, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    move v2, p1

    :goto_1
    if-ge v2, p2, :cond_2

    .line 1036
    iget-object v3, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->selector:[B

    aget-byte v3, v3, v2

    .line 1037
    aget-byte v4, v1, p1

    move v5, p1

    :goto_2
    if-eq v3, v4, :cond_1

    add-int/lit8 v5, v5, 0x1

    .line 1043
    aget-byte v6, v1, v5

    .line 1044
    aput-byte v4, v1, v5

    move v4, v6

    goto :goto_2

    .line 1047
    :cond_1
    aput-byte v4, v1, p1

    .line 1048
    iget-object v3, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->selectorMtf:[B

    int-to-byte v4, v5

    aput-byte v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method private sendMTFValues3(II)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "nGroups",
            "alphaSize"
        }
    .end annotation

    .line 1054
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesCode:[[I

    .line 1055
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget-object v1, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesLen:[[B

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, p1, :cond_3

    .line 1060
    aget-object v4, v1, v3

    const/16 v5, 0x20

    move v6, p2

    move v7, v2

    :cond_0
    :goto_1
    add-int/lit8 v6, v6, -0x1

    if-ltz v6, :cond_2

    .line 1062
    aget-byte v8, v4, v6

    and-int/lit16 v8, v8, 0xff

    if-le v8, v7, :cond_1

    move v7, v8

    :cond_1
    if-ge v8, v5, :cond_0

    move v5, v8

    goto :goto_1

    .line 1074
    :cond_2
    aget-object v4, v0, v3

    aget-object v6, v1, v3

    invoke-static {v4, v6, v5, v7, p2}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->hbAssignCodes([I[BIII)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private sendMTFValues4()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1081
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->inUse:[Z

    .line 1082
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget-object v1, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sentMTFValues4InUse16:[Z

    const/16 v2, 0x10

    move v3, v2

    :cond_0
    :goto_0
    add-int/lit8 v3, v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ltz v3, :cond_2

    .line 1085
    aput-boolean v4, v1, v3

    mul-int/lit8 v4, v3, 0x10

    move v6, v2

    :cond_1
    add-int/lit8 v6, v6, -0x1

    if-ltz v6, :cond_0

    add-int v7, v4, v6

    .line 1088
    aget-boolean v7, v0, v7

    if-eqz v7, :cond_1

    .line 1089
    aput-boolean v5, v1, v3

    goto :goto_0

    :cond_2
    move v3, v4

    :goto_1
    if-ge v3, v2, :cond_3

    .line 1096
    aget-boolean v6, v1, v3

    invoke-direct {p0, v5, v6}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsW(II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1099
    :cond_3
    iget-object v3, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    .line 1100
    iget v6, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsLive:I

    .line 1101
    iget v7, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsBuff:I

    move v8, v4

    :goto_2
    if-ge v8, v2, :cond_7

    .line 1104
    aget-boolean v9, v1, v8

    if-eqz v9, :cond_6

    mul-int/lit8 v9, v8, 0x10

    move v10, v4

    :goto_3
    if-ge v10, v2, :cond_6

    :goto_4
    const/16 v11, 0x8

    if-lt v6, v11, :cond_4

    shr-int/lit8 v11, v7, 0x18

    .line 1109
    invoke-virtual {v3, v11}, Ljava/io/OutputStream;->write(I)V

    shl-int/lit8 v7, v7, 0x8

    add-int/lit8 v6, v6, -0x8

    goto :goto_4

    :cond_4
    add-int v11, v9, v10

    .line 1113
    aget-boolean v11, v0, v11

    if-eqz v11, :cond_5

    rsub-int/lit8 v11, v6, 0x1f

    shl-int v11, v5, v11

    or-int/2addr v7, v11

    :cond_5
    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 1121
    :cond_7
    iput v7, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsBuff:I

    .line 1122
    iput v6, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsLive:I

    return-void
.end method

.method private sendMTFValues5(II)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "nGroups",
            "nSelectors"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x3

    .line 1128
    invoke-direct {p0, v0, p1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsW(II)V

    const/16 p1, 0xf

    .line 1129
    invoke-direct {p0, p1, p2}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsW(II)V

    .line 1131
    iget-object p1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    .line 1132
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->selectorMtf:[B

    .line 1134
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsLive:I

    .line 1135
    iget v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsBuff:I

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, p2, :cond_3

    .line 1138
    aget-byte v5, v0, v4

    and-int/lit16 v5, v5, 0xff

    move v6, v3

    :goto_1
    const/16 v7, 0x8

    if-ge v6, v5, :cond_1

    :goto_2
    if-lt v1, v7, :cond_0

    shr-int/lit8 v8, v2, 0x18

    .line 1141
    invoke-virtual {p1, v8}, Ljava/io/OutputStream;->write(I)V

    shl-int/lit8 v2, v2, 0x8

    add-int/lit8 v1, v1, -0x8

    goto :goto_2

    :cond_0
    rsub-int/lit8 v7, v1, 0x1f

    const/4 v8, 0x1

    shl-int v7, v8, v7

    or-int/2addr v2, v7

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    :goto_3
    if-lt v1, v7, :cond_2

    shr-int/lit8 v5, v2, 0x18

    .line 1151
    invoke-virtual {p1, v5}, Ljava/io/OutputStream;->write(I)V

    shl-int/lit8 v2, v2, 0x8

    add-int/lit8 v1, v1, -0x8

    goto :goto_3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1159
    :cond_3
    iput v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsBuff:I

    .line 1160
    iput v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsLive:I

    return-void
.end method

.method private sendMTFValues6(II)V
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "nGroups",
            "alphaSize"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1166
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesLen:[[B

    .line 1167
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    .line 1169
    iget v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsLive:I

    .line 1170
    iget v3, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsBuff:I

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, p1, :cond_7

    .line 1173
    aget-object v6, v0, v5

    .line 1174
    aget-byte v7, v6, v4

    and-int/lit16 v7, v7, 0xff

    :goto_1
    const/16 v8, 0x8

    if-lt v2, v8, :cond_0

    shr-int/lit8 v8, v3, 0x18

    .line 1178
    invoke-virtual {v1, v8}, Ljava/io/OutputStream;->write(I)V

    shl-int/lit8 v3, v3, 0x8

    add-int/lit8 v2, v2, -0x8

    goto :goto_1

    :cond_0
    rsub-int/lit8 v9, v2, 0x1b

    shl-int v9, v7, v9

    or-int/2addr v3, v9

    add-int/lit8 v2, v2, 0x5

    move v9, v4

    :goto_2
    if-ge v9, p2, :cond_6

    .line 1186
    aget-byte v10, v6, v9

    and-int/lit16 v10, v10, 0xff

    :goto_3
    if-ge v7, v10, :cond_2

    :goto_4
    if-lt v2, v8, :cond_1

    shr-int/lit8 v11, v3, 0x18

    .line 1190
    invoke-virtual {v1, v11}, Ljava/io/OutputStream;->write(I)V

    shl-int/lit8 v3, v3, 0x8

    add-int/lit8 v2, v2, -0x8

    goto :goto_4

    :cond_1
    rsub-int/lit8 v11, v2, 0x1e

    const/4 v12, 0x2

    shl-int v11, v12, v11

    or-int/2addr v3, v11

    add-int/lit8 v2, v2, 0x2

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_2
    :goto_5
    if-le v7, v10, :cond_4

    :goto_6
    if-lt v2, v8, :cond_3

    shr-int/lit8 v11, v3, 0x18

    .line 1203
    invoke-virtual {v1, v11}, Ljava/io/OutputStream;->write(I)V

    shl-int/lit8 v3, v3, 0x8

    add-int/lit8 v2, v2, -0x8

    goto :goto_6

    :cond_3
    const/4 v11, 0x3

    rsub-int/lit8 v12, v2, 0x1e

    shl-int/2addr v11, v12

    or-int/2addr v3, v11

    add-int/lit8 v2, v2, 0x2

    add-int/lit8 v7, v7, -0x1

    goto :goto_5

    :cond_4
    :goto_7
    if-lt v2, v8, :cond_5

    shr-int/lit8 v10, v3, 0x18

    .line 1215
    invoke-virtual {v1, v10}, Ljava/io/OutputStream;->write(I)V

    shl-int/lit8 v3, v3, 0x8

    add-int/lit8 v2, v2, -0x8

    goto :goto_7

    :cond_5
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1224
    :cond_7
    iput v3, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsBuff:I

    .line 1225
    iput v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsLive:I

    return-void
.end method

.method private sendMTFValues7()V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1231
    iget-object v1, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    .line 1232
    iget-object v2, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesLen:[[B

    .line 1233
    iget-object v3, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesCode:[[I

    .line 1234
    iget-object v4, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    .line 1235
    iget-object v5, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->selector:[B

    .line 1236
    iget-object v1, v1, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sfmap:[C

    .line 1237
    iget v6, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->nMTF:I

    .line 1241
    iget v7, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsLive:I

    .line 1242
    iget v8, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsBuff:I

    const/4 v9, 0x0

    move v10, v9

    :goto_0
    if-ge v9, v6, :cond_2

    add-int/lit8 v11, v9, 0x31

    add-int/lit8 v12, v6, -0x1

    .line 1245
    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 1246
    aget-byte v12, v5, v10

    and-int/lit16 v12, v12, 0xff

    .line 1247
    aget-object v13, v3, v12

    .line 1248
    aget-object v12, v2, v12

    :goto_1
    if-gt v9, v11, :cond_1

    .line 1251
    aget-char v14, v1, v9

    :goto_2
    const/16 v15, 0x8

    if-lt v7, v15, :cond_0

    shr-int/lit8 v15, v8, 0x18

    .line 1256
    invoke-virtual {v4, v15}, Ljava/io/OutputStream;->write(I)V

    shl-int/lit8 v8, v8, 0x8

    add-int/lit8 v7, v7, -0x8

    goto :goto_2

    .line 1260
    :cond_0
    aget-byte v15, v12, v14

    and-int/lit16 v15, v15, 0xff

    .line 1261
    aget v14, v13, v14

    rsub-int/lit8 v16, v7, 0x20

    sub-int v16, v16, v15

    shl-int v14, v14, v16

    or-int/2addr v8, v14

    add-int/2addr v7, v15

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v9, v11, 0x1

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 1271
    :cond_2
    iput v8, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsBuff:I

    .line 1272
    iput v7, v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->bsLive:I

    return-void
.end method

.method private static vswap([IIII)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "fmap",
            "p1",
            "p2",
            "n"
        }
    .end annotation

    add-int/2addr p3, p1

    :goto_0
    if-ge p1, p3, :cond_0

    .line 1506
    aget v0, p0, p1

    add-int/lit8 v1, p1, 0x1

    .line 1507
    aget v2, p0, p2

    aput v2, p0, p1

    add-int/lit8 p1, p2, 0x1

    .line 1508
    aput v0, p0, p2

    move p2, p1

    move p1, v1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private write0(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "b"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 743
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->currentChar:I

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eq v0, v2, :cond_2

    and-int/lit16 p1, p1, 0xff

    if-ne v0, p1, :cond_1

    .line 746
    iget p1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->runLength:I

    add-int/2addr p1, v1

    iput p1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->runLength:I

    const/16 v0, 0xfe

    if-le p1, v0, :cond_0

    .line 747
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->writeRun()V

    .line 748
    iput v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->currentChar:I

    const/4 p1, 0x0

    .line 749
    iput p1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->runLength:I

    :cond_0
    return-void

    .line 754
    :cond_1
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->writeRun()V

    .line 755
    iput v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->runLength:I

    .line 756
    iput p1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->currentChar:I

    return-void

    :cond_2
    and-int/lit16 p1, p1, 0xff

    .line 760
    iput p1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->currentChar:I

    .line 761
    iget p1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->runLength:I

    add-int/2addr p1, v1

    iput p1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->runLength:I

    return-void
.end method

.method private writeRun()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 503
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->last:I

    .line 505
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->allowableBlockSize:I

    if-ge v0, v1, :cond_3

    .line 506
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->currentChar:I

    .line 507
    iget-object v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    .line 508
    iget-object v3, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->inUse:[Z

    const/4 v4, 0x1

    aput-boolean v4, v3, v1

    int-to-byte v3, v1

    .line 511
    iget v5, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->runLength:I

    .line 512
    iget-object v6, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->crc32:Lio/airlift/compress/bzip2/Crc32;

    invoke-virtual {v6, v1, v5}, Lio/airlift/compress/bzip2/Crc32;->updateCRC(II)V

    if-eq v5, v4, :cond_2

    const/4 v1, 0x3

    const/4 v6, 0x2

    if-eq v5, v6, :cond_1

    if-eq v5, v1, :cond_0

    add-int/lit8 v5, v5, -0x4

    .line 537
    iget-object v1, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->inUse:[Z

    aput-boolean v4, v1, v5

    .line 538
    iget-object v1, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->block:[B

    add-int/lit8 v2, v0, 0x2

    .line 539
    aput-byte v3, v1, v2

    add-int/lit8 v2, v0, 0x3

    .line 540
    aput-byte v3, v1, v2

    add-int/lit8 v2, v0, 0x4

    .line 541
    aput-byte v3, v1, v2

    add-int/lit8 v2, v0, 0x5

    .line 542
    aput-byte v3, v1, v2

    add-int/lit8 v0, v0, 0x6

    int-to-byte v3, v5

    .line 543
    aput-byte v3, v1, v0

    .line 544
    iput v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->last:I

    return-void

    .line 527
    :cond_0
    iget-object v1, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->block:[B

    add-int/lit8 v2, v0, 0x2

    .line 528
    aput-byte v3, v1, v2

    add-int/lit8 v2, v0, 0x3

    .line 529
    aput-byte v3, v1, v2

    add-int/lit8 v0, v0, 0x4

    .line 530
    aput-byte v3, v1, v0

    .line 531
    iput v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->last:I

    return-void

    .line 521
    :cond_1
    iget-object v4, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->block:[B

    add-int/lit8 v5, v0, 0x2

    aput-byte v3, v4, v5

    .line 522
    iget-object v2, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->block:[B

    add-int/2addr v0, v1

    aput-byte v3, v2, v0

    .line 523
    iput v5, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->last:I

    return-void

    .line 516
    :cond_2
    iget-object v1, v2, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->block:[B

    add-int/lit8 v2, v0, 0x2

    aput-byte v3, v1, v2

    add-int/2addr v0, v4

    .line 517
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->last:I

    return-void

    .line 550
    :cond_3
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->endBlock()V

    .line 551
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->initBlock()V

    .line 552
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->writeRun()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 590
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    if-nez v0, :cond_0

    return-void

    .line 593
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->finish()V

    .line 594
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    .line 598
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 599
    throw v0

    :catchall_0
    move-exception v1

    .line 598
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 599
    throw v1
.end method

.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 563
    invoke-virtual {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->finish()V

    .line 564
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public finish()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 570
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 572
    :try_start_0
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->runLength:I

    if-lez v1, :cond_0

    .line 573
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->writeRun()V

    :cond_0
    const/4 v1, -0x1

    .line 575
    iput v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->currentChar:I

    .line 576
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->endBlock()V

    .line 577
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->endCompression()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 580
    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    .line 581
    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    return-void

    :catchall_0
    move-exception v1

    .line 580
    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    .line 581
    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->data:Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;

    .line 582
    throw v1

    :cond_1
    return-void
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 607
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    if-eqz v0, :cond_0

    .line 609
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    :cond_0
    return-void
.end method

.method public write(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "b"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 492
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    if-eqz v0, :cond_0

    .line 493
    invoke-direct {p0, p1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->write0(I)V

    return-void

    .line 496
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public write([BII)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0,
            0x10
        }
        names = {
            "buf",
            "offs",
            "len"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 721
    const-string v0, ") < 0."

    const-string v1, "offs("

    if-ltz p2, :cond_4

    if-ltz p3, :cond_3

    add-int v0, p2, p3

    .line 727
    array-length v2, p1

    if-gt v0, v2, :cond_2

    .line 731
    iget-object p3, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream;->out:Ljava/io/OutputStream;

    if-eqz p3, :cond_1

    :goto_0
    if-ge p2, v0, :cond_0

    add-int/lit8 p3, p2, 0x1

    .line 736
    aget-byte p2, p1, p2

    invoke-direct {p0, p2}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->write0(I)V

    move p2, p3

    goto :goto_0

    :cond_0
    return-void

    .line 732
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "stream closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 728
    :cond_2
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, ") + len("

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ") > buf.length("

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    array-length p1, p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 725
    :cond_3
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "len("

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 722
    :cond_4
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
