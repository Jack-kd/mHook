.class public Lorg/apache/commons/codec/binary/Base32OutputStream;
.super Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;
.source "Base32OutputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/codec/binary/BaseNCodecOutputStream<",
        "Lorg/apache/commons/codec/binary/Base32;",
        "Lorg/apache/commons/codec/binary/Base32OutputStream;",
        "Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1

    .line 104
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32OutputStream;->builder()Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;->setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/Base32OutputStream;-><init>(Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 116
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32OutputStream;->builder()Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;->setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;ZI[B)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 132
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32OutputStream;->builder()Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;->setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;

    .line 133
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

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;->setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    .line 132
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;ZI[BLorg/apache/commons/codec/CodecPolicy;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 152
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32OutputStream;->builder()Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;->setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;

    .line 153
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

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;->setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    .line 152
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V

    return-void
.end method

.method private constructor <init>(Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;)V
    .locals 0

    .line 95
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;Lorg/apache/commons/codec/binary/Base32OutputStream$1;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/Base32OutputStream;-><init>(Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;)V

    return-void
.end method

.method public static builder()Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;
    .locals 1

    .line 91
    new-instance v0, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;

    invoke-direct {v0}, Lorg/apache/commons/codec/binary/Base32OutputStream$Builder;-><init>()V

    return-object v0
.end method
