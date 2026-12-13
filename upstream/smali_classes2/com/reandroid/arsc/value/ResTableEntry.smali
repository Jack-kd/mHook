.class public Lcom/reandroid/arsc/value/ResTableEntry;
.super Lcom/reandroid/arsc/value/TableEntry;
.source "ResTableEntry.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/value/TableEntry<",
        "Lcom/reandroid/arsc/value/EntryHeader;",
        "Lcom/reandroid/arsc/value/ResValue;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME_value:Ljava/lang/String; = "value"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 26
    new-instance v0, Lcom/reandroid/arsc/value/EntryHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/value/EntryHeader;-><init>()V

    new-instance v1, Lcom/reandroid/arsc/value/ResValue;

    invoke-direct {v1}, Lcom/reandroid/arsc/value/ResValue;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/value/TableEntry;-><init>(Lcom/reandroid/arsc/value/ValueHeader;Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public allValues()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/ValueItem;",
            ">;"
        }
    .end annotation

    .line 31
    new-instance v0, Lcom/reandroid/utils/collection/SingleIterator;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/SingleIterator;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method canMerge(Lcom/reandroid/arsc/value/TableEntry;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eq p1, p0, :cond_4

    .line 44
    instance-of v1, p1, Lcom/reandroid/arsc/value/ResTableEntry;

    if-nez v1, :cond_0

    goto :goto_1

    .line 47
    :cond_0
    check-cast p1, Lcom/reandroid/arsc/value/ResTableEntry;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/value/ResValue;

    .line 48
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 49
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v1, :cond_1

    goto :goto_1

    .line 52
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/value/ResValue;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 53
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v1, :cond_2

    goto :goto_0

    :cond_2
    return v0

    :cond_3
    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_4
    :goto_1
    return v0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 24
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResTableEntry;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 1

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/EntryHeader;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/EntryHeader;->fromJson(Lcom/reandroid/json/JSONObject;)V

    .line 83
    const-string v0, "value"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/reandroid/json/JSONObject;

    move-result-object p1

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResValue;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ResValue;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V
    .locals 1

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResValue;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ResValue;->linkTableStrings(Lcom/reandroid/arsc/pool/TableStringPool;)V

    return-void
.end method

.method public merge(Lcom/reandroid/arsc/value/TableEntry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;)V"
        }
    .end annotation

    if-eq p1, p0, :cond_1

    .line 57
    instance-of v0, p1, Lcom/reandroid/arsc/value/ResTableEntry;

    if-nez v0, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/EntryHeader;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/EntryHeader;->merge(Lcom/reandroid/arsc/value/ValueHeader;)V

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResValue;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/TableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/value/ValueItem;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ResValue;->merge(Lcom/reandroid/arsc/value/ValueItem;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/TableEntry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/refactor/ResourceMergeOption;",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;)V"
        }
    .end annotation

    if-eq p2, p0, :cond_1

    .line 65
    instance-of v0, p2, Lcom/reandroid/arsc/value/ResTableEntry;

    if-nez v0, :cond_0

    goto :goto_0

    .line 68
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/EntryHeader;

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/arsc/value/EntryHeader;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueHeader;)V

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResValue;

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/TableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/value/ValueItem;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/value/ResValue;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/ValueItem;)V

    :cond_1
    :goto_0
    return-void
.end method

.method onRemoved()V
    .locals 1

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/EntryHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/EntryHeader;->onRemoved()V

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResValue;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResValue;->onRemoved()V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 1

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 74
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getParentEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getId()I

    move-result v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/EntryHeader;

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/value/EntryHeader;->toJson(Lcom/reandroid/json/JSONObject;)V

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/ResValue;

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValue;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v1

    const-string v2, "value"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method
