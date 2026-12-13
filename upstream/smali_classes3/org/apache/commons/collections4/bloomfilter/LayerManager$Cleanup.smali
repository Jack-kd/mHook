.class public final Lorg/apache/commons/collections4/bloomfilter/LayerManager$Cleanup;
.super Ljava/lang/Object;
.source "LayerManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/bloomfilter/LayerManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Cleanup"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$noCleanup$0(Ljava/util/Deque;)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$onMaxSize$1(ILjava/util/Deque;)V
    .locals 1

    .line 155
    :goto_0
    invoke-interface {p1}, Ljava/util/Deque;->size()I

    move-result v0

    if-le v0, p0, :cond_0

    .line 156
    invoke-interface {p1}, Ljava/util/Deque;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic lambda$removeEmptyTarget$2(Ljava/util/Deque;)V
    .locals 1

    .line 170
    invoke-interface {p0}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0}, Ljava/util/Deque;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {v0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 171
    invoke-interface {p0}, Ljava/util/Deque;->removeLast()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method static synthetic lambda$removeIf$3(Ljava/util/function/Predicate;Ljava/util/Deque;)V
    .locals 0

    .line 184
    invoke-interface {p1, p0}, Ljava/util/Deque;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public static noCleanup()Ljava/util/function/Consumer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "TT;>;>()",
            "Ljava/util/function/Consumer<",
            "Ljava/util/Deque<",
            "TT;>;>;"
        }
    .end annotation

    .line 135
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/LayerManager$Cleanup$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/apache/commons/collections4/bloomfilter/LayerManager$Cleanup$$ExternalSyntheticLambda1;-><init>()V

    return-object v0
.end method

.method public static onMaxSize(I)Ljava/util/function/Consumer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "TT;>;>(I)",
            "Ljava/util/function/Consumer<",
            "Ljava/util/Deque<",
            "TT;>;>;"
        }
    .end annotation

    if-lez p0, :cond_0

    .line 154
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/LayerManager$Cleanup$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/LayerManager$Cleanup$$ExternalSyntheticLambda3;-><init>(I)V

    return-object v0

    .line 152
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "\'maxSize\' must be greater than 0"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static removeEmptyTarget()Ljava/util/function/Consumer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "TT;>;>()",
            "Ljava/util/function/Consumer<",
            "Ljava/util/Deque<",
            "TT;>;>;"
        }
    .end annotation

    .line 169
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/LayerManager$Cleanup$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/apache/commons/collections4/bloomfilter/LayerManager$Cleanup$$ExternalSyntheticLambda2;-><init>()V

    return-object v0
.end method

.method public static removeIf(Ljava/util/function/Predicate;)Ljava/util/function/Consumer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "TT;>;>(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Ljava/util/function/Consumer<",
            "Ljava/util/Deque<",
            "TT;>;>;"
        }
    .end annotation

    .line 184
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/LayerManager$Cleanup$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/apache/commons/collections4/bloomfilter/LayerManager$Cleanup$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    return-object v0
.end method
