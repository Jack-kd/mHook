.class public final Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;
.super Ljava/lang/Object;
.source "ArrayCountingBloomFilter.java"

# interfaces
.implements Lorg/apache/commons/collections4/bloomfilter/CountingBloomFilter;


# instance fields
.field private final cells:[I

.field private final shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

.field private state:I


# direct methods
.method public static synthetic $r8$lambda$6HLrhfG-9PoViyzTbLY8QrgnUMg(Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;II)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->add(II)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$BnVXdnZKy8A3c--gecaGMzcQEYg(Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;II)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->subtract(II)Z

    move-result p0

    return p0
.end method

.method private constructor <init>(Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;)V
    .locals 1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iget-object v0, p1, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    iput-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    .line 90
    iget v0, p1, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->state:I

    iput v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->state:I

    .line 91
    iget-object p1, p1, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/collections4/bloomfilter/Shape;)V
    .locals 1

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    const-string v0, "shape"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 101
    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    .line 102
    invoke-virtual {p1}, Lorg/apache/commons/collections4/bloomfilter/Shape;->getNumberOfBits()I

    move-result p1

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    return-void
.end method

.method private add(II)Z
    .locals 2

    .line 121
    :try_start_0
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    aget v1, v0, p1

    add-int/2addr v1, p2

    .line 122
    iget p2, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->state:I

    or-int/2addr p2, v1

    iput p2, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->state:I

    .line 123
    aput v1, v0, p1
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 126
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 127
    invoke-virtual {p0}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->getShape()Lorg/apache/commons/collections4/bloomfilter/Shape;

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

    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method private subtract(II)Z
    .locals 2

    .line 282
    :try_start_0
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    aget v1, v0, p1

    sub-int/2addr v1, p2

    .line 283
    iget p2, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->state:I

    or-int/2addr p2, v1

    iput p2, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->state:I

    .line 284
    aput v1, v0, p1
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 287
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 288
    invoke-virtual {p0}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->getShape()Lorg/apache/commons/collections4/bloomfilter/Shape;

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

    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public add(Lorg/apache/commons/collections4/bloomfilter/CellExtractor;)Z
    .locals 1

    .line 107
    const-string v0, "other"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 108
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter$$ExternalSyntheticLambda2;-><init>(Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;)V

    invoke-interface {p1, v0}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor;->processCells(Lorg/apache/commons/collections4/bloomfilter/CellExtractor$CellPredicate;)Z

    .line 109
    invoke-virtual {p0}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->isValid()Z

    move-result p1

    return p1
.end method

.method public asIndexArray()[I
    .locals 2

    .line 133
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    array-length v0, v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object v0

    new-instance v1, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter$$ExternalSyntheticLambda3;-><init>(Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;)V

    invoke-interface {v0, v1}, Ljava/util/stream/IntStream;->filter(Ljava/util/function/IntPredicate;)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v0

    return-object v0
.end method

.method public cardinality()I
    .locals 2

    .line 138
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    array-length v0, v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object v0

    new-instance v1, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter$$ExternalSyntheticLambda4;-><init>(Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;)V

    invoke-interface {v0, v1}, Ljava/util/stream/IntStream;->filter(Ljava/util/function/IntPredicate;)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->count()J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public characteristics()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public clear()V
    .locals 2

    .line 148
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    return-void
.end method

.method public contains(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z
    .locals 0

    .line 153
    invoke-static {p1}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->fromBitMapExtractor(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->contains(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

    move-result p1

    return p1
.end method

.method public contains(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z
    .locals 1

    .line 158
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter$$ExternalSyntheticLambda1;-><init>(Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;)V

    invoke-interface {p1, v0}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->processIndices(Ljava/util/function/IntPredicate;)Z

    move-result p1

    return p1
.end method

.method public copy()Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;
    .locals 1

    .line 168
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;-><init>(Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;)V

    return-object v0
.end method

.method public bridge synthetic copy()Lorg/apache/commons/collections4/bloomfilter/BloomFilter;
    .locals 1

    .line 50
    invoke-virtual {p0}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->copy()Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;

    move-result-object v0

    return-object v0
.end method

.method public getMaxCell()I
    .locals 1

    const v0, 0x7fffffff

    return v0
.end method

.method public getMaxInsert(Lorg/apache/commons/collections4/bloomfilter/CellExtractor;)I
    .locals 2

    const v0, 0x7fffffff

    .line 178
    filled-new-array {v0}, [I

    move-result-object v0

    .line 179
    new-instance v1, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter$$ExternalSyntheticLambda0;-><init>(Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;[I)V

    invoke-interface {p1, v1}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor;->processCells(Lorg/apache/commons/collections4/bloomfilter/CellExtractor$CellPredicate;)Z

    const/4 p1, 0x0

    .line 186
    aget p1, v0, p1

    return p1
.end method

.method public getShape()Lorg/apache/commons/collections4/bloomfilter/Shape;
    .locals 1

    .line 191
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    return-object v0
.end method

.method public isValid()Z
    .locals 1

    .line 213
    iget v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->state:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$asIndexArray$0$org-apache-commons-collections4-bloomfilter-ArrayCountingBloomFilter(I)Z
    .locals 1

    .line 133
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    aget p1, v0, p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$cardinality$1$org-apache-commons-collections4-bloomfilter-ArrayCountingBloomFilter(I)Z
    .locals 1

    .line 138
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    aget p1, v0, p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$contains$2$org-apache-commons-collections4-bloomfilter-ArrayCountingBloomFilter(I)Z
    .locals 1

    .line 158
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    aget p1, v0, p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$getMaxInsert$3$org-apache-commons-collections4-bloomfilter-ArrayCountingBloomFilter([III)Z
    .locals 1

    .line 180
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    aget p2, v0, p2

    div-int/2addr p2, p3

    const/4 p3, 0x0

    .line 181
    aget v0, p1, p3

    if-ge p2, v0, :cond_0

    .line 182
    aput p2, p1, p3

    .line 184
    :cond_0
    aget p1, p1, p3

    if-lez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return p3
.end method

.method public processBitMaps(Ljava/util/function/LongPredicate;)Z
    .locals 11

    .line 218
    const-string v0, "consumer"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 219
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    array-length v0, v0

    invoke-static {v0}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->numberOfBitMaps(I)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    const-wide/16 v4, 0x0

    if-ge v2, v0, :cond_3

    move v6, v1

    :goto_1
    const/16 v7, 0x40

    if-ge v6, v7, :cond_1

    .line 226
    iget-object v7, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    add-int/lit8 v8, v3, 0x1

    aget v3, v7, v3

    if-eqz v3, :cond_0

    .line 227
    invoke-static {v6}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->getLongBit(I)J

    move-result-wide v9

    or-long v3, v4, v9

    move-wide v4, v3

    :cond_0
    add-int/lit8 v6, v6, 0x1

    move v3, v8

    goto :goto_1

    .line 230
    :cond_1
    invoke-interface {p1, v4, v5}, Ljava/util/function/LongPredicate;->test(J)Z

    move-result v4

    if-nez v4, :cond_2

    return v1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 236
    :cond_3
    :goto_2
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    array-length v2, v0

    if-ge v3, v2, :cond_5

    add-int/lit8 v2, v3, 0x1

    .line 237
    aget v0, v0, v3

    if-eqz v0, :cond_4

    .line 238
    invoke-static {v1}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->getLongBit(I)J

    move-result-wide v6

    or-long v3, v4, v6

    move-wide v4, v3

    :cond_4
    add-int/lit8 v1, v1, 0x1

    move v3, v2

    goto :goto_2

    .line 241
    :cond_5
    invoke-interface {p1, v4, v5}, Ljava/util/function/LongPredicate;->test(J)Z

    move-result p1

    return p1
.end method

.method public processCells(Lorg/apache/commons/collections4/bloomfilter/CellExtractor$CellPredicate;)Z
    .locals 4

    .line 246
    const-string v0, "consumer"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const/4 v0, 0x0

    move v1, v0

    .line 247
    :goto_0
    iget-object v2, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 248
    aget v2, v2, v1

    if-eqz v2, :cond_0

    invoke-interface {p1, v1, v2}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$CellPredicate;->test(II)Z

    move-result v2

    if-nez v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public processIndices(Ljava/util/function/IntPredicate;)Z
    .locals 4

    .line 257
    const-string v0, "consumer"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const/4 v0, 0x0

    move v1, v0

    .line 258
    :goto_0
    iget-object v2, p0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->cells:[I

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 259
    aget v2, v2, v1

    if-eqz v2, :cond_0

    invoke-interface {p1, v1}, Ljava/util/function/IntPredicate;->test(I)Z

    move-result v2

    if-nez v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public subtract(Lorg/apache/commons/collections4/bloomfilter/CellExtractor;)Z
    .locals 1

    .line 268
    const-string v0, "other"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 269
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter$$ExternalSyntheticLambda5;-><init>(Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;)V

    invoke-interface {p1, v0}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor;->processCells(Lorg/apache/commons/collections4/bloomfilter/CellExtractor$CellPredicate;)Z

    .line 270
    invoke-virtual {p0}, Lorg/apache/commons/collections4/bloomfilter/ArrayCountingBloomFilter;->isValid()Z

    move-result p1

    return p1
.end method
