.class public interface abstract Lio/airlift/compress/hadoop/HadoopStreams;
.super Ljava/lang/Object;
.source "HadoopStreams.java"


# virtual methods
.method public abstract createInputStream(Ljava/io/InputStream;)Lio/airlift/compress/hadoop/HadoopInputStream;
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
.end method

.method public abstract createOutputStream(Ljava/io/OutputStream;)Lio/airlift/compress/hadoop/HadoopOutputStream;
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
.end method

.method public abstract getDefaultFileExtension()Ljava/lang/String;
.end method

.method public abstract getHadoopCodecName()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method
