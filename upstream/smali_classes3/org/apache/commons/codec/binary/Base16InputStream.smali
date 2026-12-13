.class public Lorg/apache/commons/codec/binary/Base16InputStream;
.super Lorg/apache/commons/codec/binary/BaseNCodecInputStream;
.source "Base16InputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/codec/binary/Base16InputStream$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/codec/binary/BaseNCodecInputStream<",
        "Lorg/apache/commons/codec/binary/Base16;",
        "Lorg/apache/commons/codec/binary/Base16InputStream;",
        "Lorg/apache/commons/codec/binary/Base16InputStream$Builder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 79
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16InputStream;->builder()Lorg/apache/commons/codec/binary/Base16InputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;->setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 90
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16InputStream;->builder()Lorg/apache/commons/codec/binary/Base16InputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;->setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;ZZ)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 102
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16InputStream;->builder()Lorg/apache/commons/codec/binary/Base16InputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;->setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;

    new-instance p2, Lorg/apache/commons/codec/binary/Base16;

    invoke-direct {p2, p3}, Lorg/apache/commons/codec/binary/Base16;-><init>(Z)V

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;->setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;ZZLorg/apache/commons/codec/CodecPolicy;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 115
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16InputStream;->builder()Lorg/apache/commons/codec/binary/Base16InputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;->setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;

    new-instance p2, Lorg/apache/commons/codec/binary/Base16;

    invoke-direct {p2, p3, p4}, Lorg/apache/commons/codec/binary/Base16;-><init>(ZLorg/apache/commons/codec/CodecPolicy;)V

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;->setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method private constructor <init>(Lorg/apache/commons/codec/binary/Base16InputStream$Builder;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/codec/binary/Base16InputStream$Builder;Lorg/apache/commons/codec/binary/Base16InputStream$1;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/Base16InputStream;-><init>(Lorg/apache/commons/codec/binary/Base16InputStream$Builder;)V

    return-void
.end method

.method public static builder()Lorg/apache/commons/codec/binary/Base16InputStream$Builder;
    .locals 1

    .line 66
    new-instance v0, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;

    invoke-direct {v0}, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;-><init>()V

    return-object v0
.end method
