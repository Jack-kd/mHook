.class public Lio/airlift/compress/lzo/LzopCodec;
.super Lio/airlift/compress/hadoop/CodecAdapter;
.source "LzopCodec.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    new-instance v0, Lio/airlift/compress/lzo/LzopCodec$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lio/airlift/compress/lzo/LzopCodec$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, v0}, Lio/airlift/compress/hadoop/CodecAdapter;-><init>(Ljava/util/function/Function;)V

    return-void
.end method

.method static synthetic lambda$new$0(Ljava/util/Optional;)Lio/airlift/compress/hadoop/HadoopStreams;
    .locals 1

    .line 25
    new-instance v0, Lio/airlift/compress/lzo/LzopHadoopStreams;

    invoke-static {p0}, Lio/airlift/compress/lzo/LzoCodec;->getBufferSize(Ljava/util/Optional;)I

    move-result p0

    invoke-direct {v0, p0}, Lio/airlift/compress/lzo/LzopHadoopStreams;-><init>(I)V

    return-object v0
.end method
