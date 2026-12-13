.class public abstract Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;
.super Ljava/lang/Object;
.source "WrappedBloomFilter.java"

# interfaces
.implements Lorg/apache/commons/collections4/bloomfilter/BloomFilter;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter<",
        "TT;TW;>;W::",
        "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
        "TW;>;>",
        "Ljava/lang/Object;",
        "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TW;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TW;)V"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    return-void
.end method


# virtual methods
.method public asBitMapArray()[J
    .locals 1

    .line 45
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->asBitMapArray()[J

    move-result-object v0

    return-object v0
.end method

.method public asIndexArray()[I
    .locals 1

    .line 50
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->asIndexArray()[I

    move-result-object v0

    return-object v0
.end method

.method public cardinality()I
    .locals 1

    .line 55
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->cardinality()I

    move-result v0

    return v0
.end method

.method public characteristics()I
    .locals 1

    .line 60
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->characteristics()I

    move-result v0

    return v0
.end method

.method public clear()V
    .locals 1

    .line 65
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->clear()V

    return-void
.end method

.method public contains(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z
    .locals 1

    .line 70
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->contains(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z

    move-result p1

    return p1
.end method

.method public contains(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "*>;)Z"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->contains(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z

    move-result p1

    return p1
.end method

.method public contains(Lorg/apache/commons/collections4/bloomfilter/Hasher;)Z
    .locals 1

    .line 80
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->contains(Lorg/apache/commons/collections4/bloomfilter/Hasher;)Z

    move-result p1

    return p1
.end method

.method public contains(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z
    .locals 1

    .line 85
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->contains(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

    move-result p1

    return p1
.end method

.method public estimateIntersection(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "*>;)I"
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->estimateIntersection(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)I

    move-result p1

    return p1
.end method

.method public estimateN()I
    .locals 1

    .line 95
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->estimateN()I

    move-result v0

    return v0
.end method

.method public estimateUnion(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "*>;)I"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->estimateUnion(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)I

    move-result p1

    return p1
.end method

.method public getShape()Lorg/apache/commons/collections4/bloomfilter/Shape;
    .locals 1

    .line 105
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->getShape()Lorg/apache/commons/collections4/bloomfilter/Shape;

    move-result-object v0

    return-object v0
.end method

.method protected getWrapped()Lorg/apache/commons/collections4/bloomfilter/BloomFilter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TW;"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    return-object v0
.end method

.method public isFull()Z
    .locals 1

    .line 119
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->isFull()Z

    move-result v0

    return v0
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z
    .locals 1

    .line 124
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z

    move-result p1

    return p1
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "*>;)Z"
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z

    move-result p1

    return p1
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/Hasher;)Z
    .locals 1

    .line 134
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/Hasher;)Z

    move-result p1

    return p1
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z
    .locals 1

    .line 139
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

    move-result p1

    return p1
.end method

.method public processBitMapPairs(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/LongBiPredicate;)Z
    .locals 1

    .line 144
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0, p1, p2}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->processBitMapPairs(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/LongBiPredicate;)Z

    move-result p1

    return p1
.end method

.method public processBitMaps(Ljava/util/function/LongPredicate;)Z
    .locals 1

    .line 149
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->processBitMaps(Ljava/util/function/LongPredicate;)Z

    move-result p1

    return p1
.end method

.method public processIndices(Ljava/util/function/IntPredicate;)Z
    .locals 1

    .line 154
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/WrappedBloomFilter;->wrapped:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->processIndices(Ljava/util/function/IntPredicate;)Z

    move-result p1

    return p1
.end method
