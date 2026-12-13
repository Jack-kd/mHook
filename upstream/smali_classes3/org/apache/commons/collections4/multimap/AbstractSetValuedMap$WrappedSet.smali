.class final Lorg/apache/commons/collections4/multimap/AbstractSetValuedMap$WrappedSet;
.super Lorg/apache/commons/collections4/multimap/AbstractMultiValuedMap$WrappedCollection;
.source "AbstractSetValuedMap.java"

# interfaces
.implements Ljava/util/Set;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/multimap/AbstractSetValuedMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "WrappedSet"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/collections4/multimap/AbstractMultiValuedMap<",
        "TK;TV;>.WrappedCollection;",
        "Ljava/util/Set<",
        "TV;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/commons/collections4/multimap/AbstractSetValuedMap;


# direct methods
.method constructor <init>(Lorg/apache/commons/collections4/multimap/AbstractSetValuedMap;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x10
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)V"
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lorg/apache/commons/collections4/multimap/AbstractSetValuedMap$WrappedSet;->this$0:Lorg/apache/commons/collections4/multimap/AbstractSetValuedMap;

    .line 48
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/collections4/multimap/AbstractMultiValuedMap$WrappedCollection;-><init>(Lorg/apache/commons/collections4/multimap/AbstractMultiValuedMap;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 53
    invoke-virtual {p0}, Lorg/apache/commons/collections4/multimap/AbstractSetValuedMap$WrappedSet;->getMapping()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_0

    .line 55
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 57
    :cond_0
    instance-of v1, p1, Ljava/util/Set;

    if-nez v1, :cond_1

    const/4 p1, 0x0

    return p1

    .line 60
    :cond_1
    check-cast p1, Ljava/util/Set;

    .line 61
    invoke-static {v0, p1}, Lorg/apache/commons/collections4/SetUtils;->isEqualSet(Ljava/util/Collection;Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public hashCode()I
    .locals 1

    .line 66
    invoke-virtual {p0}, Lorg/apache/commons/collections4/multimap/AbstractSetValuedMap$WrappedSet;->getMapping()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 67
    invoke-static {v0}, Lorg/apache/commons/collections4/SetUtils;->hashCodeForSet(Ljava/util/Collection;)I

    move-result v0

    return v0
.end method
