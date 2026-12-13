.class public final synthetic Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:D


# direct methods
.method public synthetic constructor <init>(D)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck$$ExternalSyntheticLambda0;->f$0:D

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 2

    .line 0
    iget-wide v0, p0, Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck$$ExternalSyntheticLambda0;->f$0:D

    check-cast p1, Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    invoke-static {v0, v1, p1}, Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck;->lambda$advanceOnSaturation$1(DLorg/apache/commons/collections4/bloomfilter/LayerManager;)Z

    move-result p1

    return p1
.end method
