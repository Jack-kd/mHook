.class public final synthetic Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;


# instance fields
.field public final synthetic f$0:Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda3;->f$0:Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;

    return-void
.end method


# virtual methods
.method public final processIndices(Ljava/util/function/IntPredicate;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda3;->f$0:Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;

    invoke-static {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->lambda$fromBitMapExtractor$0(Lorg/apache/commons/collections4/bloomfilter/BitMapExtractor;Ljava/util/function/IntPredicate;)Z

    move-result p1

    return p1
.end method
