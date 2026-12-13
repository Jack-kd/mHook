.class public Lnet/dongliu/apk/parser/struct/zip/EOCD;
.super Ljava/lang/Object;
.source "EOCD.java"


# static fields
.field public static final SIGNATURE:I = 0x6054b50


# instance fields
.field private cdRecordNum:S

.field private cdSize:I

.field private cdStart:I

.field private cdStartDisk:S

.field private commentLen:S

.field private diskNum:S

.field private totalCDRecordNum:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCdRecordNum()I
    .locals 2

    .line 42
    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->cdRecordNum:S

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public getCdSize()J
    .locals 4

    .line 58
    iget v0, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->cdSize:I

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public getCdStart()J
    .locals 4

    .line 66
    iget v0, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->cdStart:I

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public getCdStartDisk()I
    .locals 2

    .line 34
    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->cdStartDisk:S

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public getCommentLen()I
    .locals 2

    .line 74
    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->commentLen:S

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public getDiskNum()S
    .locals 1

    .line 26
    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->diskNum:S

    return v0
.end method

.method public getTotalCDRecordNum()I
    .locals 2

    .line 50
    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->totalCDRecordNum:S

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public setCdRecordNum(I)V
    .locals 0

    int-to-short p1, p1

    .line 46
    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->cdRecordNum:S

    return-void
.end method

.method public setCdSize(J)V
    .locals 0

    long-to-int p1, p1

    .line 62
    iput p1, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->cdSize:I

    return-void
.end method

.method public setCdStart(J)V
    .locals 0

    long-to-int p1, p1

    .line 70
    iput p1, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->cdStart:I

    return-void
.end method

.method public setCdStartDisk(I)V
    .locals 0

    int-to-short p1, p1

    .line 38
    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->cdStartDisk:S

    return-void
.end method

.method public setCommentLen(I)V
    .locals 0

    int-to-short p1, p1

    .line 78
    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->commentLen:S

    return-void
.end method

.method public setDiskNum(I)V
    .locals 0

    int-to-short p1, p1

    .line 30
    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->diskNum:S

    return-void
.end method

.method public setTotalCDRecordNum(I)V
    .locals 0

    int-to-short p1, p1

    .line 54
    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/zip/EOCD;->totalCDRecordNum:S

    return-void
.end method
