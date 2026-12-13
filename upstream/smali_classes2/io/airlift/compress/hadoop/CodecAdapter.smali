.class public Lio/airlift/compress/hadoop/CodecAdapter;
.super Ljava/lang/Object;
.source "CodecAdapter.java"

# interfaces
.implements Lorg/apache/hadoop/conf/Configurable;
.implements Lorg/apache/hadoop/io/compress/CompressionCodec;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/airlift/compress/hadoop/CodecAdapter$CompressorAdapter;,
        Lio/airlift/compress/hadoop/CodecAdapter$DecompressorAdapter;
    }
.end annotation


# instance fields
.field private conf:Lorg/apache/hadoop/conf/Configuration;

.field private hadoopStreams:Lio/airlift/compress/hadoop/HadoopStreams;

.field private final streamsFactory:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Ljava/util/Optional<",
            "Lorg/apache/hadoop/conf/Configuration;",
            ">;",
            "Lio/airlift/compress/hadoop/HadoopStreams;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/function/Function;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "streamsFactory"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/util/Optional<",
            "Lorg/apache/hadoop/conf/Configuration;",
            ">;",
            "Lio/airlift/compress/hadoop/HadoopStreams;",
            ">;)V"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    const-string v0, "streamsFactory is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/function/Function;

    iput-object v0, p0, Lio/airlift/compress/hadoop/CodecAdapter;->streamsFactory:Ljava/util/function/Function;

    .line 45
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/airlift/compress/hadoop/HadoopStreams;

    iput-object p1, p0, Lio/airlift/compress/hadoop/CodecAdapter;->hadoopStreams:Lio/airlift/compress/hadoop/HadoopStreams;

    return-void
.end method

.method private static getPositionSupplier(Ljava/io/InputStream;)Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "inputStream"
        }
    .end annotation

    .line 109
    instance-of v0, p0, Lorg/apache/hadoop/fs/Seekable;

    if-eqz v0, :cond_0

    .line 110
    check-cast p0, Lorg/apache/hadoop/fs/Seekable;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lio/airlift/compress/hadoop/CodecAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lio/airlift/compress/hadoop/CodecAdapter$$ExternalSyntheticLambda0;-><init>(Lorg/apache/hadoop/fs/Seekable;)V

    return-object v0

    .line 112
    :cond_0
    new-instance p0, Lio/airlift/compress/hadoop/CodecAdapter$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lio/airlift/compress/hadoop/CodecAdapter$$ExternalSyntheticLambda1;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$getPositionSupplier$0()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    return-wide v0
.end method


# virtual methods
.method public createCompressor()Lorg/apache/hadoop/io/compress/Compressor;
    .locals 2

    .line 87
    new-instance v0, Lio/airlift/compress/hadoop/CodecAdapter$CompressorAdapter;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/airlift/compress/hadoop/CodecAdapter$CompressorAdapter;-><init>(Lio/airlift/compress/hadoop/CodecAdapter$1;)V

    return-object v0
.end method

.method public final createDecompressor()Lorg/apache/hadoop/io/compress/Decompressor;
    .locals 2

    .line 124
    new-instance v0, Lio/airlift/compress/hadoop/CodecAdapter$DecompressorAdapter;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/airlift/compress/hadoop/CodecAdapter$DecompressorAdapter;-><init>(Lio/airlift/compress/hadoop/CodecAdapter$1;)V

    return-object v0
.end method

.method public final createInputStream(Ljava/io/InputStream;)Lorg/apache/hadoop/io/compress/CompressionInputStream;
    .locals 2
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

    .line 94
    new-instance v0, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;

    iget-object v1, p0, Lio/airlift/compress/hadoop/CodecAdapter;->hadoopStreams:Lio/airlift/compress/hadoop/HadoopStreams;

    invoke-interface {v1, p1}, Lio/airlift/compress/hadoop/HadoopStreams;->createInputStream(Ljava/io/InputStream;)Lio/airlift/compress/hadoop/HadoopInputStream;

    move-result-object v1

    invoke-static {p1}, Lio/airlift/compress/hadoop/CodecAdapter;->getPositionSupplier(Ljava/io/InputStream;)Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;-><init>(Lio/airlift/compress/hadoop/HadoopInputStream;Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;)V

    return-object v0
.end method

.method public final createInputStream(Ljava/io/InputStream;Lorg/apache/hadoop/io/compress/Decompressor;)Lorg/apache/hadoop/io/compress/CompressionInputStream;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "in",
            "decompressor"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    instance-of p2, p2, Lio/airlift/compress/hadoop/CodecAdapter$DecompressorAdapter;

    if-eqz p2, :cond_0

    .line 104
    new-instance p2, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;

    iget-object v0, p0, Lio/airlift/compress/hadoop/CodecAdapter;->hadoopStreams:Lio/airlift/compress/hadoop/HadoopStreams;

    invoke-interface {v0, p1}, Lio/airlift/compress/hadoop/HadoopStreams;->createInputStream(Ljava/io/InputStream;)Lio/airlift/compress/hadoop/HadoopInputStream;

    move-result-object v0

    invoke-static {p1}, Lio/airlift/compress/hadoop/CodecAdapter;->getPositionSupplier(Ljava/io/InputStream;)Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;-><init>(Lio/airlift/compress/hadoop/HadoopInputStream;Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;)V

    return-object p2

    .line 102
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Decompressor is not the decompressor adapter"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final createOutputStream(Ljava/io/OutputStream;)Lorg/apache/hadoop/io/compress/CompressionOutputStream;
    .locals 2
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

    .line 65
    new-instance v0, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter;

    iget-object v1, p0, Lio/airlift/compress/hadoop/CodecAdapter;->hadoopStreams:Lio/airlift/compress/hadoop/HadoopStreams;

    invoke-interface {v1, p1}, Lio/airlift/compress/hadoop/HadoopStreams;->createOutputStream(Ljava/io/OutputStream;)Lio/airlift/compress/hadoop/HadoopOutputStream;

    move-result-object p1

    invoke-direct {v0, p1}, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter;-><init>(Lio/airlift/compress/hadoop/HadoopOutputStream;)V

    return-object v0
.end method

.method public final createOutputStream(Ljava/io/OutputStream;Lorg/apache/hadoop/io/compress/Compressor;)Lorg/apache/hadoop/io/compress/CompressionOutputStream;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "out",
            "compressor"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    instance-of p2, p2, Lio/airlift/compress/hadoop/CodecAdapter$CompressorAdapter;

    if-eqz p2, :cond_0

    .line 75
    new-instance p2, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter;

    iget-object v0, p0, Lio/airlift/compress/hadoop/CodecAdapter;->hadoopStreams:Lio/airlift/compress/hadoop/HadoopStreams;

    invoke-interface {v0, p1}, Lio/airlift/compress/hadoop/HadoopStreams;->createOutputStream(Ljava/io/OutputStream;)Lio/airlift/compress/hadoop/HadoopOutputStream;

    move-result-object p1

    invoke-direct {p2, p1}, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter;-><init>(Lio/airlift/compress/hadoop/HadoopOutputStream;)V

    return-object p2

    .line 73
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Compressor is not the compressor adapter"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final getCompressorType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lorg/apache/hadoop/io/compress/Compressor;",
            ">;"
        }
    .end annotation

    .line 81
    const-class v0, Lio/airlift/compress/hadoop/CodecAdapter$CompressorAdapter;

    return-object v0
.end method

.method public final getConf()Lorg/apache/hadoop/conf/Configuration;
    .locals 1

    .line 51
    iget-object v0, p0, Lio/airlift/compress/hadoop/CodecAdapter;->conf:Lorg/apache/hadoop/conf/Configuration;

    return-object v0
.end method

.method public final getDecompressorType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lorg/apache/hadoop/io/compress/Decompressor;",
            ">;"
        }
    .end annotation

    .line 118
    const-class v0, Lio/airlift/compress/hadoop/CodecAdapter$DecompressorAdapter;

    return-object v0
.end method

.method public final getDefaultExtension()Ljava/lang/String;
    .locals 1

    .line 130
    iget-object v0, p0, Lio/airlift/compress/hadoop/CodecAdapter;->hadoopStreams:Lio/airlift/compress/hadoop/HadoopStreams;

    invoke-interface {v0}, Lio/airlift/compress/hadoop/HadoopStreams;->getDefaultFileExtension()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final setConf(Lorg/apache/hadoop/conf/Configuration;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "conf"
        }
    .end annotation

    .line 57
    iput-object p1, p0, Lio/airlift/compress/hadoop/CodecAdapter;->conf:Lorg/apache/hadoop/conf/Configuration;

    .line 58
    iget-object v0, p0, Lio/airlift/compress/hadoop/CodecAdapter;->streamsFactory:Ljava/util/function/Function;

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/airlift/compress/hadoop/HadoopStreams;

    iput-object p1, p0, Lio/airlift/compress/hadoop/CodecAdapter;->hadoopStreams:Lio/airlift/compress/hadoop/HadoopStreams;

    return-void
.end method
