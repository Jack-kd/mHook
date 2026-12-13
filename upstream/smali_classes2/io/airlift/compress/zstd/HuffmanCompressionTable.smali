.class final Lio/airlift/compress/zstd/HuffmanCompressionTable;
.super Ljava/lang/Object;
.source "HuffmanCompressionTable.java"


# instance fields
.field private maxNumberOfBits:I

.field private maxSymbol:I

.field private final numberOfBits:[B

.field private final values:[S


# direct methods
.method public constructor <init>(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "capacity"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-array v0, p1, [S

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->values:[S

    .line 38
    new-array p1, p1, [B

    iput-object p1, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->numberOfBits:[B

    return-void
.end method

.method private buildTree([IILio/airlift/compress/zstd/NodeTable;)I
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "counts",
            "maxSymbol",
            "nodeTable"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    if-gt v1, p2, :cond_1

    .line 112
    aget v4, p1, v1

    move v5, v2

    :goto_1
    if-le v5, v3, :cond_0

    .line 116
    iget-object v6, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    add-int/lit8 v7, v5, -0x1

    aget v6, v6, v7

    if-le v4, v6, :cond_0

    .line 117
    invoke-virtual {p3, v7, v5}, Lio/airlift/compress/zstd/NodeTable;->copyNode(II)V

    add-int/lit8 v5, v5, -0x1

    goto :goto_1

    .line 121
    :cond_0
    iget-object v3, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    aput v4, v3, v5

    .line 122
    iget-object v3, p3, Lio/airlift/compress/zstd/NodeTable;->symbols:[I

    aput v1, v3, v5

    add-int/lit8 v2, v2, 0x1

    int-to-short v2, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 128
    :cond_1
    :goto_2
    iget-object p1, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    aget p1, p1, p2

    if-nez p1, :cond_2

    add-int/lit8 p2, p2, -0x1

    goto :goto_2

    .line 140
    :cond_2
    iget-object p1, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    iget-object v1, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    aget v1, v1, p2

    iget-object v2, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    add-int/lit8 v4, p2, -0x1

    aget v2, v2, v4

    add-int/2addr v1, v2

    const/16 v2, 0x100

    aput v1, p1, v2

    .line 141
    iget-object p1, p3, Lio/airlift/compress/zstd/NodeTable;->parents:[S

    aput-short v2, p1, p2

    .line 142
    iget-object p1, p3, Lio/airlift/compress/zstd/NodeTable;->parents:[S

    aput-short v2, p1, v4

    const/16 p1, 0x101

    int-to-short p1, p1

    add-int/lit8 v1, p2, -0x2

    add-int/lit16 v4, p2, 0xff

    move v5, p1

    :goto_3
    if-gt v5, v4, :cond_3

    .line 150
    iget-object v6, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    const/high16 v7, 0x40000000    # 2.0f

    aput v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_3
    move v5, v2

    :goto_4
    if-gt p1, v4, :cond_6

    if-ltz v1, :cond_4

    .line 156
    iget-object v6, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    aget v6, v6, v1

    iget-object v7, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    aget v7, v7, v5

    if-ge v6, v7, :cond_4

    add-int/lit8 v6, v1, -0x1

    move v11, v5

    move v5, v1

    move v1, v6

    move v6, v11

    goto :goto_5

    :cond_4
    add-int/lit8 v6, v5, 0x1

    :goto_5
    if-ltz v1, :cond_5

    .line 164
    iget-object v7, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    aget v7, v7, v1

    iget-object v8, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    aget v8, v8, v6

    if-ge v7, v8, :cond_5

    add-int/lit8 v7, v1, -0x1

    goto :goto_6

    :cond_5
    add-int/lit8 v7, v6, 0x1

    move v11, v7

    move v7, v1

    move v1, v6

    move v6, v11

    .line 171
    :goto_6
    iget-object v8, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    iget-object v9, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    aget v9, v9, v5

    iget-object v10, p3, Lio/airlift/compress/zstd/NodeTable;->count:[I

    aget v10, v10, v1

    add-int/2addr v9, v10

    aput v9, v8, p1

    .line 172
    iget-object v8, p3, Lio/airlift/compress/zstd/NodeTable;->parents:[S

    aput-short p1, v8, v5

    .line 173
    iget-object v5, p3, Lio/airlift/compress/zstd/NodeTable;->parents:[S

    aput-short p1, v5, v1

    add-int/lit8 p1, p1, 0x1

    int-to-short p1, p1

    move v5, v6

    move v1, v7

    goto :goto_4

    .line 178
    :cond_6
    iget-object p1, p3, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aput-byte v0, p1, v4

    add-int/lit16 p1, p2, 0xfe

    :goto_7
    if-lt p1, v2, :cond_7

    .line 180
    iget-object v1, p3, Lio/airlift/compress/zstd/NodeTable;->parents:[S

    aget-short v1, v1, p1

    .line 181
    iget-object v4, p3, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    iget-object v5, p3, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget-byte v1, v5, v1

    add-int/2addr v1, v3

    int-to-byte v1, v1

    aput-byte v1, v4, p1

    add-int/lit8 p1, p1, -0x1

    goto :goto_7

    :cond_7
    :goto_8
    if-gt v0, p2, :cond_8

    .line 185
    iget-object p1, p3, Lio/airlift/compress/zstd/NodeTable;->parents:[S

    aget-short p1, p1, v0

    .line 186
    iget-object v1, p3, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    iget-object v2, p3, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget-byte p1, v2, p1

    add-int/2addr p1, v3

    int-to-byte p1, p1

    aput-byte p1, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_8
    return p2
.end method

.method private static compressWeights(Ljava/lang/Object;JI[BILio/airlift/compress/zstd/HuffmanTableWriterWorkspace;)I
    .locals 15
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "outputBase",
            "outputAddress",
            "outputSize",
            "weights",
            "weightsLength",
            "workspace"
        }
    .end annotation

    move/from16 v5, p5

    move-object/from16 v0, p6

    const/4 v7, 0x0

    const/4 v1, 0x1

    if-gt v5, v1, :cond_0

    return v7

    .line 402
    :cond_0
    iget-object v2, v0, Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;->counts:[I

    move-object/from16 v4, p4

    .line 403
    invoke-static {v4, v5, v2}, Lio/airlift/compress/zstd/Histogram;->count([BI[I)V

    const/16 v3, 0xc

    .line 404
    invoke-static {v2, v3}, Lio/airlift/compress/zstd/Histogram;->findMaxSymbol([II)I

    move-result v13

    .line 405
    invoke-static {v2, v13}, Lio/airlift/compress/zstd/Histogram;->findLargestCount([II)I

    move-result v3

    if-ne v3, v5, :cond_1

    return v1

    :cond_1
    if-ne v3, v1, :cond_2

    return v7

    .line 414
    :cond_2
    iget-object v12, v0, Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;->normalizedCounts:[S

    const/4 v1, 0x6

    .line 416
    invoke-static {v1, v5, v13}, Lio/airlift/compress/zstd/FiniteStateEntropy;->optimalTableLog(III)I

    move-result v14

    .line 417
    invoke-static {v12, v14, v2, v5, v13}, Lio/airlift/compress/zstd/FiniteStateEntropy;->normalizeCounts([SI[III)I

    move/from16 v11, p3

    int-to-long v1, v11

    add-long v1, p1, v1

    move-object v8, p0

    move-wide/from16 v9, p1

    .line 423
    invoke-static/range {v8 .. v14}, Lio/airlift/compress/zstd/FiniteStateEntropy;->writeNormalizedCounts(Ljava/lang/Object;JI[SII)I

    move-result v3

    int-to-long v8, v3

    add-long v8, p1, v8

    .line 427
    iget-object v6, v0, Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;->fseTable:Lio/airlift/compress/zstd/FseCompressionTable;

    .line 428
    invoke-virtual {v6, v12, v13, v14}, Lio/airlift/compress/zstd/FseCompressionTable;->initialize([SII)V

    sub-long/2addr v1, v8

    long-to-int v3, v1

    move-object v0, p0

    move-wide v1, v8

    .line 429
    invoke-static/range {v0 .. v6}, Lio/airlift/compress/zstd/FiniteStateEntropy;->compress(Ljava/lang/Object;JI[BILio/airlift/compress/zstd/FseCompressionTable;)I

    move-result p0

    if-nez p0, :cond_3

    return v7

    :cond_3
    int-to-long v3, p0

    add-long v8, v1, v3

    sub-long v8, v8, p1

    long-to-int p0, v8

    return p0
.end method

.method public static optimalNumberOfBits(III)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "maxNumberOfBits",
            "inputSize",
            "maxSymbol"
        }
    .end annotation

    const/4 v0, 0x1

    if-le p1, v0, :cond_0

    add-int/lit8 v1, p1, -0x1

    .line 49
    invoke-static {v1}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result v1

    sub-int/2addr v1, v0

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 52
    invoke-static {p1, p2}, Lio/airlift/compress/zstd/Util;->minTableLog(II)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 p1, 0x5

    .line 54
    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/16 p1, 0xc

    .line 55
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    .line 44
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method private static setMaxHeight(Lio/airlift/compress/zstd/NodeTable;IILio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;)I
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "nodeTable",
            "lastNonZero",
            "maxNumberOfBits",
            "workspace"
        }
    .end annotation

    .line 296
    iget-object v0, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget-byte v0, v0, p1

    if-gt v0, p2, :cond_0

    return v0

    :cond_0
    sub-int v1, v0, p2

    const/4 v2, 0x1

    shl-int v3, v2, v1

    const/4 v4, 0x0

    .line 307
    :goto_0
    iget-object v5, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget-byte v5, v5, p1

    if-le v5, p2, :cond_1

    .line 308
    iget-object v5, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget-byte v5, v5, p1

    sub-int v5, v0, v5

    shl-int v5, v2, v5

    sub-int v5, v3, v5

    add-int/2addr v4, v5

    .line 309
    iget-object v5, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    int-to-byte v6, p2

    aput-byte v6, v5, p1

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    .line 313
    :cond_1
    :goto_1
    iget-object v0, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget-byte v0, v0, p1

    if-ne v0, p2, :cond_2

    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    :cond_2
    ushr-int v0, v4, v1

    .line 322
    iget-object p3, p3, Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;->rankLast:[I

    const v1, -0xf0f0f10

    .line 323
    invoke-static {p3, v1}, Ljava/util/Arrays;->fill([II)V

    move v3, p1

    move v4, p2

    :goto_2
    if-ltz v3, :cond_4

    .line 328
    iget-object v5, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget-byte v5, v5, v3

    if-lt v5, v4, :cond_3

    goto :goto_3

    .line 331
    :cond_3
    iget-object v4, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget-byte v4, v4, v3

    sub-int v5, p2, v4

    .line 332
    aput v3, p3, v5

    :goto_3
    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    :cond_4
    :goto_4
    if-lez v0, :cond_c

    .line 336
    invoke-static {v0}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result v3

    add-int/2addr v3, v2

    :goto_5
    if-le v3, v2, :cond_8

    .line 338
    aget v4, p3, v3

    add-int/lit8 v5, v3, -0x1

    .line 339
    aget v5, p3, v5

    if-ne v4, v1, :cond_5

    goto :goto_6

    :cond_5
    if-ne v5, v1, :cond_6

    goto :goto_7

    .line 346
    :cond_6
    iget-object v6, p0, Lio/airlift/compress/zstd/NodeTable;->count:[I

    aget v4, v6, v4

    .line 347
    iget-object v6, p0, Lio/airlift/compress/zstd/NodeTable;->count:[I

    aget v5, v6, v5

    mul-int/lit8 v5, v5, 0x2

    if-gt v4, v5, :cond_7

    goto :goto_7

    :cond_7
    :goto_6
    add-int/lit8 v3, v3, -0x1

    goto :goto_5

    :cond_8
    :goto_7
    const/16 v4, 0xc

    if-gt v3, v4, :cond_9

    .line 355
    aget v4, p3, v3

    if-ne v4, v1, :cond_9

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_9
    add-int/lit8 v4, v3, -0x1

    shl-int v5, v2, v4

    sub-int/2addr v0, v5

    .line 359
    aget v5, p3, v4

    if-ne v5, v1, :cond_a

    .line 360
    aget v5, p3, v3

    aput v5, p3, v4

    .line 362
    :cond_a
    iget-object v4, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget v5, p3, v3

    aget-byte v6, v4, v5

    add-int/2addr v6, v2

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    if-nez v5, :cond_b

    .line 364
    aput v1, p3, v3

    goto :goto_4

    :cond_b
    add-int/lit8 v5, v5, -0x1

    .line 367
    aput v5, p3, v3

    .line 368
    iget-object v4, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget v5, p3, v3

    aget-byte v4, v4, v5

    sub-int v5, p2, v3

    if-eq v4, v5, :cond_4

    .line 369
    aput v1, p3, v3

    goto :goto_4

    :cond_c
    :goto_8
    if-gez v0, :cond_f

    .line 375
    aget v3, p3, v2

    if-ne v3, v1, :cond_e

    .line 376
    :goto_9
    iget-object v3, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget-byte v3, v3, p1

    if-ne v3, p2, :cond_d

    add-int/lit8 p1, p1, -0x1

    goto :goto_9

    .line 379
    :cond_d
    iget-object v3, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    add-int/lit8 v4, p1, 0x1

    aget-byte v5, v3, v4

    sub-int/2addr v5, v2

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    .line 380
    aput v4, p3, v2

    goto :goto_a

    .line 384
    :cond_e
    iget-object v3, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget v4, p3, v2

    add-int/lit8 v5, v4, 0x1

    aget-byte v6, v3, v5

    sub-int/2addr v6, v2

    int-to-byte v6, v6

    aput-byte v6, v3, v5

    add-int/2addr v4, v2

    .line 385
    aput v4, p3, v2

    :goto_a
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_f
    return p2
.end method


# virtual methods
.method public encodeSymbol(Lio/airlift/compress/zstd/BitOutputStream;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "output",
            "symbol"
        }
    .end annotation

    .line 199
    iget-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->values:[S

    aget-short v0, v0, p2

    iget-object v1, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->numberOfBits:[B

    aget-byte p2, v1, p2

    invoke-virtual {p1, v0, p2}, Lio/airlift/compress/zstd/BitOutputStream;->addBitsFast(II)V

    return-void
.end method

.method public estimateCompressedSize([II)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "counts",
            "maxSymbol"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 286
    :goto_0
    iget v2, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->maxSymbol:I

    invoke-static {p2, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-gt v0, v2, :cond_0

    .line 287
    iget-object v2, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->numberOfBits:[B

    aget-byte v2, v2, v0

    aget v3, p1, v0

    mul-int/2addr v2, v3

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    ushr-int/lit8 p1, v1, 0x3

    return p1
.end method

.method public initialize([IIILio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "counts",
            "maxSymbol",
            "maxNumberOfBits",
            "workspace"
        }
    .end annotation

    const/16 v0, 0xff

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt p2, v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 62
    :goto_0
    const-string v3, "Max symbol value too large"

    invoke-static {v0, v3}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    .line 64
    invoke-virtual {p4}, Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;->reset()V

    .line 66
    iget-object v0, p4, Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;->nodeTable:Lio/airlift/compress/zstd/NodeTable;

    .line 67
    invoke-virtual {v0}, Lio/airlift/compress/zstd/NodeTable;->reset()V

    .line 69
    invoke-direct {p0, p1, p2, v0}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->buildTree([IILio/airlift/compress/zstd/NodeTable;)I

    move-result p1

    .line 72
    invoke-static {v0, p1, p3, p4}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->setMaxHeight(Lio/airlift/compress/zstd/NodeTable;IILio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;)I

    move-result p3

    const/16 v3, 0xc

    if-gt p3, v3, :cond_1

    move v3, v2

    goto :goto_1

    :cond_1
    move v3, v1

    .line 73
    :goto_1
    const-string v4, "Max number of bits larger than max table size"

    invoke-static {v3, v4}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    add-int/lit8 v3, p2, 0x1

    move v4, v1

    :goto_2
    if-ge v4, v3, :cond_2

    .line 78
    iget-object v5, v0, Lio/airlift/compress/zstd/NodeTable;->symbols:[I

    aget v5, v5, v4

    .line 79
    iget-object v6, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->numberOfBits:[B

    iget-object v7, v0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget-byte v7, v7, v4

    aput-byte v7, v6, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 82
    :cond_2
    iget-object v3, p4, Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;->entriesPerRank:[S

    .line 83
    iget-object p4, p4, Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;->valuesPerRank:[S

    move v4, v1

    :goto_3
    if-gt v4, p1, :cond_3

    .line 86
    iget-object v5, v0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget-byte v5, v5, v4

    aget-short v6, v3, v5

    add-int/2addr v6, v2

    int-to-short v6, v6

    aput-short v6, v3, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_3
    move p1, p3

    move v0, v1

    :goto_4
    if-lez p1, :cond_4

    .line 92
    aput-short v0, p4, p1

    .line 93
    aget-short v4, v3, p1

    add-int/2addr v0, v4

    int-to-short v0, v0

    ushr-int/2addr v0, v2

    int-to-short v0, v0

    add-int/lit8 p1, p1, -0x1

    goto :goto_4

    :cond_4
    :goto_5
    if-gt v1, p2, :cond_5

    .line 98
    iget-object p1, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->values:[S

    iget-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->numberOfBits:[B

    aget-byte v0, v0, v1

    aget-short v2, p4, v0

    add-int/lit8 v3, v2, 0x1

    int-to-short v3, v3

    aput-short v3, p4, v0

    aput-short v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 101
    :cond_5
    iput p2, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->maxSymbol:I

    .line 102
    iput p3, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->maxNumberOfBits:I

    return-void
.end method

.method public isValid([II)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "counts",
            "maxSymbol"
        }
    .end annotation

    .line 270
    iget v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->maxSymbol:I

    const/4 v1, 0x0

    if-le p2, v0, :cond_0

    return v1

    :cond_0
    move v0, v1

    :goto_0
    if-gt v0, p2, :cond_2

    .line 276
    aget v2, p1, v0

    if-eqz v2, :cond_1

    iget-object v2, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->numberOfBits:[B

    aget-byte v2, v2, v0

    if-nez v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method public write(Ljava/lang/Object;JILio/airlift/compress/zstd/HuffmanTableWriterWorkspace;)I
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "outputBase",
            "outputAddress",
            "outputSize",
            "workspace"
        }
    .end annotation

    move-wide/from16 v0, p2

    move/from16 v2, p4

    move-object/from16 v9, p5

    .line 204
    iget-object v7, v9, Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;->weights:[B

    .line 208
    iget v3, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->maxNumberOfBits:I

    .line 209
    iget v8, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->maxSymbol:I

    const/4 v10, 0x0

    move v4, v10

    :goto_0
    const/4 v11, 0x1

    if-ge v4, v8, :cond_1

    .line 213
    iget-object v5, p0, Lio/airlift/compress/zstd/HuffmanCompressionTable;->numberOfBits:[B

    aget-byte v5, v5, v4

    if-nez v5, :cond_0

    .line 216
    aput-byte v10, v7, v4

    goto :goto_1

    :cond_0
    add-int/2addr v11, v3

    sub-int/2addr v11, v5

    int-to-byte v5, v11

    .line 219
    aput-byte v5, v7, v4

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const-wide/16 v12, 0x1

    add-long v4, v0, v12

    add-int/lit8 v6, v2, -0x1

    move-object v3, p1

    .line 224
    invoke-static/range {v3 .. v9}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->compressWeights(Ljava/lang/Object;JI[BILio/airlift/compress/zstd/HuffmanTableWriterWorkspace;)I

    move-result v6

    const/16 v9, 0x7f

    if-le v8, v9, :cond_3

    if-gt v6, v9, :cond_2

    goto :goto_2

    .line 229
    :cond_2
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    :cond_3
    :goto_2
    if-eqz v6, :cond_4

    if-eq v6, v11, :cond_4

    .line 232
    div-int/lit8 v9, v8, 0x2

    if-ge v6, v9, :cond_4

    .line 238
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-byte v4, v6

    invoke-virtual {v2, p1, v0, v1, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    add-int/2addr v6, v11

    return v6

    :cond_4
    add-int/lit8 v6, v8, 0x1

    .line 247
    div-int/lit8 v6, v6, 0x2

    add-int/2addr v6, v11

    if-gt v6, v2, :cond_5

    goto :goto_3

    :cond_5
    move v11, v10

    .line 248
    :goto_3
    const-string v2, "Output size too small"

    invoke-static {v11, v2}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    .line 252
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-int/lit8 v6, v8, 0x7f

    int-to-byte v6, v6

    invoke-virtual {v2, p1, v0, v1, v6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 255
    aput-byte v10, v7, v8

    :goto_4
    if-ge v10, v8, :cond_6

    .line 257
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    aget-byte v6, v7, v10

    shl-int/lit8 v6, v6, 0x4

    add-int/lit8 v9, v10, 0x1

    aget-byte v9, v7, v9

    add-int/2addr v6, v9

    int-to-byte v6, v6

    invoke-virtual {v2, p1, v4, v5, v6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    add-long/2addr v4, v12

    add-int/lit8 v10, v10, 0x2

    goto :goto_4

    :cond_6
    sub-long/2addr v4, v0

    long-to-int p1, v4

    return p1
.end method
