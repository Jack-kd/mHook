.class public Lcom/reandroid/arsc/item/IntegerArrayBlock;
.super Lcom/reandroid/arsc/item/ShortArrayBlock;
.source "IntegerArrayBlock.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/reandroid/arsc/item/ShortArrayBlock;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)I
    .locals 1

    if-ltz p1, :cond_1

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->getBytesInternal()[B

    move-result-object v0

    mul-int/lit8 p1, p1, 0x4

    invoke-static {v0, p1}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->getInteger([BI)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public put(II)V
    .locals 1

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->getBytesInternal()[B

    move-result-object v0

    mul-int/lit8 p1, p1, 0x4

    invoke-static {v0, p1, p2}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->putInteger([BII)V

    return-void
.end method

.method public setSize(I)V
    .locals 3

    if-gez p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    mul-int/lit8 v0, p1, 0x4

    if-ltz v0, :cond_1

    .line 47
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->setBytesLength(I)V

    return-void

    .line 44
    :cond_1
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Huge integers size = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", parent = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public size()I
    .locals 1

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->getBytesLength()I

    move-result v0

    div-int/lit8 v0, v0, 0x4

    return v0
.end method

.method public final toList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 26
    new-instance v0, Lcom/reandroid/arsc/item/IntegerArrayBlock$1;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/item/IntegerArrayBlock$1;-><init>(Lcom/reandroid/arsc/item/IntegerArrayBlock;)V

    return-object v0
.end method
