.class public Lcom/reandroid/dex/debug/DebugParameterBlock;
.super Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;
.source "DebugParameterBlock.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/reference/Base1Ule128IdItemReference<",
        "Lcom/reandroid/dex/id/StringId;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliFormat;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;-><init>(Lcom/reandroid/dex/sections/SectionType;)V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugParameterBlock;->getNameId()Lcom/reandroid/dex/id/StringId;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 72
    :cond_0
    const-string v1, ", "

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 73
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/id/StringId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    if-eqz p1, :cond_2

    .line 88
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 91
    :cond_1
    check-cast p1, Lcom/reandroid/dex/debug/DebugParameterBlock;

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugParameterBlock;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugParameterBlock;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugParameterBlock;->getNameId()Lcom/reandroid/dex/id/StringId;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 41
    invoke-virtual {v0}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNameId()Lcom/reandroid/dex/id/StringId;
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugParameterBlock;->isRemoved()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 56
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugParameterBlock;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/StringId;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugParameterBlock;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isRemoved()Z
    .locals 1

    .line 59
    const-class v0, Lcom/reandroid/dex/data/DebugInfo;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/debug/DebugParameterBlock;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DebugInfo;

    if-eqz v0, :cond_0

    .line 61
    invoke-virtual {v0}, Lcom/reandroid/dex/data/DebugInfo;->isRemoved()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public merge(Lcom/reandroid/dex/debug/DebugParameterBlock;)V
    .locals 0

    .line 80
    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugParameterBlock;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugParameterBlock;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 46
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 49
    :cond_0
    new-instance v0, Lcom/reandroid/dex/key/StringKey;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/key/StringKey;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/debug/DebugParameterBlock;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void

    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 47
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugParameterBlock;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugParameterBlock;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    if-nez v0, :cond_0

    .line 103
    invoke-super {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 105
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ".param p **, \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugParameterBlock;->getNameId()Lcom/reandroid/dex/id/StringId;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugParameterBlock;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
