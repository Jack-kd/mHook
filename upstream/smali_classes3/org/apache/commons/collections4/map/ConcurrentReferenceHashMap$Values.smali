.class final Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Values;
.super Ljava/util/AbstractCollection;
.source "ConcurrentReferenceHashMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Values"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractCollection<",
        "TV;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;


# direct methods
.method private constructor <init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1227
    iput-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Values;->this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$1;)V
    .locals 0

    .line 1227
    invoke-direct {p0, p1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Values;-><init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;)V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 1230
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Values;->this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;->clear()V

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 1235
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Values;->this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;->containsValue(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isEmpty()Z
    .locals 1

    .line 1240
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Values;->this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TV;>;"
        }
    .end annotation

    .line 1245
    new-instance v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ValueIterator;

    iget-object v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Values;->this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ValueIterator;-><init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$1;)V

    return-object v0
.end method

.method public size()I
    .locals 1

    .line 1250
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Values;->this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;->size()I

    move-result v0

    return v0
.end method
