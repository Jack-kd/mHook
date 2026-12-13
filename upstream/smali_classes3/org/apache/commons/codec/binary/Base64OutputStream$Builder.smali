.class public Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;
.super Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;
.source "Base64OutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/binary/Base64OutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder<",
        "Lorg/apache/commons/codec/binary/Base64OutputStream;",
        "Lorg/apache/commons/codec/binary/Base64;",
        "Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 74
    invoke-direct {p0}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;-><init>()V

    const/4 v0, 0x1

    .line 75
    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;->setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    return-void
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 69
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;->get()Lorg/apache/commons/codec/binary/Base64OutputStream;

    move-result-object v0

    return-object v0
.end method

.method public get()Lorg/apache/commons/codec/binary/Base64OutputStream;
    .locals 2

    .line 80
    new-instance v0, Lorg/apache/commons/codec/binary/Base64OutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/codec/binary/Base64OutputStream;-><init>(Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;Lorg/apache/commons/codec/binary/Base64OutputStream$1;)V

    return-object v0
.end method

.method protected newBaseNCodec()Lorg/apache/commons/codec/binary/Base64;
    .locals 1

    .line 85
    new-instance v0, Lorg/apache/commons/codec/binary/Base64;

    invoke-direct {v0}, Lorg/apache/commons/codec/binary/Base64;-><init>()V

    return-object v0
.end method

.method protected bridge synthetic newBaseNCodec()Lorg/apache/commons/codec/binary/BaseNCodec;
    .locals 1

    .line 69
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/Base64OutputStream$Builder;->newBaseNCodec()Lorg/apache/commons/codec/binary/Base64;

    move-result-object v0

    return-object v0
.end method
