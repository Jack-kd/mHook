.class Lio/airlift/compress/bzip2/CBZip2InputStream;
.super Ljava/io/InputStream;
.source "CBZip2InputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;,
        Lio/airlift/compress/bzip2/CBZip2InputStream$Data;
    }
.end annotation


# static fields
.field private static final BLOCK_DELIMITER:J = 0x314159265359L

.field private static final DELIMITER_BIT_LENGTH:I = 0x30

.field public static final END_OF_BLOCK:I = -0x2

.field private static final END_OF_STREAM:I = -0x1

.field private static final MAX_CODE_LEN:I = 0x17

.field private static final R_NUMS:[I


# instance fields
.field private final array:[B

.field private blockRandomised:Z

.field private blockSize100k:I

.field private bsBuff:J

.field private bsLive:J

.field private bytesReadFromCompressedStream:J

.field private computedCombinedCRC:I

.field private final crc32:Lio/airlift/compress/bzip2/Crc32;

.field private currentChar:I

.field private currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

.field private data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

.field private in:Ljava/io/BufferedInputStream;

.field private initialized:Z

.field private last:I

.field private nInUse:I

.field private origPtr:I

.field private reportedBytesReadFromCompressedStream:J

.field private skipResult:Z

.field private storedBlockCRC:I

.field private storedCombinedCRC:I

.field private suCh2:I

.field private suChPrev:I

.field private suCount:I

.field private suI2:I

.field private suJ2:I

.field private suRNToGo:I

.field private suRTPos:I

.field private suTPos:I

.field private suZ:C


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x200

    .line 1224
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream;->R_NUMS:[I

    return-void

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
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "in"
        }
    .end annotation

    .line 177
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x1

    .line 98
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->array:[B

    .line 120
    new-instance v0, Lio/airlift/compress/bzip2/Crc32;

    invoke-direct {v0}, Lio/airlift/compress/bzip2/Crc32;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->crc32:Lio/airlift/compress/bzip2/Crc32;

    const/4 v0, -0x1

    .line 126
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentChar:I

    .line 136
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->START_BLOCK_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    const/16 v0, 0x9

    .line 179
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->blockSize100k:I

    .line 180
    new-instance v0, Ljava/io/BufferedInputStream;

    const/16 v1, 0x2400

    invoke-direct {v0, p1, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->in:Ljava/io/BufferedInputStream;

    return-void
.end method

.method private bsGetBit()Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 569
    iget-wide v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsLive:J

    .line 570
    iget-wide v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsBuff:J

    const-wide/16 v4, 0x1

    cmp-long v6, v0, v4

    if-gez v6, :cond_1

    .line 573
    iget-object v6, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->in:Ljava/io/BufferedInputStream;

    invoke-direct {p0, v6}, Lio/airlift/compress/bzip2/CBZip2InputStream;->readAByte(Ljava/io/InputStream;)I

    move-result v6

    if-ltz v6, :cond_0

    const/16 v7, 0x8

    shl-long/2addr v2, v7

    int-to-long v6, v6

    or-long/2addr v2, v6

    const-wide/16 v6, 0x8

    add-long/2addr v0, v6

    .line 581
    iput-wide v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsBuff:J

    goto :goto_0

    .line 576
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "unexpected end of stream"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    sub-long/2addr v0, v4

    .line 584
    iput-wide v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsLive:J

    long-to-int v0, v0

    shr-long v0, v2, v0

    and-long/2addr v0, v4

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private bsGetInt()I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x8

    .line 597
    invoke-direct {p0, v0, v1}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsR(J)J

    move-result-wide v2

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    invoke-direct {p0, v0, v1}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsR(J)J

    move-result-wide v5

    or-long/2addr v2, v5

    shl-long/2addr v2, v4

    invoke-direct {p0, v0, v1}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsR(J)J

    move-result-wide v5

    or-long/2addr v2, v5

    shl-long/2addr v2, v4

    invoke-direct {p0, v0, v1}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsR(J)J

    move-result-wide v0

    or-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method private bsGetUByte()C
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x8

    .line 591
    invoke-direct {p0, v0, v1}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsR(J)J

    move-result-wide v0

    long-to-int v0, v0

    int-to-char v0, v0

    return v0
.end method

.method private bsR(J)J
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "n"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 543
    iget-wide v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsLive:J

    .line 544
    iget-wide v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsBuff:J

    cmp-long v4, v0, p1

    if-gez v4, :cond_2

    .line 547
    iget-object v4, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->in:Ljava/io/BufferedInputStream;

    .line 549
    :cond_0
    invoke-direct {p0, v4}, Lio/airlift/compress/bzip2/CBZip2InputStream;->readAByte(Ljava/io/InputStream;)I

    move-result v5

    if-ltz v5, :cond_1

    const/16 v6, 0x8

    shl-long/2addr v2, v6

    int-to-long v5, v5

    or-long/2addr v2, v5

    const-wide/16 v5, 0x8

    add-long/2addr v0, v5

    cmp-long v5, v0, p1

    if-ltz v5, :cond_0

    .line 559
    iput-wide v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsBuff:J

    goto :goto_0

    .line 552
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "unexpected end of stream"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    sub-long/2addr v0, p1

    .line 562
    iput-wide v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsLive:J

    long-to-int v0, v0

    shr-long v0, v2, v0

    long-to-int p1, p1

    const-wide/16 v2, 0x1

    shl-long p1, v2, p1

    sub-long/2addr p1, v2

    and-long/2addr p1, v0

    return-wide p1
.end method

.method private changeStateToProcessABlock()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 300
    iget-boolean v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->skipResult:Z

    if-eqz v0, :cond_0

    .line 301
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->initBlock()V

    .line 302
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupBlock()V

    return-void

    .line 305
    :cond_0
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->EOF:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    return-void
.end method

.method private complete()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 513
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsGetInt()I

    move-result v0

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->storedCombinedCRC:I

    .line 514
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->EOF:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    const/4 v0, 0x0

    .line 515
    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    .line 517
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->storedCombinedCRC:I

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->computedCombinedCRC:I

    if-ne v0, v1, :cond_0

    return-void

    .line 518
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "crc error"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private createHuffmanDecodingTables(II)V
    .locals 18
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "alphaSize",
            "nGroups"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 731
    iget-object v1, v0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    .line 732
    iget-object v2, v1, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->tempCharArray2D:[[C

    .line 733
    iget-object v3, v1, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->minLens:[I

    .line 734
    iget-object v4, v1, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->limit:[[I

    .line 735
    iget-object v5, v1, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->base:[[I

    .line 736
    iget-object v1, v1, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->perm:[[I

    const/4 v6, 0x0

    move/from16 v7, p2

    move v8, v6

    :goto_0
    if-ge v8, v7, :cond_3

    .line 741
    aget-object v9, v2, v8

    const/16 v10, 0x20

    move v11, v6

    move v15, v10

    move/from16 v10, p1

    :cond_0
    :goto_1
    add-int/lit8 v10, v10, -0x1

    if-ltz v10, :cond_2

    .line 743
    aget-char v12, v9, v10

    if-le v12, v11, :cond_1

    move v11, v12

    :cond_1
    if-ge v12, v15, :cond_0

    move v15, v12

    goto :goto_1

    .line 751
    :cond_2
    aget-object v9, v4, v8

    aget-object v12, v5, v8

    aget-object v13, v1, v8

    aget-object v14, v2, v8

    move/from16 v17, p1

    move/from16 v16, v11

    move-object v11, v9

    invoke-static/range {v11 .. v17}, Lio/airlift/compress/bzip2/CBZip2InputStream;->hbCreateDecodeTables([I[I[I[CIII)V

    .line 753
    aput v15, v3, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private endBlock()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 492
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->crc32:Lio/airlift/compress/bzip2/Crc32;

    invoke-virtual {v0}, Lio/airlift/compress/bzip2/Crc32;->getFinalCRC()I

    move-result v0

    .line 495
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->storedBlockCRC:I

    if-ne v1, v0, :cond_0

    .line 505
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->computedCombinedCRC:I

    shl-int/lit8 v2, v1, 0x1

    ushr-int/lit8 v1, v1, 0x1f

    or-int/2addr v1, v2

    xor-int/2addr v0, v1

    .line 507
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->computedCombinedCRC:I

    return-void

    .line 498
    :cond_0
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->storedCombinedCRC:I

    shl-int/lit8 v2, v0, 0x1

    ushr-int/lit8 v0, v0, 0x1f

    or-int/2addr v0, v2

    xor-int/2addr v0, v1

    .line 500
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->computedCombinedCRC:I

    .line 502
    new-instance v0, Ljava/io/IOException;

    const-string v1, "crc error"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getAndMoveToFrontDecode()V
    .locals 37
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    const-wide/16 v1, 0x18

    .line 760
    invoke-direct {v0, v1, v2}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsR(J)J

    move-result-wide v1

    long-to-int v1, v1

    iput v1, v0, Lio/airlift/compress/bzip2/CBZip2InputStream;->origPtr:I

    .line 761
    invoke-direct {v0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->recvDecodingTables()V

    .line 763
    iget-object v1, v0, Lio/airlift/compress/bzip2/CBZip2InputStream;->in:Ljava/io/BufferedInputStream;

    .line 764
    iget-object v2, v0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    .line 765
    iget-object v3, v2, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->ll8:[B

    .line 766
    iget-object v4, v2, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->unzftab:[I

    .line 767
    iget-object v5, v2, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->selector:[B

    .line 768
    iget-object v6, v2, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->seqToUnseq:[B

    .line 769
    iget-object v7, v2, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->getAndMoveToFrontDecodeYy:[C

    .line 770
    iget-object v8, v2, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->minLens:[I

    .line 771
    iget-object v9, v2, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->limit:[[I

    .line 772
    iget-object v10, v2, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->base:[[I

    .line 773
    iget-object v2, v2, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->perm:[[I

    .line 774
    iget v11, v0, Lio/airlift/compress/bzip2/CBZip2InputStream;->blockSize100k:I

    const v12, 0x186a0

    mul-int/2addr v11, v12

    const/16 v12, 0x100

    :goto_0
    const/4 v13, -0x1

    add-int/2addr v12, v13

    const/4 v14, 0x0

    if-ltz v12, :cond_0

    int-to-char v13, v12

    .line 782
    aput-char v13, v7, v12

    .line 783
    aput v14, v4, v12

    goto :goto_0

    .line 788
    :cond_0
    iget v12, v0, Lio/airlift/compress/bzip2/CBZip2InputStream;->nInUse:I

    const/4 v15, 0x1

    add-int/2addr v12, v15

    .line 789
    invoke-direct {v0, v14}, Lio/airlift/compress/bzip2/CBZip2InputStream;->getAndMoveToFrontDecode0(I)I

    move-result v16

    move/from16 v17, v14

    .line 790
    iget-wide v13, v0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsBuff:J

    long-to-int v13, v13

    move-object/from16 v18, v2

    move-object v14, v3

    .line 791
    iget-wide v2, v0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsLive:J

    long-to-int v2, v2

    .line 793
    aget-byte v3, v5, v17

    and-int/lit16 v3, v3, 0xff

    .line 794
    aget-object v19, v10, v3

    .line 795
    aget-object v20, v9, v3

    .line 796
    aget-object v21, v18, v3

    .line 797
    aget v3, v8, v3

    const/16 v22, 0x31

    move/from16 v23, v3

    move/from16 v15, v16

    move/from16 v24, v17

    move/from16 v25, v22

    const/4 v3, -0x1

    :goto_1
    if-eq v15, v12, :cond_16

    move-object/from16 v26, v4

    .line 800
    const-string v4, "block overrun"

    move-object/from16 v27, v5

    const-string v5, "unexpected end of stream"

    move-object/from16 v28, v6

    if-eqz v15, :cond_b

    const/4 v6, 0x1

    if-ne v15, v6, :cond_1

    goto/16 :goto_7

    :cond_1
    add-int/lit8 v3, v3, 0x1

    if-ge v3, v11, :cond_a

    add-int/lit8 v4, v15, -0x1

    .line 876
    aget-char v6, v7, v4

    move/from16 v29, v3

    .line 877
    aget-byte v3, v28, v6

    move/from16 v30, v6

    and-int/lit16 v6, v3, 0xff

    aget v31, v26, v6

    const/16 v16, 0x1

    add-int/lit8 v31, v31, 0x1

    aput v31, v26, v6

    .line 878
    aput-byte v3, v14, v29

    const/16 v3, 0x10

    if-gt v15, v3, :cond_3

    :goto_2
    if-lez v4, :cond_2

    add-int/lit8 v3, v4, -0x1

    .line 887
    aget-char v6, v7, v3

    aput-char v6, v7, v4

    move v4, v3

    goto :goto_2

    :cond_2
    move/from16 v3, v17

    goto :goto_3

    :cond_3
    move/from16 v3, v17

    const/4 v6, 0x1

    .line 892
    invoke-static {v7, v3, v7, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 895
    :goto_3
    aput-char v30, v7, v3

    if-nez v25, :cond_4

    add-int/lit8 v24, v24, 0x1

    .line 899
    aget-byte v3, v27, v24

    and-int/lit16 v3, v3, 0xff

    .line 900
    aget-object v4, v10, v3

    .line 901
    aget-object v6, v9, v3

    .line 902
    aget-object v15, v18, v3

    .line 903
    aget v3, v8, v3

    move-object/from16 v19, v4

    move-object/from16 v20, v6

    move-object/from16 v21, v15

    move/from16 v25, v22

    goto :goto_4

    :cond_4
    add-int/lit8 v25, v25, -0x1

    move/from16 v3, v23

    :goto_4
    if-ge v2, v3, :cond_6

    .line 912
    invoke-direct {v0, v1}, Lio/airlift/compress/bzip2/CBZip2InputStream;->readAByte(Ljava/io/InputStream;)I

    move-result v4

    if-ltz v4, :cond_5

    shl-int/lit8 v6, v13, 0x8

    or-int v13, v6, v4

    add-int/lit8 v2, v2, 0x8

    goto :goto_4

    .line 918
    :cond_5
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_6
    sub-int/2addr v2, v3

    shr-int v4, v13, v2

    const/4 v6, 0x1

    shl-int v15, v6, v3

    sub-int/2addr v15, v6

    and-int/2addr v4, v15

    move v15, v3

    .line 925
    :goto_5
    aget v6, v20, v15

    if-le v4, v6, :cond_9

    add-int/lit8 v15, v15, 0x1

    :goto_6
    const/4 v6, 0x1

    if-ge v2, v6, :cond_8

    .line 928
    invoke-direct {v0, v1}, Lio/airlift/compress/bzip2/CBZip2InputStream;->readAByte(Ljava/io/InputStream;)I

    move-result v6

    if-ltz v6, :cond_7

    shl-int/lit8 v13, v13, 0x8

    or-int/2addr v13, v6

    add-int/lit8 v2, v2, 0x8

    goto :goto_6

    .line 934
    :cond_7
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_8
    add-int/lit8 v2, v2, -0x1

    shl-int/lit8 v4, v4, 0x1

    shr-int v6, v13, v2

    const/16 v16, 0x1

    and-int/lit8 v6, v6, 0x1

    or-int/2addr v4, v6

    goto :goto_5

    .line 940
    :cond_9
    aget v5, v19, v15

    sub-int/2addr v4, v5

    aget v15, v21, v4

    move/from16 v23, v3

    move-object/from16 v4, v26

    move-object/from16 v5, v27

    move-object/from16 v6, v28

    move/from16 v3, v29

    const/16 v17, 0x0

    goto/16 :goto_1

    .line 873
    :cond_a
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_b
    :goto_7
    const/4 v6, 0x1

    const/16 v29, -0x1

    :goto_8
    if-nez v15, :cond_c

    add-int v29, v29, v6

    move/from16 v30, v2

    goto :goto_9

    :cond_c
    move/from16 v30, v2

    const/4 v2, 0x1

    if-ne v15, v2, :cond_13

    shl-int/lit8 v2, v6, 0x1

    add-int v29, v29, v2

    :goto_9
    if-nez v25, :cond_d

    add-int/lit8 v24, v24, 0x1

    .line 816
    aget-byte v2, v27, v24

    and-int/lit16 v2, v2, 0xff

    .line 817
    aget-object v19, v10, v2

    .line 818
    aget-object v20, v9, v2

    .line 819
    aget-object v21, v18, v2

    .line 820
    aget v23, v8, v2

    move/from16 v25, v22

    goto :goto_a

    :cond_d
    add-int/lit8 v25, v25, -0x1

    :goto_a
    move/from16 v2, v23

    move v15, v13

    move/from16 v13, v30

    :goto_b
    if-ge v13, v2, :cond_f

    .line 829
    invoke-direct {v0, v1}, Lio/airlift/compress/bzip2/CBZip2InputStream;->readAByte(Ljava/io/InputStream;)I

    move-result v23

    if-ltz v23, :cond_e

    shl-int/lit8 v15, v15, 0x8

    or-int v15, v15, v23

    add-int/lit8 v13, v13, 0x8

    goto :goto_b

    .line 835
    :cond_e
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_f
    sub-int/2addr v13, v2

    move/from16 v23, v2

    shr-int v2, v15, v13

    move/from16 v32, v6

    move-object/from16 v31, v7

    int-to-long v6, v2

    const-wide/16 v33, 0x1

    shl-long v35, v33, v23

    sub-long v35, v35, v33

    and-long v6, v6, v35

    move/from16 v30, v13

    move v13, v15

    move/from16 v15, v23

    .line 841
    :goto_c
    aget v2, v20, v15

    move-wide/from16 v33, v6

    int-to-long v6, v2

    cmp-long v2, v33, v6

    if-lez v2, :cond_12

    add-int/lit8 v15, v15, 0x1

    move/from16 v2, v30

    :goto_d
    const/4 v6, 0x1

    if-ge v2, v6, :cond_11

    .line 844
    invoke-direct {v0, v1}, Lio/airlift/compress/bzip2/CBZip2InputStream;->readAByte(Ljava/io/InputStream;)I

    move-result v6

    if-ltz v6, :cond_10

    shl-int/lit8 v7, v13, 0x8

    or-int v13, v7, v6

    add-int/lit8 v2, v2, 0x8

    goto :goto_d

    .line 850
    :cond_10
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_11
    add-int/lit8 v30, v2, -0x1

    const/16 v16, 0x1

    shl-long v6, v33, v16

    shr-int v2, v13, v30

    and-int/lit8 v2, v2, 0x1

    move-object/from16 v35, v1

    int-to-long v1, v2

    or-long/2addr v6, v1

    move-object/from16 v1, v35

    goto :goto_c

    :cond_12
    move-object/from16 v35, v1

    const/16 v16, 0x1

    .line 857
    aget v1, v19, v15

    int-to-long v1, v1

    sub-long v6, v33, v1

    long-to-int v1, v6

    aget v15, v21, v1

    shl-int/lit8 v6, v32, 0x1

    move/from16 v2, v30

    move-object/from16 v7, v31

    move-object/from16 v1, v35

    goto/16 :goto_8

    :cond_13
    move-object/from16 v35, v1

    move/from16 v16, v2

    move-object/from16 v31, v7

    const/16 v17, 0x0

    .line 860
    aget-char v1, v31, v17

    aget-byte v1, v28, v1

    and-int/lit16 v2, v1, 0xff

    .line 861
    aget v5, v26, v2

    add-int/lit8 v6, v29, 0x1

    add-int/2addr v5, v6

    aput v5, v26, v2

    :goto_e
    add-int/lit8 v2, v29, -0x1

    if-ltz v29, :cond_14

    add-int/lit8 v3, v3, 0x1

    .line 864
    aput-byte v1, v14, v3

    move/from16 v29, v2

    goto :goto_e

    :cond_14
    if-ge v3, v11, :cond_15

    move-object/from16 v4, v26

    move-object/from16 v5, v27

    move-object/from16 v6, v28

    move/from16 v2, v30

    move-object/from16 v7, v31

    move-object/from16 v1, v35

    goto/16 :goto_1

    .line 868
    :cond_15
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 944
    :cond_16
    iput v3, v0, Lio/airlift/compress/bzip2/CBZip2InputStream;->last:I

    int-to-long v1, v2

    .line 945
    iput-wide v1, v0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsLive:J

    int-to-long v1, v13

    .line 946
    iput-wide v1, v0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsBuff:J

    return-void
.end method

.method private getAndMoveToFrontDecode0(I)I
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "groupNo"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 952
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->in:Ljava/io/BufferedInputStream;

    .line 953
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    .line 954
    iget-object v2, v1, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->selector:[B

    aget-byte p1, v2, p1

    and-int/lit16 p1, p1, 0xff

    .line 955
    iget-object v2, v1, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->limit:[[I

    aget-object v2, v2, p1

    .line 956
    iget-object v3, v1, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->minLens:[I

    aget v3, v3, p1

    int-to-long v4, v3

    .line 957
    invoke-direct {p0, v4, v5}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsR(J)J

    move-result-wide v4

    long-to-int v4, v4

    .line 958
    iget-wide v5, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsLive:J

    long-to-int v5, v5

    .line 959
    iget-wide v6, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsBuff:J

    long-to-int v6, v6

    .line 961
    :goto_0
    aget v7, v2, v3

    if-le v4, v7, :cond_2

    add-int/lit8 v3, v3, 0x1

    :goto_1
    const/4 v7, 0x1

    if-ge v5, v7, :cond_1

    .line 964
    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->readAByte(Ljava/io/InputStream;)I

    move-result v7

    if-ltz v7, :cond_0

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v6, v7

    add-int/lit8 v5, v5, 0x8

    goto :goto_1

    .line 971
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "unexpected end of stream"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    add-int/lit8 v5, v5, -0x1

    shl-int/lit8 v4, v4, 0x1

    shr-int v8, v6, v5

    and-int/2addr v7, v8

    or-int/2addr v4, v7

    goto :goto_0

    :cond_2
    int-to-long v7, v5

    .line 978
    iput-wide v7, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsLive:J

    int-to-long v5, v6

    .line 979
    iput-wide v5, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsBuff:J

    .line 981
    iget-object v0, v1, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->perm:[[I

    aget-object v0, v0, p1

    iget-object v1, v1, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->base:[[I

    aget-object p1, v1, p1

    aget p1, p1, v3

    sub-int/2addr v4, p1

    aget p1, v0, v4

    return p1
.end method

.method private static hbCreateDecodeTables([I[I[I[CIII)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "limit",
            "base",
            "perm",
            "length",
            "minLen",
            "maxLen",
            "alphaSize"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, p4

    move v2, v0

    :goto_0
    if-gt v1, p5, :cond_2

    move v3, v0

    :goto_1
    if-ge v3, p6, :cond_1

    .line 609
    aget-char v4, p3, v3

    if-ne v4, v1, :cond_0

    add-int/lit8 v4, v2, 0x1

    .line 610
    aput v3, p2, v2

    move v2, v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/16 p2, 0x17

    move v1, p2

    :goto_2
    add-int/lit8 v1, v1, -0x1

    if-lez v1, :cond_3

    .line 616
    aput v0, p1, v1

    .line 617
    aput v0, p0, v1

    goto :goto_2

    :cond_3
    move v1, v0

    :goto_3
    const/4 v2, 0x1

    if-ge v1, p6, :cond_4

    .line 621
    aget-char v3, p3, v1

    add-int/2addr v3, v2

    aget v4, p1, v3

    add-int/2addr v4, v2

    aput v4, p1, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 624
    :cond_4
    aget p3, p1, v0

    move p6, v2

    :goto_4
    if-ge p6, p2, :cond_5

    .line 625
    aget v1, p1, p6

    add-int/2addr p3, v1

    .line 626
    aput p3, p1, p6

    add-int/lit8 p6, p6, 0x1

    goto :goto_4

    .line 629
    :cond_5
    aget p2, p1, p4

    move p3, p4

    :goto_5
    if-gt p3, p5, :cond_6

    add-int/lit8 p6, p3, 0x1

    .line 630
    aget v1, p1, p6

    sub-int p2, v1, p2

    add-int/2addr v0, p2

    add-int/lit8 p2, v0, -0x1

    .line 633
    aput p2, p0, p3

    shl-int/2addr v0, v2

    move p3, p6

    move p2, v1

    goto :goto_5

    :cond_6
    add-int/2addr p4, v2

    :goto_6
    if-gt p4, p5, :cond_7

    add-int/lit8 p2, p4, -0x1

    .line 638
    aget p2, p0, p2

    add-int/2addr p2, v2

    shl-int/2addr p2, v2

    aget p3, p1, p4

    sub-int/2addr p2, p3

    aput p2, p1, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_6

    :cond_7
    return-void
.end method

.method private init()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 430
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->in:Ljava/io/BufferedInputStream;

    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->readAByte(Ljava/io/InputStream;)I

    move-result v0

    const/16 v1, 0x68

    if-ne v0, v1, :cond_1

    .line 436
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->in:Ljava/io/BufferedInputStream;

    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->readAByte(Ljava/io/InputStream;)I

    move-result v0

    const/16 v1, 0x31

    if-lt v0, v1, :cond_0

    const/16 v1, 0x39

    if-gt v0, v1, :cond_0

    add-int/lit8 v0, v0, -0x30

    .line 442
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->blockSize100k:I

    .line 444
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->initBlock()V

    .line 445
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupBlock()V

    return-void

    .line 438
    :cond_0
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Stream is not BZip2 formatted: illegal blocksize "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v0, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 432
    :cond_1
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Stream is not BZip2 formatted: expected \'h\' as first byte but got \'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v0, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private initBlock()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 451
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsGetUByte()C

    move-result v0

    .line 452
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsGetUByte()C

    move-result v1

    .line 453
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsGetUByte()C

    move-result v2

    .line 454
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsGetUByte()C

    move-result v3

    .line 455
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsGetUByte()C

    move-result v4

    .line 456
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsGetUByte()C

    move-result v5

    const/16 v6, 0x17

    if-ne v0, v6, :cond_0

    const/16 v6, 0x72

    if-ne v1, v6, :cond_0

    const/16 v6, 0x45

    if-ne v2, v6, :cond_0

    const/16 v6, 0x38

    if-ne v3, v6, :cond_0

    const/16 v6, 0x50

    if-ne v4, v6, :cond_0

    const/16 v6, 0x90

    if-ne v5, v6, :cond_0

    .line 460
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->complete()V

    return-void

    :cond_0
    const/16 v6, 0x31

    if-ne v0, v6, :cond_3

    const/16 v0, 0x41

    if-ne v1, v0, :cond_3

    const/16 v0, 0x59

    if-ne v2, v0, :cond_3

    const/16 v1, 0x26

    if-ne v3, v1, :cond_3

    const/16 v1, 0x53

    if-ne v4, v1, :cond_3

    if-ne v5, v0, :cond_3

    .line 472
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsGetInt()I

    move-result v0

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->storedBlockCRC:I

    const-wide/16 v0, 0x1

    .line 473
    invoke-direct {p0, v0, v1}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsR(J)J

    move-result-wide v2

    cmp-long v0, v2, v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->blockRandomised:Z

    .line 477
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    if-nez v0, :cond_2

    .line 478
    new-instance v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->blockSize100k:I

    invoke-direct {v0, v1}, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;-><init>(I)V

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    .line 482
    :cond_2
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->getAndMoveToFrontDecode()V

    .line 484
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->crc32:Lio/airlift/compress/bzip2/Crc32;

    invoke-virtual {v0}, Lio/airlift/compress/bzip2/Crc32;->initialiseCRC()V

    .line 485
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->START_BLOCK_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    return-void

    .line 468
    :cond_3
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->EOF:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    .line 469
    new-instance v0, Ljava/io/IOException;

    const-string v1, "bad block header"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private makeMaps()V
    .locals 6

    .line 283
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->inUse:[Z

    .line 284
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget-object v1, v1, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->seqToUnseq:[B

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x100

    if-ge v2, v4, :cond_1

    .line 289
    aget-boolean v4, v0, v2

    if-eqz v4, :cond_0

    add-int/lit8 v4, v3, 0x1

    int-to-byte v5, v2

    .line 290
    aput-byte v5, v1, v3

    move v3, v4

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 294
    :cond_1
    iput v3, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->nInUse:I

    return-void
.end method

.method private read0()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 386
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentChar:I

    .line 388
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    invoke-virtual {v1}, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->ordinal()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 421
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :pswitch_0
    const/4 v0, -0x2

    return v0

    .line 417
    :pswitch_1
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupNoRandPartC()V

    return v0

    .line 413
    :pswitch_2
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupNoRandPartB()V

    return v0

    .line 410
    :pswitch_3
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 406
    :pswitch_4
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupRandPartC()V

    return v0

    .line 402
    :pswitch_5
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupRandPartB()V

    return v0

    .line 399
    :pswitch_6
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 396
    :pswitch_7
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :pswitch_8
    const/4 v0, -0x1

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private readAByte(Ljava/io/InputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "inStream"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 215
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result p1

    if-ltz p1, :cond_0

    const/4 v0, 0x1

    .line 217
    invoke-direct {p0, v0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->updateProcessedByteCount(I)V

    :cond_0
    return p1
.end method

.method private recvDecodingTables()V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 645
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    .line 646
    iget-object v1, v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->inUse:[Z

    .line 647
    iget-object v2, v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->recvDecodingTablesPos:[B

    .line 648
    iget-object v3, v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->selector:[B

    .line 649
    iget-object v4, v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->selectorMtf:[B

    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    :goto_0
    const/16 v8, 0x10

    const/4 v9, 0x1

    if-ge v6, v8, :cond_1

    .line 655
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsGetBit()Z

    move-result v8

    if-eqz v8, :cond_0

    shl-int v8, v9, v6

    or-int/2addr v7, v8

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    const/16 v6, 0x100

    :goto_1
    const/4 v10, -0x1

    add-int/2addr v6, v10

    if-ltz v6, :cond_2

    .line 661
    aput-boolean v5, v1, v6

    goto :goto_1

    :cond_2
    move v6, v5

    :goto_2
    if-ge v6, v8, :cond_5

    shl-int v11, v9, v6

    and-int/2addr v11, v7

    if-eqz v11, :cond_4

    shl-int/lit8 v11, v6, 0x4

    move v12, v5

    :goto_3
    if-ge v12, v8, :cond_4

    .line 668
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsGetBit()Z

    move-result v13

    if-eqz v13, :cond_3

    add-int v13, v11, v12

    .line 669
    aput-boolean v9, v1, v13

    :cond_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 675
    :cond_5
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->makeMaps()V

    .line 676
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->nInUse:I

    add-int/lit8 v1, v1, 0x2

    const-wide/16 v6, 0x3

    .line 679
    invoke-direct {p0, v6, v7}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsR(J)J

    move-result-wide v6

    long-to-int v6, v6

    const-wide/16 v7, 0xf

    .line 680
    invoke-direct {p0, v7, v8}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsR(J)J

    move-result-wide v7

    long-to-int v7, v7

    move v8, v5

    :goto_4
    if-ge v8, v7, :cond_7

    move v11, v5

    .line 684
    :goto_5
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsGetBit()Z

    move-result v12

    if-eqz v12, :cond_6

    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    :cond_6
    int-to-byte v11, v11

    .line 687
    aput-byte v11, v4, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_7
    move v8, v6

    :goto_6
    add-int/2addr v8, v10

    if-ltz v8, :cond_8

    int-to-byte v11, v8

    .line 692
    aput-byte v11, v2, v8

    goto :goto_6

    :cond_8
    move v8, v5

    :goto_7
    if-ge v8, v7, :cond_a

    .line 696
    aget-byte v11, v4, v8

    and-int/lit16 v11, v11, 0xff

    .line 697
    aget-byte v12, v2, v11

    :goto_8
    if-lez v11, :cond_9

    add-int/lit8 v13, v11, -0x1

    .line 700
    aget-byte v13, v2, v13

    aput-byte v13, v2, v11

    add-int/lit8 v11, v11, -0x1

    goto :goto_8

    .line 703
    :cond_9
    aput-byte v12, v2, v5

    .line 704
    aput-byte v12, v3, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    .line 707
    :cond_a
    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->tempCharArray2D:[[C

    move v2, v5

    :goto_9
    if-ge v2, v6, :cond_e

    const-wide/16 v3, 0x5

    .line 711
    invoke-direct {p0, v3, v4}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsR(J)J

    move-result-wide v3

    long-to-int v3, v3

    .line 712
    aget-object v4, v0, v2

    move v7, v5

    :goto_a
    if-ge v7, v1, :cond_d

    .line 714
    :goto_b
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsGetBit()Z

    move-result v8

    if-eqz v8, :cond_c

    .line 715
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsGetBit()Z

    move-result v8

    if-eqz v8, :cond_b

    move v8, v10

    goto :goto_c

    :cond_b
    move v8, v9

    :goto_c
    add-int/2addr v3, v8

    goto :goto_b

    :cond_c
    int-to-char v8, v3

    .line 717
    aput-char v8, v4, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_a

    :cond_d
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 722
    :cond_e
    invoke-direct {p0, v1, v6}, Lio/airlift/compress/bzip2/CBZip2InputStream;->createHuffmanDecodingTables(II)V

    return-void
.end method

.method private setupBlock()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 987
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    if-nez v0, :cond_0

    return-void

    .line 991
    :cond_0
    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->cftab:[I

    .line 992
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->last:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->initTT(I)[I

    move-result-object v1

    .line 993
    iget-object v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget-object v2, v2, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->ll8:[B

    const/4 v4, 0x0

    .line 994
    aput v4, v0, v4

    .line 995
    iget-object v5, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget-object v5, v5, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->unzftab:[I

    const/16 v6, 0x100

    invoke-static {v5, v4, v0, v3, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 997
    aget v5, v0, v4

    :goto_0
    if-gt v3, v6, :cond_1

    .line 998
    aget v7, v0, v3

    add-int/2addr v5, v7

    .line 999
    aput v5, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1002
    :cond_1
    iget v3, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->last:I

    move v5, v4

    :goto_1
    if-gt v5, v3, :cond_2

    .line 1003
    aget-byte v7, v2, v5

    and-int/lit16 v7, v7, 0xff

    aget v8, v0, v7

    add-int/lit8 v9, v8, 0x1

    aput v9, v0, v7

    aput v5, v1, v8

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1006
    :cond_2
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->origPtr:I

    if-ltz v0, :cond_4

    array-length v2, v1

    if-ge v0, v2, :cond_4

    .line 1010
    aget v0, v1, v0

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suTPos:I

    .line 1011
    iput v4, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCount:I

    .line 1012
    iput v4, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suI2:I

    .line 1013
    iput v6, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCh2:I

    .line 1015
    iget-boolean v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->blockRandomised:Z

    if-eqz v0, :cond_3

    .line 1016
    iput v4, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRNToGo:I

    .line 1017
    iput v4, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRTPos:I

    .line 1018
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupRandPartA()V

    return-void

    .line 1021
    :cond_3
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupNoRandPartA()V

    return-void

    .line 1007
    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "stream corrupted"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private setupNoRandPartA()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1058
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suI2:I

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->last:I

    if-gt v0, v1, :cond_0

    .line 1059
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCh2:I

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suChPrev:I

    .line 1060
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->ll8:[B

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suTPos:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    .line 1061
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCh2:I

    .line 1062
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget-object v1, v1, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->tt:[I

    iget v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suTPos:I

    aget v1, v1, v2

    iput v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suTPos:I

    .line 1063
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suI2:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suI2:I

    .line 1064
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentChar:I

    .line 1065
    sget-object v1, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->NO_RAND_PART_B_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    .line 1066
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->crc32:Lio/airlift/compress/bzip2/Crc32;

    invoke-virtual {v1, v0}, Lio/airlift/compress/bzip2/Crc32;->updateCRC(I)V

    return-void

    .line 1069
    :cond_0
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->NO_RAND_PART_A_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    .line 1070
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->endBlock()V

    .line 1071
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->initBlock()V

    .line 1072
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupBlock()V

    return-void
.end method

.method private setupNoRandPartB()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1128
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCh2:I

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suChPrev:I

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    .line 1129
    iput v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCount:I

    .line 1130
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupNoRandPartA()V

    return-void

    .line 1132
    :cond_0
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCount:I

    add-int/2addr v0, v2

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCount:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_1

    .line 1133
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->ll8:[B

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suTPos:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    int-to-char v0, v0

    iput-char v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suZ:C

    .line 1134
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->tt:[I

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suTPos:I

    aget v0, v0, v1

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suTPos:I

    const/4 v0, 0x0

    .line 1135
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suJ2:I

    .line 1136
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupNoRandPartC()V

    return-void

    .line 1139
    :cond_1
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupNoRandPartA()V

    return-void
.end method

.method private setupNoRandPartC()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1146
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suJ2:I

    iget-char v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suZ:C

    if-ge v0, v1, :cond_0

    .line 1147
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCh2:I

    .line 1148
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentChar:I

    .line 1149
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->crc32:Lio/airlift/compress/bzip2/Crc32;

    invoke-virtual {v1, v0}, Lio/airlift/compress/bzip2/Crc32;->updateCRC(I)V

    .line 1150
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suJ2:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suJ2:I

    .line 1151
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->NO_RAND_PART_C_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    return-void

    .line 1154
    :cond_0
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suI2:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suI2:I

    const/4 v0, 0x0

    .line 1155
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCount:I

    .line 1156
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupNoRandPartA()V

    return-void
.end method

.method private setupRandPartA()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1029
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suI2:I

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->last:I

    if-gt v0, v1, :cond_3

    .line 1030
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCh2:I

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suChPrev:I

    .line 1031
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->ll8:[B

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suTPos:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    .line 1032
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget-object v1, v1, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->tt:[I

    iget v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suTPos:I

    aget v1, v1, v2

    iput v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suTPos:I

    .line 1033
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRNToGo:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    .line 1034
    sget-object v1, Lio/airlift/compress/bzip2/CBZip2InputStream;->R_NUMS:[I

    iget v4, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRTPos:I

    aget v1, v1, v4

    sub-int/2addr v1, v3

    iput v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRNToGo:I

    add-int/2addr v4, v3

    .line 1035
    iput v4, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRTPos:I

    const/16 v1, 0x200

    if-ne v4, v1, :cond_1

    .line 1036
    iput v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRTPos:I

    goto :goto_0

    :cond_0
    sub-int/2addr v1, v3

    .line 1040
    iput v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRNToGo:I

    .line 1042
    :cond_1
    :goto_0
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRNToGo:I

    if-ne v1, v3, :cond_2

    move v2, v3

    :cond_2
    xor-int/2addr v0, v2

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCh2:I

    .line 1043
    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suI2:I

    add-int/2addr v1, v3

    iput v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suI2:I

    .line 1044
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentChar:I

    .line 1045
    sget-object v1, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->RAND_PART_B_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    .line 1046
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->crc32:Lio/airlift/compress/bzip2/Crc32;

    invoke-virtual {v1, v0}, Lio/airlift/compress/bzip2/Crc32;->updateCRC(I)V

    return-void

    .line 1049
    :cond_3
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->endBlock()V

    .line 1050
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->initBlock()V

    .line 1051
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupBlock()V

    return-void
.end method

.method private setupRandPartB()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1079
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCh2:I

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suChPrev:I

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    .line 1080
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->RAND_PART_A_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    .line 1081
    iput v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCount:I

    .line 1082
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupRandPartA()V

    return-void

    .line 1084
    :cond_0
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCount:I

    add-int/2addr v0, v2

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCount:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_4

    .line 1085
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->ll8:[B

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suTPos:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    int-to-char v0, v0

    iput-char v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suZ:C

    .line 1086
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    iget-object v0, v0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->tt:[I

    iget v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suTPos:I

    aget v0, v0, v1

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suTPos:I

    .line 1087
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRNToGo:I

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 1088
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream;->R_NUMS:[I

    iget v3, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRTPos:I

    aget v0, v0, v3

    sub-int/2addr v0, v2

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRNToGo:I

    add-int/2addr v3, v2

    .line 1089
    iput v3, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRTPos:I

    const/16 v0, 0x200

    if-ne v3, v0, :cond_2

    .line 1090
    iput v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRTPos:I

    goto :goto_0

    :cond_1
    sub-int/2addr v0, v2

    .line 1094
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRNToGo:I

    .line 1096
    :cond_2
    :goto_0
    iput v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suJ2:I

    .line 1097
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->RAND_PART_C_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    .line 1098
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suRNToGo:I

    if-ne v0, v2, :cond_3

    .line 1099
    iget-char v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suZ:C

    xor-int/2addr v0, v2

    int-to-char v0, v0

    iput-char v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suZ:C

    .line 1101
    :cond_3
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupRandPartC()V

    return-void

    .line 1104
    :cond_4
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->RAND_PART_A_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    .line 1105
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupRandPartA()V

    return-void
.end method

.method private setupRandPartC()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1112
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suJ2:I

    iget-char v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suZ:C

    if-ge v0, v1, :cond_0

    .line 1113
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCh2:I

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentChar:I

    .line 1114
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->crc32:Lio/airlift/compress/bzip2/Crc32;

    invoke-virtual {v1, v0}, Lio/airlift/compress/bzip2/Crc32;->updateCRC(I)V

    .line 1115
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suJ2:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suJ2:I

    return-void

    .line 1118
    :cond_0
    sget-object v0, Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;->RAND_PART_A_STATE:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->currentState:Lio/airlift/compress/bzip2/CBZip2InputStream$STATE;

    .line 1119
    iget v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suI2:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suI2:I

    const/4 v0, 0x0

    .line 1120
    iput v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->suCount:I

    .line 1121
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->setupRandPartA()V

    return-void
.end method

.method private skipToNextMarker(JI)Z
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "marker",
            "markerBitLength"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const/16 v0, 0x3f

    const/4 v1, 0x0

    if-gt p3, v0, :cond_3

    int-to-long v2, p3

    .line 245
    :try_start_0
    invoke-direct {p0, v2, v3}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsR(J)J

    move-result-wide v4

    const-wide/16 v6, -0x1

    cmp-long v0, v4, v6

    if-nez v0, :cond_0

    .line 247
    iget-wide p1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bytesReadFromCompressedStream:J

    iput-wide p1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->reportedBytesReadFromCompressedStream:J

    return v1

    :cond_0
    :goto_0
    cmp-long v0, v4, p1

    const/4 v6, 0x1

    if-nez v0, :cond_1

    .line 254
    iget-wide p1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsLive:J

    add-long/2addr v2, p1

    const-wide/16 p1, 0x7

    add-long/2addr v2, p1

    const-wide/16 p1, 0x8

    div-long/2addr v2, p1

    .line 255
    iget-wide p1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bytesReadFromCompressedStream:J

    sub-long/2addr p1, v2

    iput-wide p1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->reportedBytesReadFromCompressedStream:J

    return v6

    :cond_1
    shl-long/2addr v4, v6

    const-wide/16 v6, 0x1

    shl-long v8, v6, p3

    sub-long/2addr v8, v6

    and-long/2addr v4, v8

    .line 262
    invoke-direct {p0, v6, v7}, Lio/airlift/compress/bzip2/CBZip2InputStream;->bsR(J)J

    move-result-wide v6

    long-to-int v0, v6

    const/4 v6, -0x1

    if-eq v0, v6, :cond_2

    int-to-long v6, v0

    or-long/2addr v4, v6

    goto :goto_0

    .line 267
    :cond_2
    iget-wide p1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bytesReadFromCompressedStream:J

    iput-wide p1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->reportedBytesReadFromCompressedStream:J

    return v1

    .line 240
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "skipToNextMarker can not find patterns greater than 63 bits"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 275
    :catch_0
    iget-wide p1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bytesReadFromCompressedStream:J

    iput-wide p1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->reportedBytesReadFromCompressedStream:J

    return v1
.end method

.method private updateProcessedByteCount(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "count"
        }
    .end annotation

    .line 202
    iget-wide v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bytesReadFromCompressedStream:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->bytesReadFromCompressedStream:J

    return-void
.end method


# virtual methods
.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 526
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->in:Ljava/io/BufferedInputStream;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 529
    :try_start_0
    sget-object v2, Ljava/lang/System;->in:Ljava/io/InputStream;

    if-eq v0, v2, :cond_0

    .line 530
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 534
    :cond_0
    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    .line 535
    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->in:Ljava/io/BufferedInputStream;

    return-void

    :catchall_0
    move-exception v0

    .line 534
    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->data:Lio/airlift/compress/bzip2/CBZip2InputStream$Data;

    .line 535
    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->in:Ljava/io/BufferedInputStream;

    .line 536
    throw v0

    :cond_1
    return-void
.end method

.method public getProcessedByteCount()J
    .locals 2

    .line 190
    iget-wide v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->reportedBytesReadFromCompressedStream:J

    return-wide v0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 313
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->in:Ljava/io/BufferedInputStream;

    if-eqz v0, :cond_1

    .line 314
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->array:[B

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lio/airlift/compress/bzip2/CBZip2InputStream;->read([BII)I

    move-result v0

    .line 315
    iget-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->array:[B

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    if-lez v0, :cond_0

    return v1

    :cond_0
    return v0

    .line 319
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "stream closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public read([BII)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "dest",
            "offs",
            "len"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 344
    const-string v0, ") < 0."

    const-string v1, "offs("

    if-ltz p2, :cond_6

    if-ltz p3, :cond_5

    add-int v0, p2, p3

    .line 350
    array-length v2, p1

    if-gt v0, v2, :cond_4

    .line 354
    iget-object p3, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->in:Ljava/io/BufferedInputStream;

    if-eqz p3, :cond_3

    .line 358
    iget-boolean p3, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->initialized:Z

    if-nez p3, :cond_0

    .line 359
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->init()V

    const/4 p3, 0x1

    .line 360
    iput-boolean p3, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->initialized:Z

    :cond_0
    const/4 p3, 0x0

    move v1, p2

    :goto_0
    if-ge v1, v0, :cond_1

    .line 367
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->read0()I

    move-result p3

    if-ltz p3, :cond_1

    add-int/lit8 v2, v1, 0x1

    int-to-byte v3, p3

    .line 368
    aput-byte v3, p1, v1

    move v1, v2

    goto :goto_0

    :cond_1
    sub-int/2addr v1, p2

    if-nez v1, :cond_2

    const-wide p1, 0x314159265359L

    const/16 v0, 0x30

    .line 376
    invoke-direct {p0, p1, p2, v0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->skipToNextMarker(JI)Z

    move-result p1

    iput-boolean p1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream;->skipResult:Z

    .line 378
    invoke-direct {p0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->changeStateToProcessABlock()V

    return p3

    :cond_2
    return v1

    .line 355
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "stream closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 351
    :cond_4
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

    const-string p3, ") > dest.length("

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

    .line 348
    :cond_5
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

    .line 345
    :cond_6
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
