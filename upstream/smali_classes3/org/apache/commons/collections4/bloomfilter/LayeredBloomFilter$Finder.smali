.class Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;
.super Ljava/lang/Object;
.source "LayeredBloomFilter.java"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Finder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Predicate<",
        "Lorg/apache/commons/collections4/bloomfilter/BloomFilter;",
        ">;"
    }
.end annotation


# instance fields
.field bf:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "*>;"
        }
    .end annotation
.end field

.field bfIdx:I

.field result:[I

.field resultIdx:I

.field final synthetic this$0:Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;


# direct methods
.method constructor <init>(Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)V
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
            "(",
            "Lorg/apache/commons/collections4/bloomfilter/BloomFilter<",
            "*>;)V"
        }
    .end annotation

    .line 67
    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->this$0:Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    invoke-static {p1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->access$000(Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;)Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/collections4/bloomfilter/LayerManager;->getDepth()I

    move-result p1

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->result:[I

    .line 68
    iput-object p2, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->bf:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    return-void
.end method


# virtual methods
.method getResult()[I
    .locals 2

    .line 72
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->result:[I

    iget v1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->resultIdx:I

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 61
    check-cast p1, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->test(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z

    move-result p1

    return p1
.end method

.method public test(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z
    .locals 2

    .line 77
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->bf:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-interface {p1, v0}, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;->contains(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 78
    iget-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->result:[I

    iget v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->resultIdx:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->resultIdx:I

    iget v1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->bfIdx:I

    aput v1, p1, v0

    .line 80
    :cond_0
    iget p1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->bfIdx:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$Finder;->bfIdx:I

    return v0
.end method
