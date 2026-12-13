.class public Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;
.super Lnet/dongliu/apk/parser/struct/ChunkHeader;
.source "LibraryHeader.java"


# instance fields
.field private count:I


# direct methods
.method public constructor <init>(IJ)V
    .locals 1

    const/16 v0, 0x203

    .line 27
    invoke-direct {p0, v0, p1, p2, p3}, Lnet/dongliu/apk/parser/struct/ChunkHeader;-><init>(IIJ)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 31
    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;->count:I

    return v0
.end method

.method public setCount(J)V
    .locals 0

    .line 35
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;->count:I

    return-void
.end method
