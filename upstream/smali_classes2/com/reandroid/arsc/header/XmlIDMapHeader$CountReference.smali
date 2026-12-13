.class Lcom/reandroid/arsc/header/XmlIDMapHeader$CountReference;
.super Ljava/lang/Object;
.source "XmlIDMapHeader.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/header/XmlIDMapHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CountReference"
.end annotation


# instance fields
.field private final header:Lcom/reandroid/arsc/header/XmlIDMapHeader;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/header/XmlIDMapHeader;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/reandroid/arsc/header/XmlIDMapHeader$CountReference;->header:Lcom/reandroid/arsc/header/XmlIDMapHeader;

    return-void
.end method


# virtual methods
.method public get()I
    .locals 2

    .line 44
    iget-object v0, p0, Lcom/reandroid/arsc/header/XmlIDMapHeader$CountReference;->header:Lcom/reandroid/arsc/header/XmlIDMapHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/XmlIDMapHeader;->getChunkSize()I

    move-result v0

    iget-object v1, p0, Lcom/reandroid/arsc/header/XmlIDMapHeader$CountReference;->header:Lcom/reandroid/arsc/header/XmlIDMapHeader;

    invoke-virtual {v1}, Lcom/reandroid/arsc/header/XmlIDMapHeader;->getHeaderSize()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x4

    return v0
.end method

.method public set(I)V
    .locals 2

    .line 48
    iget-object v0, p0, Lcom/reandroid/arsc/header/XmlIDMapHeader$CountReference;->header:Lcom/reandroid/arsc/header/XmlIDMapHeader;

    mul-int/lit8 p1, p1, 0x4

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/XmlIDMapHeader;->getHeaderSize()I

    move-result v1

    add-int/2addr p1, v1

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/header/XmlIDMapHeader;->setChunkSize(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/arsc/header/XmlIDMapHeader$CountReference;->get()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
