.class public final synthetic Lorg/apache/commons/collections4/bloomfilter/SparseBloomFilter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntPredicate;


# instance fields
.field public final synthetic f$0:Ljava/util/TreeSet;


# direct methods
.method public synthetic constructor <init>(Ljava/util/TreeSet;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/SparseBloomFilter$$ExternalSyntheticLambda2;->f$0:Ljava/util/TreeSet;

    return-void
.end method


# virtual methods
.method public final test(I)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SparseBloomFilter$$ExternalSyntheticLambda2;->f$0:Ljava/util/TreeSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/SparseBloomFilter;->$r8$lambda$xpyPlgeikRc5oJPLZ-9SrTV7kjw(Ljava/util/TreeSet;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
