.class public final synthetic Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$$ExternalSyntheticLambda4;->f$0:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter$$ExternalSyntheticLambda4;->f$0:Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    check-cast p1, Lorg/apache/commons/collections4/bloomfilter/BloomFilter;

    invoke-static {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayeredBloomFilter;->lambda$contains$0(Lorg/apache/commons/collections4/bloomfilter/BloomFilter;Lorg/apache/commons/collections4/bloomfilter/BloomFilter;)Z

    move-result p1

    return p1
.end method
