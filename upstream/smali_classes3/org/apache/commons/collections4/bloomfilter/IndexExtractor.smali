.class public interface abstract Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;
.super Ljava/lang/Object;
.source "IndexExtractor.java"


# annotations
.annotation runtime Ljava/lang/FunctionalInterface;
.end annotation


# direct methods
.method public static fromBitMapExtractor(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;
    .locals 1

    .line 43
    const-string v0, "bitMapExtractor"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 44
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda3;-><init>(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)V

    return-object v0
.end method

.method public static varargs fromIndexArray([I)Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;
    .locals 1

    .line 73
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$2;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$2;-><init>([I)V

    return-object v0
.end method

.method public static synthetic lambda$fromBitMapExtractor$0(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Ljava/util/function/IntPredicate;)Z
    .locals 1

    .line 45
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1;

    invoke-direct {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1;-><init>(Ljava/util/function/IntPredicate;)V

    .line 62
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda0;

    invoke-direct {p1, v0}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/LongPredicate;)V

    invoke-interface {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;->processBitMaps(Ljava/util/function/LongPredicate;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$uniqueIndices$1(Ljava/util/BitSet;I)Z
    .locals 0

    .line 157
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public asIndexArray()[I
    .locals 2

    .line 121
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;-><init>(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)V

    .line 122
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda2;-><init>(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;)V

    invoke-interface {p0, v1}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->processIndices(Ljava/util/function/IntPredicate;)Z

    .line 123
    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;->toArray()[I

    move-result-object v0

    return-object v0
.end method

.method public abstract processIndices(Ljava/util/function/IntPredicate;)Z
.end method

.method public uniqueIndices()Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;
    .locals 2

    .line 155
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    .line 156
    new-instance v1, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda1;-><init>(Ljava/util/BitSet;)V

    invoke-interface {p0, v1}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->processIndices(Ljava/util/function/IntPredicate;)Z

    .line 161
    new-instance v1, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$3;

    invoke-direct {v1, p0, v0}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$3;-><init>(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;Ljava/util/BitSet;)V

    return-object v1
.end method
