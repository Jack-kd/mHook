.class public Lorg/apache/commons/collections4/MultiMapUtils;
.super Ljava/lang/Object;
.source "MultiMapUtils.java"


# static fields
.field public static final EMPTY_MULTI_VALUED_MAP:Lorg/apache/commons/collections4/MultiValuedMap;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 50
    new-instance v0, Lorg/apache/commons/collections4/multimap/ArrayListValuedHashMap;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lorg/apache/commons/collections4/multimap/ArrayListValuedHashMap;-><init>(II)V

    .line 51
    invoke-static {v0}, Lorg/apache/commons/collections4/multimap/UnmodifiableMultiValuedMap;->unmodifiableMultiValuedMap(Lorg/apache/commons/collections4/MultiValuedMap;)Lorg/apache/commons/collections4/multimap/UnmodifiableMultiValuedMap;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/collections4/MultiMapUtils;->EMPTY_MULTI_VALUED_MAP:Lorg/apache/commons/collections4/MultiValuedMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 247
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static emptyIfNull(Lorg/apache/commons/collections4/MultiValuedMap;)Lorg/apache/commons/collections4/MultiValuedMap;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/apache/commons/collections4/MultiValuedMap<",
            "TK;TV;>;)",
            "Lorg/apache/commons/collections4/MultiValuedMap<",
            "TK;TV;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 64
    sget-object p0, Lorg/apache/commons/collections4/MultiMapUtils;->EMPTY_MULTI_VALUED_MAP:Lorg/apache/commons/collections4/MultiValuedMap;

    :cond_0
    return-object p0
.end method

.method public static emptyMultiValuedMap()Lorg/apache/commons/collections4/MultiValuedMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">()",
            "Lorg/apache/commons/collections4/MultiValuedMap<",
            "TK;TV;>;"
        }
    .end annotation

    .line 76
    sget-object v0, Lorg/apache/commons/collections4/MultiMapUtils;->EMPTY_MULTI_VALUED_MAP:Lorg/apache/commons/collections4/MultiValuedMap;

    return-object v0
.end method

.method public static getCollection(Lorg/apache/commons/collections4/MultiValuedMap;Ljava/lang/Object;)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/apache/commons/collections4/MultiValuedMap<",
            "TK;TV;>;TK;)",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 92
    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/MultiValuedMap;->get(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getValuesAsBag(Lorg/apache/commons/collections4/MultiValuedMap;Ljava/lang/Object;)Lorg/apache/commons/collections4/Bag;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/apache/commons/collections4/MultiValuedMap<",
            "TK;TV;>;TK;)",
            "Lorg/apache/commons/collections4/Bag<",
            "TV;>;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 108
    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/MultiValuedMap;->get(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p0

    .line 109
    instance-of p1, p0, Lorg/apache/commons/collections4/Bag;

    if-eqz p1, :cond_0

    .line 110
    check-cast p0, Lorg/apache/commons/collections4/Bag;

    return-object p0

    .line 112
    :cond_0
    new-instance p1, Lorg/apache/commons/collections4/bag/HashBag;

    invoke-direct {p1, p0}, Lorg/apache/commons/collections4/bag/HashBag;-><init>(Ljava/util/Collection;)V

    return-object p1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getValuesAsList(Lorg/apache/commons/collections4/MultiValuedMap;Ljava/lang/Object;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/apache/commons/collections4/MultiValuedMap<",
            "TK;TV;>;TK;)",
            "Ljava/util/List<",
            "TV;>;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 128
    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/MultiValuedMap;->get(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p0

    .line 129
    instance-of p1, p0, Ljava/util/List;

    if-eqz p1, :cond_0

    .line 130
    check-cast p0, Ljava/util/List;

    return-object p0

    .line 132
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getValuesAsSet(Lorg/apache/commons/collections4/MultiValuedMap;Ljava/lang/Object;)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/apache/commons/collections4/MultiValuedMap<",
            "TK;TV;>;TK;)",
            "Ljava/util/Set<",
            "TV;>;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 151
    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/MultiValuedMap;->get(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p0

    .line 152
    instance-of p1, p0, Ljava/util/Set;

    if-eqz p1, :cond_0

    .line 153
    check-cast p0, Ljava/util/Set;

    return-object p0

    .line 155
    :cond_0
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object p1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static isEmpty(Lorg/apache/commons/collections4/MultiValuedMap;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/MultiValuedMap<",
            "**>;)Z"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 170
    invoke-interface {p0}, Lorg/apache/commons/collections4/MultiValuedMap;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static newListValuedHashMap()Lorg/apache/commons/collections4/ListValuedMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">()",
            "Lorg/apache/commons/collections4/ListValuedMap<",
            "TK;TV;>;"
        }
    .end annotation

    .line 182
    new-instance v0, Lorg/apache/commons/collections4/multimap/ArrayListValuedHashMap;

    invoke-direct {v0}, Lorg/apache/commons/collections4/multimap/ArrayListValuedHashMap;-><init>()V

    return-object v0
.end method

.method public static newSetValuedHashMap()Lorg/apache/commons/collections4/SetValuedMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">()",
            "Lorg/apache/commons/collections4/SetValuedMap<",
            "TK;TV;>;"
        }
    .end annotation

    .line 194
    new-instance v0, Lorg/apache/commons/collections4/multimap/HashSetValuedHashMap;

    invoke-direct {v0}, Lorg/apache/commons/collections4/multimap/HashSetValuedHashMap;-><init>()V

    return-object v0
.end method

.method public static transformedMultiValuedMap(Lorg/apache/commons/collections4/MultiValuedMap;Lorg/apache/commons/collections4/Transformer;Lorg/apache/commons/collections4/Transformer;)Lorg/apache/commons/collections4/MultiValuedMap;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/apache/commons/collections4/MultiValuedMap<",
            "TK;TV;>;",
            "Lorg/apache/commons/collections4/Transformer<",
            "-TK;+TK;>;",
            "Lorg/apache/commons/collections4/Transformer<",
            "-TV;+TV;>;)",
            "Lorg/apache/commons/collections4/MultiValuedMap<",
            "TK;TV;>;"
        }
    .end annotation

    .line 226
    invoke-static {p0, p1, p2}, Lorg/apache/commons/collections4/multimap/TransformedMultiValuedMap;->transformingMap(Lorg/apache/commons/collections4/MultiValuedMap;Lorg/apache/commons/collections4/Transformer;Lorg/apache/commons/collections4/Transformer;)Lorg/apache/commons/collections4/multimap/TransformedMultiValuedMap;

    move-result-object p0

    return-object p0
.end method

.method public static unmodifiableMultiValuedMap(Lorg/apache/commons/collections4/MultiValuedMap;)Lorg/apache/commons/collections4/MultiValuedMap;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/apache/commons/collections4/MultiValuedMap<",
            "+TK;+TV;>;)",
            "Lorg/apache/commons/collections4/MultiValuedMap<",
            "TK;TV;>;"
        }
    .end annotation

    .line 241
    invoke-static {p0}, Lorg/apache/commons/collections4/multimap/UnmodifiableMultiValuedMap;->unmodifiableMultiValuedMap(Lorg/apache/commons/collections4/MultiValuedMap;)Lorg/apache/commons/collections4/multimap/UnmodifiableMultiValuedMap;

    move-result-object p0

    return-object p0
.end method
