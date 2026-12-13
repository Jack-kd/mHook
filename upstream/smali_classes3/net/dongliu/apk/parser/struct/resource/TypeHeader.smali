.class public Lnet/dongliu/apk/parser/struct/resource/TypeHeader;
.super Lnet/dongliu/apk/parser/struct/ChunkHeader;
.source "TypeHeader.java"


# static fields
.field public static final NO_ENTRY:J = 0xffffffffL


# instance fields
.field private config:Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;

.field private entriesStart:I

.field private entryCount:I

.field private id:B

.field private res0:B

.field private res1:S


# direct methods
.method public constructor <init>(IJ)V
    .locals 1

    const/16 v0, 0x201

    .line 34
    invoke-direct {p0, v0, p1, p2, p3}, Lnet/dongliu/apk/parser/struct/ChunkHeader;-><init>(IIJ)V

    return-void
.end method


# virtual methods
.method public getConfig()Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;
    .locals 1

    .line 78
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->config:Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;

    return-object v0
.end method

.method public getEntriesStart()I
    .locals 1

    .line 70
    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->entriesStart:I

    return v0
.end method

.method public getEntryCount()I
    .locals 1

    .line 62
    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->entryCount:I

    return v0
.end method

.method public getId()S
    .locals 1

    .line 38
    iget-byte v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->id:B

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Unsigned;->toShort(B)S

    move-result v0

    return v0
.end method

.method public getRes0()S
    .locals 1

    .line 46
    iget-byte v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->res0:B

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Unsigned;->toUShort(I)S

    move-result v0

    return v0
.end method

.method public getRes1()I
    .locals 1

    .line 54
    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->res1:S

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Unsigned;->toInt(S)I

    move-result v0

    return v0
.end method

.method public setConfig(Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->config:Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;

    return-void
.end method

.method public setEntriesStart(J)V
    .locals 0

    .line 74
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->entriesStart:I

    return-void
.end method

.method public setEntryCount(J)V
    .locals 0

    .line 66
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->entryCount:I

    return-void
.end method

.method public setId(S)V
    .locals 0

    .line 42
    invoke-static {p1}, Lnet/dongliu/apk/parser/utils/Unsigned;->toUByte(S)B

    move-result p1

    iput-byte p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->id:B

    return-void
.end method

.method public setRes0(S)V
    .locals 0

    .line 50
    invoke-static {p1}, Lnet/dongliu/apk/parser/utils/Unsigned;->toUByte(S)B

    move-result p1

    iput-byte p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->res0:B

    return-void
.end method

.method public setRes1(I)V
    .locals 0

    .line 58
    invoke-static {p1}, Lnet/dongliu/apk/parser/utils/Unsigned;->toUShort(I)S

    move-result p1

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->res1:S

    return-void
.end method
