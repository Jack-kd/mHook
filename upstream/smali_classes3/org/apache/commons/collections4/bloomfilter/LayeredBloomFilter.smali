.class public Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;
.super Ljava/lang/Object;
.source "LayeredBloomFilter.java"

# interfaces
.implements Lorg/apache/commons/collections4/bloomfilter/BloomFilter;
.implements Lorg/apache/commons/collections4/bloomfilter/BloomFilterExtractor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
        "TT;>;>",
        "Ljava/lang/Object;",
        "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
        "Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter<",
        "TT;>;>;",
        "Lorg/apache/commons/collections4/bloomfilter/BloomFilterExtractor;"
    }
.end annotation


# instance fields
.field private final layerManager:Lorg/apache/commons/collections4/bloomfilter/LayerManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/collections4/bloomfilter/LayerManager<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final shape:Lorg/apache/commons/collections4/bloomfilter/Shape;


# direct methods
.method public constructor <init>(Lorg/apache/commons/collections4/bloomfilter/Shape;Lorg/apache/commons/collections4/bloomfilter/LayerManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/bloomfilter/Shape;",
            "Lorg/apache/commons/collections4/bloomfilter/LayerManager<",
            "TT;>;)V"
        }
    .end annotation

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    .line 97
    iput-object p2, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->layerManager:Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    return-void
.end method

.method static synthetic access$000(Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;)Lorg/apache/commons/collections4/bloomfilter/LayerManager;
    .locals 0

    .line 56
    iget-object p0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->layerManager:Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    return-object p0
.end method

.method private createFilter(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;
    .locals 2

    .line 185
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    invoke-direct {v0, v1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;-><init>(Lorg/apache/commons/collections4/bloomfilter/Shape;)V

    .line 186
    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z

    return-object v0
.end method

.method private createFilter(Lorg/apache/commons/collections4/bloomfilter/Hasher;)Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;
    .locals 2

    .line 197
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    invoke-direct {v0, v1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;-><init>(Lorg/apache/commons/collections4/bloomfilter/Shape;)V

    .line 198
    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/Hasher;)Z

    return-object v0
.end method

.method private createFilter(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;
    .locals 2

    .line 209
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    invoke-direct {v0, v1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;-><init>(Lorg/apache/commons/collections4/bloomfilter/Shape;)V

    .line 210
    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

    return-object v0
.end method

.method static synthetic lambda$contains$0(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z
    .locals 0

    .line 140
    invoke-interface {p1, p0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->contains(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$processIndices$2(Ljava/util/function/IntPredicate;Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z
    .locals 0

    .line 362
    invoke-interface {p1, p0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->processIndices(Ljava/util/function/IntPredicate;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public cardinality()I
    .locals 1

    .line 102
    invoke-static {p0}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->cardinality(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)I

    move-result v0

    return v0
.end method

.method public characteristics()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public cleanup()V
    .locals 1

    .line 116
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->layerManager:Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/LayerManager;->cleanup()V

    return-void
.end method

.method public final clear()V
    .locals 1

    .line 121
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->layerManager:Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/LayerManager;->clear()V

    return-void
.end method

.method public contains(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z
    .locals 0

    .line 126
    invoke-direct {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->createFilter(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->contains(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z

    move-result p1

    return p1
.end method

.method public contains(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z
    .locals 1

    .line 140
    instance-of v0, p1, Lorg/apache/commons/collections4/bloomfilter/BloomFilterExtractor;

    if-eqz v0, :cond_0

    check-cast p1, Lorg/apache/commons/collections4/bloomfilter/BloomFilterExtractor;

    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->contains(Lorg/apache/commons/collections4/bloomfilter/BloomFilterExtractor;)Z

    move-result p1

    return p1

    :cond_0
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$$ExternalSyntheticLambda4;

    invoke-direct {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$$ExternalSyntheticLambda4;-><init>(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)V

    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->processBloomFilters(Ljava/util/function/Predicate;)Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public contains(Lorg/apache/commons/collections4/bloomfilter/BloomFilterExtractor;)Z
    .locals 3

    const/4 v0, 0x1

    .line 150
    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v0, v1, v2

    .line 152
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$$ExternalSyntheticLambda0;-><init>(Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;[Z)V

    invoke-interface {p1, v0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilterExtractor;->processBloomFilters(Ljava/util/function/Predicate;)Z

    move-result p1

    return p1
.end method

.method public contains(Lorg/apache/commons/collections4/bloomfilter/Hasher;)Z
    .locals 0

    .line 160
    invoke-direct {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->createFilter(Lorg/apache/commons/collections4/bloomfilter/Hasher;)Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->contains(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z

    move-result p1

    return p1
.end method

.method public contains(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z
    .locals 0

    .line 165
    invoke-direct {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->createFilter(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->contains(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic copy()Lorg/apache/commons/collections4/bloomfilter/BloomFilter;
    .locals 1

    .line 56
    invoke-virtual {p0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->copy()Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;

    move-result-object v0

    return-object v0
.end method

.method public copy()Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter<",
            "TT;>;"
        }
    .end annotation

    .line 175
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    iget-object v2, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->layerManager:Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    invoke-virtual {v2}, Lorg/apache/commons/collections4/bloomfilter/LayerManager;->copy()Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;-><init>(Lorg/apache/commons/collections4/bloomfilter/Shape;Lorg/apache/commons/collections4/bloomfilter/LayerManager;)V

    return-object v0
.end method

.method public estimateN()I
    .locals 1

    .line 216
    invoke-virtual {p0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->flatten()Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->estimateN()I

    move-result v0

    return v0
.end method

.method public estimateUnion(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)I
    .locals 1

    .line 221
    const-string v0, "other"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 222
    invoke-virtual {p0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->flatten()Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    move-result-object v0

    .line 223
    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z

    .line 224
    invoke-interface {v0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->estimateN()I

    move-result p1

    return p1
.end method

.method public find(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)[I
    .locals 2

    .line 234
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    invoke-direct {v0, v1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;-><init>(Lorg/apache/commons/collections4/bloomfilter/Shape;)V

    .line 235
    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z

    .line 236
    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->find(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)[I

    move-result-object p1

    return-object p1
.end method

.method public find(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)[I
    .locals 1

    .line 246
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;

    invoke-direct {v0, p0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;-><init>(Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)V

    .line 247
    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->processBloomFilters(Ljava/util/function/Predicate;)Z

    .line 248
    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->getResult()[I

    move-result-object p1

    return-object p1
.end method

.method public find(Lorg/apache/commons/collections4/bloomfilter/Hasher;)[I
    .locals 2

    .line 258
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    invoke-direct {v0, v1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;-><init>(Lorg/apache/commons/collections4/bloomfilter/Shape;)V

    .line 259
    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/Hasher;)Z

    .line 260
    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->find(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)[I

    move-result-object p1

    return-object p1
.end method

.method public find(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)[I
    .locals 2

    .line 270
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    invoke-direct {v0, v1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;-><init>(Lorg/apache/commons/collections4/bloomfilter/Shape;)V

    .line 271
    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

    .line 272
    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->find(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)[I

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic flatten()Lorg/apache/commons/collections4/bloomfilter/BloomFilter;
    .locals 1

    .line 56
    invoke-virtual {p0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->flatten()Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    move-result-object v0

    return-object v0
.end method

.method public flatten()Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;
    .locals 2

    .line 282
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    invoke-direct {v0, v1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;-><init>(Lorg/apache/commons/collections4/bloomfilter/Shape;)V

    .line 283
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$$ExternalSyntheticLambda1;-><init>(Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;)V

    invoke-virtual {p0, v1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->processBloomFilters(Ljava/util/function/Predicate;)Z

    return-object v0
.end method

.method public get(I)Lorg/apache/commons/collections4/bloomfilter/BloomFilter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 295
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->layerManager:Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayerManager;->get(I)Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    move-result-object p1

    return-object p1
.end method

.method public final getDepth()I
    .locals 1

    .line 304
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->layerManager:Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/LayerManager;->getDepth()I

    move-result v0

    return v0
.end method

.method public final getShape()Lorg/apache/commons/collections4/bloomfilter/Shape;
    .locals 1

    .line 309
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->shape:Lorg/apache/commons/collections4/bloomfilter/Shape;

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 314
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->processBloomFilters(Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method synthetic lambda$contains$1$org-apache-commons-collections4-bloomfilter-LayeredBloomFilter([ZLorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 153
    aget-boolean v1, p1, v0

    invoke-virtual {p0, p2}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->contains(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z

    move-result p2

    and-int/2addr p2, v1

    aput-boolean p2, p1, v0

    return p2
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z
    .locals 1

    .line 319
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->layerManager:Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/LayerManager;->getTarget()Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)Z

    move-result p1

    return p1
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z
    .locals 1

    .line 324
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->layerManager:Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/LayerManager;->getTarget()Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z

    move-result p1

    return p1
.end method

.method public merge(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z
    .locals 1

    .line 329
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->layerManager:Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/LayerManager;->getTarget()Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->merge(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Z

    move-result p1

    return p1
.end method

.method public next()V
    .locals 1

    .line 340
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->layerManager:Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/bloomfilter/LayerManager;->next()V

    return-void
.end method

.method public processBitMaps(Ljava/util/function/LongPredicate;)Z
    .locals 1

    .line 345
    invoke-virtual {p0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->flatten()Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->processBitMaps(Ljava/util/function/LongPredicate;)Z

    move-result p1

    return p1
.end method

.method public final processBloomFilters(Ljava/util/function/Predicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter;",
            ">;)Z"
        }
    .end annotation

    .line 357
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->layerManager:Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayerManager;->processBloomFilters(Ljava/util/function/Predicate;)Z

    move-result p1

    return p1
.end method

.method public processIndices(Ljava/util/function/IntPredicate;)Z
    .locals 1

    .line 362
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$$ExternalSyntheticLambda3;-><init>(Ljava/util/function/IntPredicate;)V

    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->processBloomFilters(Ljava/util/function/Predicate;)Z

    move-result p1

    return p1
.end method
