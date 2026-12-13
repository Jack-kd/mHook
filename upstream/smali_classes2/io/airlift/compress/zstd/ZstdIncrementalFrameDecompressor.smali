.class public Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;
.super Ljava/lang/Object;
.source "ZstdIncrementalFrameDecompressor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;
    }
.end annotation


# instance fields
.field private blockHeader:I

.field private final frameDecompressor:Lio/airlift/compress/zstd/ZstdFrameDecompressor;

.field private frameHeader:Lio/airlift/compress/zstd/FrameHeader;

.field private inputConsumed:I

.field private inputRequired:I

.field private outputBufferUsed:I

.field private partialHash:Lio/airlift/compress/zstd/XxHash64;

.field private requestedOutputSize:I

.field private state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

.field private windowAddress:J

.field private windowBase:[B

.field private windowLimit:J

.field private windowPosition:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    new-instance v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;

    invoke-direct {v0}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->frameDecompressor:Lio/airlift/compress/zstd/ZstdFrameDecompressor;

    .line 56
    sget-object v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->INITIAL:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    const/4 v0, -0x1

    .line 58
    iput v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->blockHeader:I

    const/4 v0, 0x0

    .line 67
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowBase:[B

    .line 68
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v0, v0

    iput-wide v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    .line 69
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v0, v0

    iput-wide v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowLimit:J

    .line 70
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v0, v0

    iput-wide v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    return-void
.end method

.method private computeFlushableOutputSize(Lio/airlift/compress/zstd/FrameHeader;)I
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "frameHeader"
        }
    .end annotation

    .line 292
    iget-wide v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    iget-wide v2, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    sub-long/2addr v0, v2

    const/4 v2, 0x0

    if-nez p1, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lio/airlift/compress/zstd/FrameHeader;->computeRequiredOutputBufferLookBackSize()I

    move-result p1

    :goto_0
    int-to-long v3, p1

    sub-long/2addr v0, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->toIntExact(J)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private static determineFrameHeaderSize(Ljava/lang/Object;JJ)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "inputBase",
            "inputAddress",
            "inputLimit"
        }
    .end annotation

    cmp-long p3, p1, p3

    const/4 p4, 0x0

    const/4 v0, 0x1

    if-gez p3, :cond_0

    move p3, v0

    goto :goto_0

    :cond_0
    move p3, p4

    .line 350
    :goto_0
    const-string v1, "Not enough input bytes"

    invoke-static {p3, p1, p2, v1}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 352
    sget-object p3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p3, p0, p1, p2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p0

    and-int/lit16 p1, p0, 0xff

    and-int/lit8 p2, p0, 0x20

    if-eqz p2, :cond_1

    move p2, v0

    goto :goto_1

    :cond_1
    move p2, p4

    :goto_1
    and-int/lit8 p0, p0, 0x3

    ushr-int/lit8 p1, p1, 0x6

    xor-int/lit8 p3, p2, 0x1

    add-int/2addr p3, v0

    if-nez p0, :cond_2

    move p0, p4

    goto :goto_2

    :cond_2
    sub-int/2addr p0, v0

    shl-int p0, v0, p0

    :goto_2
    add-int/2addr p3, p0

    if-nez p1, :cond_3

    if-eqz p2, :cond_4

    move p4, v0

    goto :goto_3

    :cond_3
    shl-int p4, v0, p1

    :cond_4
    :goto_3
    add-int/2addr p3, p4

    return p3
.end method

.method private inputRequired(JIJII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "inputAddress",
            "outputOffset",
            "input",
            "output",
            "inputRequired"
        }
    .end annotation

    .line 375
    invoke-direct/range {p0 .. p6}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->updateInputOutputState(JIJI)V

    move-object p1, p0

    const/4 p2, 0x0

    if-ltz p7, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    move p3, p2

    .line 377
    :goto_0
    const-string p4, "inputRequired is negative"

    invoke-static {p3, p4}, Lio/airlift/compress/zstd/Util;->checkState(ZLjava/lang/String;)V

    .line 378
    iput p7, p1, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputRequired:I

    .line 380
    iput p2, p1, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->requestedOutputSize:I

    return-void
.end method

.method private requestOutput(JIJII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "inputAddress",
            "outputOffset",
            "input",
            "output",
            "requestedOutputSize"
        }
    .end annotation

    .line 365
    invoke-direct/range {p0 .. p6}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->updateInputOutputState(JIJI)V

    move-object p1, p0

    const/4 p2, 0x0

    if-ltz p7, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    move p3, p2

    .line 367
    :goto_0
    const-string p4, "requestedOutputSize is negative"

    invoke-static {p3, p4}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    .line 368
    iput p7, p1, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->requestedOutputSize:I

    .line 370
    iput p2, p1, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputRequired:I

    return-void
.end method

.method private reset()V
    .locals 2

    .line 284
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->frameDecompressor:Lio/airlift/compress/zstd/ZstdFrameDecompressor;

    invoke-virtual {v0}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->reset()V

    .line 286
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v0, v0

    iput-wide v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    .line 287
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v0, v0

    iput-wide v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    return-void
.end method

.method private resizeWindowBufferIfNecessary(Lio/airlift/compress/zstd/FrameHeader;II)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "frameHeader",
            "blockType",
            "blockSize"
        }
    .end annotation

    const/high16 v0, 0x20000

    const/4 v1, 0x1

    if-eqz p2, :cond_1

    if-ne p2, v1, :cond_0

    goto :goto_0

    :cond_0
    move p3, v0

    .line 306
    :cond_1
    :goto_0
    iget-wide v2, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowLimit:J

    iget-wide v4, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x20000

    cmp-long p2, v2, v4

    if-gez p2, :cond_9

    .line 308
    invoke-virtual {p1}, Lio/airlift/compress/zstd/FrameHeader;->computeRequiredOutputBufferLookBackSize()I

    move-result p2

    .line 309
    iget-wide v2, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    iget-wide v4, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    sub-long/2addr v2, v4

    int-to-long v4, p2

    cmp-long v2, v2, v4

    const/4 v3, 0x0

    if-gtz v2, :cond_2

    move v2, v1

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    const-string v6, "Expected output to be flushed"

    invoke-static {v2, v6}, Lio/airlift/compress/zstd/Util;->checkState(ZLjava/lang/String;)V

    .line 311
    iget-wide v6, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    iget-wide v8, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    sub-long/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->toIntExact(J)I

    move-result v2

    .line 314
    iget-wide v6, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    sget v8, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v8, v8

    cmp-long v6, v6, v8

    if-eqz v6, :cond_3

    .line 316
    iget-object v6, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowBase:[B

    iget-wide v7, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    sget v9, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v9, v9

    sub-long/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->toIntExact(J)I

    move-result v7

    iget-object v8, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowBase:[B

    invoke-static {v6, v7, v8, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 317
    sget v6, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v6, v6

    iput-wide v6, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    int-to-long v8, v2

    add-long/2addr v6, v8

    .line 318
    iput-wide v6, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    .line 320
    :cond_3
    iget-wide v6, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    sget v8, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v8, v8

    cmp-long v6, v6, v8

    if-nez v6, :cond_4

    move v6, v1

    goto :goto_2

    :cond_4
    move v6, v3

    :goto_2
    const-string v7, "Window should be packed"

    invoke-static {v6, v7}, Lio/airlift/compress/zstd/Util;->checkState(ZLjava/lang/String;)V

    .line 323
    iget-wide v6, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowLimit:J

    iget-wide v8, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    sub-long/2addr v6, v8

    int-to-long v8, p3

    cmp-long v6, v6, v8

    if-gez v6, :cond_7

    .line 326
    iget-wide v6, p1, Lio/airlift/compress/zstd/FrameHeader;->contentSize:J

    const-wide/16 v10, 0x0

    cmp-long v6, v6, v10

    if-ltz v6, :cond_5

    iget-wide v6, p1, Lio/airlift/compress/zstd/FrameHeader;->contentSize:J

    cmp-long v4, v6, v4

    if-gez v4, :cond_5

    .line 327
    iget-wide p1, p1, Lio/airlift/compress/zstd/FrameHeader;->contentSize:J

    invoke-static {p1, p2}, Ljava/lang/Math;->toIntExact(J)I

    move-result p1

    goto :goto_4

    :cond_5
    add-int/2addr v2, p3

    mul-int/lit8 p1, v2, 0x2

    .line 333
    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    mul-int/lit8 p2, p2, 0x4

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/high16 p2, 0x820000

    .line 335
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 337
    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    if-gt v2, p1, :cond_6

    move p2, v1

    goto :goto_3

    :cond_6
    move p2, v3

    .line 338
    :goto_3
    const-string p3, "Computed new window size buffer is not large enough"

    invoke-static {p2, p3}, Lio/airlift/compress/zstd/Util;->checkState(ZLjava/lang/String;)V

    .line 340
    :goto_4
    iget-object p2, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowBase:[B

    invoke-static {p2, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p2

    iput-object p2, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowBase:[B

    .line 341
    sget p2, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    add-int/2addr p1, p2

    int-to-long p1, p1

    iput-wide p1, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowLimit:J

    .line 344
    :cond_7
    iget-wide p1, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowLimit:J

    iget-wide v4, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    sub-long/2addr p1, v4

    cmp-long p1, p1, v8

    if-ltz p1, :cond_8

    goto :goto_5

    :cond_8
    move v1, v3

    :goto_5
    const-string p1, "window buffer is too small"

    invoke-static {v1, p1}, Lio/airlift/compress/zstd/Util;->checkState(ZLjava/lang/String;)V

    :cond_9
    return-void
.end method

.method private updateInputOutputState(JIJI)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "inputAddress",
            "outputOffset",
            "input",
            "output"
        }
    .end annotation

    sub-long/2addr p4, p1

    long-to-int p1, p4

    .line 385
    iput p1, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputConsumed:I

    const/4 p2, 0x1

    const/4 p4, 0x0

    if-ltz p1, :cond_0

    move p1, p2

    goto :goto_0

    :cond_0
    move p1, p4

    .line 386
    :goto_0
    const-string p5, "inputConsumed is negative"

    invoke-static {p1, p5}, Lio/airlift/compress/zstd/Util;->checkState(ZLjava/lang/String;)V

    sub-int/2addr p6, p3

    .line 387
    iput p6, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->outputBufferUsed:I

    if-ltz p6, :cond_1

    goto :goto_1

    :cond_1
    move p2, p4

    .line 388
    :goto_1
    const-string p1, "outputBufferUsed is negative"

    invoke-static {p2, p1}, Lio/airlift/compress/zstd/Util;->checkState(ZLjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getInputConsumed()I
    .locals 1

    .line 81
    iget v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputConsumed:I

    return v0
.end method

.method public getInputRequired()I
    .locals 1

    .line 91
    iget v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputRequired:I

    return v0
.end method

.method public getOutputBufferUsed()I
    .locals 1

    .line 86
    iget v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->outputBufferUsed:I

    return v0
.end method

.method public getRequestedOutputSize()I
    .locals 1

    .line 96
    iget v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->requestedOutputSize:I

    return v0
.end method

.method public isAtStoppingPoint()Z
    .locals 2

    .line 76
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    sget-object v1, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_FRAME_MAGIC:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public partialDecompress(Ljava/lang/Object;JJ[BII)V
    .locals 24
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "inputBase",
            "inputAddress",
            "inputLimit",
            "outputArray",
            "outputOffset",
            "outputLimit"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move-wide/from16 v13, p4

    move-object/from16 v15, p6

    move/from16 v9, p8

    .line 107
    iget v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputRequired:I

    int-to-long v1, v1

    sub-long v3, v13, p2

    cmp-long v1, v1, v3

    if-gtz v1, :cond_26

    .line 113
    iget v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->requestedOutputSize:I

    move/from16 v3, p7

    if-lez v1, :cond_1

    if-ge v3, v9, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Not enough space in output buffer to output"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    move-wide/from16 v4, p2

    move v1, v3

    .line 123
    :goto_1
    iget-object v2, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->frameHeader:Lio/airlift/compress/zstd/FrameHeader;

    invoke-direct {v0, v2}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->computeFlushableOutputSize(Lio/airlift/compress/zstd/FrameHeader;)I

    move-result v2

    if-lez v2, :cond_4

    sub-int v6, v9, v1

    if-lez v6, :cond_3

    .line 127
    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 128
    iget-object v7, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowBase:[B

    iget-wide v10, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    sget v12, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    move/from16 v16, v2

    int-to-long v2, v12

    sub-long/2addr v10, v2

    invoke-static {v10, v11}, Ljava/lang/Math;->toIntExact(J)I

    move-result v2

    invoke-static {v7, v2, v15, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 129
    iget-object v2, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->partialHash:Lio/airlift/compress/zstd/XxHash64;

    if-eqz v2, :cond_2

    .line 130
    invoke-virtual {v2, v15, v1, v6}, Lio/airlift/compress/zstd/XxHash64;->update([BII)Lio/airlift/compress/zstd/XxHash64;

    .line 132
    :cond_2
    iget-wide v2, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    int-to-long v10, v6

    add-long/2addr v2, v10

    iput-wide v2, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    add-int/2addr v1, v6

    sub-int v2, v16, v6

    move v7, v2

    goto :goto_2

    :cond_3
    move/from16 v16, v2

    move/from16 v7, v16

    :goto_2
    move v6, v1

    if-lez v7, :cond_5

    move-wide/from16 v1, p2

    move/from16 v3, p7

    .line 137
    invoke-direct/range {v0 .. v7}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->requestOutput(JIJII)V

    return-void

    :cond_4
    move v6, v1

    .line 143
    :cond_5
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->frameHeader:Lio/airlift/compress/zstd/FrameHeader;

    invoke-direct {v0, v1}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->computeFlushableOutputSize(Lio/airlift/compress/zstd/FrameHeader;)I

    move-result v1

    const/16 v16, 0x0

    if-nez v1, :cond_6

    const/4 v1, 0x1

    goto :goto_3

    :cond_6
    move/from16 v1, v16

    :goto_3
    const-string v2, "Expected output to be flushed"

    invoke-static {v1, v2}, Lio/airlift/compress/zstd/Util;->checkState(ZLjava/lang/String;)V

    .line 145
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    sget-object v2, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_FRAME_MAGIC:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    const-wide/16 v17, 0x4

    if-eq v1, v2, :cond_7

    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    sget-object v2, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->INITIAL:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    if-ne v1, v2, :cond_9

    :cond_7
    sub-long v1, v13, v4

    cmp-long v1, v1, v17

    if-gez v1, :cond_8

    const/4 v7, 0x4

    move-wide/from16 v1, p2

    move/from16 v3, p7

    .line 147
    invoke-direct/range {v0 .. v7}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputRequired(JIJII)V

    return-void

    .line 150
    :cond_8
    invoke-static {v8, v4, v5, v13, v14}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->verifyMagic(Ljava/lang/Object;JJ)I

    move-result v1

    int-to-long v1, v1

    add-long/2addr v4, v1

    .line 151
    sget-object v1, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_FRAME_HEADER:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    iput-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    .line 154
    :cond_9
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    sget-object v2, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_FRAME_HEADER:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    const-wide/16 v11, 0x1

    if-ne v1, v2, :cond_d

    sub-long v1, v13, v4

    cmp-long v3, v1, v11

    if-gez v3, :cond_a

    const/4 v7, 0x1

    move-wide/from16 v1, p2

    move/from16 v3, p7

    .line 156
    invoke-direct/range {v0 .. v7}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputRequired(JIJII)V

    return-void

    .line 159
    :cond_a
    invoke-static {v8, v4, v5, v13, v14}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->determineFrameHeaderSize(Ljava/lang/Object;JJ)I

    move-result v7

    move-wide/from16 v19, v11

    int-to-long v11, v7

    cmp-long v0, v1, v11

    if-gez v0, :cond_b

    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    move/from16 v3, p7

    .line 161
    invoke-direct/range {v0 .. v7}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputRequired(JIJII)V

    return-void

    :cond_b
    move-object/from16 v0, p0

    .line 164
    invoke-static {v8, v4, v5, v13, v14}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->readFrameHeader(Ljava/lang/Object;JJ)Lio/airlift/compress/zstd/FrameHeader;

    move-result-object v1

    iput-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->frameHeader:Lio/airlift/compress/zstd/FrameHeader;

    .line 165
    iget-wide v1, v1, Lio/airlift/compress/zstd/FrameHeader;->headerSize:J

    cmp-long v1, v11, v1

    if-nez v1, :cond_c

    const/4 v1, 0x1

    goto :goto_4

    :cond_c
    move/from16 v1, v16

    :goto_4
    const-string v2, "Unexpected frame header size"

    invoke-static {v1, v4, v5, v2}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    add-long/2addr v4, v11

    .line 167
    sget-object v1, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_BLOCK_HEADER:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    iput-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    .line 169
    invoke-direct {v0}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->reset()V

    .line 170
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->frameHeader:Lio/airlift/compress/zstd/FrameHeader;

    iget-boolean v1, v1, Lio/airlift/compress/zstd/FrameHeader;->hasChecksum:Z

    if-eqz v1, :cond_f

    .line 171
    new-instance v1, Lio/airlift/compress/zstd/XxHash64;

    invoke-direct {v1}, Lio/airlift/compress/zstd/XxHash64;-><init>()V

    iput-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->partialHash:Lio/airlift/compress/zstd/XxHash64;

    goto :goto_6

    :cond_d
    move-wide/from16 v19, v11

    .line 175
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->frameHeader:Lio/airlift/compress/zstd/FrameHeader;

    if-eqz v1, :cond_e

    const/4 v1, 0x1

    goto :goto_5

    :cond_e
    move/from16 v1, v16

    :goto_5
    const-string v2, "Frame header is not set"

    invoke-static {v1, v4, v5, v2}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 178
    :cond_f
    :goto_6
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    sget-object v2, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_BLOCK_HEADER:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    if-ne v1, v2, :cond_13

    sub-long v1, v13, v4

    const-wide/16 v21, 0x3

    cmp-long v3, v1, v21

    if-gez v3, :cond_10

    const/4 v7, 0x3

    move-wide/from16 v1, p2

    move/from16 v3, p7

    .line 181
    invoke-direct/range {v0 .. v7}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputRequired(JIJII)V

    return-void

    :cond_10
    cmp-long v1, v1, v17

    const v2, 0xffffff

    if-ltz v1, :cond_11

    .line 185
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, v8, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    and-int/2addr v1, v2

    iput v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->blockHeader:I

    const/4 v12, 0x1

    goto :goto_8

    .line 188
    :cond_11
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, v8, v4, v5}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    sget-object v3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const/4 v12, 0x1

    add-long v10, v4, v19

    .line 189
    invoke-virtual {v3, v8, v10, v11}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v1, v3

    sget-object v3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v10, 0x2

    add-long/2addr v10, v4

    .line 190
    invoke-virtual {v3, v8, v10, v11}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v1, v3

    iput v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->blockHeader:I

    .line 191
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, v8, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    and-int/2addr v1, v2

    .line 192
    iget v2, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->blockHeader:I

    if-ne v2, v1, :cond_12

    move v1, v12

    goto :goto_7

    :cond_12
    move/from16 v1, v16

    :goto_7
    const-string v2, "oops"

    invoke-static {v1, v4, v5, v2}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    :goto_8
    add-long v4, v4, v21

    .line 195
    sget-object v1, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_BLOCK:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    iput-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    const/4 v10, -0x1

    goto :goto_a

    :cond_13
    const/4 v12, 0x1

    .line 198
    iget v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->blockHeader:I

    const/4 v10, -0x1

    if-eq v1, v10, :cond_14

    move v1, v12

    goto :goto_9

    :cond_14
    move/from16 v1, v16

    :goto_9
    const-string v2, "Block header is not set"

    invoke-static {v1, v4, v5, v2}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 201
    :goto_a
    iget v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->blockHeader:I

    and-int/2addr v1, v12

    if-eqz v1, :cond_15

    move/from16 v21, v12

    goto :goto_b

    :cond_15
    move/from16 v21, v16

    .line 202
    :goto_b
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    sget-object v2, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_BLOCK:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    if-ne v1, v2, :cond_20

    .line 203
    iget v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->blockHeader:I

    ushr-int/lit8 v2, v1, 0x1

    and-int/lit8 v2, v2, 0x3

    ushr-int/lit8 v1, v1, 0x3

    const v3, 0x1fffff

    and-int v7, v1, v3

    .line 206
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->frameHeader:Lio/airlift/compress/zstd/FrameHeader;

    invoke-direct {v0, v1, v2, v7}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->resizeWindowBufferIfNecessary(Lio/airlift/compress/zstd/FrameHeader;II)V

    .line 209
    const-string v11, "window buffer is too small"

    if-eqz v2, :cond_1c

    if-eq v2, v12, :cond_19

    const/4 v1, 0x2

    if-ne v2, v1, :cond_18

    sub-long v1, v13, v4

    int-to-long v13, v7

    cmp-long v1, v1, v13

    if-gez v1, :cond_16

    move-wide/from16 v1, p2

    move/from16 v3, p7

    .line 232
    invoke-direct/range {v0 .. v7}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputRequired(JIJII)V

    return-void

    :cond_16
    move/from16 v22, v6

    .line 235
    iget-wide v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowLimit:J

    move-wide/from16 v19, v13

    iget-wide v12, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    sub-long/2addr v1, v12

    const-wide/32 v12, 0x20000

    cmp-long v1, v1, v12

    if-ltz v1, :cond_17

    const/4 v1, 0x1

    goto :goto_c

    :cond_17
    move/from16 v1, v16

    :goto_c
    invoke-static {v1, v4, v5, v11}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 236
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->frameDecompressor:Lio/airlift/compress/zstd/ZstdFrameDecompressor;

    move-wide v2, v4

    const/4 v12, 0x1

    iget-object v5, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowBase:[B

    move v4, v7

    iget-wide v6, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    iget-wide v8, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowLimit:J

    iget-object v11, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->frameHeader:Lio/airlift/compress/zstd/FrameHeader;

    iget v11, v11, Lio/airlift/compress/zstd/FrameHeader;->windowSize:I

    move/from16 v23, v10

    move v10, v11

    move v13, v12

    iget-wide v11, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    move-object v0, v1

    move/from16 v14, v23

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v12}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->decodeCompressedBlock(Ljava/lang/Object;JILjava/lang/Object;JJIJ)I

    move-result v0

    move-wide v4, v2

    add-long v4, v4, v19

    move-object/from16 v12, p0

    goto/16 :goto_f

    .line 241
    :cond_18
    const-string v0, "Invalid block type"

    invoke-static {v4, v5, v0}, Lio/airlift/compress/zstd/Util;->fail(JLjava/lang/String;)Lio/airlift/compress/MalformedInputException;

    move-result-object v0

    throw v0

    :cond_19
    move/from16 v22, v6

    move v14, v10

    move v13, v12

    sub-long v0, p4, v4

    cmp-long v0, v0, v19

    if-gez v0, :cond_1a

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    move/from16 v3, p7

    move/from16 v6, v22

    .line 222
    invoke-direct/range {v0 .. v7}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputRequired(JIJII)V

    move-object v9, v0

    return-void

    :cond_1a
    move-object/from16 v9, p0

    .line 225
    iget-wide v0, v9, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowLimit:J

    iget-wide v2, v9, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    sub-long/2addr v0, v2

    int-to-long v2, v7

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1b

    move v10, v13

    goto :goto_d

    :cond_1b
    move/from16 v10, v16

    :goto_d
    invoke-static {v10, v4, v5, v11}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    move-wide v2, v4

    .line 226
    iget-object v4, v9, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowBase:[B

    iget-wide v5, v9, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    move v0, v7

    iget-wide v7, v9, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowLimit:J

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v8}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->decodeRleBlock(ILjava/lang/Object;JLjava/lang/Object;JJ)I

    move-result v0

    move-wide v4, v2

    add-long v4, v4, v19

    move-object v12, v9

    goto :goto_f

    :cond_1c
    move-object v9, v0

    move/from16 v22, v6

    move v14, v10

    move v13, v12

    sub-long v0, p4, v4

    int-to-long v2, v7

    cmp-long v0, v0, v2

    if-gez v0, :cond_1d

    move-wide/from16 v1, p2

    move/from16 v3, p7

    move-object v0, v9

    move/from16 v6, v22

    .line 212
    invoke-direct/range {v0 .. v7}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputRequired(JIJII)V

    move-object v12, v0

    return-void

    :cond_1d
    move-object v12, v9

    move-wide v9, v2

    .line 215
    iget-wide v0, v12, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowLimit:J

    iget-wide v2, v12, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    sub-long/2addr v0, v2

    cmp-long v0, v0, v9

    if-ltz v0, :cond_1e

    move v0, v13

    goto :goto_e

    :cond_1e
    move/from16 v0, v16

    :goto_e
    invoke-static {v0, v4, v5, v11}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    move-wide v2, v4

    .line 216
    iget-object v4, v12, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowBase:[B

    iget-wide v5, v12, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    move v0, v7

    iget-wide v7, v12, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowLimit:J

    move-wide v1, v2

    move v3, v0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->decodeRawBlock(Ljava/lang/Object;JILjava/lang/Object;JJ)I

    move-result v3

    move-wide v4, v1

    move-object v1, v0

    add-long/2addr v4, v9

    move v0, v3

    .line 243
    :goto_f
    iget-wide v2, v12, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    int-to-long v6, v0

    add-long/2addr v2, v6

    iput-wide v2, v12, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    if-eqz v21, :cond_1f

    .line 245
    sget-object v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_BLOCK_CHECKSUM:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    iput-object v0, v12, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    goto :goto_10

    .line 248
    :cond_1f
    sget-object v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_BLOCK_HEADER:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    iput-object v0, v12, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    goto :goto_10

    :cond_20
    move/from16 v22, v6

    move-object v1, v8

    move v14, v10

    move v13, v12

    move-object v12, v0

    .line 252
    :goto_10
    iget-object v0, v12, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    sget-object v2, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_BLOCK_CHECKSUM:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    if-ne v0, v2, :cond_25

    .line 253
    iget-object v0, v12, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->frameHeader:Lio/airlift/compress/zstd/FrameHeader;

    iget-boolean v0, v0, Lio/airlift/compress/zstd/FrameHeader;->hasChecksum:Z

    if-eqz v0, :cond_24

    sub-long v2, p4, v4

    cmp-long v0, v2, v17

    if-gez v0, :cond_21

    const/4 v7, 0x4

    move-wide/from16 v1, p2

    move/from16 v3, p7

    move-object v0, v12

    move/from16 v6, v22

    .line 255
    invoke-direct/range {v0 .. v7}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputRequired(JIJII)V

    return-void

    :cond_21
    move-object v0, v12

    move/from16 v6, v22

    .line 260
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v2

    add-long v4, v4, v17

    .line 263
    iget-object v3, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->partialHash:Lio/airlift/compress/zstd/XxHash64;

    if-eqz v3, :cond_22

    goto :goto_11

    :cond_22
    move/from16 v13, v16

    :goto_11
    const-string v3, "Partial hash not set"

    invoke-static {v13, v3}, Lio/airlift/compress/zstd/Util;->checkState(ZLjava/lang/String;)V

    .line 266
    iget-wide v7, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowPosition:J

    iget-wide v9, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    sub-long/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->toIntExact(J)I

    move-result v3

    .line 267
    iget-object v7, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->partialHash:Lio/airlift/compress/zstd/XxHash64;

    iget-object v8, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowBase:[B

    iget-wide v9, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->windowAddress:J

    sget v11, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v11, v11

    sub-long/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->toIntExact(J)I

    move-result v9

    invoke-virtual {v7, v8, v9, v3}, Lio/airlift/compress/zstd/XxHash64;->update([BII)Lio/airlift/compress/zstd/XxHash64;

    .line 270
    iget-object v3, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->partialHash:Lio/airlift/compress/zstd/XxHash64;

    invoke-virtual {v3}, Lio/airlift/compress/zstd/XxHash64;->hash()J

    move-result-wide v7

    long-to-int v3, v7

    if-ne v2, v3, :cond_23

    goto :goto_12

    .line 272
    :cond_23
    new-instance v1, Lio/airlift/compress/MalformedInputException;

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Bad checksum. Expected: %s, actual: %s"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v4, v5, v2}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw v1

    :cond_24
    move-object v0, v12

    move/from16 v6, v22

    .line 275
    :goto_12
    sget-object v2, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;->READ_FRAME_MAGIC:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    iput-object v2, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->state:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor$State;

    const/4 v2, 0x0

    .line 276
    iput-object v2, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->frameHeader:Lio/airlift/compress/zstd/FrameHeader;

    .line 277
    iput v14, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->blockHeader:I

    goto :goto_13

    :cond_25
    move-object v0, v12

    move/from16 v6, v22

    :goto_13
    move-wide/from16 v13, p4

    move/from16 v3, p7

    move/from16 v9, p8

    move-object v8, v1

    move v1, v6

    goto/16 :goto_1

    .line 108
    :cond_26
    new-instance v1, Ljava/lang/IllegalArgumentException;

    iget v2, v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->inputRequired:I

    .line 110
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 111
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 108
    const-string v3, "Required %s input bytes, but only %s input bytes were supplied"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
