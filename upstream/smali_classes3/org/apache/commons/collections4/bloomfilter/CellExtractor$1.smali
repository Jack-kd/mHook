.class Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1;
.super Ljava/lang/Object;
.source "CellExtractor.java"

# interfaces
.implements Lorg/apache/commons/collections4/bloomfilter/CellExtractor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/commons/collections4/bloomfilter/CellExtractor;->from(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)Lorg/apache/commons/collections4/bloomfilter/CellExtractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$CounterCell;
    }
.end annotation


# instance fields
.field counterCells:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$CounterCell;",
            "Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$CounterCell;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic val$indexExtractor:Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;


# direct methods
.method constructor <init>(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1;->val$indexExtractor:Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    new-instance p1, Ljava/util/TreeMap;

    invoke-direct {p1}, Ljava/util/TreeMap;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1;->counterCells:Ljava/util/TreeMap;

    return-void
.end method

.method static synthetic lambda$asIndexArray$0(Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$CounterCell;)I
    .locals 0

    .line 110
    iget p0, p0, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$CounterCell;->idx:I

    return p0
.end method

.method private populate()V
    .locals 2

    .line 114
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1;->counterCells:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1;->val$indexExtractor:Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    new-instance v1, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$$ExternalSyntheticLambda0;-><init>(Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1;)V

    invoke-interface {v0, v1}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->processIndices(Ljava/util/function/IntPredicate;)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public asIndexArray()[I
    .locals 2

    .line 109
    invoke-direct {p0}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1;->populate()V

    .line 110
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1;->counterCells:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$populate$1$org-apache-commons-collections4-bloomfilter-CellExtractor$1(I)Z
    .locals 2

    .line 116
    new-instance v0, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$CounterCell;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$CounterCell;-><init>(Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1;II)V

    .line 117
    iget-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1;->counterCells:Ljava/util/TreeMap;

    invoke-virtual {p1, v0}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$CounterCell;

    if-nez p1, :cond_0

    .line 119
    iget-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1;->counterCells:Ljava/util/TreeMap;

    invoke-virtual {p1, v0, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 121
    :cond_0
    iget v0, p1, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$CounterCell;->count:I

    add-int/2addr v0, v1

    iput v0, p1, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$CounterCell;->count:I

    :goto_0
    return v1
.end method

.method public processCells(Lorg/apache/commons/collections4/bloomfilter/CellExtractor$CellPredicate;)Z
    .locals 3

    .line 130
    invoke-direct {p0}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1;->populate()V

    .line 131
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1;->counterCells:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$CounterCell;

    .line 132
    iget v2, v1, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$CounterCell;->idx:I

    iget v1, v1, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$1$CounterCell;->count:I

    invoke-interface {p1, v2, v1}, Lorg/apache/commons/collections4/bloomfilter/CellExtractor$CellPredicate;->test(II)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method
