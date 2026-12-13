.class public abstract Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;
.super Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;
.source "BaseNCodecInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/binary/BaseNCodecInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "AbstracBuilder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "C:",
        "Lorg/apache/commons/codec/binary/BaseNCodec;",
        "B:",
        "Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder<",
        "TT;TC;TB;>;>",
        "Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder<",
        "TT;TC;TB;>;"
    }
.end annotation


# instance fields
.field private inputStream:Ljava/io/InputStream;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method protected getInputStream()Ljava/io/InputStream;
    .locals 1

    .line 69
    iget-object v0, p0, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;->inputStream:Ljava/io/InputStream;

    return-object v0
.end method

.method public setInputStream(Ljava/io/InputStream;)Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")TB;"
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;->inputStream:Ljava/io/InputStream;

    .line 80
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/BaseNCodecInputStream$AbstracBuilder;->asThis()Lorg/apache/commons/codec/binary/AbstractBaseNCodecStreamBuilder;

    move-result-object p1

    return-object p1
.end method
