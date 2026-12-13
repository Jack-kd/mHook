.class public interface abstract Lorg/apache/commons/collections4/iterators/IteratorOperations;
.super Ljava/lang/Object;
.source "IteratorOperations.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TE;>;"
    }
.end annotation


# direct methods
.method public static synthetic $r8$lambda$j35xzDqY00kBEc7DMQyJC7sG_u4()Ljava/util/HashSet;
    .locals 1

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0
.end method

.method public static synthetic $r8$lambda$wBZ5N9SAmxJLRX-vx8hIUeo_fgc()Ljava/util/ArrayList;
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method


# virtual methods
.method public addTo(Ljava/util/Collection;)Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<C::",
            "Ljava/util/Collection<",
            "TE;>;>(TC;)TC;"
        }
    .end annotation

    .line 44
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/google/common/collect/CollectCollectors$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/google/common/collect/CollectCollectors$$ExternalSyntheticLambda0;-><init>(Ljava/util/Collection;)V

    invoke-interface {p0, v0}, Lorg/apache/commons/collections4/iterators/IteratorOperations;->forEachRemaining(Ljava/util/function/Consumer;)V

    return-object p1
.end method

.method public removeNext()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 54
    invoke-interface {p0}, Lorg/apache/commons/collections4/iterators/IteratorOperations;->next()Ljava/lang/Object;

    move-result-object v0

    .line 55
    invoke-interface {p0}, Lorg/apache/commons/collections4/iterators/IteratorOperations;->remove()V

    return-object v0
.end method

.method public toCollection(Ljava/util/function/Supplier;)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<C::",
            "Ljava/util/Collection<",
            "TE;>;>(",
            "Ljava/util/function/Supplier<",
            "TC;>;)TC;"
        }
    .end annotation

    .line 67
    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/iterators/IteratorOperations;->addTo(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p1

    return-object p1
.end method

.method public toList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TE;>;"
        }
    .end annotation

    .line 76
    new-instance v0, Lorg/apache/commons/collections4/iterators/IteratorOperations$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/apache/commons/collections4/iterators/IteratorOperations$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, v0}, Lorg/apache/commons/collections4/iterators/IteratorOperations;->toCollection(Ljava/util/function/Supplier;)Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public toSet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TE;>;"
        }
    .end annotation

    .line 85
    new-instance v0, Lorg/apache/commons/collections4/iterators/IteratorOperations$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/apache/commons/collections4/iterators/IteratorOperations$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Lorg/apache/commons/collections4/iterators/IteratorOperations;->toCollection(Ljava/util/function/Supplier;)Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method
