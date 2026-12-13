.class public final synthetic Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntPredicate;


# instance fields
.field public final synthetic f$0:Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    return-void
.end method


# virtual methods
.method public final test(I)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;

    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/SimpleBloomFilter;->lambda$contains$0$org-apache-commons-collections4-bloomfilter-SimpleBloomFilter(I)Z

    move-result p1

    return p1
.end method
