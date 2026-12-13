.class public Lnet/dongliu/apk/parser/struct/resource/NullHeader;
.super Lnet/dongliu/apk/parser/struct/ChunkHeader;
.source "NullHeader.java"


# direct methods
.method public constructor <init>(II)V
    .locals 3

    const/4 v0, 0x0

    int-to-long v1, p2

    .line 8
    invoke-direct {p0, v0, p1, v1, v2}, Lnet/dongliu/apk/parser/struct/ChunkHeader;-><init>(IIJ)V

    return-void
.end method
