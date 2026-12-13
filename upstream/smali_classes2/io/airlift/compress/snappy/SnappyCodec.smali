.class public Lio/airlift/compress/snappy/SnappyCodec;
.super Lio/airlift/compress/hadoop/CodecAdapter;
.source "SnappyCodec.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    new-instance v0, Lio/airlift/compress/snappy/SnappyCodec$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lio/airlift/compress/snappy/SnappyCodec$$ExternalSyntheticLambda1;-><init>()V

    invoke-direct {p0, v0}, Lio/airlift/compress/hadoop/CodecAdapter;-><init>(Ljava/util/function/Function;)V

    return-void
.end method

.method private static getBufferSize(Ljava/util/Optional;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "configuration"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Lorg/apache/hadoop/conf/Configuration;",
            ">;)I"
        }
    .end annotation

    .line 37
    new-instance v0, Lio/airlift/compress/snappy/SnappyCodec$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lio/airlift/compress/snappy/SnappyCodec$$ExternalSyntheticLambda0;-><init>()V

    .line 38
    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    const/high16 v0, 0x40000

    .line 39
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method static synthetic lambda$getBufferSize$1(Lorg/apache/hadoop/conf/Configuration;)Ljava/lang/Integer;
    .locals 2

    .line 38
    const-string v0, "io.compression.codec.snappy.buffersize"

    const/high16 v1, 0x40000

    invoke-virtual {p0, v0, v1}, Lorg/apache/hadoop/conf/Configuration;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$new$0(Ljava/util/Optional;)Lio/airlift/compress/hadoop/HadoopStreams;
    .locals 1

    .line 29
    new-instance v0, Lio/airlift/compress/snappy/SnappyHadoopStreams;

    invoke-static {p0}, Lio/airlift/compress/snappy/SnappyCodec;->getBufferSize(Ljava/util/Optional;)I

    move-result p0

    invoke-direct {v0, p0}, Lio/airlift/compress/snappy/SnappyHadoopStreams;-><init>(I)V

    return-object v0
.end method
