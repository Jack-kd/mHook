.class Lorg/apache/commons/collections4/SetUtils$3;
.super Lorg/apache/commons/collections4/SetUtils$SetView;
.source "SetUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/commons/collections4/SetUtils;->intersection(Ljava/util/Set;Ljava/util/Set;)Lorg/apache/commons/collections4/SetUtils$SetView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/collections4/SetUtils$SetView<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic val$setA:Ljava/util/Set;

.field final synthetic val$setB:Ljava/util/Set;


# direct methods
.method constructor <init>(Ljava/util/Set;Ljava/util/Set;)V
    .locals 0

    .line 295
    iput-object p1, p0, Lorg/apache/commons/collections4/SetUtils$3;->val$setA:Ljava/util/Set;

    iput-object p2, p0, Lorg/apache/commons/collections4/SetUtils$3;->val$setB:Ljava/util/Set;

    invoke-direct {p0}, Lorg/apache/commons/collections4/SetUtils$SetView;-><init>()V

    return-void
.end method


# virtual methods
.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 298
    iget-object v0, p0, Lorg/apache/commons/collections4/SetUtils$3;->val$setA:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/apache/commons/collections4/SetUtils$3;->val$setB:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public createIterator()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 303
    iget-object v0, p0, Lorg/apache/commons/collections4/SetUtils$3;->val$setA:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/commons/collections4/SetUtils$3;->val$setB:Ljava/util/Set;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/apache/commons/collections4/SetUtils$3$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lorg/apache/commons/collections4/SetUtils$3$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-static {v0, v2}, Lorg/apache/commons/collections4/IteratorUtils;->filteredIterator(Ljava/util/Iterator;Lorg/apache/commons/collections4/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
