.class public Lorg/apache/commons/codec/binary/Base32InputStream;
.super Lorg/apache/commons/codec/binary/BaseNCodecInputStream;
.source "Base32InputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/codec/binary/Base32InputStream$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/codec/binary/BaseNCodecInputStream<",
        "Lorg/apache/commons/codec/binary/Base32;",
        "Lorg/apache/commons/codec/binary/Base32InputStream;",
        "Lorg/apache/commons/codec/binary/Base32InputStream$Builder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 101
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32InputStream;->builder()Lorg/apache/commons/codec/binary/Base32InputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;->setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 113
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32InputStream;->builder()Lorg/apache/commons/codec/binary/Base32InputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;->setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;ZI[B)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 129
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32InputStream;->builder()Lorg/apache/commons/codec/binary/Base32InputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;->setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;

    .line 130
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32;->builder()Lorg/apache/commons/codec/binary/Base32$Builder;

    move-result-object p2

    invoke-virtual {p2, p3}, Lorg/apache/commons/codec/binary/Base32$Builder;->setLineLength(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p2

    check-cast p2, Lorg/apache/commons/codec/binary/Base32$Builder;

    invoke-virtual {p2, p4}, Lorg/apache/commons/codec/binary/Base32$Builder;->setLineSeparator([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p2

    check-cast p2, Lorg/apache/commons/codec/binary/Base32$Builder;

    invoke-virtual {p2}, Lorg/apache/commons/codec/binary/Base32$Builder;->get()Lorg/apache/commons/codec/binary/Base32;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;->setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;

    .line 129
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;ZI[BLorg/apache/commons/codec/CodecPolicy;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 149
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32InputStream;->builder()Lorg/apache/commons/codec/binary/Base32InputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;->setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;

    .line 150
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32;->builder()Lorg/apache/commons/codec/binary/Base32$Builder;

    move-result-object p2

    invoke-virtual {p2, p3}, Lorg/apache/commons/codec/binary/Base32$Builder;->setLineLength(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p2

    check-cast p2, Lorg/apache/commons/codec/binary/Base32$Builder;

    invoke-virtual {p2, p4}, Lorg/apache/commons/codec/binary/Base32$Builder;->setLineSeparator([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p2

    check-cast p2, Lorg/apache/commons/codec/binary/Base32$Builder;

    invoke-virtual {p2, p5}, Lorg/apache/commons/codec/binary/Base32$Builder;->setDecodingPolicy(Lorg/apache/commons/codec/CodecPolicy;)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p2

    check-cast p2, Lorg/apache/commons/codec/binary/Base32$Builder;

    invoke-virtual {p2}, Lorg/apache/commons/codec/binary/Base32$Builder;->get()Lorg/apache/commons/codec/binary/Base32;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;->setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;

    .line 149
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method private constructor <init>(Lorg/apache/commons/codec/binary/Base32InputStream$Builder;)V
    .locals 0

    .line 92
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/codec/binary/Base32InputStream$Builder;Lorg/apache/commons/codec/binary/Base32InputStream$1;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/Base32InputStream;-><init>(Lorg/apache/commons/codec/binary/Base32InputStream$Builder;)V

    return-void
.end method

.method public static builder()Lorg/apache/commons/codec/binary/Base32InputStream$Builder;
    .locals 1

    .line 88
    new-instance v0, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;

    invoke-direct {v0}, Lorg/apache/commons/codec/binary/Base32InputStream$Builder;-><init>()V

    return-object v0
.end method
