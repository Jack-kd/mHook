.class public Lorg/apache/commons/codec/binary/Base16InputStream$Builder;
.super Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;
.source "Base16InputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/binary/Base16InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder<",
        "Lorg/apache/commons/codec/binary/Base16InputStream;",
        "Lorg/apache/commons/codec/binary/Base16;",
        "Lorg/apache/commons/codec/binary/Base16InputStream$Builder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 40
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;->get()Lorg/apache/commons/codec/binary/Base16InputStream;

    move-result-object v0

    return-object v0
.end method

.method public get()Lorg/apache/commons/codec/binary/Base16InputStream;
    .locals 2

    .line 51
    new-instance v0, Lorg/apache/commons/codec/binary/Base16InputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/codec/binary/Base16InputStream;-><init>(Lorg/apache/commons/codec/binary/Base16InputStream$Builder;Lorg/apache/commons/codec/binary/Base16InputStream$1;)V

    return-object v0
.end method

.method protected newBaseNCodec()Lorg/apache/commons/codec/binary/Base16;
    .locals 1

    .line 56
    new-instance v0, Lorg/apache/commons/codec/binary/Base16;

    invoke-direct {v0}, Lorg/apache/commons/codec/binary/Base16;-><init>()V

    return-object v0
.end method

.method protected bridge synthetic newBaseNCodec()Lorg/apache/commons/codec/binary/BaseNCodec;
    .locals 1

    .line 40
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/Base16InputStream$Builder;->newBaseNCodec()Lorg/apache/commons/codec/binary/Base16;

    move-result-object v0

    return-object v0
.end method
