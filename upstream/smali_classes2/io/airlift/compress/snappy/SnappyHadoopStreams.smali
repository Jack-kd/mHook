.class public Lio/airlift/compress/snappy/SnappyHadoopStreams;
.super Ljava/lang/Object;
.source "SnappyHadoopStreams.java"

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
    invoke-direct {p0, v0}, Lio/airlift/compress/snappy/SnappyHadoopStreams;-><init>(I)V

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
    iput p1, p0, Lio/airlift/compress/snappy/SnappyHadoopStreams;->bufferSize:I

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

    .line 57
    new-instance v0, Lio/airlift/compress/snappy/SnappyHadoopInputStream;

    invoke-direct {v0, p1}, Lio/airlift/compress/snappy/SnappyHadoopInputStream;-><init>(Ljava/io/InputStream;)V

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
    new-instance v0, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;

    iget v1, p0, Lio/airlift/compress/snappy/SnappyHadoopStreams;->bufferSize:I

    invoke-direct {v0, p1, v1}, Lio/airlift/compress/snappy/SnappyHadoopOutputStream;-><init>(Ljava/io/OutputStream;I)V

    return-object v0
.end method

.method public getDefaultFileExtension()Ljava/lang/String;
    .locals 1

    .line 45
    const-string v0, ".snappy"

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
    const-string v0, "org.apache.hadoop.io.compress.SnappyCodec"

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
