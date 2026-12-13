.class public Lorg/apache/commons/codec/binary/Base64InputStream$Builder;
.super Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;
.source "Base64InputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/binary/Base64InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder<",
        "Lorg/apache/commons/codec/binary/Base64InputStream;",
        "Lorg/apache/commons/codec/binary/Base64;",
        "Lorg/apache/commons/codec/binary/Base64InputStream$Builder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 63
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;->get()Lorg/apache/commons/codec/binary/Base64InputStream;

    move-result-object v0

    return-object v0
.end method

.method public get()Lorg/apache/commons/codec/binary/Base64InputStream;
    .locals 2

    .line 74
    new-instance v0, Lorg/apache/commons/codec/binary/Base64InputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/codec/binary/Base64InputStream;-><init>(Lorg/apache/commons/codec/binary/Base64InputStream$Builder;Lorg/apache/commons/codec/binary/Base64InputStream$1;)V

    return-object v0
.end method

.method protected newBaseNCodec()Lorg/apache/commons/codec/binary/Base64;
    .locals 1

    .line 79
    new-instance v0, Lorg/apache/commons/codec/binary/Base64;

    invoke-direct {v0}, Lorg/apache/commons/codec/binary/Base64;-><init>()V

    return-object v0
.end method

.method protected bridge synthetic newBaseNCodec()Lorg/apache/commons/codec/binary/BaseNCodec;
    .locals 1

    .line 63
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/Base64InputStream$Builder;->newBaseNCodec()Lorg/apache/commons/codec/binary/Base64;

    move-result-object v0

    return-object v0
.end method
