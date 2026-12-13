.class Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;
.super Lio/airlift/compress/hadoop/HadoopOutputStream;
.source "JdkDeflateHadoopOutputStream.java"


# instance fields
.field protected closed:Z

.field private final deflater:Ljava/util/zip/Deflater;

.field private final oneByte:[B

.field private final output:Ljava/io/OutputStream;

.field private final outputBuffer:[B


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "output",
            "bufferSize"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Lio/airlift/compress/hadoop/HadoopOutputStream;-><init>()V

    const/4 v0, 0x1

    .line 27
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->oneByte:[B

    .line 35
    const-string v0, "output is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/OutputStream;

    iput-object p1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->output:Ljava/io/OutputStream;

    .line 36
    new-instance p1, Ljava/util/zip/Deflater;

    invoke-direct {p1}, Ljava/util/zip/Deflater;-><init>()V

    iput-object p1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->deflater:Ljava/util/zip/Deflater;

    .line 37
    new-array p1, p2, [B

    iput-object p1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->outputBuffer:[B

    return-void
.end method

.method private compress()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->deflater:Ljava/util/zip/Deflater;

    iget-object v1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->outputBuffer:[B

    array-length v2, v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/util/zip/Deflater;->deflate([BII)I

    move-result v0

    .line 75
    iget-object v1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->output:Ljava/io/OutputStream;

    iget-object v2, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->outputBuffer:[B

    invoke-virtual {v1, v2, v3, v0}, Ljava/io/OutputStream;->write([BII)V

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

    .line 89
    iget-boolean v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->closed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 90
    iput-boolean v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->closed:Z

    .line 92
    :try_start_0
    invoke-virtual {p0}, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 95
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->output:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->output:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 96
    throw v0

    :cond_0
    return-void
.end method

.method public finish()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 63
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finish()V

    .line 64
    :goto_0
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 65
    invoke-direct {p0}, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->compress()V

    goto :goto_0

    .line 68
    :cond_0
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->reset()V

    return-void
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->output:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public write(I)V
    .locals 2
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

    .line 44
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->oneByte:[B

    int-to-byte p1, p1

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    .line 45
    invoke-virtual {p0, v0, v1, p1}, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 1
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

    .line 52
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/Deflater;->setInput([BII)V

    .line 53
    :goto_0
    iget-object p1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {p1}, Ljava/util/zip/Deflater;->needsInput()Z

    move-result p1

    if-nez p1, :cond_0

    .line 54
    invoke-direct {p0}, Lio/airlift/compress/deflate/JdkDeflateHadoopOutputStream;->compress()V

    goto :goto_0

    :cond_0
    return-void
.end method
