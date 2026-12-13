.class public abstract Lcom/reandroid/arsc/base/BlockContainer;
.super Lcom/reandroid/arsc/base/Block;
.source "BlockContainer.java"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Lcom/reandroid/arsc/base/Block;",
        "Lcom/reandroid/arsc/base/BlockRefresh;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/reandroid/arsc/base/Block;-><init>()V

    return-void
.end method


# virtual methods
.method public countBytes()I
    .locals 5

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 85
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 90
    :cond_1
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_3

    .line 92
    aget-object v4, v0, v1

    if-eqz v4, :cond_2

    .line 94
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

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 104
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 109
    :cond_1
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    .line 111
    aget-object v4, v0, v3

    if-eqz v4, :cond_2

    .line 113
    invoke-virtual {v4}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object v4

    invoke-static {v1, v4}, Lcom/reandroid/arsc/base/BlockContainer;->addBytes([B[B)[B

    move-result-object v1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method public abstract getChildes()[Lcom/reandroid/arsc/base/Block;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[TT;"
        }
    .end annotation
.end method

.method public abstract getChildesCount()I
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 4

    .line 57
    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 60
    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->setCurrent(Lcom/reandroid/arsc/base/Block;)V

    .line 61
    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    if-ne v0, p0, :cond_1

    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    .line 65
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_1

    .line 69
    :cond_2
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    .line 71
    iget-boolean v3, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-eqz v3, :cond_3

    goto :goto_1

    .line 74
    :cond_3
    aget-object v3, v0, v2

    if-eqz v3, :cond_4

    .line 76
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
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 144
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 146
    aget-object v3, v0, v2

    if-eqz v3, :cond_1

    .line 148
    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method protected abstract onRefreshed()V
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 123
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 128
    :cond_1
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_3

    .line 130
    aget-object v4, v0, v1

    if-eqz v4, :cond_2

    .line 132
    invoke-virtual {v4, p1}, Lcom/reandroid/arsc/base/Block;->writeBytes(Ljava/io/OutputStream;)I

    move-result v4

    add-int/2addr v3, v4

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return v3
.end method

.method public final refresh()V
    .locals 1

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 38
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->onPreRefresh()V

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->refreshChildes()V

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->onRefreshed()V

    return-void
.end method

.method protected refreshChildes()V
    .locals 5

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockContainer;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 47
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 49
    aget-object v3, v0, v2

    .line 50
    instance-of v4, v3, Lcom/reandroid/arsc/base/BlockRefresh;

    if-eqz v4, :cond_1

    .line 51
    check-cast v3, Lcom/reandroid/arsc/base/BlockRefresh;

    invoke-interface {v3}, Lcom/reandroid/arsc/base/BlockRefresh;->refresh()V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method
