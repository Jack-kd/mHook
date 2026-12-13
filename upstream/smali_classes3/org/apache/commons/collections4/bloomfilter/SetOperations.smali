.class public final Lorg/apache/commons/collections4/bloomfilter/SetOperations;
.super Ljava/lang/Object;
.source "SetOperations.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static andCardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I
    .locals 1

    .line 36
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {p0, p1, v0}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->cardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Ljava/util/function/LongBinaryOperator;)I

    move-result p0

    return p0
.end method

.method public static cardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I
    .locals 2

    const/4 v0, 0x1

    .line 46
    new-array v0, v0, [I

    .line 47
    new-instance v1, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda2;-><init>([I)V

    invoke-interface {p0, v1}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;->processBitMaps(Ljava/util/function/LongPredicate;)Z

    const/4 p0, 0x0

    .line 51
    aget p0, v0, p0

    return p0
.end method

.method private static cardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Ljava/util/function/LongBinaryOperator;)I
    .locals 2

    const/4 v0, 0x1

    .line 63
    new-array v0, v0, [I

    .line 65
    new-instance v1, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0, p2}, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda1;-><init>([ILjava/util/function/LongBinaryOperator;)V

    invoke-interface {p0, p1, v1}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;->processBitMapPairs(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/LongBiPredicate;)Z

    const/4 p0, 0x0

    .line 69
    aget p0, v0, p0

    return p0
.end method

.method public static cosineDistance(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)D
    .locals 2

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 83
    invoke-static {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->cosineSimilarity(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)D

    move-result-wide p0

    sub-double/2addr v0, p0

    return-wide v0
.end method

.method public static cosineSimilarity(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)D
    .locals 2

    .line 100
    invoke-static {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->andCardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 p0, 0x0

    return-wide p0

    :cond_0
    int-to-double v0, v0

    .line 103
    invoke-static {p0}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->cardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I

    move-result p0

    invoke-static {p1}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->cardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I

    move-result p1

    mul-int/2addr p0, p1

    int-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    div-double/2addr v0, p0

    return-wide v0
.end method

.method public static cosineSimilarity(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)D
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "*>;",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "*>;)D"
        }
    .end annotation

    .line 123
    invoke-static {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->andCardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 p0, 0x0

    return-wide p0

    :cond_0
    int-to-double v0, v0

    .line 126
    invoke-interface {p0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->cardinality()I

    move-result p0

    invoke-interface {p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->cardinality()I

    move-result p1

    mul-int/2addr p0, p1

    int-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    div-double/2addr v0, p0

    return-wide v0
.end method

.method public static hammingDistance(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I
    .locals 0

    .line 137
    invoke-static {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->xorCardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I

    move-result p0

    return p0
.end method

.method public static jaccardDistance(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)D
    .locals 2

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 151
    invoke-static {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->jaccardSimilarity(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)D

    move-result-wide p0

    sub-double/2addr v0, p0

    return-wide v0
.end method

.method public static jaccardSimilarity(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)D
    .locals 2

    const/4 v0, 0x2

    .line 165
    new-array v0, v0, [I

    .line 166
    new-instance v1, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0}, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda3;-><init>([I)V

    invoke-interface {p0, p1, v1}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;->processBitMapPairs(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/LongBiPredicate;)Z

    const/4 p0, 0x0

    .line 171
    aget p0, v0, p0

    if-nez p0, :cond_0

    const-wide/16 p0, 0x0

    return-wide p0

    :cond_0
    int-to-double p0, p0

    const/4 v1, 0x1

    .line 172
    aget v0, v0, v1

    int-to-double v0, v0

    div-double/2addr p0, v0

    return-wide p0
.end method

.method static synthetic lambda$andCardinality$0(JJ)J
    .locals 0

    and-long/2addr p0, p2

    return-wide p0
.end method

.method static synthetic lambda$cardinality$1([IJ)Z
    .locals 2

    const/4 v0, 0x0

    .line 48
    aget v1, p0, v0

    invoke-static {p1, p2}, Ljava/lang/Long;->bitCount(J)I

    move-result p1

    add-int/2addr v1, p1

    aput v1, p0, v0

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$cardinality$2([ILjava/util/function/LongBinaryOperator;JJ)Z
    .locals 2

    const/4 v0, 0x0

    .line 66
    aget v1, p0, v0

    invoke-interface {p1, p2, p3, p4, p5}, Ljava/util/function/LongBinaryOperator;->applyAsLong(JJ)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->bitCount(J)I

    move-result p1

    add-int/2addr v1, p1

    aput v1, p0, v0

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$jaccardSimilarity$3([IJJ)Z
    .locals 4

    const/4 v0, 0x0

    .line 167
    aget v1, p0, v0

    and-long v2, p1, p3

    invoke-static {v2, v3}, Ljava/lang/Long;->bitCount(J)I

    move-result v2

    add-int/2addr v1, v2

    aput v1, p0, v0

    const/4 v0, 0x1

    .line 168
    aget v1, p0, v0

    or-long/2addr p1, p3

    invoke-static {p1, p2}, Ljava/lang/Long;->bitCount(J)I

    move-result p1

    add-int/2addr v1, p1

    aput v1, p0, v0

    return v0
.end method

.method static synthetic lambda$orCardinality$4(JJ)J
    .locals 0

    or-long/2addr p0, p2

    return-wide p0
.end method

.method static synthetic lambda$xorCardinality$5(JJ)J
    .locals 0

    xor-long/2addr p0, p2

    return-wide p0
.end method

.method public static orCardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I
    .locals 1

    .line 183
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {p0, p1, v0}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->cardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Ljava/util/function/LongBinaryOperator;)I

    move-result p0

    return p0
.end method

.method public static xorCardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I
    .locals 1

    .line 194
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, p1, v0}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->cardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Ljava/util/function/LongBinaryOperator;)I

    move-result p0

    return p0
.end method
