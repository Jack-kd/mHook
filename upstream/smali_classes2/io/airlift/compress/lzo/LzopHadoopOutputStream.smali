.class Lio/airlift/compress/lzo/LzopHadoopOutputStream;
.super Lio/airlift/compress/hadoop/HadoopOutputStream;
.source "LzopHadoopOutputStream.java"


# static fields
.field private static final LEVEL:I = 0x5

.field private static final LZOP_FILE_VERSION:I = 0x1010

.field private static final LZOP_FORMAT_VERSION:I = 0x940

.field private static final LZO_FORMAT_VERSION:I = 0x2050


# instance fields
.field private final compressor:Lio/airlift/compress/lzo/LzoCompressor;

.field private final inputBuffer:[B

.field private final inputMaxSize:I

.field private inputOffset:I

.field private final out:Ljava/io/OutputStream;

.field private final outputBuffer:[B


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;I)V
    .locals 6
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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Lio/airlift/compress/hadoop/HadoopOutputStream;-><init>()V

    .line 37
    new-instance v0, Lio/airlift/compress/lzo/LzoCompressor;

    invoke-direct {v0}, Lio/airlift/compress/lzo/LzoCompressor;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->compressor:Lio/airlift/compress/lzo/LzoCompressor;

    .line 49
    const-string v1, "out is null"

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/OutputStream;

    iput-object v1, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->out:Ljava/io/OutputStream;

    .line 50
    new-array v1, p2, [B

    iput-object v1, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputBuffer:[B

    .line 52
    array-length v1, v1

    invoke-static {p2}, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->compressionOverhead(I)I

    move-result p2

    sub-int/2addr v1, p2

    iput v1, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputMaxSize:I

    .line 53
    invoke-virtual {v0, v1}, Lio/airlift/compress/lzo/LzoCompressor;->maxCompressedLength(I)I

    move-result p2

    add-int/lit8 p2, p2, 0x8

    new-array p2, p2, [B

    iput-object p2, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->outputBuffer:[B

    .line 55
    sget-object p2, Lio/airlift/compress/lzo/LzoConstants;->LZOP_MAGIC:[B

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 57
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    const/16 v0, 0x19

    invoke-direct {p2, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 58
    new-instance v0, Ljava/io/DataOutputStream;

    invoke-direct {v0, p2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/16 v1, 0x1010

    .line 59
    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeShort(I)V

    const/16 v1, 0x2050

    .line 60
    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeShort(I)V

    const/16 v1, 0x940

    .line 61
    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeShort(I)V

    const/4 v1, 0x1

    .line 62
    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    const/4 v1, 0x5

    .line 63
    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    const/4 v1, 0x0

    .line 66
    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeInt(I)V

    const v2, 0x81a4

    .line 68
    invoke-virtual {v0, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 70
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    long-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 72
    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 74
    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 76
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    .line 77
    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 79
    new-instance p1, Ljava/util/zip/Adler32;

    invoke-direct {p1}, Ljava/util/zip/Adler32;-><init>()V

    .line 80
    invoke-virtual {p1, p2}, Ljava/util/zip/Adler32;->update([B)V

    .line 81
    invoke-virtual {p1}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide p1

    long-to-int p1, p1

    invoke-direct {p0, p1}, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->writeBigEndianInt(I)V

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

    .line 175
    div-int/lit8 p0, p0, 0x10

    add-int/lit8 p0, p0, 0x43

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

    .line 167
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->out:Ljava/io/OutputStream;

    ushr-int/lit8 v1, p1, 0x18

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 168
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->out:Ljava/io/OutputStream;

    ushr-int/lit8 v1, p1, 0x10

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 169
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->out:Ljava/io/OutputStream;

    ushr-int/lit8 v1, p1, 0x8

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 170
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->out:Ljava/io/OutputStream;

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

    .line 149
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->compressor:Lio/airlift/compress/lzo/LzoCompressor;

    iget-object v4, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->outputBuffer:[B

    const/4 v5, 0x0

    array-length v6, v4

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v6}, Lio/airlift/compress/lzo/LzoCompressor;->compress([BII[BII)I

    move-result p1

    .line 151
    invoke-direct {p0, v3}, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->writeBigEndianInt(I)V

    const/4 p2, 0x0

    if-ge p1, v3, :cond_0

    .line 153
    invoke-direct {p0, p1}, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->writeBigEndianInt(I)V

    .line 154
    iget-object p3, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->out:Ljava/io/OutputStream;

    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->outputBuffer:[B

    invoke-virtual {p3, v0, p2, p1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 157
    :cond_0
    invoke-direct {p0, v3}, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->writeBigEndianInt(I)V

    .line 158
    iget-object p1, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {p1, v1, v2, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 161
    :goto_0
    iput p2, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputOffset:I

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

    .line 138
    :try_start_0
    invoke-virtual {p0}, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->finish()V

    const/4 v0, 0x0

    .line 139
    invoke-direct {p0, v0}, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->writeBigEndianInt(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 142
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 143
    throw v0
.end method

.method public finish()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    iget v0, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputOffset:I

    if-lez v0, :cond_0

    .line 122
    iget-object v1, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputBuffer:[B

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->writeNextChunk([BII)V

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

    .line 130
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->out:Ljava/io/OutputStream;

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

    .line 88
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputBuffer:[B

    iget v1, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputOffset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputOffset:I

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    .line 89
    iget p1, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputMaxSize:I

    if-lt v2, p1, :cond_0

    const/4 p1, 0x0

    .line 90
    invoke-direct {p0, v0, p1, v2}, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->writeNextChunk([BII)V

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

    .line 99
    iget v0, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputMaxSize:I

    iget v1, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputOffset:I

    sub-int/2addr v0, v1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 101
    iget v1, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputOffset:I

    if-nez v1, :cond_0

    iget v2, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputMaxSize:I

    if-le p3, v2, :cond_0

    .line 102
    invoke-direct {p0, p1, p2, v0}, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->writeNextChunk([BII)V

    goto :goto_1

    .line 105
    :cond_0
    iget-object v2, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputBuffer:[B

    invoke-static {p1, p2, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 106
    iget v1, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputOffset:I

    add-int/2addr v1, v0

    iput v1, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputOffset:I

    .line 108
    iget v2, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputMaxSize:I

    if-lt v1, v2, :cond_1

    .line 109
    iget-object v2, p0, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->inputBuffer:[B

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3, v1}, Lio/airlift/compress/lzo/LzopHadoopOutputStream;->writeNextChunk([BII)V

    :cond_1
    :goto_1
    sub-int/2addr p3, v0

    add-int/2addr p2, v0

    goto :goto_0

    :cond_2
    return-void
.end method
