.class public interface abstract Lcom/reandroid/dex/common/IdDefinition;
.super Ljava/lang/Object;
.source "IdDefinition.java"

# interfaces
.implements Lcom/reandroid/dex/program/AccessibleProgram;
.implements Lcom/reandroid/dex/common/IdUsageIterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/program/AccessibleProgram;",
        "Lcom/reandroid/dex/common/IdUsageIterator;"
    }
.end annotation


# virtual methods
.method public abstract getId()Lcom/reandroid/dex/id/IdItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public abstract isRemoved()Z
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 5

    .line 32
    invoke-interface {p0}, Lcom/reandroid/dex/common/IdDefinition;->getKey()Lcom/reandroid/dex/key/ProgramKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 35
    :cond_0
    invoke-interface {p0}, Lcom/reandroid/dex/common/IdDefinition;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    .line 36
    invoke-interface {p0}, Lcom/reandroid/dex/common/IdDefinition;->usedIds()Ljava/util/Iterator;

    move-result-object v2

    .line 37
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 38
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/id/IdItem;

    .line 39
    invoke-virtual {v3}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 40
    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-interface {v4, p1}, Lcom/reandroid/dex/key/Key;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method
