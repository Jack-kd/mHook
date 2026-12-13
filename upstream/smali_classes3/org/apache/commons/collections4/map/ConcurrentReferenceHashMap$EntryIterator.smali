.class final Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$EntryIterator;
.super Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;
.source "ConcurrentReferenceHashMap.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "EntryIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap<",
        "TK;TV;>.HashIterator;",
        "Ljava/util/Iterator<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;


# direct methods
.method private constructor <init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 345
    iput-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$EntryIterator;->this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;-><init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$1;)V
    .locals 0

    .line 345
    invoke-direct {p0, p1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$EntryIterator;-><init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 345
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$EntryIterator;->next()Ljava/util/Map$Entry;

    move-result-object v0

    return-object v0
.end method

.method public next()Ljava/util/Map$Entry;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;"
        }
    .end annotation

    .line 348
    invoke-super {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextEntry()Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v0

    .line 349
    new-instance v1, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$WriteThroughEntry;

    iget-object v2, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$EntryIterator;->this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->key()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->value()Ljava/lang/Object;

    move-result-object v0

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v0, v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$WriteThroughEntry;-><init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;Ljava/lang/Object;Ljava/lang/Object;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$1;)V

    return-object v1
.end method
