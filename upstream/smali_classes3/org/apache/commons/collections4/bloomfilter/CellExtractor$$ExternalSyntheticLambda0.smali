.class public final synthetic Lorg/apache/commons/collections4/bloomfilter/CellExtractor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/apache/commons/collections4/bloomfilter/CellExtractor$CellPredicate;


# instance fields
.field public final synthetic f$0:Ljava/util/function/IntPredicate;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/IntPredicate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/IntPredicate;

    return-void
.end method


# virtual methods
.method public final test(II)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/IntPredicate;

    invoke-static {v0, p1, p2}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor;->lambda$processIndices$0(Ljava/util/function/IntPredicate;II)Z

    move-result p1

    return p1
.end method
