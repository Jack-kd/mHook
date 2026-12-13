.class Lio/airlift/compress/zstd/ZstdHadoopInputStream;
.super Lio/airlift/compress/hadoop/HadoopInputStream;
.source "ZstdHadoopInputStream.java"


# instance fields
.field private final in:Ljava/io/InputStream;

.field private zstdInputStream:Lio/airlift/compress/zstd/ZstdInputStream;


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
    const-string v0, "in is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/InputStream;

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopInputStream;->in:Ljava/io/InputStream;

    .line 32
    new-instance v0, Lio/airlift/compress/zstd/ZstdInputStream;

    invoke-direct {v0, p1}, Lio/airlift/compress/zstd/ZstdInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopInputStream;->zstdInputStream:Lio/airlift/compress/zstd/ZstdInputStream;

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
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopInputStream;->zstdInputStream:Lio/airlift/compress/zstd/ZstdInputStream;

    invoke-virtual {v0}, Lio/airlift/compress/zstd/ZstdInputStream;->close()V

    return-void
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopInputStream;->zstdInputStream:Lio/airlift/compress/zstd/ZstdInputStream;

    invoke-virtual {v0}, Lio/airlift/compress/zstd/ZstdInputStream;->read()I

    move-result v0

    return v0
.end method

.method public read([B)I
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

    .line 46
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopInputStream;->zstdInputStream:Lio/airlift/compress/zstd/ZstdInputStream;

    invoke-virtual {v0, p1}, Lio/airlift/compress/zstd/ZstdInputStream;->read([B)I

    move-result p1

    return p1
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
            "outputBuffer",
            "outputOffset",
            "outputLength"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopInputStream;->zstdInputStream:Lio/airlift/compress/zstd/ZstdInputStream;

    invoke-virtual {v0, p1, p2, p3}, Lio/airlift/compress/zstd/ZstdInputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public resetState()V
    .locals 2

    .line 59
    new-instance v0, Lio/airlift/compress/zstd/ZstdInputStream;

    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdHadoopInputStream;->in:Ljava/io/InputStream;

    invoke-direct {v0, v1}, Lio/airlift/compress/zstd/ZstdInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdHadoopInputStream;->zstdInputStream:Lio/airlift/compress/zstd/ZstdInputStream;

    return-void
.end method
