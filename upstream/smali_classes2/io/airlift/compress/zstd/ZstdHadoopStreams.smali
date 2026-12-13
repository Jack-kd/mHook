.class public Lio/airlift/compress/zstd/ZstdHadoopStreams;
.super Ljava/lang/Object;
.source "ZstdHadoopStreams.java"

# interfaces
.implements Lio/airlift/compress/hadoop/HadoopStreams;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createInputStream(Ljava/io/InputStream;)Lio/airlift/compress/hadoop/HadoopInputStream;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    new-instance v0, Lio/airlift/compress/zstd/ZstdHadoopInputStream;

    invoke-direct {v0, p1}, Lio/airlift/compress/zstd/ZstdHadoopInputStream;-><init>(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public createOutputStream(Ljava/io/OutputStream;)Lio/airlift/compress/hadoop/HadoopOutputStream;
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

    .line 53
    new-instance v0, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;

    invoke-direct {v0, p1}, Lio/airlift/compress/zstd/ZstdHadoopOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-object v0
.end method

.method public getDefaultFileExtension()Ljava/lang/String;
    .locals 1

    .line 33
    const-string v0, ".zst"

    return-object v0
.end method

.method public getHadoopCodecName()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 39
    const-string v0, "org.apache.hadoop.io.compress.ZStandardCodec"

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
