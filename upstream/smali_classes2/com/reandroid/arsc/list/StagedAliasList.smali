.class public Lcom/reandroid/arsc/list/StagedAliasList;
.super Lcom/reandroid/arsc/container/BlockList;
.source "StagedAliasList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/BlockList<",
        "Lcom/reandroid/arsc/chunk/StagedAlias;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    return-void
.end method

.method private pickOne()Lcom/reandroid/arsc/chunk/StagedAlias;
    .locals 2

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StagedAliasList;->getChildes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/StagedAlias;

    if-eqz v1, :cond_0

    return-object v1

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public merge(Lcom/reandroid/arsc/list/StagedAliasList;)V
    .locals 2

    if-eqz p1, :cond_2

    if-eq p1, p0, :cond_2

    .line 34
    invoke-virtual {p1}, Lcom/reandroid/arsc/list/StagedAliasList;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 37
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StagedAliasList;->pickOne()Lcom/reandroid/arsc/chunk/StagedAlias;

    move-result-object v0

    if-nez v0, :cond_1

    .line 39
    new-instance v0, Lcom/reandroid/arsc/chunk/StagedAlias;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/StagedAlias;-><init>()V

    .line 40
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/StagedAliasList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 42
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/list/StagedAliasList;->getChildes()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/StagedAlias;

    .line 43
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/StagedAlias;->merge(Lcom/reandroid/arsc/chunk/StagedAlias;)V

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method
