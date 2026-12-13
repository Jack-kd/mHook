.class Lio/airlift/compress/gzip/JdkGzipHadoopInputStream;
.super Lio/airlift/compress/hadoop/HadoopInputStream;
.source "JdkGzipHadoopInputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/airlift/compress/gzip/JdkGzipHadoopInputStream$GzipBufferedInputStream;
    }
.end annotation


# instance fields
.field private final input:Ljava/util/zip/GZIPInputStream;

.field private final oneByte:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "input",
            "bufferSize"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Lio/airlift/compress/hadoop/HadoopInputStream;-><init>()V

    const/4 v0, 0x1

    .line 29
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopInputStream;->oneByte:[B

    .line 35
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    new-instance v1, Lio/airlift/compress/gzip/JdkGzipHadoopInputStream$GzipBufferedInputStream;

    invoke-direct {v1, p1, p2}, Lio/airlift/compress/gzip/JdkGzipHadoopInputStream$GzipBufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v0, v1, p2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;I)V

    iput-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopInputStream;->input:Ljava/util/zip/GZIPInputStream;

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

    .line 66
    iget-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopInputStream;->input:Ljava/util/zip/GZIPInputStream;

    invoke-virtual {v0}, Ljava/util/zip/GZIPInputStream;->close()V

    return-void
.end method

.method public read()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopInputStream;->input:Ljava/util/zip/GZIPInputStream;

    iget-object v1, p0, Lio/airlift/compress/gzip/JdkGzipHadoopInputStream;->oneByte:[B

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/util/zip/GZIPInputStream;->read([BII)I

    move-result v0

    if-gez v0, :cond_0

    return v0

    .line 46
    :cond_0
    iget-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopInputStream;->oneByte:[B

    aget-byte v0, v0, v3

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .locals 1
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

    .line 53
    iget-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopInputStream;->input:Ljava/util/zip/GZIPInputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/GZIPInputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public resetState()V
    .locals 2

    .line 59
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "resetState not supported for gzip"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
