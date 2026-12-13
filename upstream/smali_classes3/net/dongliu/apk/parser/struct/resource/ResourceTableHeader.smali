.class public Lnet/dongliu/apk/parser/struct/resource/ResourceTableHeader;
.super Lnet/dongliu/apk/parser/struct/ChunkHeader;
.source "ResourceTableHeader.java"


# instance fields
.field private packageCount:I


# direct methods
.method public constructor <init>(II)V
    .locals 3

    const/4 v0, 0x2

    int-to-long v1, p2

    .line 17
    invoke-direct {p0, v0, p1, v1, v2}, Lnet/dongliu/apk/parser/struct/ChunkHeader;-><init>(IIJ)V

    return-void
.end method


# virtual methods
.method public getPackageCount()J
    .locals 2

    .line 21
    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTableHeader;->packageCount:I

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Unsigned;->toLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public setPackageCount(J)V
    .locals 0

    .line 25
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->toUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTableHeader;->packageCount:I

    return-void
.end method
