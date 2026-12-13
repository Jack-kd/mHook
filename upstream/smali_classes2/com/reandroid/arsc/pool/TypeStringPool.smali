.class public Lcom/reandroid/arsc/pool/TypeStringPool;
.super Lcom/reandroid/arsc/pool/StringPool;
.source "TypeStringPool.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/pool/StringPool<",
        "Lcom/reandroid/arsc/item/TypeString;",
        ">;"
    }
.end annotation


# instance fields
.field private final typeIdOffsetReference:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(ZLcom/reandroid/arsc/item/IntegerItem;)V
    .locals 2

    .line 30
    new-instance v0, Lcom/reandroid/arsc/pool/TypeStringPool$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/pool/TypeStringPool$$ExternalSyntheticLambda0;-><init>()V

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/reandroid/arsc/pool/StringPool;-><init>(ZZLcom/reandroid/arsc/item/StringCreator;)V

    .line 31
    iput-object p2, p0, Lcom/reandroid/arsc/pool/TypeStringPool;->typeIdOffsetReference:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method

.method private ensureStringsSize(I)V
    .locals 5

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/TypeStringPool;->getStringsArray()Lcom/reandroid/arsc/list/StringItemList;

    move-result-object v0

    .line 77
    invoke-virtual {v0}, Lcom/reandroid/arsc/list/StringItemList;->size()I

    move-result v1

    if-le p1, v1, :cond_0

    .line 79
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/list/StringItemList;->setSize(I)V

    :goto_0
    if-ge v1, p1, :cond_0

    .line 81
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/list/StringItemList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/TypeString;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "type-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/item/TypeString;->set(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private toIndex(I)I
    .locals 1

    add-int/lit8 p1, p1, -0x1

    .line 86
    iget-object v0, p0, Lcom/reandroid/arsc/pool/TypeStringPool;->typeIdOffsetReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    sub-int/2addr p1, v0

    return p1
.end method

.method private toTypeId(I)I
    .locals 1

    add-int/lit8 p1, p1, 0x1

    .line 89
    iget-object v0, p0, Lcom/reandroid/arsc/pool/TypeStringPool;->typeIdOffsetReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    add-int/2addr p1, v0

    return p1
.end method


# virtual methods
.method public getById(I)Lcom/reandroid/arsc/item/TypeString;
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->toIndex(I)I

    move-result p1

    invoke-super {p0, p1}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/item/TypeString;

    return-object p1
.end method

.method public getByName(Ljava/lang/String;)Lcom/reandroid/arsc/item/TypeString;
    .locals 4

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/TypeStringPool;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 59
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/pool/TypeStringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/TypeString;

    .line 60
    invoke-virtual {v2}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getLastId()I
    .locals 1

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/TypeStringPool;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 36
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/pool/TypeStringPool;->toTypeId(I)I

    move-result v0

    return v0
.end method

.method public bridge synthetic getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/TypeString;

    move-result-object p1

    return-object p1
.end method

.method public getOrCreate(ILjava/lang/String;)Lcom/reandroid/arsc/item/TypeString;
    .locals 1

    .line 70
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->toIndex(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/pool/TypeStringPool;->ensureStringsSize(I)V

    .line 71
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->getById(I)Lcom/reandroid/arsc/item/TypeString;

    move-result-object p1

    .line 72
    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/item/TypeString;->set(Ljava/lang/String;)V

    return-object p1
.end method

.method public final getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/TypeString;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 97
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->getAll(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->getSingle(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/TypeString;

    if-eqz v0, :cond_0

    return-object v0

    .line 99
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can not create TypeString ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ") without type id. use getOrCreate(typeId, typeName)"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public idOf(Lcom/reandroid/arsc/item/TypeString;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 50
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/TypeString;->getIndex()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->toTypeId(I)I

    move-result p1

    return p1
.end method

.method public idOf(Ljava/lang/String;)I
    .locals 0

    .line 39
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->getByName(Ljava/lang/String;)Lcom/reandroid/arsc/item/TypeString;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/TypeStringPool;->idOf(Lcom/reandroid/arsc/item/TypeString;)I

    move-result p1

    return p1
.end method
