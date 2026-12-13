.class public final Lio/airlift/compress/snappy/SnappyFramedOutputStream;
.super Ljava/io/OutputStream;
.source "SnappyFramedOutputStream.java"


# static fields
.field public static final DEFAULT_BLOCK_SIZE:I = 0x10000

.field public static final DEFAULT_MIN_COMPRESSION_RATIO:D = 0.85

.field public static final MAX_BLOCK_SIZE:I = 0x10000


# instance fields
.field private final blockSize:I

.field private final buffer:[B

.field private closed:Z

.field private final compressor:Lio/airlift/compress/snappy/SnappyCompressor;

.field private final minCompressionRatio:D

.field private final out:Ljava/io/OutputStream;

.field private final outputBuffer:[B

.field private position:I

.field private final writeChecksums:Z


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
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

    const/4 v0, 0x1

    .line 54
    invoke-direct {p0, p1, v0}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    return-void
.end method

.method private constructor <init>(Ljava/io/OutputStream;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "out",
            "writeChecksums"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/high16 v3, 0x10000

    const-wide v4, 0x3feb333333333333L    # 0.85

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    .line 72
    invoke-direct/range {v0 .. v5}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;-><init>(Ljava/io/OutputStream;ZID)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;ZID)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "out",
            "writeChecksums",
            "blockSize",
            "minCompressionRatio"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 35
    new-instance v0, Lio/airlift/compress/snappy/SnappyCompressor;

    invoke-direct {v0}, Lio/airlift/compress/snappy/SnappyCompressor;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->compressor:Lio/airlift/compress/snappy/SnappyCompressor;

    const/4 v1, 0x0

    .line 78
    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "out is null"

    invoke-static {p1, v3, v2}, Lio/airlift/compress/snappy/SnappyInternalUtils;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/OutputStream;

    iput-object v2, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->out:Ljava/io/OutputStream;

    .line 79
    iput-boolean p2, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->writeChecksums:Z

    const-wide/16 v2, 0x0

    cmpl-double p2, p4, v2

    const/4 v2, 0x1

    if-lez p2, :cond_0

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    cmpg-double p2, p4, v3

    if-gtz p2, :cond_0

    move p2, v2

    goto :goto_0

    :cond_0
    move p2, v1

    .line 80
    :goto_0
    invoke-static {p4, p5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "minCompressionRatio %1s must be between (0,1.0]."

    invoke-static {p2, v4, v3}, Lio/airlift/compress/snappy/SnappyInternalUtils;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 81
    iput-wide p4, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->minCompressionRatio:D

    .line 82
    iput p3, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->blockSize:I

    .line 83
    new-array p2, p3, [B

    iput-object p2, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->buffer:[B

    .line 84
    invoke-virtual {v0, p3}, Lio/airlift/compress/snappy/SnappyCompressor;->maxCompressedLength(I)I

    move-result p2

    new-array p2, p2, [B

    iput-object p2, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->outputBuffer:[B

    .line 86
    sget-object p2, Lio/airlift/compress/snappy/SnappyFramed;->HEADER_BYTES:[B

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    if-lez p3, :cond_1

    const/high16 p1, 0x10000

    if-gt p3, p1, :cond_1

    move v1, v2

    .line 87
    :cond_1
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "blockSize must be in (0, 65536]"

    invoke-static {v1, p2, p1}, Lio/airlift/compress/snappy/SnappyInternalUtils;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private copyToBuffer([BII)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "input",
            "offset",
            "length"
        }
    .end annotation

    .line 169
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->buffer:[B

    iget v1, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->position:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 170
    iget p1, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->position:I

    add-int/2addr p1, p3

    iput p1, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->position:I

    return-void
.end method

.method private flushBuffer()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 180
    iget v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->position:I

    if-lez v0, :cond_0

    .line 181
    iget-object v1, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->buffer:[B

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->writeCompressed([BII)V

    .line 182
    iput v2, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->position:I

    :cond_0
    return-void
.end method

.method public static newChecksumFreeBenchmarkOutputStream(Ljava/io/OutputStream;)Lio/airlift/compress/snappy/SnappyFramedOutputStream;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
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

    .line 66
    new-instance v0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    return-object v0
.end method

.method private writeBlock(Ljava/io/OutputStream;[BIIZI)V
    .locals 1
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
            "out",
            "data",
            "offset",
            "length",
            "compressed",
            "crc32c"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    xor-int/lit8 p5, p5, 0x1

    .line 234
    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 p5, p4, 0x4

    .line 240
    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 v0, p5, 0x8

    .line 241
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 p5, p5, 0x10

    .line 242
    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    .line 245
    invoke-virtual {p1, p6}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 p5, p6, 0x8

    .line 246
    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 p5, p6, 0x10

    .line 247
    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 p5, p6, 0x18

    .line 248
    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    .line 251
    invoke-virtual {p1, p2, p3, p4}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method

.method private writeCompressed([BII)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "input",
            "offset",
            "length"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 200
    iget-boolean v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->writeChecksums:Z

    if-eqz v0, :cond_0

    invoke-static {p1, p2, p3}, Lio/airlift/compress/snappy/Crc32C;->maskedCrc32c([BII)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move v7, v0

    .line 202
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->compressor:Lio/airlift/compress/snappy/SnappyCompressor;

    iget-object v4, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->outputBuffer:[B

    const/4 v5, 0x0

    array-length v6, v4

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v6}, Lio/airlift/compress/snappy/SnappyCompressor;->compress([BII[BII)I

    move-result v5

    int-to-double p1, v5

    int-to-double v8, v3

    div-double/2addr p1, v8

    .line 210
    iget-wide v8, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->minCompressionRatio:D

    cmpg-double p1, p1, v8

    if-gtz p1, :cond_1

    .line 211
    iget-object v2, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->out:Ljava/io/OutputStream;

    iget-object v3, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->outputBuffer:[B

    const/4 v4, 0x0

    const/4 v6, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->writeBlock(Ljava/io/OutputStream;[BIIZI)V

    move-object p1, v1

    return-void

    :cond_1
    move-object p1, p0

    move v4, v2

    .line 215
    iget-object v2, p1, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->out:Ljava/io/OutputStream;

    const/4 v6, 0x0

    move v5, v3

    move-object v3, v1

    move-object v1, p1

    invoke-direct/range {v1 .. v7}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->writeBlock(Ljava/io/OutputStream;[BIIZI)V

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

    .line 155
    iget-boolean v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 159
    :try_start_0
    invoke-virtual {p0}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->flush()V

    .line 160
    iget-object v1, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 163
    iput-boolean v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->closed:Z

    return-void

    :catchall_0
    move-exception v1

    iput-boolean v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->closed:Z

    .line 164
    throw v1
.end method

.method public flush()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    iget-boolean v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->closed:Z

    if-nez v0, :cond_0

    .line 147
    invoke-direct {p0}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->flushBuffer()V

    .line 148
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void

    .line 145
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Stream is closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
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

    .line 94
    iget-boolean v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->closed:Z

    if-nez v0, :cond_1

    .line 97
    iget v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->position:I

    iget v1, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->blockSize:I

    if-lt v0, v1, :cond_0

    .line 98
    invoke-direct {p0}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->flushBuffer()V

    .line 100
    :cond_0
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->buffer:[B

    iget v1, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->position:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->position:I

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    return-void

    .line 95
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Stream is closed"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public write([BII)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "input",
            "offset",
            "length"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 107
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "input is null"

    invoke-static {p1, v1, v0}, Lio/airlift/compress/snappy/SnappyInternalUtils;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    add-int v0, p2, p3

    .line 108
    array-length v1, p1

    invoke-static {p2, v0, v1}, Lio/airlift/compress/snappy/SnappyInternalUtils;->checkPositionIndexes(III)V

    .line 109
    iget-boolean v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->closed:Z

    if-nez v0, :cond_3

    .line 113
    iget v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->blockSize:I

    iget v1, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->position:I

    sub-int/2addr v0, v1

    if-lt v0, p3, :cond_0

    .line 117
    invoke-direct {p0, p1, p2, p3}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->copyToBuffer([BII)V

    return-void

    :cond_0
    if-lez v1, :cond_1

    .line 123
    invoke-direct {p0, p1, p2, v0}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->copyToBuffer([BII)V

    .line 124
    invoke-direct {p0}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->flushBuffer()V

    :goto_0
    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    .line 130
    :cond_1
    iget v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->blockSize:I

    if-lt p3, v0, :cond_2

    .line 131
    invoke-direct {p0, p1, p2, v0}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->writeCompressed([BII)V

    .line 132
    iget v0, p0, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->blockSize:I

    goto :goto_0

    .line 137
    :cond_2
    invoke-direct {p0, p1, p2, p3}, Lio/airlift/compress/snappy/SnappyFramedOutputStream;->copyToBuffer([BII)V

    return-void

    .line 110
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Stream is closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
