.class Lio/airlift/compress/snappy/SnappyHadoopInputStream;
.super Lio/airlift/compress/hadoop/HadoopInputStream;
.source "SnappyHadoopInputStream.java"


# instance fields
.field private compressed:[B

.field private final decompressor:Lio/airlift/compress/snappy/SnappyDecompressor;

.field private final in:Ljava/io/InputStream;

.field private uncompressedBlockLength:I

.field private uncompressedChunk:[B

.field private uncompressedChunkLength:I

.field private uncompressedChunkOffset:I


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Lio/airlift/compress/hadoop/HadoopInputStream;-><init>()V

    .line 27
    new-instance v0, Lio/airlift/compress/snappy/SnappyDecompressor;

    invoke-direct {v0}, Lio/airlift/compress/snappy/SnappyDecompressor;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->decompressor:Lio/airlift/compress/snappy/SnappyDecompressor;

    const/4 v0, 0x0

    .line 31
    new-array v1, v0, [B

    iput-object v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunk:[B

    .line 35
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->compressed:[B

    .line 39
    iput-object p1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->in:Ljava/io/InputStream;

    return-void
.end method

.method private readBigEndianInt()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-gez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 159
    :cond_0
    iget-object v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1

    .line 160
    iget-object v2, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v2

    .line 161
    iget-object v3, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->in:Ljava/io/InputStream;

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

    .line 165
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

    .line 144
    iget-object v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->in:Ljava/io/InputStream;

    sub-int v2, p1, v0

    invoke-virtual {v1, p2, v0, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    add-int/2addr v0, v1

    goto :goto_0

    .line 146
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    const-string p2, "encountered EOF while reading block data"

    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    return-void
.end method

.method private readNextChunk([BII)Z
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "userBuffer",
            "userOffset",
            "userLength"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    iget v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedBlockLength:I

    iget v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkOffset:I

    sub-int/2addr v0, v1

    iput v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedBlockLength:I

    const/4 v0, 0x0

    .line 94
    iput v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkOffset:I

    .line 95
    iput v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkLength:I

    .line 96
    :cond_0
    iget v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedBlockLength:I

    const/4 v2, -0x1

    if-nez v1, :cond_1

    .line 97
    invoke-direct {p0}, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->readBigEndianInt()I

    move-result v1

    iput v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedBlockLength:I

    if-ne v1, v2, :cond_0

    .line 99
    iput v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedBlockLength:I

    return v0

    .line 104
    :cond_1
    invoke-direct {p0}, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->readBigEndianInt()I

    move-result v6

    if-ne v6, v2, :cond_2

    return v0

    .line 109
    :cond_2
    iget-object v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->compressed:[B

    array-length v1, v1

    if-ge v1, v6, :cond_3

    add-int/lit8 v1, v6, 0x8

    .line 111
    new-array v1, v1, [B

    iput-object v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->compressed:[B

    .line 113
    :cond_3
    iget-object v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->compressed:[B

    invoke-direct {p0, v6, v1}, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->readInput(I[B)V

    .line 115
    iget-object v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->compressed:[B

    invoke-static {v1, v0}, Lio/airlift/compress/snappy/SnappyDecompressor;->getUncompressedLength([BI)I

    move-result v1

    iput v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkLength:I

    .line 116
    iget v2, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedBlockLength:I

    if-gt v1, v2, :cond_7

    if-le v1, p3, :cond_5

    .line 122
    iget-object p1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunk:[B

    array-length p1, p1

    if-ge p1, v1, :cond_4

    add-int/lit8 v1, v1, 0x8

    .line 124
    new-array p1, v1, [B

    iput-object p1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunk:[B

    .line 127
    :cond_4
    iget-object p1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunk:[B

    .line 129
    array-length p3, p1

    move v8, v0

    goto :goto_0

    :cond_5
    const/4 v0, 0x1

    move v8, p2

    :goto_0
    move-object v7, p1

    move v9, p3

    .line 132
    iget-object v3, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->decompressor:Lio/airlift/compress/snappy/SnappyDecompressor;

    iget-object v4, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->compressed:[B

    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v9}, Lio/airlift/compress/snappy/SnappyDecompressor;->decompress([BII[BII)I

    move-result p1

    .line 133
    iget p2, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkLength:I

    if-ne p2, p1, :cond_6

    return v0

    .line 134
    :cond_6
    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Expected to read "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkLength:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " bytes, but data only contained "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " bytes"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 117
    :cond_7
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Chunk uncompressed size is greater than block size"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkOffset:I

    iget v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkLength:I

    if-lt v0, v1, :cond_0

    .line 47
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunk:[B

    const/4 v1, 0x0

    array-length v2, v0

    invoke-direct {p0, v0, v1, v2}, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->readNextChunk([BII)Z

    .line 48
    iget v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkLength:I

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 52
    :cond_0
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunk:[B

    iget v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkOffset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkOffset:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .locals 2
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

    .line 59
    iget v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkOffset:I

    iget v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkLength:I

    if-lt v0, v1, :cond_1

    .line 60
    invoke-direct {p0, p1, p2, p3}, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->readNextChunk([BII)Z

    move-result v0

    .line 61
    iget v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkLength:I

    if-nez v1, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    if-eqz v0, :cond_1

    .line 65
    iget p1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkOffset:I

    add-int/2addr p1, v1

    iput p1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkOffset:I

    return v1

    .line 69
    :cond_1
    iget v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkLength:I

    iget v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkOffset:I

    sub-int/2addr v0, v1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 70
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunk:[B

    iget v1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkOffset:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 71
    iget p1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkOffset:I

    add-int/2addr p1, p3

    iput p1, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkOffset:I

    return p3
.end method

.method public resetState()V
    .locals 1

    const/4 v0, 0x0

    .line 78
    iput v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedBlockLength:I

    .line 79
    iput v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkOffset:I

    .line 80
    iput v0, p0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;->uncompressedChunkLength:I

    return-void
.end method
