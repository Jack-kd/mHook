.class public Lcom/reandroid/dex/common/SectionItemContainer;
.super Lcom/reandroid/dex/common/SectionItem;
.source "SectionItemContainer.java"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;
.implements Lcom/reandroid/dex/base/PositionedItem;
.implements Lcom/reandroid/arsc/base/OffsetSupplier;
.implements Lcom/reandroid/dex/base/OffsetReceiver;


# static fields
.field private static final EMPTY:[Lcom/reandroid/arsc/base/Block;


# instance fields
.field private final mChildBlocks:[Lcom/reandroid/arsc/base/Block;

.field private mReference:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 273
    new-array v0, v0, [Lcom/reandroid/arsc/base/Block;

    sput-object v0, Lcom/reandroid/dex/common/SectionItemContainer;->EMPTY:[Lcom/reandroid/arsc/base/Block;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, v0}, Lcom/reandroid/dex/common/SectionItem;-><init>(I)V

    if-nez p1, :cond_0

    .line 43
    sget-object p1, Lcom/reandroid/dex/common/SectionItemContainer;->EMPTY:[Lcom/reandroid/arsc/base/Block;

    goto :goto_0

    .line 45
    :cond_0
    new-array p1, p1, [Lcom/reandroid/arsc/base/Block;

    .line 47
    :goto_0
    iput-object p1, p0, Lcom/reandroid/dex/common/SectionItemContainer;->mChildBlocks:[Lcom/reandroid/arsc/base/Block;

    return-void
.end method

.method private getChildBlocks()[Lcom/reandroid/arsc/base/Block;
    .locals 1

    .line 257
    iget-object v0, p0, Lcom/reandroid/dex/common/SectionItemContainer;->mChildBlocks:[Lcom/reandroid/arsc/base/Block;

    return-object v0
.end method

.method private skipReading(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/io/BlockReader;)Z
    .locals 2

    .line 178
    instance-of v0, p1, Lcom/reandroid/arsc/base/OffsetSupplier;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 181
    :cond_0
    check-cast p1, Lcom/reandroid/arsc/base/OffsetSupplier;

    .line 182
    invoke-interface {p1}, Lcom/reandroid/arsc/base/OffsetSupplier;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 184
    invoke-interface {p1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p1

    .line 185
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/common/SectionItemContainer;->isValidOffset(I)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 188
    :cond_1
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    :cond_2
    return v1
.end method


# virtual methods
.method protected addChildBlock(ILcom/reandroid/arsc/base/Block;)V
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/reandroid/dex/common/SectionItemContainer;->mChildBlocks:[Lcom/reandroid/arsc/base/Block;

    aput-object p2, v0, p1

    if-eqz p2, :cond_0

    .line 223
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    .line 224
    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method public countBytes()I
    .locals 5

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 90
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 95
    :cond_1
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_3

    .line 97
    aget-object v4, v0, v1

    if-eqz v4, :cond_2

    .line 99
    invoke-virtual {v4}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result v4

    add-int/2addr v3, v4

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return v3
.end method

.method public getBytes()[B
    .locals 5

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 109
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 114
    :cond_1
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    .line 116
    aget-object v4, v0, v3

    if-eqz v4, :cond_2

    .line 118
    invoke-virtual {v4}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object v4

    invoke-static {v1, v4}, Lcom/reandroid/dex/common/SectionItemContainer;->addBytes([B[B)[B

    move-result-object v1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method protected final getBytesInternal()[B
    .locals 2

    .line 262
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not block item"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected getChildBlockAt(I)Lcom/reandroid/arsc/base/Block;
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/reandroid/dex/common/SectionItemContainer;->mChildBlocks:[Lcom/reandroid/arsc/base/Block;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getIdx()I
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getOffset()I

    move-result v0

    return v0
.end method

.method public getOffset()I
    .locals 1

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 80
    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/reandroid/dex/common/SectionItemContainer;->mReference:Lcom/reandroid/arsc/item/IntegerReference;

    return-object v0
.end method

.method protected isValidOffset(I)Z
    .locals 0

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected nonCheckRead(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 165
    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 169
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 171
    aget-object v3, v0, v2

    if-eqz v3, :cond_1

    .line 173
    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method protected onBytesChanged()V
    .locals 2

    .line 266
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not block item"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 4

    .line 197
    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 200
    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->setCurrent(Lcom/reandroid/arsc/base/Block;)V

    .line 201
    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    if-ne v0, p0, :cond_1

    const/4 v0, 0x1

    .line 202
    iput-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    .line 205
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_1

    .line 209
    :cond_2
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    .line 211
    iget-boolean v3, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-eqz v3, :cond_3

    goto :goto_1

    .line 214
    :cond_3
    aget-object v3, v0, v2

    if-eqz v3, :cond_4

    .line 216
    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/base/Block;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    :goto_1
    return-void
.end method

.method protected onPreRefresh()V
    .locals 0

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 149
    :cond_0
    array-length v1, v0

    .line 150
    invoke-direct {p0, p0, p1}, Lcom/reandroid/dex/common/SectionItemContainer;->skipReading(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/io/BlockReader;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_2

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    .line 154
    aget-object v3, v0, v2

    if-nez v3, :cond_2

    goto :goto_1

    .line 158
    :cond_2
    invoke-direct {p0, v3, p1}, Lcom/reandroid/dex/common/SectionItemContainer;->skipReading(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/io/BlockReader;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_1

    .line 161
    :cond_3
    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    return-void
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 128
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 133
    :cond_1
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_3

    .line 135
    aget-object v4, v0, v1

    if-eqz v4, :cond_2

    .line 137
    invoke-virtual {v4, p1}, Lcom/reandroid/arsc/base/Block;->writeBytes(Ljava/io/OutputStream;)I

    move-result v4

    add-int/2addr v3, v4

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return v3
.end method

.method public readBytes(Ljava/io/InputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 270
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Not block item"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public refresh()V
    .locals 1

    .line 232
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 235
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->onPreRefresh()V

    .line 236
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->refreshChildes()V

    .line 237
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->onRefreshed()V

    return-void
.end method

.method protected refreshChildes()V
    .locals 5

    .line 240
    invoke-direct {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getChildBlocks()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 244
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 246
    aget-object v3, v0, v2

    .line 247
    instance-of v4, v3, Lcom/reandroid/arsc/base/BlockRefresh;

    if-eqz v4, :cond_1

    .line 248
    check-cast v3, Lcom/reandroid/arsc/base/BlockRefresh;

    invoke-interface {v3}, Lcom/reandroid/arsc/base/BlockRefresh;->refresh()V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public removeLastAlign()V
    .locals 0

    return-void
.end method

.method public setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/reandroid/dex/common/SectionItemContainer;->mReference:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method

.method public setPosition(I)V
    .locals 1

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItemContainer;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    if-nez v0, :cond_0

    .line 67
    new-instance v0, Lcom/reandroid/arsc/item/NumberIntegerReference;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/item/NumberIntegerReference;-><init>(I)V

    .line 68
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/common/SectionItemContainer;->setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void

    .line 70
    :cond_0
    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method
