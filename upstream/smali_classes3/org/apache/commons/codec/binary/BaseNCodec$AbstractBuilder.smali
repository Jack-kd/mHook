.class public abstract Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
.super Ljava/lang/Object;
.source "BaseNCodec.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/binary/BaseNCodec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "AbstractBuilder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "B:",
        "Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder<",
        "TT;TB;>;>",
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private decodeTable:[B

.field private decodingPolicy:Lorg/apache/commons/codec/CodecPolicy;

.field private final defaultEncodeTable:[B

.field private encodeTable:[B

.field private encodedBlockSize:I

.field private lineLength:I

.field private lineSeparator:[B

.field private padding:B

.field private unencodedBlockSize:I


# direct methods
.method constructor <init>([B)V
    .locals 1

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    sget-object v0, Lorg/apache/commons/codec/binary/BaseNCodec;->DECODING_POLICY_DEFAULT:Lorg/apache/commons/codec/CodecPolicy;

    iput-object v0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->decodingPolicy:Lorg/apache/commons/codec/CodecPolicy;

    .line 65
    sget-object v0, Lorg/apache/commons/codec/binary/BaseNCodec;->CHUNK_SEPARATOR:[B

    iput-object v0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->lineSeparator:[B

    const/16 v0, 0x3d

    .line 71
    iput-byte v0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->padding:B

    .line 74
    iput-object p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->defaultEncodeTable:[B

    .line 75
    iput-object p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->encodeTable:[B

    return-void
.end method

.method static synthetic access$000(Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;)I
    .locals 0

    .line 59
    iget p0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->unencodedBlockSize:I

    return p0
.end method

.method static synthetic access$100(Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;)I
    .locals 0

    .line 59
    iget p0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->encodedBlockSize:I

    return p0
.end method

.method static synthetic access$200(Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;)I
    .locals 0

    .line 59
    iget p0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->lineLength:I

    return p0
.end method

.method static synthetic access$300(Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;)[B
    .locals 0

    .line 59
    iget-object p0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->lineSeparator:[B

    return-object p0
.end method

.method static synthetic access$400(Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;)B
    .locals 0

    .line 59
    iget-byte p0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->padding:B

    return p0
.end method

.method static synthetic access$500(Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;)Lorg/apache/commons/codec/CodecPolicy;
    .locals 0

    .line 59
    iget-object p0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->decodingPolicy:Lorg/apache/commons/codec/CodecPolicy;

    return-object p0
.end method


# virtual methods
.method asThis()Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TB;"
        }
    .end annotation

    return-object p0
.end method

.method getDecodeTable()[B
    .locals 1

    .line 96
    iget-object v0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->decodeTable:[B

    return-object v0
.end method

.method getDecodingPolicy()Lorg/apache/commons/codec/CodecPolicy;
    .locals 1

    .line 100
    iget-object v0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->decodingPolicy:Lorg/apache/commons/codec/CodecPolicy;

    return-object v0
.end method

.method getEncodeTable()[B
    .locals 1

    .line 108
    iget-object v0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->encodeTable:[B

    return-object v0
.end method

.method getEncodedBlockSize()I
    .locals 1

    .line 104
    iget v0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->encodedBlockSize:I

    return v0
.end method

.method getLineLength()I
    .locals 1

    .line 112
    iget v0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->lineLength:I

    return v0
.end method

.method getLineSeparator()[B
    .locals 1

    .line 116
    iget-object v0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->lineSeparator:[B

    return-object v0
.end method

.method getPadding()B
    .locals 1

    .line 120
    iget-byte v0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->padding:B

    return v0
.end method

.method getUnencodedBlockSize()I
    .locals 1

    .line 124
    iget v0, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->unencodedBlockSize:I

    return v0
.end method

.method public setDecodeTable([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TB;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 135
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->decodeTable:[B

    .line 136
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->asThis()Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    return-object p1
.end method

.method setDecodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TB;"
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->decodeTable:[B

    .line 147
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->asThis()Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setDecodingPolicy(Lorg/apache/commons/codec/CodecPolicy;)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/codec/CodecPolicy;",
            ")TB;"
        }
    .end annotation

    if-eqz p1, :cond_0

    goto :goto_0

    .line 157
    :cond_0
    sget-object p1, Lorg/apache/commons/codec/binary/BaseNCodec;->DECODING_POLICY_DEFAULT:Lorg/apache/commons/codec/CodecPolicy;

    :goto_0
    iput-object p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->decodingPolicy:Lorg/apache/commons/codec/CodecPolicy;

    .line 158
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->asThis()Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    return-object p1
.end method

.method public varargs setEncodeTable([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TB;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 179
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->defaultEncodeTable:[B

    :goto_0
    iput-object p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->encodeTable:[B

    .line 180
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->asThis()Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    return-object p1
.end method

.method varargs setEncodeTableRaw([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TB;"
        }
    .end annotation

    if-eqz p1, :cond_0

    goto :goto_0

    .line 190
    :cond_0
    iget-object p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->defaultEncodeTable:[B

    :goto_0
    iput-object p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->encodeTable:[B

    .line 191
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->asThis()Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    return-object p1
.end method

.method setEncodedBlockSize(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TB;"
        }
    .end annotation

    .line 168
    iput p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->encodedBlockSize:I

    .line 169
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->asThis()Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setLineLength(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TB;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 201
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->lineLength:I

    .line 202
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->asThis()Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    return-object p1
.end method

.method public varargs setLineSeparator([B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TB;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 212
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    goto :goto_0

    :cond_0
    sget-object p1, Lorg/apache/commons/codec/binary/BaseNCodec;->CHUNK_SEPARATOR:[B

    :goto_0
    iput-object p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->lineSeparator:[B

    .line 213
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->asThis()Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setPadding(B)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(B)TB;"
        }
    .end annotation

    .line 223
    iput-byte p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->padding:B

    .line 224
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->asThis()Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    return-object p1
.end method

.method setUnencodedBlockSize(I)Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TB;"
        }
    .end annotation

    .line 234
    iput p1, p0, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->unencodedBlockSize:I

    .line 235
    invoke-virtual {p0}, Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;->asThis()Lorg/apache/commons/codec/binary/BaseNCodec$AbstractBuilder;

    move-result-object p1

    return-object p1
.end method
