.class public abstract Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;
.super Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;
.source "BaseNCodecOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/binary/BaseNCodecOutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "AbstractBuilder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "C:",
        "Lorg/apache/commons/codec/binary/BaseNCodec;",
        "B:",
        "Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder<",
        "TT;TC;TB;>;>",
        "Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder<",
        "TT;TC;TB;>;"
    }
.end annotation


# instance fields
.field private outputStream:Ljava/io/OutputStream;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 65
    invoke-direct {p0}, Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method protected getOutputStream()Ljava/io/OutputStream;
    .locals 1

    .line 75
    iget-object v0, p0, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;->outputStream:Ljava/io/OutputStream;

    return-object v0
.end method

.method public setOutputStream(Ljava/io/OutputStream;)Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/OutputStream;",
            ")TB;"
        }
    .end annotation

    .line 85
    iput-object p1, p0, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;->outputStream:Ljava/io/OutputStream;

    .line 86
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;->asThis()Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/BaseNCodecOutputStream$AbstractBuilder;

    return-object p1
.end method
