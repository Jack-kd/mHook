.class public Lnet/dongliu/apk/parser/struct/StringPoolHeader;
.super Lnet/dongliu/apk/parser/struct/ChunkHeader;
.source "StringPoolHeader.java"


# static fields
.field public static final SORTED_FLAG:I = 0x1

.field public static final UTF8_FLAG:I = 0x100


# instance fields
.field private flags:J

.field private stringCount:I

.field private stringsStart:J

.field private styleCount:I

.field private stylesStart:J


# direct methods
.method public constructor <init>(IJ)V
    .locals 1

    const/4 v0, 0x1

    .line 12
    invoke-direct {p0, v0, p1, p2, p3}, Lnet/dongliu/apk/parser/struct/ChunkHeader;-><init>(IIJ)V

    return-void
.end method


# virtual methods
.method public getFlags()J
    .locals 2

    .line 50
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->flags:J

    return-wide v0
.end method

.method public getStringCount()I
    .locals 1

    .line 34
    iget v0, p0, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->stringCount:I

    return v0
.end method

.method public getStringsStart()J
    .locals 2

    .line 58
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->stringsStart:J

    return-wide v0
.end method

.method public getStyleCount()I
    .locals 1

    .line 42
    iget v0, p0, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->styleCount:I

    return v0
.end method

.method public getStylesStart()J
    .locals 2

    .line 66
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->stylesStart:J

    return-wide v0
.end method

.method public setFlags(J)V
    .locals 0

    .line 54
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->flags:J

    return-void
.end method

.method public setStringCount(J)V
    .locals 0

    .line 38
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->stringCount:I

    return-void
.end method

.method public setStringsStart(J)V
    .locals 0

    .line 62
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->stringsStart:J

    return-void
.end method

.method public setStyleCount(J)V
    .locals 0

    .line 46
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->styleCount:I

    return-void
.end method

.method public setStylesStart(J)V
    .locals 0

    .line 70
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->stylesStart:J

    return-void
.end method
