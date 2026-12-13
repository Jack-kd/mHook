.class public Lio/airlift/compress/gzip/JdkGzipCodec;
.super Lio/airlift/compress/hadoop/CodecAdapter;
.source "JdkGzipCodec.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    new-instance v0, Lio/airlift/compress/gzip/JdkGzipCodec$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lio/airlift/compress/gzip/JdkGzipCodec$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, v0}, Lio/airlift/compress/hadoop/CodecAdapter;-><init>(Ljava/util/function/Function;)V

    return-void
.end method

.method static synthetic lambda$new$0(Ljava/util/Optional;)Lio/airlift/compress/hadoop/HadoopStreams;
    .locals 0

    .line 23
    new-instance p0, Lio/airlift/compress/gzip/JdkGzipHadoopStreams;

    invoke-direct {p0}, Lio/airlift/compress/gzip/JdkGzipHadoopStreams;-><init>()V

    return-object p0
.end method
