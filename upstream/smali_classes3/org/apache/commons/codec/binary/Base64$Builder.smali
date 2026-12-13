.class public Lorg/apache/commons/codec/binary/Base64$Builder;
.super Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
.source "Base64.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/binary/Base64;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder<",
        "Lorg/apache/commons/codec/binary/Base64;",
        "Lorg/apache/commons/codec/binary/Base64$Builder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 106
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64;->access$000()[B

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;-><init>([B)V

    .line 107
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64;->access$100()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base64$Builder;->setDecodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    .line 108
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64;->access$000()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base64$Builder;->setEncodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    const/4 v0, 0x4

    .line 109
    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base64$Builder;->setEncodedBlockSize(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    const/4 v0, 0x3

    .line 110
    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base64$Builder;->setUnencodedBlockSize(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    return-void
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 100
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/Base64$Builder;->get()Lorg/apache/commons/codec/binary/Base64;

    move-result-object v0

    return-object v0
.end method

.method public get()Lorg/apache/commons/codec/binary/Base64;
    .locals 2

    .line 115
    new-instance v0, Lorg/apache/commons/codec/binary/Base64;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/codec/binary/Base64;-><init>(Lorg/apache/commons/codec/binary/Base64$Builder;Lorg/apache/commons/codec/binary/Base64$1;)V

    return-object v0
.end method

.method public setDecodeTableFormat(Lorg/apache/commons/codec/binary/Base64$DecodeTableFormat;)Lorg/apache/commons/codec/binary/Base64$Builder;
    .locals 1

    if-nez p1, :cond_0

    .line 132
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64;->access$100()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/binary/Base64$Builder;->setDecodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64$Builder;

    return-object p1

    .line 134
    :cond_0
    invoke-virtual {p1}, Lorg/apache/commons/codec/binary/Base64$DecodeTableFormat;->ordinal()I

    move-result p1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    .line 141
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64;->access$100()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/binary/Base64$Builder;->setDecodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64$Builder;

    return-object p1

    .line 138
    :cond_1
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64;->access$400()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/binary/Base64$Builder;->setDecodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64$Builder;

    return-object p1

    .line 136
    :cond_2
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64;->access$300()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/binary/Base64$Builder;->setDecodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64$Builder;

    return-object p1
.end method

.method public varargs setEncodeTable([B)Lorg/apache/commons/codec/binary/Base64$Builder;
    .locals 2

    .line 147
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64;->access$000()[B

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    .line 148
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64;->access$500()[B

    move-result-object v1

    invoke-static {p1, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v0, :cond_1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 149
    :cond_0
    invoke-static {p1}, Lorg/apache/commons/codec/binary/Base64;->access$600([B)[B

    move-result-object v0

    goto :goto_1

    :cond_1
    :goto_0
    invoke-static {}, Lorg/apache/commons/codec/binary/Base64;->access$100()[B

    move-result-object v0

    :goto_1
    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base64$Builder;->setDecodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    .line 150
    invoke-super {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->setEncodeTable([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base64$Builder;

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

    .line 100
    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/binary/Base64$Builder;->setEncodeTable([B)Lorg/apache/commons/codec/binary/Base64$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setUrlSafe(Z)Lorg/apache/commons/codec/binary/Base64$Builder;
    .locals 0

    .line 165
    invoke-static {p1}, Lorg/apache/commons/codec/binary/Base64;->toUrlSafeEncodeTable(Z)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/binary/Base64$Builder;->setEncodeTable([B)Lorg/apache/commons/codec/binary/Base64$Builder;

    move-result-object p1

    return-object p1
.end method
