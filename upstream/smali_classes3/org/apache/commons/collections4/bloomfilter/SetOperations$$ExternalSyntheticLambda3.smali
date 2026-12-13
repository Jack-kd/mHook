.class public final synthetic Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/apache/commons/collections4/bloomfilter/LongBiPredicate;


# instance fields
.field public final synthetic f$0:[I


# direct methods
.method public synthetic constructor <init>([I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda3;->f$0:[I

    return-void
.end method


# virtual methods
.method public final test(JJ)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda3;->f$0:[I

    invoke-static {v0, p1, p2, p3, p4}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->lambda$jaccardSimilarity$3([IJJ)Z

    move-result p1

    return p1
.end method
