.class public Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;
.super Lcom/reandroid/dex/debug/DebugElementBlock;
.source "DebugSetSourceFileBlock.java"


# instance fields
.field private final mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/Base1Ule128IdItemReference<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 36
    sget-object v0, Lcom/reandroid/dex/debug/DebugElementType;->SET_SOURCE_FILE:Lcom/reandroid/dex/debug/DebugElementType;

    const/4 v1, 0x1

    invoke-direct {p0, v1, v0}, Lcom/reandroid/dex/debug/DebugElementBlock;-><init>(ILcom/reandroid/dex/debug/DebugElementType;)V

    .line 37
    new-instance v0, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {v0, v2}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;-><init>(Lcom/reandroid/dex/sections/SectionType;)V

    iput-object v0, p0, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    .line 38
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 86
    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 0

    .line 79
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 80
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliDebugSetSourceFile;

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliDebugSetSourceFile;->getName()Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->setName(Lcom/reandroid/dex/key/StringKey;)V

    return-void
.end method

.method public getElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;",
            ">;"
        }
    .end annotation

    .line 64
    sget-object v0, Lcom/reandroid/dex/debug/DebugElementType;->SET_SOURCE_FILE:Lcom/reandroid/dex/debug/DebugElementType;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/StringId;

    if-eqz v0, :cond_0

    .line 48
    invoke-virtual {v0}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNameKey()Lcom/reandroid/dex/key/StringKey;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/StringKey;

    return-object v0
.end method

.method public isValid()Z
    .locals 1

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public merge(Lcom/reandroid/dex/debug/DebugElementBlock;)V
    .locals 1

    .line 73
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->merge(Lcom/reandroid/dex/debug/DebugElementBlock;)V

    .line 74
    check-cast p1, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;

    .line 75
    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    iget-object p1, p1, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(Lcom/reandroid/dex/key/StringKey;)V
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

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

    .line 69
    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
