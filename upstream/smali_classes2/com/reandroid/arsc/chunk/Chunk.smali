.class public abstract Lcom/reandroid/arsc/chunk/Chunk;
.super Lcom/reandroid/arsc/container/ExpandableBlockContainer;
.source "Chunk.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/header/HeaderBlock;",
        ">",
        "Lcom/reandroid/arsc/container/ExpandableBlockContainer;"
    }
.end annotation


# instance fields
.field private alignItem:Lcom/reandroid/arsc/item/AlignItem;

.field private final firstPlaceHolder:Lcom/reandroid/arsc/container/SingleBlockContainer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/SingleBlockContainer<",
            "Lcom/reandroid/arsc/base/Block;",
            ">;"
        }
    .end annotation
.end field

.field private final mHeaderBlock:Lcom/reandroid/arsc/header/HeaderBlock;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Lcom/reandroid/arsc/header/HeaderBlock;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    .line 45
    new-instance v0, Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-direct {v0}, Lcom/reandroid/arsc/container/SingleBlockContainer;-><init>()V

    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;Lcom/reandroid/arsc/container/SingleBlockContainer;I)V

    return-void
.end method

.method protected constructor <init>(Lcom/reandroid/arsc/header/HeaderBlock;Lcom/reandroid/arsc/container/SingleBlockContainer;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/reandroid/arsc/container/SingleBlockContainer<",
            "Lcom/reandroid/arsc/base/Block;",
            ">;I)V"
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    :goto_0
    add-int/2addr p3, v0

    .line 34
    invoke-direct {p0, p3}, Lcom/reandroid/arsc/container/ExpandableBlockContainer;-><init>(I)V

    .line 36
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/Chunk;->mHeaderBlock:Lcom/reandroid/arsc/header/HeaderBlock;

    .line 37
    iput-object p2, p0, Lcom/reandroid/arsc/chunk/Chunk;->firstPlaceHolder:Lcom/reandroid/arsc/container/SingleBlockContainer;

    .line 39
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/Chunk;->addChild(Lcom/reandroid/arsc/base/Block;)V

    if-eqz p2, :cond_1

    .line 41
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/chunk/Chunk;->addChild(Lcom/reandroid/arsc/base/Block;)V

    :cond_1
    return-void
.end method

.method private updateAlign()V
    .locals 2

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Chunk;->getAlignItem()Lcom/reandroid/arsc/item/AlignItem;

    move-result-object v0

    const/4 v1, 0x0

    .line 76
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/AlignItem;->setSize(I)V

    .line 77
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/AlignItem;->align(Lcom/reandroid/arsc/base/Block;)I

    return-void
.end method


# virtual methods
.method checkInvalidChunk(Lcom/reandroid/arsc/header/HeaderBlock;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    invoke-virtual {p1}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 101
    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->NULL:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq v0, v1, :cond_0

    return-void

    .line 102
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid chunk: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAlignItem()Lcom/reandroid/arsc/item/AlignItem;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/Chunk;->alignItem:Lcom/reandroid/arsc/item/AlignItem;

    if-nez v0, :cond_0

    .line 51
    new-instance v0, Lcom/reandroid/arsc/item/AlignItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/AlignItem;-><init>()V

    .line 52
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/Chunk;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 53
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/Chunk;->alignItem:Lcom/reandroid/arsc/item/AlignItem;

    :cond_0
    return-object v0
.end method

.method public getFirstPlaceHolder()Lcom/reandroid/arsc/container/SingleBlockContainer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/container/SingleBlockContainer<",
            "Lcom/reandroid/arsc/base/Block;",
            ">;"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/Chunk;->firstPlaceHolder:Lcom/reandroid/arsc/container/SingleBlockContainer;

    return-object v0
.end method

.method public final getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/Chunk;->mHeaderBlock:Lcom/reandroid/arsc/header/HeaderBlock;

    return-object v0
.end method

.method public onChunkLoaded()V
    .locals 0

    return-void
.end method

.method protected abstract onChunkRefreshed()V
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object v0

    .line 86
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/Chunk;->checkInvalidChunk(Lcom/reandroid/arsc/header/HeaderBlock;)V

    .line 87
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkSize()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->create(I)Lcom/reandroid/arsc/io/BlockReader;

    move-result-object v1

    .line 88
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/Chunk;->onReadChildes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 89
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkSize()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    .line 90
    invoke-virtual {v1}, Lcom/reandroid/arsc/io/BlockReader;->close()V

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Chunk;->onChunkLoaded()V

    return-void
.end method

.method protected onReadChildes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Chunk;->getAlignItem()Lcom/reandroid/arsc/item/AlignItem;

    move-result-object v0

    const/4 v1, 0x0

    .line 95
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/AlignItem;->setSize(I)V

    .line 96
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/ExpandableBlockContainer;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 97
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/AlignItem;->alignSafe(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected final onRefreshed()V
    .locals 1

    .line 69
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/Chunk;->updateAlign()V

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Chunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/HeaderBlock;->refreshHeader()V

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Chunk;->onChunkRefreshed()V

    return-void
.end method

.method setHeaderLoaded(Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;)V
    .locals 1

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Chunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/header/HeaderBlock;->setHeaderLoaded(Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/Chunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
