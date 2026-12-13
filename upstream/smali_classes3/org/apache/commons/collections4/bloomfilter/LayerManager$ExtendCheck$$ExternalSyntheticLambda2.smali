.class public final synthetic Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    check-cast p1, Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    invoke-static {p1}, Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck;->lambda$advanceOnPopulated$0(Lorg/apache/commons/collections4/bloomfilter/LayerManager;)Z

    move-result p1

    return p1
.end method
