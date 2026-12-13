.class public Lcom/reandroid/dex/sections/ClassIdSectionArray;
.super Lcom/reandroid/dex/sections/IdSectionArray;
.source "ClassIdSectionArray.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/sections/IdSectionArray<",
        "Lcom/reandroid/dex/id/ClassId;",
        ">;"
    }
.end annotation


# instance fields
.field private mDefinitionSortDisabled:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/base/IntegerPair;)V
    .locals 1

    .line 34
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionType;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/sections/IdSectionArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method private onCyclicInheritance(Lcom/reandroid/dex/id/ClassId;)V
    .locals 2

    const/4 v0, 0x1

    .line 108
    iput-boolean v0, p0, Lcom/reandroid/dex/sections/ClassIdSectionArray;->mDefinitionSortDisabled:Z

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WARN: Cyclic inheritance involving \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 110
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private sortDefinition(Ljava/util/Set;Lcom/reandroid/dex/pool/DexSectionPool;Lcom/reandroid/dex/id/ClassId;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;",
            "Lcom/reandroid/dex/pool/DexSectionPool<",
            "Lcom/reandroid/dex/id/ClassId;",
            ">;",
            "Lcom/reandroid/dex/id/ClassId;",
            ")Z"
        }
    .end annotation

    .line 75
    invoke-virtual {p3}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 76
    invoke-virtual {p3}, Lcom/reandroid/dex/id/ClassId;->getInstanceKeys()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    .line 77
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 78
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/key/TypeKey;

    .line 79
    invoke-virtual {p2, v4}, Lcom/reandroid/dex/pool/DexSectionPool;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/id/ClassId;

    if-nez v5, :cond_0

    goto :goto_0

    .line 83
    :cond_0
    invoke-virtual {p3}, Lcom/reandroid/dex/id/ClassId;->getIndex()I

    move-result v6

    .line 84
    invoke-virtual {v5}, Lcom/reandroid/dex/id/ClassId;->getIndex()I

    move-result v7

    if-le v6, v7, :cond_1

    goto :goto_0

    :cond_1
    if-ne v6, v7, :cond_2

    .line 89
    invoke-direct {p0, p3}, Lcom/reandroid/dex/sections/ClassIdSectionArray;->onCyclicInheritance(Lcom/reandroid/dex/id/ClassId;)V

    return v2

    .line 92
    :cond_2
    invoke-virtual {p0, v5, v6}, Lcom/reandroid/dex/sections/ClassIdSectionArray;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    if-nez p1, :cond_3

    .line 94
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 95
    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 96
    :cond_3
    invoke-interface {p1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 97
    invoke-direct {p0, p3}, Lcom/reandroid/dex/sections/ClassIdSectionArray;->onCyclicInheritance(Lcom/reandroid/dex/id/ClassId;)V

    return v2

    .line 100
    :cond_4
    :goto_1
    invoke-interface {p1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 101
    invoke-direct {p0, p1, p2, v5}, Lcom/reandroid/dex/sections/ClassIdSectionArray;->sortDefinition(Ljava/util/Set;Lcom/reandroid/dex/pool/DexSectionPool;Lcom/reandroid/dex/id/ClassId;)Z

    const/4 v3, 0x1

    goto :goto_0

    :cond_5
    return v3
.end method


# virtual methods
.method public comparatorSort(Ljava/util/Comparator;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/dex/id/ClassId;",
            ">;)Z"
        }
    .end annotation

    .line 56
    invoke-super {p0, p1}, Lcom/reandroid/dex/sections/IdSectionArray;->sort(Ljava/util/Comparator;)Z

    move-result p1

    return p1
.end method

.method public sort(Ljava/util/Comparator;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/dex/id/ClassId;",
            ">;)Z"
        }
    .end annotation

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/ClassIdSectionArray;->getParentSection()Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 43
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 47
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionList;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object v0

    .line 48
    invoke-virtual {v0}, Lcom/reandroid/dex/header/DexHeader;->isClassDefinitionOrderEnforced()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/ClassIdSectionArray;->sortDefinition()Z

    move-result p1

    return p1

    .line 51
    :cond_2
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/ClassIdSectionArray;->comparatorSort(Ljava/util/Comparator;)Z

    move-result p1

    return p1
.end method

.method public sortDefinition()Z
    .locals 7

    .line 59
    iget-boolean v0, p0, Lcom/reandroid/dex/sections/ClassIdSectionArray;->mDefinitionSortDisabled:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 63
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/ClassIdSectionArray;->getParentSection()Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->getPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object v0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/ClassIdSectionArray;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v1

    .line 65
    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    .line 66
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/id/ClassId;

    const/4 v6, 0x0

    .line 67
    invoke-direct {p0, v6, v0, v4}, Lcom/reandroid/dex/sections/ClassIdSectionArray;->sortDefinition(Ljava/util/Set;Lcom/reandroid/dex/pool/DexSectionPool;Lcom/reandroid/dex/id/ClassId;)Z

    move-result v4

    if-eqz v4, :cond_1

    move v3, v5

    goto :goto_0

    :cond_2
    if-eqz v3, :cond_3

    .line 71
    iget-boolean v0, p0, Lcom/reandroid/dex/sections/ClassIdSectionArray;->mDefinitionSortDisabled:Z

    if-nez v0, :cond_3

    return v5

    :cond_3
    return v1
.end method
