.class public final synthetic Lorg/apache/commons/collections4/bloomfilter/LayerManager$Cleanup$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Predicate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/LayerManager$Cleanup$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Predicate;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayerManager$Cleanup$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Predicate;

    check-cast p1, Ljava/util/Deque;

    invoke-static {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayerManager$Cleanup;->lambda$removeIf$3(Ljava/util/function/Predicate;Ljava/util/Deque;)V

    return-void
.end method
