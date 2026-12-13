.class Lio/airlift/compress/zstd/ZstdHadoopOutputStream;
.super Lio/airlift/compress/hadoop/HadoopOutputStream;
.source "ZstdHadoopOutputStream.java"


# instance fields
.field private initialized:Z

.field private final out:Ljava/io/OutputStream;

.field private zstdOutputStream:Lio/airlift/compress/zstd/ZstdOutputStream;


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

    .line 31
    invoke-direct {p0}, Lio/airlift/compress/hadoop/HadoopOutputStream;-><init>()V

    .line 32
    const-string v0, "out is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/OutputStream;

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->out:Ljava/io/OutputStream;

    return-void
.end method

.method private openStreamIfNecessary()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->zstdOutputStream:Lio/airlift/compress/zstd/ZstdOutputStream;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 88
    iput-boolean v0, p0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->initialized:Z

    .line 89
    new-instance v0, Lio/airlift/compress/zstd/ZstdOutputStream;

    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->out:Ljava/io/OutputStream;

    invoke-direct {v0, v1}, Lio/airlift/compress/zstd/ZstdOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->zstdOutputStream:Lio/airlift/compress/zstd/ZstdOutputStream;

    :cond_0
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

    .line 74
    :try_start_0
    iget-boolean v0, p0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->initialized:Z

    if-nez v0, :cond_0

    .line 75
    invoke-direct {p0}, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->openStreamIfNecessary()V

    .line 77
    :cond_0
    invoke-virtual {p0}, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 81
    throw v0
.end method

.method public finish()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->zstdOutputStream:Lio/airlift/compress/zstd/ZstdOutputStream;

    if-eqz v0, :cond_0

    .line 56
    invoke-virtual {v0}, Lio/airlift/compress/zstd/ZstdOutputStream;->finishWithoutClosingSource()V

    const/4 v0, 0x0

    .line 57
    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->zstdOutputStream:Lio/airlift/compress/zstd/ZstdOutputStream;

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

    .line 65
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->out:Ljava/io/OutputStream;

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

    .line 39
    invoke-direct {p0}, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->openStreamIfNecessary()V

    .line 40
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->zstdOutputStream:Lio/airlift/compress/zstd/ZstdOutputStream;

    invoke-virtual {v0, p1}, Lio/airlift/compress/zstd/ZstdOutputStream;->write(I)V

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

    .line 47
    invoke-direct {p0}, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->openStreamIfNecessary()V

    .line 48
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;->zstdOutputStream:Lio/airlift/compress/zstd/ZstdOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Lio/airlift/compress/zstd/ZstdOutputStream;->write([BII)V

    return-void
.end method
