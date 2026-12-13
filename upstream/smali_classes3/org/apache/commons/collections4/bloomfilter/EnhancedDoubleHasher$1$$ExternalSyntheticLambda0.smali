.class public final synthetic Lorg/apache/commons/collections4/bloomfilter/EnhancedDoubleHasher$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntPredicate;


# instance fields
.field public final synthetic f$0:[I

.field public final synthetic f$1:[I


# direct methods
.method public synthetic constructor <init>([I[I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/EnhancedDoubleHasher$1$$ExternalSyntheticLambda0;->f$0:[I

    iput-object p2, p0, Lorg/apache/commons/collections4/bloomfilter/EnhancedDoubleHasher$1$$ExternalSyntheticLambda0;->f$1:[I

    return-void
.end method


# virtual methods
.method public final test(I)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/EnhancedDoubleHasher$1$$ExternalSyntheticLambda0;->f$0:[I

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/EnhancedDoubleHasher$1$$ExternalSyntheticLambda0;->f$1:[I

    invoke-static {v0, v1, p1}, Lorg/apache/commons/collections4/bloomfilter/EnhancedDoubleHasher$1;->lambda$asIndexArray$0([I[II)Z

    move-result p1

    return p1
.end method
