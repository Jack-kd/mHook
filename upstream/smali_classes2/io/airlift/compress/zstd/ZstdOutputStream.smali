.class public Lio/airlift/compress/zstd/ZstdOutputStream;
.super Ljava/io/OutputStream;
.source "ZstdOutputStream.java"


# instance fields
.field private closed:Z

.field private final compressed:[B

.field private final context:Lio/airlift/compress/zstd/CompressionContext;

.field private final maxBufferSize:I

.field private final outputStream:Ljava/io/OutputStream;

.field private partialHash:Lio/airlift/compress/zstd/XxHash64;

.field private uncompressed:[B

.field private uncompressedOffset:I

.field private uncompressedPosition:I


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "outputStream"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const/4 v0, 0x0

    .line 38
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressed:[B

    .line 51
    const-string v0, "outputStream is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/OutputStream;

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->outputStream:Ljava/io/OutputStream;

    .line 52
    new-instance p1, Lio/airlift/compress/zstd/CompressionContext;

    const/4 v0, -0x1

    const/4 v1, 0x3

    invoke-static {v1, v0}, Lio/airlift/compress/zstd/CompressionParameters;->compute(II)Lio/airlift/compress/zstd/CompressionParameters;

    move-result-object v0

    sget v2, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v2, v2

    const v4, 0x7fffffff

    invoke-direct {p1, v0, v2, v3, v4}, Lio/airlift/compress/zstd/CompressionContext;-><init>(Lio/airlift/compress/zstd/CompressionParameters;JI)V

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->context:Lio/airlift/compress/zstd/CompressionContext;

    .line 53
    iget-object v0, p1, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    invoke-virtual {v0}, Lio/airlift/compress/zstd/CompressionParameters;->getWindowSize()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    iput v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->maxBufferSize:I

    .line 56
    iget-object p1, p1, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    invoke-virtual {p1}, Lio/airlift/compress/zstd/CompressionParameters;->getBlockSize()I

    move-result p1

    add-int/2addr p1, v1

    ushr-int/lit8 v0, p1, 0x8

    add-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x8

    .line 59
    new-array p1, p1, [B

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->compressed:[B

    return-void
.end method

.method private compressIfNecessary()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressed:[B

    array-length v1, v0

    iget v2, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->maxBufferSize:I

    if-lt v1, v2, :cond_0

    iget v1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedPosition:I

    array-length v2, v0

    if-ne v1, v2, :cond_0

    array-length v0, v0

    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->context:Lio/airlift/compress/zstd/CompressionContext;

    iget-object v1, v1, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    .line 127
    invoke-virtual {v1}, Lio/airlift/compress/zstd/CompressionParameters;->getWindowSize()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->context:Lio/airlift/compress/zstd/CompressionContext;

    iget-object v1, v1, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    invoke-virtual {v1}, Lio/airlift/compress/zstd/CompressionParameters;->getBlockSize()I

    move-result v1

    if-le v0, v1, :cond_0

    const/4 v0, 0x0

    .line 128
    invoke-direct {p0, v0}, Lio/airlift/compress/zstd/ZstdOutputStream;->writeChunk(Z)V

    :cond_0
    return-void
.end method

.method private growBufferIfNecessary(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "length"
        }
    .end annotation

    .line 108
    iget v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedPosition:I

    add-int/2addr v0, p1

    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressed:[B

    array-length v2, v1

    if-le v0, v2, :cond_1

    array-length v0, v1

    iget v2, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->maxBufferSize:I

    if-lt v0, v2, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    array-length v0, v1

    add-int/2addr v0, p1

    mul-int/lit8 v0, v0, 0x2

    .line 115
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 117
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->context:Lio/airlift/compress/zstd/CompressionContext;

    iget-object v0, v0, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    invoke-virtual {v0}, Lio/airlift/compress/zstd/CompressionParameters;->getBlockSize()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 118
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressed:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressed:[B

    :cond_1
    :goto_0
    return-void
.end method

.method private writeChunk(Z)V
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "lastChunk"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 160
    iget v2, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedPosition:I

    iget v3, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedOffset:I

    sub-int/2addr v2, v3

    goto :goto_1

    .line 163
    :cond_0
    iget-object v2, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->context:Lio/airlift/compress/zstd/CompressionContext;

    iget-object v2, v2, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    invoke-virtual {v2}, Lio/airlift/compress/zstd/CompressionParameters;->getBlockSize()I

    move-result v2

    .line 164
    iget v3, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedPosition:I

    iget v4, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedOffset:I

    sub-int/2addr v3, v4

    iget-object v4, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->context:Lio/airlift/compress/zstd/CompressionContext;

    iget-object v4, v4, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    invoke-virtual {v4}, Lio/airlift/compress/zstd/CompressionParameters;->getWindowSize()I

    move-result v4

    sub-int/2addr v3, v4

    sub-int/2addr v3, v2

    if-le v3, v2, :cond_1

    move v4, v0

    goto :goto_0

    :cond_1
    move v4, v1

    .line 165
    :goto_0
    const-string v5, "Must write at least one full block"

    invoke-static {v4, v5}, Lio/airlift/compress/zstd/Util;->checkState(ZLjava/lang/String;)V

    .line 167
    div-int/2addr v3, v2

    mul-int/2addr v2, v3

    .line 171
    :goto_1
    iget-object v3, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->partialHash:Lio/airlift/compress/zstd/XxHash64;

    if-nez v3, :cond_3

    .line 172
    new-instance v3, Lio/airlift/compress/zstd/XxHash64;

    invoke-direct {v3}, Lio/airlift/compress/zstd/XxHash64;-><init>()V

    iput-object v3, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->partialHash:Lio/airlift/compress/zstd/XxHash64;

    if-eqz p1, :cond_2

    move v9, v2

    goto :goto_2

    :cond_2
    const/4 v3, -0x1

    move v9, v3

    .line 177
    :goto_2
    sget v3, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    .line 178
    iget-object v4, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->compressed:[B

    int-to-long v5, v3

    add-int/lit8 v7, v3, 0x4

    int-to-long v7, v7

    invoke-static {v4, v5, v6, v7, v8}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->writeMagic(Ljava/lang/Object;JJ)I

    move-result v4

    add-int/2addr v3, v4

    .line 179
    iget-object v4, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->compressed:[B

    int-to-long v5, v3

    add-int/lit8 v7, v3, 0xe

    int-to-long v7, v7

    iget-object v10, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->context:Lio/airlift/compress/zstd/CompressionContext;

    iget-object v10, v10, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    invoke-virtual {v10}, Lio/airlift/compress/zstd/CompressionParameters;->getWindowSize()I

    move-result v10

    invoke-static/range {v4 .. v10}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->writeFrameHeader(Ljava/lang/Object;JJII)I

    move-result v4

    add-int/2addr v3, v4

    .line 180
    iget-object v4, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->outputStream:Ljava/io/OutputStream;

    iget-object v5, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->compressed:[B

    sget v6, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    sub-int/2addr v3, v6

    invoke-virtual {v4, v5, v1, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 183
    :cond_3
    iget-object v3, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->partialHash:Lio/airlift/compress/zstd/XxHash64;

    iget-object v4, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressed:[B

    iget v5, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedOffset:I

    invoke-virtual {v3, v4, v5, v2}, Lio/airlift/compress/zstd/XxHash64;->update([BII)Lio/airlift/compress/zstd/XxHash64;

    .line 188
    :cond_4
    iget-object v3, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->context:Lio/airlift/compress/zstd/CompressionContext;

    iget-object v3, v3, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    invoke-virtual {v3}, Lio/airlift/compress/zstd/CompressionParameters;->getBlockSize()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 189
    iget-object v4, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressed:[B

    sget v3, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    iget v5, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedOffset:I

    add-int/2addr v3, v5

    int-to-long v5, v3

    iget-object v8, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->compressed:[B

    sget v3, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v9, v3

    iget-object v3, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->compressed:[B

    array-length v11, v3

    iget-object v12, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->context:Lio/airlift/compress/zstd/CompressionContext;

    if-eqz p1, :cond_5

    if-ne v7, v2, :cond_5

    move v13, v0

    goto :goto_3

    :cond_5
    move v13, v1

    :goto_3
    invoke-static/range {v4 .. v13}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->writeCompressedBlock(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/CompressionContext;Z)I

    move-result v3

    .line 198
    iget-object v4, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->outputStream:Ljava/io/OutputStream;

    iget-object v5, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->compressed:[B

    invoke-virtual {v4, v5, v1, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 199
    iget v3, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedOffset:I

    add-int/2addr v3, v7

    iput v3, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedOffset:I

    sub-int/2addr v2, v7

    if-gtz v2, :cond_4

    if-eqz p1, :cond_6

    .line 206
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->partialHash:Lio/airlift/compress/zstd/XxHash64;

    invoke-virtual {p1}, Lio/airlift/compress/zstd/XxHash64;->hash()J

    move-result-wide v0

    long-to-int p1, v0

    .line 207
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 208
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->outputStream:Ljava/io/OutputStream;

    shr-int/lit8 v1, p1, 0x8

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 209
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->outputStream:Ljava/io/OutputStream;

    shr-int/lit8 v1, p1, 0x10

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 210
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->outputStream:Ljava/io/OutputStream;

    shr-int/lit8 p1, p1, 0x18

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void

    .line 214
    :cond_6
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->context:Lio/airlift/compress/zstd/CompressionContext;

    iget-object p1, p1, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    invoke-virtual {p1}, Lio/airlift/compress/zstd/CompressionParameters;->getWindowSize()I

    move-result p1

    sub-int/2addr v3, p1

    .line 215
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->context:Lio/airlift/compress/zstd/CompressionContext;

    invoke-virtual {p1, v3}, Lio/airlift/compress/zstd/CompressionContext;->slideWindow(I)V

    .line 217
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressed:[B

    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->context:Lio/airlift/compress/zstd/CompressionContext;

    iget-object v0, v0, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    invoke-virtual {v0}, Lio/airlift/compress/zstd/CompressionParameters;->getWindowSize()I

    move-result v0

    iget v2, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedPosition:I

    iget v4, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedOffset:I

    sub-int/2addr v2, v4

    add-int/2addr v0, v2

    invoke-static {p1, v3, p1, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 218
    iget p1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedOffset:I

    sub-int/2addr p1, v3

    iput p1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedOffset:I

    .line 219
    iget p1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedPosition:I

    sub-int/2addr p1, v3

    iput p1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedPosition:I

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    iget-boolean v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->closed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 147
    invoke-direct {p0, v0}, Lio/airlift/compress/zstd/ZstdOutputStream;->writeChunk(Z)V

    .line 149
    iput-boolean v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->closed:Z

    .line 150
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    :cond_0
    return-void
.end method

.method finishWithoutClosingSource()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    iget-boolean v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->closed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 137
    invoke-direct {p0, v0}, Lio/airlift/compress/zstd/ZstdOutputStream;->writeChunk(Z)V

    .line 138
    iput-boolean v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->closed:Z

    :cond_0
    return-void
.end method

.method public write(I)V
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

    .line 66
    iget-boolean v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->closed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 70
    invoke-direct {p0, v0}, Lio/airlift/compress/zstd/ZstdOutputStream;->growBufferIfNecessary(I)V

    .line 72
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressed:[B

    iget v1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedPosition:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedPosition:I

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    .line 74
    invoke-direct {p0}, Lio/airlift/compress/zstd/ZstdOutputStream;->compressIfNecessary()V

    return-void

    .line 67
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Stream is closed"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "buffer"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 81
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lio/airlift/compress/zstd/ZstdOutputStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "buffer",
            "offset",
            "length"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    iget-boolean v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->closed:Z

    if-nez v0, :cond_1

    .line 92
    invoke-direct {p0, p3}, Lio/airlift/compress/zstd/ZstdOutputStream;->growBufferIfNecessary(I)V

    :goto_0
    if-lez p3, :cond_0

    .line 95
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressed:[B

    array-length v0, v0

    iget v1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedPosition:I

    sub-int/2addr v0, v1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 96
    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressed:[B

    iget v2, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedPosition:I

    invoke-static {p1, p2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 98
    iget v1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedPosition:I

    add-int/2addr v1, v0

    iput v1, p0, Lio/airlift/compress/zstd/ZstdOutputStream;->uncompressedPosition:I

    sub-int/2addr p3, v0

    add-int/2addr p2, v0

    .line 102
    invoke-direct {p0}, Lio/airlift/compress/zstd/ZstdOutputStream;->compressIfNecessary()V

    goto :goto_0

    :cond_0
    return-void

    .line 89
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Stream is closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
