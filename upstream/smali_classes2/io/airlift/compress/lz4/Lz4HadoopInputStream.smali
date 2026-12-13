.class Lio/airlift/compress/lz4/Lz4HadoopInputStream;
.super Lio/airlift/compress/hadoop/HadoopInputStream;
.source "Lz4HadoopInputStream.java"


# instance fields
.field private compressed:[B

.field private final decompressor:Lio/airlift/compress/lz4/Lz4Decompressor;

.field private final in:Ljava/io/InputStream;

.field private uncompressedBlockLength:I

.field private final uncompressedChunk:[B

.field private uncompressedChunkLength:I

.field private uncompressedChunkOffset:I


# direct methods
.method public constructor <init>(Ljava/io/InputStream;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "in",
            "maxUncompressedLength"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Lio/airlift/compress/hadoop/HadoopInputStream;-><init>()V

    .line 28
    new-instance v0, Lio/airlift/compress/lz4/Lz4Decompressor;

    invoke-direct {v0}, Lio/airlift/compress/lz4/Lz4Decompressor;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->decompressor:Lio/airlift/compress/lz4/Lz4Decompressor;

    const/4 v0, 0x0

    .line 36
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->compressed:[B

    .line 40
    const-string v0, "in is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/InputStream;

    iput-object p1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->in:Ljava/io/InputStream;

    add-int/lit8 p2, p2, 0x8

    .line 42
    new-array p1, p2, [B

    iput-object p1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunk:[B

    return-void
.end method

.method private bufferCompressedData()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    iget v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedBlockLength:I

    iget v1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkOffset:I

    sub-int/2addr v0, v1

    iput v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedBlockLength:I

    const/4 v0, 0x0

    .line 103
    iput v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkOffset:I

    .line 104
    iput v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkLength:I

    .line 105
    :cond_0
    iget v1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedBlockLength:I

    const/4 v2, -0x1

    if-nez v1, :cond_1

    .line 106
    invoke-direct {p0}, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->readBigEndianInt()I

    move-result v1

    iput v1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedBlockLength:I

    if-ne v1, v2, :cond_0

    .line 108
    iput v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedBlockLength:I

    return v2

    .line 113
    :cond_1
    invoke-direct {p0}, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->readBigEndianInt()I

    move-result v0

    if-ne v0, v2, :cond_2

    return v2

    .line 118
    :cond_2
    iget-object v1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->compressed:[B

    array-length v1, v1

    if-ge v1, v0, :cond_3

    add-int/lit8 v1, v0, 0x8

    .line 120
    new-array v1, v1, [B

    iput-object v1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->compressed:[B

    .line 122
    :cond_3
    iget-object v1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->compressed:[B

    invoke-direct {p0, v0, v1}, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->readInput(I[B)V

    return v0
.end method

.method private readBigEndianInt()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-gez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 146
    :cond_0
    iget-object v1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1

    .line 147
    iget-object v2, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v2

    .line 148
    iget-object v3, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v3}, Ljava/io/InputStream;->read()I

    move-result v3

    or-int v4, v1, v2

    or-int/2addr v4, v3

    if-ltz v4, :cond_1

    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    shl-int/lit8 v1, v2, 0x8

    add-int/2addr v0, v1

    add-int/2addr v0, v3

    return v0

    .line 152
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Stream is truncated"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readInput(I[B)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "length",
            "buffer"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    .line 131
    iget-object v1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->in:Ljava/io/InputStream;

    sub-int v2, p1, v0

    invoke-virtual {v1, p2, v0, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    add-int/2addr v0, v1

    goto :goto_0

    .line 133
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    const-string p2, "encountered EOF while reading block data"

    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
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

    .line 96
    iget-object v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public read()I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    :goto_0
    iget v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkOffset:I

    iget v1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkLength:I

    if-lt v0, v1, :cond_1

    .line 50
    invoke-direct {p0}, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->bufferCompressedData()I

    move-result v5

    if-gez v5, :cond_0

    const/4 v0, -0x1

    return v0

    .line 54
    :cond_0
    iget-object v2, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->decompressor:Lio/airlift/compress/lz4/Lz4Decompressor;

    iget-object v3, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->compressed:[B

    iget-object v6, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunk:[B

    const/4 v7, 0x0

    array-length v8, v6

    const/4 v4, 0x0

    invoke-virtual/range {v2 .. v8}, Lio/airlift/compress/lz4/Lz4Decompressor;->decompress([BII[BII)I

    move-result v0

    iput v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkLength:I

    goto :goto_0

    .line 56
    :cond_1
    iget-object v1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunk:[B

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkOffset:I

    aget-byte v0, v1, v0

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "output",
            "offset",
            "length"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    :goto_0
    iget v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkOffset:I

    iget v1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkLength:I

    if-lt v0, v1, :cond_2

    .line 64
    invoke-direct {p0}, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->bufferCompressedData()I

    move-result v5

    if-gez v5, :cond_0

    const/4 p1, -0x1

    return p1

    .line 70
    :cond_0
    iget v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedBlockLength:I

    if-lt p3, v0, :cond_1

    .line 71
    iget-object v2, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->decompressor:Lio/airlift/compress/lz4/Lz4Decompressor;

    iget-object v3, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->compressed:[B

    const/4 v4, 0x0

    move-object v6, p1

    move v7, p2

    move v8, p3

    invoke-virtual/range {v2 .. v8}, Lio/airlift/compress/lz4/Lz4Decompressor;->decompress([BII[BII)I

    move-result p1

    iput p1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkLength:I

    .line 72
    iput p1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkOffset:I

    return p1

    .line 76
    :cond_1
    iget-object v2, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->decompressor:Lio/airlift/compress/lz4/Lz4Decompressor;

    iget-object v3, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->compressed:[B

    iget-object v6, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunk:[B

    const/4 v7, 0x0

    array-length v8, v6

    const/4 v4, 0x0

    invoke-virtual/range {v2 .. v8}, Lio/airlift/compress/lz4/Lz4Decompressor;->decompress([BII[BII)I

    move-result v0

    iput v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkLength:I

    goto :goto_0

    :cond_2
    sub-int/2addr v1, v0

    .line 78
    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 79
    iget-object v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunk:[B

    iget v1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkOffset:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 80
    iget p1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkOffset:I

    add-int/2addr p1, p3

    iput p1, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkOffset:I

    return p3
.end method

.method public resetState()V
    .locals 1

    const/4 v0, 0x0

    .line 87
    iput v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedBlockLength:I

    .line 88
    iput v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkOffset:I

    .line 89
    iput v0, p0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;->uncompressedChunkLength:I

    return-void
.end method
