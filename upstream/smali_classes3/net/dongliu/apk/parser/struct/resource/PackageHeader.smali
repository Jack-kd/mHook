.class public Lnet/dongliu/apk/parser/struct/resource/PackageHeader;
.super Lnet/dongliu/apk/parser/struct/ChunkHeader;
.source "PackageHeader.java"


# instance fields
.field private id:I

.field private keyStrings:I

.field private lastPublicKey:I

.field private lastPublicType:I

.field private name:Ljava/lang/String;

.field private typeStrings:I


# direct methods
.method public constructor <init>(IJ)V
    .locals 1

    const/16 v0, 0x200

    .line 48
    invoke-direct {p0, v0, p1, p2, p3}, Lnet/dongliu/apk/parser/struct/ChunkHeader;-><init>(IIJ)V

    return-void
.end method


# virtual methods
.method public getId()J
    .locals 2

    .line 52
    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->id:I

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Unsigned;->toLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getKeyStrings()I
    .locals 1

    .line 84
    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->keyStrings:I

    return v0
.end method

.method public getLastPublicKey()I
    .locals 1

    .line 92
    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->lastPublicKey:I

    return v0
.end method

.method public getLastPublicType()I
    .locals 1

    .line 76
    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->lastPublicType:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeStrings()I
    .locals 1

    .line 68
    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->typeStrings:I

    return v0
.end method

.method public setId(J)V
    .locals 0

    .line 56
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->toUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->id:I

    return-void
.end method

.method public setKeyStrings(J)V
    .locals 0

    .line 88
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->keyStrings:I

    return-void
.end method

.method public setLastPublicKey(J)V
    .locals 0

    .line 96
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->lastPublicKey:I

    return-void
.end method

.method public setLastPublicType(J)V
    .locals 0

    .line 80
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->lastPublicType:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->name:Ljava/lang/String;

    return-void
.end method

.method public setTypeStrings(J)V
    .locals 0

    .line 72
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->typeStrings:I

    return-void
.end method
