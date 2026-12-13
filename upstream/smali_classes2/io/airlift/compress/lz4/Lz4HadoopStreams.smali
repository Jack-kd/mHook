.class public Lio/airlift/compress/lz4/Lz4HadoopStreams;
.super Ljava/lang/Object;
.source "Lz4HadoopStreams.java"

# interfaces
.implements Lio/airlift/compress/hadoop/HadoopStreams;


# static fields
.field private static final DEFAULT_OUTPUT_BUFFER_SIZE:I = 0x40000


# instance fields
.field private final bufferSize:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/high16 v0, 0x40000

    .line 34
    invoke-direct {p0, v0}, Lio/airlift/compress/lz4/Lz4HadoopStreams;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bufferSize"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput p1, p0, Lio/airlift/compress/lz4/Lz4HadoopStreams;->bufferSize:I

    return-void
.end method


# virtual methods
.method public createInputStream(Ljava/io/InputStream;)Lio/airlift/compress/hadoop/HadoopInputStream;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .line 57
    new-instance v0, Lio/airlift/compress/lz4/Lz4HadoopInputStream;

    iget v1, p0, Lio/airlift/compress/lz4/Lz4HadoopStreams;->bufferSize:I

    invoke-direct {v0, p1, v1}, Lio/airlift/compress/lz4/Lz4HadoopInputStream;-><init>(Ljava/io/InputStream;I)V

    return-object v0
.end method

.method public createOutputStream(Ljava/io/OutputStream;)Lio/airlift/compress/hadoop/HadoopOutputStream;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "out"
        }
    .end annotation

    .line 63
    new-instance v0, Lio/airlift/compress/lz4/Lz4HadoopOutputStream;

    iget v1, p0, Lio/airlift/compress/lz4/Lz4HadoopStreams;->bufferSize:I

    invoke-direct {v0, p1, v1}, Lio/airlift/compress/lz4/Lz4HadoopOutputStream;-><init>(Ljava/io/OutputStream;I)V

    return-object v0
.end method

.method public getDefaultFileExtension()Ljava/lang/String;
    .locals 1

    .line 45
    const-string v0, ".lz4"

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

    .line 51
    const-string v0, "org.apache.hadoop.io.compress.Lz4Codec"

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
