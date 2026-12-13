.class public final Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;
.super Ljava/lang/Object;
.source "SimpleBloomFilter.java"

# interfaces
.implements Lorg/apache/commons/collections4/bloomfilter/BloomFilter;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
        "Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;",
        ">;"
    }
.end annotation


# instance fields
.field private final bitMap:[J

.field private cardinality:I

.field private final shape:Lorg/apache/commons/collections4/bloomfilter/Shape;


# direct methods
.method public constructor <init>(Lorg/apache/commons/collections4/bloomfilter/Shape;)V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const-string v0, "shape"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 53
    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    .line 54
    invoke-static {p1}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->newBitMap(Lorg/apache/commons/collections4/bloomfilter/Shape;)[J

    move-result-object p1

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->bitMap:[J

    const/4 p1, 0x0

    .line 55
    iput p1, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->cardinality:I

    return-void
.end method

.method private constructor <init>(Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;)V
    .locals 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iget-object v0, p1, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    iput-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    .line 65
    iget-object v0, p1, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->bitMap:[J

    invoke-virtual {v0}, [J->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    iput-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->bitMap:[J

    .line 66
    iget p1, p1, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->cardinality:I

    iput p1, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->cardinality:I

    return-void
.end method

.method static synthetic lambda$isEmpty$1(J)Z
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public asBitMapArray()[J
    .locals 2

    .line 71
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->bitMap:[J

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    return-object v0
.end method

.method public cardinality()I
    .locals 1

    .line 77
    iget v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->cardinality:I

    if-gez v0, :cond_0

    .line 79
    invoke-static {p0}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->cardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I

    move-result v0

    iput v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->cardinality:I

    :cond_0
    return v0
.end method

.method public characteristics()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public clear()V
    .locals 3

    .line 91
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->bitMap:[J

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([JJ)V

    const/4 v0, 0x0

    .line 92
    iput v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->cardinality:I

    return-void
.end method

.method public contains(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z
    .locals 1

    .line 97
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter$$ExternalSyntheticLambda0;-><init>(Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;)V

    invoke-interface {p1, v0}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->processIndices(Ljava/util/function/IntPredicate;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic copy()Lorg/apache/commons/collections4/bloomfilter/BloomFilter;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->copy()Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    move-result-object v0

    return-object v0
.end method

.method public copy()Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;
    .locals 1

    .line 107
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;-><init>(Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;)V

    return-object v0
.end method

.method public getShape()Lorg/apache/commons/collections4/bloomfilter/Shape;
    .locals 1

    .line 112
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 117
    iget v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->cardinality:I

    if-eqz v0, :cond_1

    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->processBitMaps(Ljava/util/function/LongPredicate;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$contains$0$org-apache-commons-collections4-bloomfilter-SimpleBloomFilter(I)Z
    .locals 1

    .line 97
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->bitMap:[J

    invoke-static {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->contains([JI)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$merge$2$org-apache-commons-collections4-bloomfilter-SimpleBloomFilter([IJ)Z
    .locals 5

    .line 126
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->bitMap:[J

    const/4 v1, 0x0

    aget v2, p1, v1

    add-int/lit8 v3, v2, 0x1

    aput v3, p1, v1

    aget-wide v3, v0, v2

    or-long p1, v3, p2

    aput-wide p1, v0, v2

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$merge$3$org-apache-commons-collections4-bloomfilter-SimpleBloomFilter(I)Z
    .locals 2

    .line 0
    if-ltz p1, :cond_0

    .line 167
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/Shape;->getNumberOfBits()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 170
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->bitMap:[J

    invoke-static {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->set([JI)V

    const/4 p1, 0x1

    return p1

    .line 168
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/Shape;->getNumberOfBits()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "IndexExtractor should only send values in the range[0,%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z
    .locals 5

    .line 122
    const-string v0, "bitMapExtractor"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const/4 v0, 0x1

    .line 124
    :try_start_0
    new-array v1, v0, [I

    .line 125
    new-instance v2, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter$$ExternalSyntheticLambda2;-><init>(Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;[I)V

    invoke-interface {p1, v2}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;->processBitMaps(Ljava/util/function/LongPredicate;)Z

    const/4 p1, 0x0

    .line 130
    aget v2, v1, p1

    sub-int/2addr v2, v0

    aput v2, v1, p1

    .line 131
    iget-object v2, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    invoke-virtual {v2}, Lorg/apache/commons/collections4/bloomfilter/Shape;->getNumberOfBits()I

    move-result v2

    invoke-static {v2}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->getLongIndex(I)I

    move-result v2

    .line 132
    aget p1, v1, p1

    if-ne v2, p1, :cond_1

    .line 133
    iget-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->bitMap:[J

    aget-wide v1, p1, v2

    iget-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    invoke-virtual {p1}, Lorg/apache/commons/collections4/bloomfilter/Shape;->getNumberOfBits()I

    move-result p1

    shr-long/2addr v1, p1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-nez p1, :cond_0

    goto :goto_0

    .line 135
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "BitMapExtractor set a bit higher than the limit for the shape: %s"

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    .line 136
    invoke-virtual {v1}, Lorg/apache/commons/collections4/bloomfilter/Shape;->getNumberOfBits()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    const/4 p1, -0x1

    .line 139
    iput p1, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->cardinality:I
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception p1

    .line 141
    new-instance v0, Ljava/lang/IllegalArgumentException;

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->bitMap:[J

    array-length v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "BitMapExtractor should send at most %s maps"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "*>;)Z"
        }
    .end annotation

    .line 148
    const-string v0, "other"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 149
    invoke-interface {p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->characteristics()I

    move-result v0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 150
    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

    goto :goto_0

    .line 152
    :cond_0
    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z

    :goto_0
    return v1
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/Hasher;)Z
    .locals 1

    .line 159
    const-string v0, "hasher"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 160
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    invoke-interface {p1, v0}, Lorg/apache/commons/collections4/bloomfilter/Hasher;->indices(Lorg/apache/commons/collections4/bloomfilter/Shape;)Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

    move-result p1

    return p1
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z
    .locals 1

    .line 165
    const-string v0, "indexExtractor"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 166
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter$$ExternalSyntheticLambda3;-><init>(Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;)V

    invoke-interface {p1, v0}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->processIndices(Ljava/util/function/IntPredicate;)Z

    const/4 p1, -0x1

    .line 173
    iput p1, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->cardinality:I

    const/4 p1, 0x1

    return p1
.end method

.method public processBitMapPairs(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/LongBiPredicate;)Z
    .locals 2

    .line 179
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/CountingLongPredicate;

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->bitMap:[J

    invoke-direct {v0, v1, p2}, Lorg/apache/commons/collections4/bloomfilter/CountingLongPredicate;-><init>([JLorg/apache/commons/collections4/bloomfilter/LongBiPredicate;)V

    .line 180
    invoke-interface {p1, v0}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;->processBitMaps(Ljava/util/function/LongPredicate;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/CountingLongPredicate;->processRemaining()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public processBitMaps(Ljava/util/function/LongPredicate;)Z
    .locals 6

    .line 185
    const-string v0, "consumer"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 186
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->bitMap:[J

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-wide v4, v0, v3

    .line 187
    invoke-interface {p1, v4, v5}, Ljava/util/function/LongPredicate;->test(J)Z

    move-result v4

    if-nez v4, :cond_0

    return v2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public processIndices(Ljava/util/function/IntPredicate;)Z
    .locals 1

    .line 196
    const-string v0, "consumer"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 197
    invoke-static {p0}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->fromBitMapExtractor(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->processIndices(Ljava/util/function/IntPredicate;)Z

    move-result p1

    return p1
.end method
