.class public interface abstract Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;
.super Ljava/lang/Object;
.source "BitMapExtractor.java"


# annotations
.annotation runtime Ljava/lang/FunctionalInterface;
.end annotation


# direct methods
.method public static varargs fromBitMapArray([J)Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;
    .locals 1

    .line 49
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor$1;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor$1;-><init>([J)V

    return-object v0
.end method

.method public static fromIndexExtractor(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;I)Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;
    .locals 1

    .line 81
    const-string v0, "extractor"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 83
    invoke-static {p1}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->newBitMap(I)[J

    move-result-object p1

    .line 84
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor$$ExternalSyntheticLambda1;-><init>([J)V

    invoke-interface {p0, v0}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->processIndices(Ljava/util/function/IntPredicate;)Z

    .line 88
    invoke-static {p1}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;->fromBitMapArray([J)Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$fromIndexExtractor$0([JI)Z
    .locals 0

    .line 85
    invoke-static {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->set([JI)V

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public asBitMapArray()[J
    .locals 2

    .line 121
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor$1Bits;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor$1Bits;-><init>(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)V

    .line 122
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor$$ExternalSyntheticLambda0;-><init>(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor$1Bits;)V

    invoke-interface {p0, v1}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;->processBitMaps(Ljava/util/function/LongPredicate;)Z

    .line 123
    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor$1Bits;->toArray()[J

    move-result-object v0

    return-object v0
.end method

.method public processBitMapPairs(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Lorg/apache/commons/collections4/bloomfilter/LongBiPredicate;)Z
    .locals 2

    .line 139
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/CountingLongPredicate;

    invoke-interface {p0}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;->asBitMapArray()[J

    move-result-object v1

    invoke-direct {v0, v1, p2}, Lorg/apache/commons/collections4/bloomfilter/CountingLongPredicate;-><init>([JLorg/apache/commons/collections4/bloomfilter/LongBiPredicate;)V

    .line 140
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

.method public abstract processBitMaps(Ljava/util/function/LongPredicate;)Z
.end method
