.class abstract Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;
.super Ljava/lang/Object;
.source "ConcurrentReferenceHashMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "HashIterator"
.end annotation


# instance fields
.field private currentKey:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TK;"
        }
    .end annotation
.end field

.field private currentTable:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private lastReturned:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private nextEntry:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private nextSegmentIndex:I

.field private nextTableIndex:I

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

    .line 484
    iput-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 485
    invoke-static {p1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;->access$600(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;)[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;

    move-result-object p1

    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextSegmentIndex:I

    const/4 p1, -0x1

    .line 486
    iput p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextTableIndex:I

    .line 487
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->advance()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$1;)V
    .locals 0

    .line 475
    invoke-direct {p0, p1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;-><init>(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;)V

    return-void
.end method


# virtual methods
.method final advance()V
    .locals 3

    .line 491
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextEntry:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextEntry:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    if-eqz v0, :cond_0

    goto :goto_1

    .line 494
    :cond_0
    iget v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextTableIndex:I

    if-ltz v0, :cond_1

    .line 495
    iget-object v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->currentTable:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    add-int/lit8 v2, v0, -0x1

    iput v2, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextTableIndex:I

    aget-object v0, v1, v0

    iput-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextEntry:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    if-eqz v0, :cond_0

    goto :goto_1

    .line 499
    :cond_1
    iget v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextSegmentIndex:I

    if-ltz v0, :cond_3

    .line 500
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    invoke-static {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;->access$600(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;)[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;

    move-result-object v0

    iget v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextSegmentIndex:I

    add-int/lit8 v2, v1, -0x1

    iput v2, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextSegmentIndex:I

    aget-object v0, v0, v1

    .line 501
    invoke-static {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->access$800(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 502
    invoke-static {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->access$900(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;)[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->currentTable:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    .line 503
    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    .line 504
    iget-object v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->currentTable:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    aget-object v1, v1, v0

    iput-object v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextEntry:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    if-eqz v1, :cond_2

    add-int/lit8 v0, v0, -0x1

    .line 505
    iput v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextTableIndex:I

    return-void

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public hasMoreElements()Z
    .locals 1

    .line 514
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public hasNext()Z
    .locals 1

    .line 518
    :goto_0
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextEntry:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    if-eqz v0, :cond_1

    .line 519
    invoke-virtual {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->key()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 522
    :cond_0
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->advance()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method nextEntry()Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry<",
            "TK;TV;>;"
        }
    .end annotation

    .line 529
    :cond_0
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->nextEntry:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    if-eqz v0, :cond_1

    .line 532
    iput-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->lastReturned:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    .line 533
    invoke-virtual {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->key()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->currentKey:Ljava/lang/Object;

    .line 534
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->advance()V

    .line 535
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->currentKey:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 536
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->lastReturned:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    return-object v0

    .line 530
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .locals 2

    .line 540
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->lastReturned:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    if-eqz v0, :cond_0

    .line 543
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->this$0:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    iget-object v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->currentKey:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    .line 544
    iput-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashIterator;->lastReturned:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    return-void

    .line 541
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
