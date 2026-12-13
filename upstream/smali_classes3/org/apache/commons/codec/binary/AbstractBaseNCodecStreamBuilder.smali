.class public abstract Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;
.super Ljava/lang/Object;
.source "AbstractBaseNCodecStreamBuilder.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "C:",
        "Lorg/apache/commons/codec/binary/BaseNCodec;",
        "B:",
        "Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder<",
        "TT;TC;TB;>;>",
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private baseNCodec:Lorg/apache/commons/codec/binary/BaseNCodec;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TC;"
        }
    .end annotation
.end field

.field private encode:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;->newBaseNCodec()Lorg/apache/commons/codec/binary/BaseNCodec;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;->baseNCodec:Lorg/apache/commons/codec/binary/BaseNCodec;

    return-void
.end method


# virtual methods
.method asThis()Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TB;"
        }
    .end annotation

    return-object p0
.end method

.method protected getBaseNCodec()Lorg/apache/commons/codec/binary/BaseNCodec;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TC;"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;->baseNCodec:Lorg/apache/commons/codec/binary/BaseNCodec;

    return-object v0
.end method

.method protected getEncode()Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;->encode:Z

    return v0
.end method

.method protected abstract newBaseNCodec()Lorg/apache/commons/codec/binary/BaseNCodec;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TC;"
        }
    .end annotation
.end method

.method public setBaseNCodec(Lorg/apache/commons/codec/binary/BaseNCodec;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TC;)TB;"
        }
    .end annotation

    if-eqz p1, :cond_0

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;->newBaseNCodec()Lorg/apache/commons/codec/binary/BaseNCodec;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;->baseNCodec:Lorg/apache/commons/codec/binary/BaseNCodec;

    .line 80
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;->asThis()Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setEncode(Z)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TB;"
        }
    .end annotation

    .line 90
    iput-boolean p1, p0, Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;->encode:Z

    .line 91
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;->asThis()Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    return-object p1
.end method
