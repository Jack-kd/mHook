.class public final synthetic Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/apache/commons/collections4/bloomfilter/LongBiPredicate;


# instance fields
.field public final synthetic f$0:[I

.field public final synthetic f$1:Ljava/util/function/LongBinaryOperator;


# direct methods
.method public synthetic constructor <init>([ILjava/util/function/LongBinaryOperator;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda1;->f$0:[I

    iput-object p2, p0, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda1;->f$1:Ljava/util/function/LongBinaryOperator;

    return-void
.end method


# virtual methods
.method public final test(JJ)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda1;->f$0:[I

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/SetOperations$$ExternalSyntheticLambda1;->f$1:Ljava/util/function/LongBinaryOperator;

    move-wide v2, p1

    move-wide v4, p3

    invoke-static/range {v0 .. v5}, Lorg/apache/commons/collections4/bloomfilter/SetOperations;->lambda$cardinality$2([ILjava/util/function/LongBinaryOperator;JJ)Z

    move-result p1

    return p1
.end method
