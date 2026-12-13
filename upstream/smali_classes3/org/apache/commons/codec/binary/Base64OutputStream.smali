.class public Lorg/apache/commons/codec/binary/Base64OutputStream;
.super Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;
.source "Base64OutputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/codec/binary/BaseNCodecOutputStream<",
        "Lorg/apache/commons/codec/binary/Base64;",
        "Lorg/apache/commons/codec/binary/Base64OutputStream;",
        "Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1

    .line 108
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64OutputStream;->builder()Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;->setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/Base64OutputStream;-><init>(Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 120
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64OutputStream;->builder()Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;->setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;ZI[B)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 136
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64OutputStream;->builder()Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;->setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;

    .line 137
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

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;->setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    .line 136
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;ZI[BLorg/apache/commons/codec/CodecPolicy;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 156
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64OutputStream;->builder()Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;->setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;

    .line 157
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

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;->setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    .line 156
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V

    return-void
.end method

.method private constructor <init>(Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;)V
    .locals 0

    .line 99
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;Lorg/apache/commons/codec/binary/Base64OutputStream$1;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/Base64OutputStream;-><init>(Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;)V

    return-void
.end method

.method public static builder()Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;
    .locals 1

    .line 95
    new-instance v0, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;

    invoke-direct {v0}, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;-><init>()V

    return-object v0
.end method
