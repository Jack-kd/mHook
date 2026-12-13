.class Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck$1;
.super Ljava/lang/Object;
.source "LayerManager.java"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck;->advanceOnCount(I)Ljava/util/function/Predicate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Predicate<",
        "Lorg/apache/commons/collections4/bloomfilter/LayerManager<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field count:I

.field final synthetic val$breakAt:I


# direct methods
.method constructor <init>(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 210
    iput p1, p0, Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck$1;->val$breakAt:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 210
    check-cast p1, Lorg/apache/commons/collections4/bloomfilter/LayerManager;

    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck$1;->test(Lorg/apache/commons/collections4/bloomfilter/LayerManager;)Z

    move-result p1

    return p1
.end method

.method public test(Lorg/apache/commons/collections4/bloomfilter/LayerManager;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/bloomfilter/LayerManager<",
            "TT;>;)Z"
        }
    .end annotation

    .line 215
    iget p1, p0, Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck$1;->count:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck$1;->count:I

    iget v1, p0, Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck$1;->val$breakAt:I

    const/4 v2, 0x0

    if-ne p1, v1, :cond_0

    .line 216
    iput v2, p0, Lorg/apache/commons/collections4/bloomfilter/LayerManager$ExtendCheck$1;->count:I

    return v0

    :cond_0
    return v2
.end method
