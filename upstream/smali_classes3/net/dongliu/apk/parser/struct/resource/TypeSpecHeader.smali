.class public Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;
.super Lnet/dongliu/apk/parser/struct/ChunkHeader;
.source "TypeSpecHeader.java"


# instance fields
.field private entryCount:I

.field private id:B

.field private res0:B

.field private res1:S


# direct methods
.method public constructor <init>(IJ)V
    .locals 1

    const/16 v0, 0x202

    .line 29
    invoke-direct {p0, v0, p1, p2, p3}, Lnet/dongliu/apk/parser/struct/ChunkHeader;-><init>(IIJ)V

    return-void
.end method


# virtual methods
.method public getEntryCount()I
    .locals 1

    .line 57
    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->entryCount:I

    return v0
.end method

.method public getId()S
    .locals 1

    .line 33
    iget-byte v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->id:B

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Unsigned;->toShort(B)S

    move-result v0

    return v0
.end method

.method public getRes0()S
    .locals 1

    .line 41
    iget-byte v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->res0:B

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Unsigned;->toShort(B)S

    move-result v0

    return v0
.end method

.method public getRes1()I
    .locals 1

    .line 49
    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->res1:S

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Unsigned;->toInt(S)I

    move-result v0

    return v0
.end method

.method public setEntryCount(J)V
    .locals 0

    .line 61
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->entryCount:I

    return-void
.end method

.method public setId(S)V
    .locals 0

    .line 37
    invoke-static {p1}, Lnet/dongliu/apk/parser/utils/Unsigned;->toUByte(S)B

    move-result p1

    iput-byte p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->id:B

    return-void
.end method

.method public setRes0(S)V
    .locals 0

    .line 45
    invoke-static {p1}, Lnet/dongliu/apk/parser/utils/Unsigned;->toUByte(S)B

    move-result p1

    iput-byte p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->res0:B

    return-void
.end method

.method public setRes1(I)V
    .locals 0

    .line 53
    invoke-static {p1}, Lnet/dongliu/apk/parser/utils/Unsigned;->toUShort(I)S

    move-result p1

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->res1:S

    return-void
.end method
