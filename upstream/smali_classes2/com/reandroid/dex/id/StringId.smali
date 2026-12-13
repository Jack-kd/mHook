.class public Lcom/reandroid/dex/id/StringId;
.super Lcom/reandroid/dex/id/IdItem;
.source "StringId.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/id/IdItem;",
        "Lcom/reandroid/arsc/item/IntegerReference;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/id/StringId;",
        ">;"
    }
.end annotation


# instance fields
.field private stringData:Lcom/reandroid/dex/data/StringData;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x4

    .line 37
    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/IdItem;-><init>(I)V

    return-void
.end method

.method public static equals(Lcom/reandroid/dex/id/StringId;Lcom/reandroid/dex/id/StringId;)Z
    .locals 0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 171
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getStringData()Lcom/reandroid/dex/data/StringData;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/StringId;->getStringData()Lcom/reandroid/dex/data/StringData;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private requireStringData()V
    .locals 4

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getStringData()Lcom/reandroid/dex/data/StringData;

    move-result-object v0

    if-nez v0, :cond_1

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->isRemoved()Z

    move-result v0

    const-string v1, ", offset = "

    if-eqz v0, :cond_0

    .line 109
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Removed string id, index = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getIndex()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->get()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 112
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unlinked string id, index = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getIndex()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->get()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getStringData()Lcom/reandroid/dex/data/StringData;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 137
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/StringData;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    return-void
.end method

.method cacheItems()V
    .locals 0

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/id/StringId;)I
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x0

    return p1

    .line 149
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getStringData()Lcom/reandroid/dex/data/StringData;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/StringId;->getStringData()Lcom/reandroid/dex/data/StringData;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/reandroid/dex/common/SectionTool;->compareIndex(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/base/Block;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 32
    check-cast p1, Lcom/reandroid/dex/id/StringId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/StringId;->compareTo(Lcom/reandroid/dex/id/StringId;)I

    move-result p1

    return p1
.end method

.method public get()I
    .locals 2

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getBytesInternal()[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/reandroid/dex/id/StringId;->getInteger([BI)I

    move-result v0

    return v0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 1

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Lcom/reandroid/dex/key/StringKey;
    .locals 1

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getStringData()Lcom/reandroid/dex/data/StringData;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 52
    invoke-virtual {v0}, Lcom/reandroid/dex/data/StringData;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;"
        }
    .end annotation

    .line 46
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object v0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getStringData()Lcom/reandroid/dex/data/StringData;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 119
    invoke-virtual {v0}, Lcom/reandroid/dex/data/StringData;->getString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getStringData()Lcom/reandroid/dex/data/StringData;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/reandroid/dex/id/StringId;->stringData:Lcom/reandroid/dex/data/StringData;

    return-object v0
.end method

.method public linkStringData(Lcom/reandroid/dex/data/StringData;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/reandroid/dex/id/StringId;->stringData:Lcom/reandroid/dex/data/StringData;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-nez v0, :cond_1

    .line 86
    iput-object p1, p0, Lcom/reandroid/dex/id/StringId;->stringData:Lcom/reandroid/dex/data/StringData;

    .line 87
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/StringData;->setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void

    .line 84
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "String data already linked"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    invoke-super {p0, p1}, Lcom/reandroid/dex/id/IdItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getStringData()Lcom/reandroid/dex/data/StringData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/StringData;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public onRemovedInternal()V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/reandroid/dex/id/StringId;->stringData:Lcom/reandroid/dex/data/StringData;

    if-eqz v0, :cond_0

    .line 71
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/StringData;->removeSelf(Lcom/reandroid/dex/id/StringId;)V

    const/4 v0, 0x0

    .line 72
    iput-object v0, p0, Lcom/reandroid/dex/id/StringId;->stringData:Lcom/reandroid/dex/data/StringData;

    :cond_0
    return-void
.end method

.method public refresh()V
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/reandroid/dex/id/StringId;->stringData:Lcom/reandroid/dex/data/StringData;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/StringData;->getOffset()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/StringId;->set(I)V

    return-void
.end method

.method public set(I)V
    .locals 2

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getBytesInternal()[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lcom/reandroid/dex/id/StringId;->putInteger([BII)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 58
    invoke-direct {p0}, Lcom/reandroid/dex/id/StringId;->requireStringData()V

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getStringData()Lcom/reandroid/dex/data/StringData;

    move-result-object v1

    .line 61
    check-cast p1, Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/data/StringData;->updateString(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    if-eq v0, p1, :cond_0

    .line 63
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/StringId;->keyChanged(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    .line 124
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/StringId;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getStringData()Lcom/reandroid/dex/data/StringData;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 156
    invoke-virtual {v0}, Lcom/reandroid/dex/data/StringData;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 158
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->isRemoved()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 159
    const-string v0, "REMOVED"

    return-object v0

    .line 161
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unlinked index = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", offset = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    .line 42
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object v0

    return-object v0
.end method
