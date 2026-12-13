.class public Lio/airlift/compress/lzo/LzoHadoopStreams;
.super Ljava/lang/Object;
.source "LzoHadoopStreams.java"

# interfaces
.implements Lio/airlift/compress/hadoop/HadoopStreams;


# static fields
.field private static final DEFAULT_OUTPUT_BUFFER_SIZE:I = 0x40000

.field private static final HADOOP_CODEC_NAMES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final bufferSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x2

    .line 30
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "org.apache.hadoop.io.compress.LzoCodec"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "com.hadoop.compression.lzo.LzoCodec"

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lio/airlift/compress/lzo/LzoHadoopStreams;->HADOOP_CODEC_NAMES:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/high16 v0, 0x40000

    .line 39
    invoke-direct {p0, v0}, Lio/airlift/compress/lzo/LzoHadoopStreams;-><init>(I)V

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

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput p1, p0, Lio/airlift/compress/lzo/LzoHadoopStreams;->bufferSize:I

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

    .line 62
    new-instance v0, Lio/airlift/compress/lzo/LzoHadoopInputStream;

    iget v1, p0, Lio/airlift/compress/lzo/LzoHadoopStreams;->bufferSize:I

    invoke-direct {v0, p1, v1}, Lio/airlift/compress/lzo/LzoHadoopInputStream;-><init>(Ljava/io/InputStream;I)V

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

    .line 68
    new-instance v0, Lio/airlift/compress/lzo/LzoHadoopOutputStream;

    iget v1, p0, Lio/airlift/compress/lzo/LzoHadoopStreams;->bufferSize:I

    invoke-direct {v0, p1, v1}, Lio/airlift/compress/lzo/LzoHadoopOutputStream;-><init>(Ljava/io/OutputStream;I)V

    return-object v0
.end method

.method public getDefaultFileExtension()Ljava/lang/String;
    .locals 1

    .line 50
    const-string v0, ".lzo_deflate"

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

    .line 56
    sget-object v0, Lio/airlift/compress/lzo/LzoHadoopStreams;->HADOOP_CODEC_NAMES:Ljava/util/List;

    return-object v0
.end method
