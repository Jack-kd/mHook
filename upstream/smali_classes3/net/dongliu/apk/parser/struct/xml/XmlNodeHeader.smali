.class public Lnet/dongliu/apk/parser/struct/xml/XmlNodeHeader;
.super Lnet/dongliu/apk/parser/struct/ChunkHeader;
.source "XmlNodeHeader.java"


# instance fields
.field private commentRef:I

.field private lineNum:I


# direct methods
.method public constructor <init>(IIJ)V
    .locals 0

    .line 15
    invoke-direct {p0, p1, p2, p3, p4}, Lnet/dongliu/apk/parser/struct/ChunkHeader;-><init>(IIJ)V

    return-void
.end method


# virtual methods
.method public getCommentRef()I
    .locals 1

    .line 27
    iget v0, p0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeHeader;->commentRef:I

    return v0
.end method

.method public getLineNum()I
    .locals 1

    .line 19
    iget v0, p0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeHeader;->lineNum:I

    return v0
.end method

.method public setCommentRef(I)V
    .locals 0

    .line 31
    iput p1, p0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeHeader;->commentRef:I

    return-void
.end method

.method public setLineNum(I)V
    .locals 0

    .line 23
    iput p1, p0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeHeader;->lineNum:I

    return-void
.end method
