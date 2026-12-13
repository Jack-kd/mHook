.class public Lnet/dongliu/apk/parser/struct/ChunkHeader;
.super Ljava/lang/Object;
.source "ChunkHeader.java"


# instance fields
.field private chunkSize:I

.field private chunkType:S

.field private headerSize:S


# direct methods
.method public constructor <init>(IIJ)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    invoke-static {p1}, Lnet/dongliu/apk/parser/utils/Unsigned;->toUShort(I)S

    move-result p1

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkType:S

    .line 39
    invoke-static {p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->toUShort(I)S

    move-result p1

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->headerSize:S

    .line 40
    invoke-static {p3, p4}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkSize:I

    return-void
.end method


# virtual methods
.method public getBodySize()I
    .locals 2

    .line 44
    iget v0, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkSize:I

    iget-short v1, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->headerSize:S

    sub-int/2addr v0, v1

    return v0
.end method

.method public getChunkSize()J
    .locals 2

    .line 64
    iget v0, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkSize:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public getChunkType()I
    .locals 1

    .line 48
    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkType:S

    return v0
.end method

.method public getHeaderSize()I
    .locals 1

    .line 56
    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->headerSize:S

    return v0
.end method

.method public setChunkSize(J)V
    .locals 0

    .line 68
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkSize:I

    return-void
.end method

.method public setChunkType(I)V
    .locals 0

    .line 52
    invoke-static {p1}, Lnet/dongliu/apk/parser/utils/Unsigned;->toUShort(I)S

    move-result p1

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkType:S

    return-void
.end method

.method public setHeaderSize(I)V
    .locals 0

    .line 60
    invoke-static {p1}, Lnet/dongliu/apk/parser/utils/Unsigned;->toUShort(I)S

    move-result p1

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->headerSize:S

    return-void
.end method
