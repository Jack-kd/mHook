.class Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;
.super Lio/airlift/compress/hadoop/HadoopOutputStream;
.source "BZip2HadoopOutputStream.java"


# instance fields
.field private initialized:Z

.field private output:Lio/airlift/compress/bzip2/CBZip2OutputStream;

.field private final rawOutput:Ljava/io/OutputStream;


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

    .line 32
    invoke-direct {p0}, Lio/airlift/compress/hadoop/HadoopOutputStream;-><init>()V

    .line 33
    const-string v0, "out is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/OutputStream;

    iput-object p1, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->rawOutput:Ljava/io/OutputStream;

    return-void
.end method

.method private openStreamIfNecessary()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->output:Lio/airlift/compress/bzip2/CBZip2OutputStream;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 89
    iput-boolean v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->initialized:Z

    .line 91
    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->rawOutput:Ljava/io/OutputStream;

    const/4 v1, 0x2

    new-array v1, v1, [B

    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 93
    new-instance v0, Lio/airlift/compress/bzip2/CBZip2OutputStream;

    iget-object v1, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->rawOutput:Ljava/io/OutputStream;

    invoke-direct {v0, v1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->output:Lio/airlift/compress/bzip2/CBZip2OutputStream;

    :cond_0
    return-void

    :array_0
    .array-data 1
        0x42t
        0x5at
    .end array-data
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
    iget-boolean v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->initialized:Z

    if-nez v0, :cond_0

    .line 76
    invoke-direct {p0}, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->openStreamIfNecessary()V

    .line 78
    :cond_0
    invoke-virtual {p0}, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->rawOutput:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->rawOutput:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 82
    throw v0
.end method

.method public finish()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->output:Lio/airlift/compress/bzip2/CBZip2OutputStream;

    if-eqz v0, :cond_0

    .line 57
    invoke-virtual {v0}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->finish()V

    const/4 v0, 0x0

    .line 58
    iput-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->output:Lio/airlift/compress/bzip2/CBZip2OutputStream;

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

    .line 66
    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->rawOutput:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public write(I)V
    .locals 1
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
    invoke-direct {p0}, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->openStreamIfNecessary()V

    .line 41
    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->output:Lio/airlift/compress/bzip2/CBZip2OutputStream;

    invoke-virtual {v0, p1}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->write(I)V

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
            "b",
            "off",
            "len"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->openStreamIfNecessary()V

    .line 49
    iget-object v0, p0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;->output:Lio/airlift/compress/bzip2/CBZip2OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Lio/airlift/compress/bzip2/CBZip2OutputStream;->write([BII)V

    return-void
.end method
