.class public interface abstract Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;
.super Ljava/lang/Object;
.source "CountingBloomFilter.java"

# interfaces
.implements Lorg/apache/commons/collections4/bloomfilter/BloomFilter;
.implements Lorg/apache/commons/collections4/bloomfilter/CellExtractor;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
        "Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;",
        ">;",
        "Lorg/apache/commons/collections4/bloomfilter/CellExtractor;"
    }
.end annotation


# direct methods
.method public static synthetic lambda$getMaxInsert$0([J[III)Z
    .locals 4

    .line 97
    invoke-static {p2}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->getLongIndex(I)I

    move-result v0

    aget-wide v0, p0, v0

    invoke-static {p2}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->getLongBit(I)J

    move-result-wide v2

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    .line 98
    aget p2, p1, p0

    if-gt p2, p3, :cond_0

    move p3, p2

    :cond_0
    aput p3, p1, p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public abstract add(Lorg/apache/commons/collections4/bloomfilter/CellExtractor;)Z
.end method

.method public abstract getMaxCell()I
.end method

.method public getMaxInsert(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I
    .locals 3

    .line 91
    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->contains(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 94
    :cond_0
    invoke-interface {p1}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;->asBitMapArray()[J

    move-result-object p1

    const v0, 0x7fffffff

    .line 95
    filled-new-array {v0}, [I

    move-result-object v0

    .line 96
    new-instance v2, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, v0}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter$$ExternalSyntheticLambda0;-><init>([J[I)V

    invoke-interface {p0, v2}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->processCells(Lorg/apache/commons/collections4/bloomfilter/CellExtractor$CellPredicate;)Z

    .line 102
    aget p1, v0, v1

    return p1
.end method

.method public getMaxInsert(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "*>;)I"
        }
    .end annotation

    .line 112
    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->getMaxInsert(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I

    move-result p1

    return p1
.end method

.method public abstract getMaxInsert(Lorg/apache/commons/collections4/bloomfilter/CellExtractor;)I
.end method

.method public getMaxInsert(Lorg/apache/commons/collections4/bloomfilter/Hasher;)I
    .locals 1

    .line 130
    invoke-interface {p0}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->getShape()Lorg/apache/commons/collections4/bloomfilter/Shape;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/apache/commons/collections4/bloomfilter/Hasher;->indices(Lorg/apache/commons/collections4/bloomfilter/Shape;)Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->getMaxInsert(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)I

    move-result p1

    return p1
.end method

.method public getMaxInsert(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)I
    .locals 0

    .line 144
    invoke-interface {p1}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->uniqueIndices()Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor;->from(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Lorg/apache/commons/collections4/bloomfilter/CellExtractor;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->getMaxInsert(Lorg/apache/commons/collections4/bloomfilter/CellExtractor;)I

    move-result p1

    return p1
.end method

.method public abstract isValid()Z
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z
    .locals 0

    .line 182
    invoke-static {p1}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->fromBitMapExtractor(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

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

    .line 202
    const-string v0, "other"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 203
    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

    move-result p1

    return p1
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/Hasher;)Z
    .locals 1

    .line 220
    const-string v0, "hasher"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 221
    invoke-interface {p0}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->getShape()Lorg/apache/commons/collections4/bloomfilter/Shape;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/apache/commons/collections4/bloomfilter/Hasher;->indices(Lorg/apache/commons/collections4/bloomfilter/Shape;)Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

    move-result p1

    return p1
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z
    .locals 3

    .line 244
    const-string v0, "indexExtractor"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 246
    :try_start_0
    invoke-interface {p1}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->uniqueIndices()Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor;->from(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Lorg/apache/commons/collections4/bloomfilter/CellExtractor;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->add(Lorg/apache/commons/collections4/bloomfilter/CellExtractor;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 248
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 249
    invoke-interface {p0}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->getShape()Lorg/apache/commons/collections4/bloomfilter/Shape;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/commons/collections4/bloomfilter/Shape;->getNumberOfBits()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Filter only accepts values in the [0,%d) range"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public remove(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z
    .locals 0

    .line 267
    invoke-static {p1}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->fromBitMapExtractor(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->remove(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

    move-result p1

    return p1
.end method

.method public remove(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "*>;)Z"
        }
    .end annotation

    .line 286
    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->remove(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

    move-result p1

    return p1
.end method

.method public remove(Lorg/apache/commons/collections4/bloomfilter/Hasher;)Z
    .locals 1

    .line 303
    const-string v0, "hasher"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 304
    invoke-interface {p0}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->getShape()Lorg/apache/commons/collections4/bloomfilter/Shape;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/apache/commons/collections4/bloomfilter/Hasher;->indices(Lorg/apache/commons/collections4/bloomfilter/Shape;)Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->remove(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

    move-result p1

    return p1
.end method

.method public remove(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z
    .locals 2

    .line 324
    const-string v0, "indexExtractor"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 326
    :try_start_0
    invoke-interface {p1}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->uniqueIndices()Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor;->from(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Lorg/apache/commons/collections4/bloomfilter/CellExtractor;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->subtract(Lorg/apache/commons/collections4/bloomfilter/CellExtractor;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 328
    :catch_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 329
    invoke-interface {p0}, Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;->getShape()Lorg/apache/commons/collections4/bloomfilter/Shape;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/Shape;->getNumberOfBits()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Filter only accepts values in the [0,%d) range"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract subtract(Lorg/apache/commons/collections4/bloomfilter/CellExtractor;)Z
.end method

.method public uniqueIndices()Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;
    .locals 0

    return-object p0
.end method
