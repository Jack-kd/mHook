.class public Lorg/apache/commons/codec/binary/Base16OutputStream;
.super Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;
.source "Base16OutputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/codec/binary/BaseNCodecOutputStream<",
        "Lorg/apache/commons/codec/binary/Base16;",
        "Lorg/apache/commons/codec/binary/Base16OutputStream;",
        "Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1

    .line 79
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16OutputStream;->builder()Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;->setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 91
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16OutputStream;->builder()Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;->setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;ZZ)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 104
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16OutputStream;->builder()Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;->setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;

    new-instance p2, Lorg/apache/commons/codec/binary/Base16;

    invoke-direct {p2, p3}, Lorg/apache/commons/codec/binary/Base16;-><init>(Z)V

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;->setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;ZZLorg/apache/commons/codec/CodecPolicy;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 118
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16OutputStream;->builder()Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;->setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;

    new-instance p2, Lorg/apache/commons/codec/binary/Base16;

    invoke-direct {p2, p3, p4}, Lorg/apache/commons/codec/binary/Base16;-><init>(ZLorg/apache/commons/codec/CodecPolicy;)V

    invoke-virtual {p1, p2}, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;->setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V

    return-void
.end method

.method private constructor <init>(Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;-><init>(Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;Lorg/apache/commons/codec/binary/Base16OutputStream$1;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/binary/Base16OutputStream;-><init>(Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;)V

    return-void
.end method

.method public static builder()Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;
    .locals 1

    .line 66
    new-instance v0, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;

    invoke-direct {v0}, Lorg/apache/commons/codec/binary/Base16OutputStream$Builder;-><init>()V

    return-object v0
.end method
