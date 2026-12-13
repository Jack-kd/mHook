.class public final synthetic Lorg/apache/commons/collections4/CollectionUtils$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/apache/commons/collections4/Transformer;


# instance fields
.field public final synthetic f$0:Lorg/apache/commons/collections4/Equator;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/commons/collections4/Equator;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/CollectionUtils$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/collections4/Equator;

    return-void
.end method


# virtual methods
.method public final transform(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/apache/commons/collections4/CollectionUtils$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/collections4/Equator;

    invoke-static {v0, p1}, Lorg/apache/commons/collections4/CollectionUtils;->lambda$retainAll$2(Lorg/apache/commons/collections4/Equator;Ljava/lang/Object;)Lorg/apache/commons/collections4/CollectionUtils$EquatorWrapper;

    move-result-object p1

    return-object p1
.end method
