.class Lio/airlift/compress/bzip2/BZip2HadoopInputStream;
.super Lio/airlift/compress/hadoop/HadoopInputStream;
.source "BZip2HadoopInputStream.java"


# instance fields
.field private final bufferedIn:Ljava/io/BufferedInputStream;

.field private input:Lio/airlift/compress/bzip2/CBZip2InputStream;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Lio/airlift/compress/hadoop/HadoopInputStream;-><init>()V

    .line 31
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->bufferedIn:Ljava/io/BufferedInputStream;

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

    const/4 v0, 0x0

    .line 85
    iput-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->input:Lio/airlift/compress/bzip2/CBZip2InputStream;

    .line 86
    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->bufferedIn:Ljava/io/BufferedInputStream;

    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V

    return-void
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 66
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 67
    invoke-virtual {p0, v1, v2, v0}, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->read([BII)I

    move-result v0

    if-gez v0, :cond_0

    return v0

    .line 71
    :cond_0
    aget-byte v0, v1, v2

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

    if-nez p3, :cond_0

    const/4 p1, 0x0

    return p1

    .line 42
    :cond_0
    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->input:Lio/airlift/compress/bzip2/CBZip2InputStream;

    if-nez v0, :cond_3

    .line 44
    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->bufferedIn:Ljava/io/BufferedInputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/io/BufferedInputStream;->mark(I)V

    .line 45
    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->bufferedIn:Ljava/io/BufferedInputStream;

    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->read()I

    move-result v0

    const/16 v1, 0x42

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->bufferedIn:Ljava/io/BufferedInputStream;

    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->read()I

    move-result v0

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_2

    .line 46
    :cond_1
    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->bufferedIn:Ljava/io/BufferedInputStream;

    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->reset()V

    .line 48
    :cond_2
    new-instance v0, Lio/airlift/compress/bzip2/CBZip2InputStream;

    iget-object v1, p0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->bufferedIn:Ljava/io/BufferedInputStream;

    invoke-direct {v0, v1}, Lio/airlift/compress/bzip2/CBZip2InputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->input:Lio/airlift/compress/bzip2/CBZip2InputStream;

    .line 51
    :cond_3
    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->input:Lio/airlift/compress/bzip2/CBZip2InputStream;

    invoke-virtual {v0, p1, p2, p3}, Lio/airlift/compress/bzip2/CBZip2InputStream;->read([BII)I

    move-result p3

    const/4 v0, -0x2

    if-ne p3, v0, :cond_4

    .line 56
    iget-object p3, p0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->input:Lio/airlift/compress/bzip2/CBZip2InputStream;

    const/4 v0, 0x1

    invoke-virtual {p3, p1, p2, v0}, Lio/airlift/compress/bzip2/CBZip2InputStream;->read([BII)I

    move-result p1

    return p1

    :cond_4
    return p3
.end method

.method public resetState()V
    .locals 1

    const/4 v0, 0x0

    .line 78
    iput-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;->input:Lio/airlift/compress/bzip2/CBZip2InputStream;

    return-void
.end method
