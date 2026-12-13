.class public Lio/airlift/compress/bzip2/BZip2HadoopStreams;
.super Ljava/lang/Object;
.source "BZip2HadoopStreams.java"

# interfaces
.implements Lio/airlift/compress/hadoop/HadoopStreams;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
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

    .line 44
    new-instance v0, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;

    invoke-direct {v0, p1}, Lio/airlift/compress/bzip2/BZip2HadoopInputStream;-><init>(Ljava/io/InputStream;)V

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

    .line 50
    new-instance v0, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;

    invoke-direct {v0, p1}, Lio/airlift/compress/bzip2/BZip2HadoopOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-object v0
.end method

.method public getDefaultFileExtension()Ljava/lang/String;
    .locals 1

    .line 32
    const-string v0, ".bz2"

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

    .line 38
    const-string v0, "org.apache.hadoop.io.compress.BZip2Codec"

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
