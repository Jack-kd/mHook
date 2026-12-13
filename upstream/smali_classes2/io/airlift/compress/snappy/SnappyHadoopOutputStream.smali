.class Lio/airlift/compress/snappy/SnappyHadoopOutputStream;
.super Lio/airlift/compress/hadoop/HadoopOutputStream;
.source "SnappyHadoopOutputStream.java"


# instance fields
.field private final compressor:Lio/airlift/compress/snappy/SnappyCompressor;

.field private final inputBuffer:[B

.field private final inputMaxSize:I

.field private inputOffset:I

.field private final out:Ljava/io/OutputStream;

.field private final outputBuffer:[B


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "out",
            "bufferSize"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Lio/airlift/compress/hadoop/HadoopOutputStream;-><init>()V

    .line 27
    new-instance v0, Lio/airlift/compress/snappy/SnappyCompressor;

    invoke-direct {v0}, Lio/airlift/compress/snappy/SnappyCompressor;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->compressor:Lio/airlift/compress/snappy/SnappyCompressor;

    .line 38
    const-string v1, "out is null"

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/OutputStream;

    iput-object p1, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->out:Ljava/io/OutputStream;

    .line 39
    new-array p1, p2, [B

    iput-object p1, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputBuffer:[B

    .line 41
    array-length p1, p1

    invoke-static {p2}, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->compressionOverhead(I)I

    move-result p2

    sub-int/2addr p1, p2

    iput p1, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputMaxSize:I

    .line 42
    invoke-virtual {v0, p1}, Lio/airlift/compress/snappy/SnappyCompressor;->maxCompressedLength(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x8

    new-array p1, p1, [B

    iput-object p1, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->outputBuffer:[B

    return-void
.end method

.method private static compressionOverhead(I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 129
    div-int/lit8 p0, p0, 0x6

    add-int/lit8 p0, p0, 0x20

    return p0
.end method

.method private writeBigEndianInt(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->out:Ljava/io/OutputStream;

    ushr-int/lit8 v1, p1, 0x18

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 122
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->out:Ljava/io/OutputStream;

    ushr-int/lit8 v1, p1, 0x10

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 123
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->out:Ljava/io/OutputStream;

    ushr-int/lit8 v1, p1, 0x8

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 124
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method private writeNextChunk([BII)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "input",
            "inputOffset",
            "inputLength"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->compressor:Lio/airlift/compress/snappy/SnappyCompressor;

    iget-object v4, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->outputBuffer:[B

    const/4 v5, 0x0

    array-length v6, v4

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v6}, Lio/airlift/compress/snappy/SnappyCompressor;->compress([BII[BII)I

    move-result p1

    .line 111
    invoke-direct {p0, v3}, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->writeBigEndianInt(I)V

    .line 112
    invoke-direct {p0, p1}, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->writeBigEndianInt(I)V

    .line 113
    iget-object p2, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->out:Ljava/io/OutputStream;

    iget-object p3, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->outputBuffer:[B

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0, p1}, Ljava/io/OutputStream;->write([BII)V

    .line 115
    iput v0, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputOffset:I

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

    .line 99
    :try_start_0
    invoke-virtual {p0}, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 103
    throw v0
.end method

.method public finish()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    iget v0, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputOffset:I

    if-lez v0, :cond_0

    .line 83
    iget-object v1, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputBuffer:[B

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->writeNextChunk([BII)V

    :cond_0
    return-void
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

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

    .line 49
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputBuffer:[B

    iget v1, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputOffset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputOffset:I

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    .line 50
    iget p1, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputMaxSize:I

    if-lt v2, p1, :cond_0

    const/4 p1, 0x0

    .line 51
    invoke-direct {p0, v0, p1, v2}, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->writeNextChunk([BII)V

    :cond_0
    return-void
.end method

.method public write([BII)V
    .locals 4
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

    :goto_0
    if-lez p3, :cond_2

    .line 60
    iget v0, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputMaxSize:I

    iget v1, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputOffset:I

    sub-int/2addr v0, v1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 62
    iget v1, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputOffset:I

    if-nez v1, :cond_0

    iget v2, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputMaxSize:I

    if-le p3, v2, :cond_0

    .line 63
    invoke-direct {p0, p1, p2, v0}, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->writeNextChunk([BII)V

    goto :goto_1

    .line 66
    :cond_0
    iget-object v2, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputBuffer:[B

    invoke-static {p1, p2, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 67
    iget v1, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputOffset:I

    add-int/2addr v1, v0

    iput v1, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputOffset:I

    .line 69
    iget v2, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputMaxSize:I

    if-lt v1, v2, :cond_1

    .line 70
    iget-object v2, p0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->inputBuffer:[B

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3, v1}, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;->writeNextChunk([BII)V

    :cond_1
    :goto_1
    sub-int/2addr p3, v0

    add-int/2addr p2, v0

    goto :goto_0

    :cond_2
    return-void
.end method
