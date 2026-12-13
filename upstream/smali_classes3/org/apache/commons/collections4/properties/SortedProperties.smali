.class public Lorg/apache/commons/collections4/properties/SortedProperties;
.super Ljava/util/Properties;
.source "SortedProperties.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public static synthetic $r8$lambda$8t7les3oNGAWx5tdDX7k2wROC5E()Ljava/util/LinkedHashSet;
    .locals 1

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    return-object v0
.end method

.method public static synthetic $r8$lambda$qgp6Aq6rKV7DK77LQA-kGpIrrcs(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/util/Properties;-><init>()V

    return-void
.end method

.method private sortedKeys()Ljava/util/stream/Stream;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Lorg/apache/commons/collections4/properties/SortedProperties;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/commons/collections4/properties/SortedProperties$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/apache/commons/collections4/properties/SortedProperties$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->sorted()Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public entrySet()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 54
    invoke-direct {p0}, Lorg/apache/commons/collections4/properties/SortedProperties;->sortedKeys()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/commons/collections4/properties/SortedProperties$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/apache/commons/collections4/properties/SortedProperties$$ExternalSyntheticLambda1;-><init>(Lorg/apache/commons/collections4/properties/SortedProperties;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 55
    new-instance v1, Lorg/apache/commons/collections4/properties/SortedProperties$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/apache/commons/collections4/properties/SortedProperties$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v1}, Ljava/util/stream/Collectors;->toCollection(Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method public declared-synchronized keys()Ljava/util/Enumeration;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Enumeration<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 60
    :try_start_0
    new-instance v0, Lorg/apache/commons/collections4/iterators/IteratorEnumeration;

    invoke-direct {p0}, Lorg/apache/commons/collections4/properties/SortedProperties;->sortedKeys()Ljava/util/stream/Stream;

    move-result-object v1

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/commons/collections4/iterators/IteratorEnumeration;-><init>(Ljava/util/Iterator;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method synthetic lambda$entrySet$0$org-apache-commons-collections4-properties-SortedProperties(Ljava/lang/String;)Ljava/util/AbstractMap$SimpleEntry;
    .locals 2

    .line 54
    new-instance v0, Ljava/util/AbstractMap$SimpleEntry;

    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/properties/SortedProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/util/AbstractMap$SimpleEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method
