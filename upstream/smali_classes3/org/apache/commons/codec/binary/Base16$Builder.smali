.class public Lorg/apache/commons/codec/binary/Base16$Builder;
.super Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
.source "Base16.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/binary/Base16;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder<",
        "Lorg/apache/commons/codec/binary/Base16;",
        "Lorg/apache/commons/codec/binary/Base16$Builder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 67
    invoke-direct {p0, v0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;-><init>([B)V

    .line 68
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16;->access$000()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base16$Builder;->setDecodeTable([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    .line 69
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16;->access$100()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base16$Builder;->setEncodeTable([B)Lorg/apache/commons/codec/binary/Base16$Builder;

    const/4 v0, 0x2

    .line 70
    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base16$Builder;->setEncodedBlockSize(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    const/4 v0, 0x1

    .line 71
    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base16$Builder;->setUnencodedBlockSize(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    const/4 v0, 0x0

    .line 72
    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base16$Builder;->setLineLength(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    .line 73
    sget-object v0, Lorg/apache/commons/codec/binary/BaseNCodec;->EMPTY_BYTE_ARRAY:[B

    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/binary/Base16$Builder;->setLineSeparator([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    return-void
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 61
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/Base16$Builder;->get()Lorg/apache/commons/codec/binary/Base16;

    move-result-object v0

    return-object v0
.end method

.method public get()Lorg/apache/commons/codec/binary/Base16;
    .locals 2

    .line 78
    new-instance v0, Lorg/apache/commons/codec/binary/Base16;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/codec/binary/Base16;-><init>(Lorg/apache/commons/codec/binary/Base16$Builder;Lorg/apache/commons/codec/binary/Base16$1;)V

    return-object v0
.end method

.method public varargs setEncodeTable([B)Lorg/apache/commons/codec/binary/Base16$Builder;
    .locals 1

    .line 83
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16;->access$300()[B

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/apache/commons/codec/binary/Base16;->access$400()[B

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16;->access$000()[B

    move-result-object v0

    :goto_0
    invoke-super {p0, v0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->setDecodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    .line 84
    invoke-super {p0, p1}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->setEncodeTable([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base16$Builder;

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

    .line 61
    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/binary/Base16$Builder;->setEncodeTable([B)Lorg/apache/commons/codec/binary/Base16$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setLowerCase(Z)Lorg/apache/commons/codec/binary/Base16$Builder;
    .locals 0

    if-eqz p1, :cond_0

    .line 94
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16;->access$300()[B

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {}, Lorg/apache/commons/codec/binary/Base16;->access$100()[B

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/binary/Base16$Builder;->setEncodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    .line 95
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/Base16$Builder;->asThis()Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/codec/binary/Base16$Builder;

    return-object p1
.end method
