.class public Lcom/reandroid/arsc/item/IndirectInteger;
.super Lcom/reandroid/arsc/item/IndirectItem;
.source "IndirectInteger.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/IndirectItem<",
        "Lcom/reandroid/arsc/item/BlockItem;",
        ">;",
        "Lcom/reandroid/arsc/item/IntegerReference;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/BlockItem;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/item/IndirectItem;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 2

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectInteger;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectInteger;->getOffset()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/arsc/base/Block;->getInteger([BI)I

    move-result v0

    return v0
.end method

.method public isNull()Z
    .locals 2

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectInteger;->getBytesInternal()[B

    move-result-object v0

    array-length v0, v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectInteger;->getOffset()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public set(I)V
    .locals 2

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectInteger;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectInteger;->getOffset()I

    move-result v1

    invoke-static {v0, v1, p1}, Lcom/reandroid/arsc/base/Block;->putInteger([BII)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectInteger;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 38
    const-string v0, "NULL"

    return-object v0

    .line 40
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectInteger;->get()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
