.class public Lnet/dongliu/apk/parser/parser/StringPoolEntry;
.super Ljava/lang/Object;
.source "StringPoolEntry.java"


# instance fields
.field private idx:I

.field private offset:J


# direct methods
.method public constructor <init>(IJ)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput p1, p0, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->idx:I

    .line 12
    iput-wide p2, p0, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->offset:J

    return-void
.end method


# virtual methods
.method public getIdx()I
    .locals 1

    .line 16
    iget v0, p0, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->idx:I

    return v0
.end method

.method public getOffset()J
    .locals 2

    .line 24
    iget-wide v0, p0, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->offset:J

    return-wide v0
.end method

.method public setIdx(I)V
    .locals 0

    .line 20
    iput p1, p0, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->idx:I

    return-void
.end method

.method public setOffset(J)V
    .locals 0

    .line 28
    iput-wide p1, p0, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->offset:J

    return-void
.end method
