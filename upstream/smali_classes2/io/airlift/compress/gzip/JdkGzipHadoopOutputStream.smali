.class Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream;
.super Lio/airlift/compress/hadoop/HadoopOutputStream;
.source "JdkGzipHadoopOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;
    }
.end annotation


# instance fields
.field private final oneByte:[B

.field private final output:Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;I)V
    .locals 2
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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Lio/airlift/compress/hadoop/HadoopOutputStream;-><init>()V

    const/4 v0, 0x1

    .line 27
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream;->oneByte:[B

    .line 33
    new-instance v0, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;

    const-string v1, "output is null"

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/OutputStream;

    invoke-direct {v0, p1, p2}, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;-><init>(Ljava/io/OutputStream;I)V

    iput-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream;->output:Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;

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

    .line 75
    :try_start_0
    invoke-virtual {p0}, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    iget-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream;->output:Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;

    invoke-virtual {v0}, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;->close()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream;->output:Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;

    invoke-virtual {v1}, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;->close()V

    .line 79
    throw v0
.end method

.method public finish()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    :try_start_0
    iget-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream;->output:Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;

    invoke-virtual {v0}, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    iget-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream;->output:Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;

    invoke-virtual {v0}, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;->end()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream;->output:Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;

    invoke-virtual {v1}, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;->end()V

    .line 60
    throw v0
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream;->output:Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;

    invoke-virtual {v0}, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;->flush()V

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

    .line 40
    iget-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream;->oneByte:[B

    int-to-byte p1, p1

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    .line 41
    invoke-virtual {p0, v0, v1, p1}, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream;->write([BII)V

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

    .line 48
    iget-object v0, p0, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream;->output:Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;

    invoke-virtual {v0, p1, p2, p3}, Lio/airlift/compress/gzip/JdkGzipHadoopOutputStream$GZIPOutputStreamWrapper;->write([BII)V

    return-void
.end method
