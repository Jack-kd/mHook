.class final Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$WriteThroughEntry;
.super Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$SimpleEntry;
.source "ConcurrentReferenceHashMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "WriteThroughEntry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$SimpleEntry<",
        "TK;TV;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;


# direct methods
.method private constructor <init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)V"
        }
    .end annotation

    .line 1302
    iput-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$WriteThroughEntry;->this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    .line 1303
    invoke-direct {p0, p2, p3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$SimpleEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;Ljava/lang/Object;Ljava/lang/Object;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$1;)V
    .locals 0

    .line 1300
    invoke-direct {p0, p1, p2, p3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$WriteThroughEntry;-><init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)TV;"
        }
    .end annotation

    .line 1313
    const-string v0, "value"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1314
    invoke-super {p0, p1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$SimpleEntry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1315
    iget-object v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$WriteThroughEntry;->this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$WriteThroughEntry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2, p1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
