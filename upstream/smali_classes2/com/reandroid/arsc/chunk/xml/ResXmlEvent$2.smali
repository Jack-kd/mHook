.class final Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$2;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
.source "ResXmlEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->endComment(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 0

    .line 87
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;-><init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-void
.end method


# virtual methods
.method public getLineNumber()I
    .locals 1

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$2;->getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getEndLineNumber()I

    move-result v0

    return v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$2;->getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndComment()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
