.class public Lorg/apache/commons/codec/binary/Base32$Builder;
.super Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
.source "Base32.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/binary/Base32;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder<",
        "Lorg/apache/commons/codec/binary/Base32;",
        "Lorg/apache/commons/codec/binary/Base32$Builder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 87
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32;->access$000()[B

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;-><init>([B)V

    .line 88
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32;->access$100()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base32$Builder;->setDecodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    .line 89
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32;->access$000()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base32$Builder;->setEncodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    const/16 v0, 0x8

    .line 90
    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base32$Builder;->setEncodedBlockSize(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    const/4 v0, 0x5

    .line 91
    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base32$Builder;->setUnencodedBlockSize(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    return-void
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 80
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/Base32$Builder;->get()Lorg/apache/commons/codec/binary/Base32;

    move-result-object v0

    return-object v0
.end method

.method public get()Lorg/apache/commons/codec/binary/Base32;
    .locals 2

    .line 96
    new-instance v0, Lorg/apache/commons/codec/binary/Base32;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/codec/binary/Base32;-><init>(Lorg/apache/commons/codec/binary/Base32$Builder;Lorg/apache/commons/codec/binary/Base32$1;)V

    return-object v0
.end method

.method public varargs setEncodeTable([B)Lorg/apache/commons/codec/binary/Base32$Builder;
    .locals 1

    .line 101
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32;->access$300()[B

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/apache/commons/codec/binary/Base32;->access$400()[B

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lorg/apache/commons/codec/binary/Base32;->access$100()[B

    move-result-object v0

    :goto_0
    invoke-super {p0, v0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->setDecodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    .line 102
    invoke-super {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->setEncodeTable([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base32$Builder;

    return-object p1
.end method

.method public bridge synthetic setEncodeTable([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 80
    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/binary/Base32$Builder;->setEncodeTable([B)Lorg/apache/commons/codec/binary/Base32$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setHexDecodeTable(Z)Lorg/apache/commons/codec/binary/Base32$Builder;
    .locals 0

    .line 116
    invoke-static {p1}, Lorg/apache/commons/codec/binary/Base32;->access$500(Z)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/binary/Base32$Builder;->setEncodeTable([B)Lorg/apache/commons/codec/binary/Base32$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setHexEncodeTable(Z)Lorg/apache/commons/codec/binary/Base32$Builder;
    .locals 0

    .line 136
    invoke-static {p1}, Lorg/apache/commons/codec/binary/Base32;->access$600(Z)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/binary/Base32$Builder;->setEncodeTable([B)Lorg/apache/commons/codec/binary/Base32$Builder;

    move-result-object p1

    return-object p1
.end method
