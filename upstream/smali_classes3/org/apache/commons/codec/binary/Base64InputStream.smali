.class public Lorg/apache/commons/codec/binary/Base64InputStream;
.super Lorg/apache/commons/codec/binary/BaseNCodecInputStream;
.source "Base64InputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/codec/binary/Base64InputStream$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/codec/binary/BaseNCodecInputStream<",
        "Lorg/apache/commons/codec/binary/Base64;",
        "Lorg/apache/commons/codec/binary/Base64InputStream;",
        "Lorg/apache/commons/codec/binary/Base64InputStream$Builder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 102
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64InputStream;->builder()Lorg/apache/commons/codec/binary/Base64InputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;->setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 114
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64InputStream;->builder()Lorg/apache/commons/codec/binary/Base64InputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;->setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;ZI[B)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 130
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64InputStream;->builder()Lorg/apache/commons/codec/binary/Base64InputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;->setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;

    .line 131
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64;->builder()Lorg/apache/commons/codec/binary/Base64$Builder;

    move-result-object p2

    invoke-virtual {p2, p3}, Lorg/apache/commons/codec/binary/Base64$Builder;->setLineLength(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p2

    check-cast p2, Lorg/apache/commons/codec/binary/Base64$Builder;

    invoke-virtual {p2, p4}, Lorg/apache/commons/codec/binary/Base64$Builder;->setLineSeparator([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p2

    check-cast p2, Lorg/apache/commons/codec/binary/Base64$Builder;

    invoke-virtual {p2}, Lorg/apache/commons/codec/binary/Base64$Builder;->get()Lorg/apache/commons/codec/binary/Base64;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;->setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;

    .line 130
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;ZI[BLorg/apache/commons/codec/CodecPolicy;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 150
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64InputStream;->builder()Lorg/apache/commons/codec/binary/Base64InputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;->setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;

    .line 151
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64;->builder()Lorg/apache/commons/codec/binary/Base64$Builder;

    move-result-object p2

    invoke-virtual {p2, p3}, Lorg/apache/commons/codec/binary/Base64$Builder;->setLineLength(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p2

    check-cast p2, Lorg/apache/commons/codec/binary/Base64$Builder;

    invoke-virtual {p2, p4}, Lorg/apache/commons/codec/binary/Base64$Builder;->setLineSeparator([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p2

    check-cast p2, Lorg/apache/commons/codec/binary/Base64$Builder;

    invoke-virtual {p2, p5}, Lorg/apache/commons/codec/binary/Base64$Builder;->setDecodingPolicy(Lorg/apache/commons/codec/CodecPolicy;)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p2

    check-cast p2, Lorg/apache/commons/codec/binary/Base64$Builder;

    invoke-virtual {p2}, Lorg/apache/commons/codec/binary/Base64$Builder;->get()Lorg/apache/commons/codec/binary/Base64;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;->setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;

    .line 150
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method private constructor <init>(Lorg/apache/commons/codec/binary/Base64InputStream$Builder;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/codec/binary/Base64InputStream$Builder;Lorg/apache/commons/codec/binary/Base64InputStream$1;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/Base64InputStream;-><init>(Lorg/apache/commons/codec/binary/Base64InputStream$Builder;)V

    return-void
.end method

.method public static builder()Lorg/apache/commons/codec/binary/Base64InputStream$Builder;
    .locals 1

    .line 89
    new-instance v0, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;

    invoke-direct {v0}, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;-><init>()V

    return-object v0
.end method
