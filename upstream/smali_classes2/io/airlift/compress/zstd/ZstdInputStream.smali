.class public Lio/airlift/compress/zstd/ZstdInputStream;
.super Ljava/io/InputStream;
.source "ZstdInputStream.java"


# static fields
.field private static final MIN_BUFFER_SIZE:I = 0x1000


# instance fields
.field private closed:Z

.field private final decompressor:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;

.field private inputBuffer:[B

.field private inputBufferLimit:I

.field private inputBufferOffset:I

.field private final inputStream:Ljava/io/InputStream;

.field private singleByteOutputBuffer:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "inputStream"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 32
    new-instance v0, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;

    invoke-direct {v0}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->decompressor:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;

    .line 34
    invoke-virtual {v0}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->getInputRequired()I

    move-result v0

    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBuffer:[B

    .line 44
    const-string v0, "inputStream is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/InputStream;

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputStream:Ljava/io/InputStream;

    return-void
.end method

.method private fillInputBufferIfNecessary(I)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "requiredSize"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    iget v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBufferLimit:I

    iget v1, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBufferOffset:I

    sub-int v2, v0, v1

    const/4 v3, 0x1

    if-lt v2, p1, :cond_0

    return v3

    :cond_0
    const/4 v2, 0x0

    if-lez v1, :cond_1

    sub-int/2addr v0, v1

    .line 113
    iget-object v4, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBuffer:[B

    invoke-static {v4, v1, v4, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 114
    iput v2, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBufferOffset:I

    .line 115
    iput v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBufferLimit:I

    .line 118
    :cond_1
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBuffer:[B

    array-length v1, v0

    if-ge v1, p1, :cond_2

    const/16 v1, 0x1000

    .line 119
    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBuffer:[B

    .line 122
    :cond_2
    :goto_0
    iget v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBufferLimit:I

    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBuffer:[B

    array-length v4, v1

    if-ge v0, v4, :cond_4

    .line 123
    iget-object v4, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputStream:Ljava/io/InputStream;

    array-length v5, v1

    sub-int/2addr v5, v0

    invoke-virtual {v4, v1, v0, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-gez v0, :cond_3

    goto :goto_1

    .line 127
    :cond_3
    iget v1, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBufferLimit:I

    add-int/2addr v1, v0

    iput v1, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBufferLimit:I

    goto :goto_0

    .line 129
    :cond_4
    :goto_1
    iget v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBufferLimit:I

    if-lt v0, p1, :cond_5

    return v3

    :cond_5
    return v2
.end method


# virtual methods
.method public available()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    iget-boolean v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->closed:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 139
    :cond_0
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->decompressor:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;

    invoke-virtual {v0}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->getRequestedOutputSize()I

    move-result v0

    return v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    iget-boolean v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->closed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 147
    iput-boolean v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->closed:Z

    .line 148
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_0
    return-void
.end method

.method public read()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->singleByteOutputBuffer:[B

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 52
    new-array v0, v1, [B

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->singleByteOutputBuffer:[B

    .line 54
    :cond_0
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->singleByteOutputBuffer:[B

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lio/airlift/compress/zstd/ZstdInputStream;->read([BII)I

    move-result v0

    if-eqz v0, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, v2

    .line 55
    :goto_0
    const-string v4, "A zero read size should never be returned"

    invoke-static {v3, v4}, Lio/airlift/compress/zstd/Util;->checkState(ZLjava/lang/String;)V

    if-eq v0, v1, :cond_2

    const/4 v0, -0x1

    return v0

    .line 59
    :cond_2
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->singleByteOutputBuffer:[B

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "outputBuffer",
            "outputOffset",
            "outputLength"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    iget-boolean v0, p0, Lio/airlift/compress/zstd/ZstdInputStream;->closed:Z

    if-nez v0, :cond_5

    .line 71
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int v9, p2, p3

    .line 73
    array-length v0, p1

    invoke-static {p2, v9, v0}, Lio/airlift/compress/zstd/Util;->checkPositionIndexes(III)V

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    :cond_0
    :goto_0
    if-ge v0, p3, :cond_4

    .line 81
    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdInputStream;->decompressor:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;

    invoke-virtual {v1}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->getInputRequired()I

    move-result v1

    invoke-direct {p0, v1}, Lio/airlift/compress/zstd/ZstdInputStream;->fillInputBufferIfNecessary(I)Z

    move-result v1

    if-nez v1, :cond_3

    .line 83
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdInputStream;->decompressor:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;

    invoke-virtual {p1}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->isAtStoppingPoint()Z

    move-result p1

    if-eqz p1, :cond_2

    if-lez v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 p1, -0x1

    return p1

    .line 86
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Not enough input bytes"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 89
    :cond_3
    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdInputStream;->decompressor:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;

    iget-object v2, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBuffer:[B

    iget v3, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBufferOffset:I

    sget v4, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    add-int/2addr v3, v4

    int-to-long v3, v3

    iget v5, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBufferLimit:I

    sget v6, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    add-int/2addr v5, v6

    int-to-long v5, v5

    add-int v8, p2, v0

    move-object v7, p1

    invoke-virtual/range {v1 .. v9}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->partialDecompress(Ljava/lang/Object;JJ[BII)V

    .line 97
    iget p1, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBufferOffset:I

    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdInputStream;->decompressor:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;

    invoke-virtual {v1}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->getInputConsumed()I

    move-result v1

    add-int/2addr p1, v1

    iput p1, p0, Lio/airlift/compress/zstd/ZstdInputStream;->inputBufferOffset:I

    .line 98
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdInputStream;->decompressor:Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;

    invoke-virtual {p1}, Lio/airlift/compress/zstd/ZstdIncrementalFrameDecompressor;->getOutputBufferUsed()I

    move-result p1

    add-int/2addr v0, p1

    move-object p1, v7

    goto :goto_0

    :cond_4
    :goto_1
    return v0

    .line 67
    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Stream is closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
