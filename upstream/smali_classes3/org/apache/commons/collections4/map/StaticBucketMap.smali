.class public final Lorg/apache/commons/collections4/map/StaticBucketMap;
.super Lorg/apache/commons/collections4/map/AbstractIterableMap;
.source "StaticBucketMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;,
        Lorg/apache/commons/collections4/map/StaticBucketMap$Node;,
        Lorg/apache/commons/collections4/map/StaticBucketMap$EntrySet;,
        Lorg/apache/commons/collections4/map/StaticBucketMap$KeySet;,
        Lorg/apache/commons/collections4/map/StaticBucketMap$Values;,
        Lorg/apache/commons/collections4/map/StaticBucketMap$ValueIterator;,
        Lorg/apache/commons/collections4/map/StaticBucketMap$KeyIterator;,
        Lorg/apache/commons/collections4/map/StaticBucketMap$EntryIterator;,
        Lorg/apache/commons/collections4/map/StaticBucketMap$BaseIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/apache/commons/collections4/map/AbstractIterableMap<",
        "TK;TV;>;"
    }
.end annotation


# static fields
.field private static final DEFAULT_BUCKETS:I = 0xff


# instance fields
.field private final buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lorg/apache/commons/collections4/map/StaticBucketMap$Node<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private final locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0xff

    .line 355
    invoke-direct {p0, v0}, Lorg/apache/commons/collections4/map/StaticBucketMap;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 4

    .line 369
    invoke-direct {p0}, Lorg/apache/commons/collections4/map/AbstractIterableMap;-><init>()V

    const/16 v0, 0x11

    .line 370
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 373
    rem-int/lit8 v0, p1, 0x2

    if-nez v0, :cond_0

    add-int/lit8 p1, p1, -0x1

    .line 377
    :cond_0
    new-array v0, p1, [Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    iput-object v0, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    .line 378
    new-array v0, p1, [Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    iput-object v0, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    .line 381
    iget-object v1, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    new-instance v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;-><init>(Lorg/apache/commons/collections4/map/StaticBucketMap$1;)V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic access$000(Lorg/apache/commons/collections4/map/StaticBucketMap;)[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;
    .locals 0

    .line 109
    iget-object p0, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    return-object p0
.end method

.method static synthetic access$100(Lorg/apache/commons/collections4/map/StaticBucketMap;)[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;
    .locals 0

    .line 109
    iget-object p0, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    return-object p0
.end method

.method static synthetic access$200(Lorg/apache/commons/collections4/map/StaticBucketMap;Ljava/lang/Object;)I
    .locals 0

    .line 109
    invoke-direct {p0, p1}, Lorg/apache/commons/collections4/map/StaticBucketMap;->getHash(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method private atomic(Ljava/lang/Runnable;I)V
    .locals 1

    .line 421
    iget-object v0, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    array-length v0, v0

    if-lt p2, v0, :cond_0

    .line 422
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 425
    :cond_0
    iget-object v0, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    aget-object v0, v0, p2

    monitor-enter v0

    add-int/lit8 p2, p2, 0x1

    .line 426
    :try_start_0
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/collections4/map/StaticBucketMap;->atomic(Ljava/lang/Runnable;I)V

    .line 427
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private getHash(Ljava/lang/Object;)I
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 561
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    shl-int/lit8 v0, p1, 0xf

    not-int v0, v0

    add-int/2addr p1, v0

    ushr-int/lit8 v0, p1, 0xa

    xor-int/2addr p1, v0

    shl-int/lit8 v0, p1, 0x3

    add-int/2addr p1, v0

    ushr-int/lit8 v0, p1, 0x6

    xor-int/2addr p1, v0

    shl-int/lit8 v0, p1, 0xb

    not-int v0, v0

    add-int/2addr p1, v0

    ushr-int/lit8 v0, p1, 0x10

    xor-int/2addr p1, v0

    .line 568
    iget-object v0, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    array-length v0, v0

    rem-int/2addr p1, v0

    if-gez p1, :cond_1

    mul-int/lit8 p1, p1, -0x1

    :cond_1
    return p1
.end method


# virtual methods
.method public atomic(Ljava/lang/Runnable;)V
    .locals 1

    .line 417
    const-string v0, "runnable"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Runnable;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/apache/commons/collections4/map/StaticBucketMap;->atomic(Ljava/lang/Runnable;I)V

    return-void
.end method

.method public clear()V
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 435
    :goto_0
    iget-object v2, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 436
    iget-object v2, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    aget-object v2, v2, v1

    .line 437
    monitor-enter v2

    .line 438
    :try_start_0
    iget-object v3, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    const/4 v4, 0x0

    aput-object v4, v3, v1

    .line 439
    iput v0, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;->size:I

    .line 440
    monitor-exit v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_0
    return-void
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .locals 3

    .line 452
    invoke-direct {p0, p1}, Lorg/apache/commons/collections4/map/StaticBucketMap;->getHash(Ljava/lang/Object;)I

    move-result v0

    .line 454
    iget-object v1, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    aget-object v1, v1, v0

    monitor-enter v1

    .line 455
    :try_start_0
    iget-object v2, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    aget-object v0, v2, v0

    :goto_0
    if-eqz v0, :cond_1

    .line 458
    iget-object v2, v0, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->key:Ljava/lang/Object;

    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    .line 459
    monitor-exit v1

    return p1

    .line 462
    :cond_0
    iget-object v0, v0, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->next:Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    goto :goto_0

    .line 464
    :cond_1
    monitor-exit v1

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 476
    :goto_0
    iget-object v2, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    .line 477
    iget-object v2, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    aget-object v2, v2, v1

    monitor-enter v2

    .line 478
    :try_start_0
    iget-object v3, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    aget-object v3, v3, v1

    :goto_1
    if-eqz v3, :cond_1

    .line 481
    iget-object v4, v3, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->value:Ljava/lang/Object;

    invoke-static {v4, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p1, 0x1

    .line 482
    monitor-exit v2

    return p1

    .line 485
    :cond_0
    iget-object v3, v3, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->next:Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    goto :goto_1

    .line 487
    :cond_1
    monitor-exit v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    return v0
.end method

.method public entrySet()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    .line 499
    new-instance v0, Lorg/apache/commons/collections4/map/StaticBucketMap$EntrySet;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/collections4/map/StaticBucketMap$EntrySet;-><init>(Lorg/apache/commons/collections4/map/StaticBucketMap;Lorg/apache/commons/collections4/map/StaticBucketMap$1;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 513
    :cond_0
    instance-of v0, p1, Ljava/util/Map;

    if-nez v0, :cond_1

    const/4 p1, 0x0

    return p1

    .line 516
    :cond_1
    check-cast p1, Ljava/util/Map;

    .line 517
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/StaticBucketMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .line 528
    invoke-direct {p0, p1}, Lorg/apache/commons/collections4/map/StaticBucketMap;->getHash(Ljava/lang/Object;)I

    move-result v0

    .line 530
    iget-object v1, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    aget-object v1, v1, v0

    monitor-enter v1

    .line 531
    :try_start_0
    iget-object v2, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    aget-object v0, v2, v0

    :goto_0
    if-eqz v0, :cond_1

    .line 534
    iget-object v2, v0, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->key:Ljava/lang/Object;

    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 535
    iget-object p1, v0, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->value:Ljava/lang/Object;

    monitor-exit v1

    return-object p1

    .line 538
    :cond_0
    iget-object v0, v0, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->next:Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    goto :goto_0

    .line 540
    :cond_1
    monitor-exit v1

    const/4 p1, 0x0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public hashCode()I
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 581
    :goto_0
    iget-object v2, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    .line 582
    iget-object v2, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    aget-object v2, v2, v0

    monitor-enter v2

    .line 583
    :try_start_0
    iget-object v3, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    aget-object v3, v3, v0

    :goto_1
    if-eqz v3, :cond_0

    .line 586
    invoke-virtual {v3}, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->hashCode()I

    move-result v4

    add-int/2addr v1, v4

    .line 587
    iget-object v3, v3, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->next:Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    goto :goto_1

    .line 589
    :cond_0
    monitor-exit v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    return v1
.end method

.method public isEmpty()Z
    .locals 1

    .line 601
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/StaticBucketMap;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public keySet()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TK;>;"
        }
    .end annotation

    .line 611
    new-instance v0, Lorg/apache/commons/collections4/map/StaticBucketMap$KeySet;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/collections4/map/StaticBucketMap$KeySet;-><init>(Lorg/apache/commons/collections4/map/StaticBucketMap;Lorg/apache/commons/collections4/map/StaticBucketMap$1;)V

    return-object v0
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)TV;"
        }
    .end annotation

    .line 623
    invoke-direct {p0, p1}, Lorg/apache/commons/collections4/map/StaticBucketMap;->getHash(Ljava/lang/Object;)I

    move-result v0

    .line 625
    iget-object v1, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    aget-object v1, v1, v0

    monitor-enter v1

    .line 626
    :try_start_0
    iget-object v2, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    aget-object v2, v2, v0

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 629
    new-instance v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    invoke-direct {v2, v3}, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;-><init>(Lorg/apache/commons/collections4/map/StaticBucketMap$1;)V

    .line 630
    iput-object p1, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->key:Ljava/lang/Object;

    .line 631
    iput-object p2, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->value:Ljava/lang/Object;

    .line 632
    iget-object p1, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    aput-object v2, p1, v0

    .line 633
    iget-object p1, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    aget-object p1, p1, v0

    iget p2, p1, Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;->size:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;->size:I

    .line 634
    monitor-exit v1

    return-object v3

    :cond_0
    move-object v4, v2

    :goto_0
    if-eqz v2, :cond_2

    .line 643
    iget-object v4, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->key:Ljava/lang/Object;

    invoke-static {v4, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 644
    iget-object p1, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->value:Ljava/lang/Object;

    .line 645
    iput-object p2, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->value:Ljava/lang/Object;

    .line 646
    monitor-exit v1

    return-object p1

    .line 640
    :cond_1
    iget-object v4, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->next:Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    move-object v5, v4

    move-object v4, v2

    move-object v2, v5

    goto :goto_0

    .line 652
    :cond_2
    new-instance v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    invoke-direct {v2, v3}, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;-><init>(Lorg/apache/commons/collections4/map/StaticBucketMap$1;)V

    .line 653
    iput-object p1, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->key:Ljava/lang/Object;

    .line 654
    iput-object p2, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->value:Ljava/lang/Object;

    .line 655
    iput-object v2, v4, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->next:Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    .line 656
    iget-object p1, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    aget-object p1, p1, v0

    iget p2, p1, Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;->size:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;->size:I

    .line 657
    monitor-exit v1

    return-object v3

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public putAll(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+TK;+TV;>;)V"
        }
    .end annotation

    .line 669
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 670
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lorg/apache/commons/collections4/map/StaticBucketMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .line 682
    invoke-direct {p0, p1}, Lorg/apache/commons/collections4/map/StaticBucketMap;->getHash(Ljava/lang/Object;)I

    move-result v0

    .line 684
    iget-object v1, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    aget-object v1, v1, v0

    monitor-enter v1

    .line 685
    :try_start_0
    iget-object v2, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    aget-object v2, v2, v0

    const/4 v3, 0x0

    move-object v4, v3

    :goto_0
    if-eqz v2, :cond_2

    .line 689
    iget-object v5, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->key:Ljava/lang/Object;

    invoke-static {v5, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    if-nez v4, :cond_0

    .line 693
    iget-object p1, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    iget-object v3, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->next:Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    aput-object v3, p1, v0

    goto :goto_1

    .line 696
    :cond_0
    iget-object p1, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->next:Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    iput-object p1, v4, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->next:Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    .line 698
    :goto_1
    iget-object p1, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    aget-object p1, p1, v0

    iget v0, p1, Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;->size:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;->size:I

    .line 699
    iget-object p1, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->value:Ljava/lang/Object;

    monitor-exit v1

    return-object p1

    .line 703
    :cond_1
    iget-object v4, v2, Lorg/apache/commons/collections4/map/StaticBucketMap$Node;->next:Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    move-object v6, v4

    move-object v4, v2

    move-object v2, v6

    goto :goto_0

    .line 705
    :cond_2
    monitor-exit v1

    return-object v3

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public size()I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 719
    :goto_0
    iget-object v2, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->buckets:[Lorg/apache/commons/collections4/map/StaticBucketMap$Node;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    .line 720
    iget-object v2, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    aget-object v2, v2, v0

    monitor-enter v2

    .line 721
    :try_start_0
    iget-object v3, p0, Lorg/apache/commons/collections4/map/StaticBucketMap;->locks:[Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;

    aget-object v3, v3, v0

    iget v3, v3, Lorg/apache/commons/collections4/map/StaticBucketMap$Lock;->size:I

    add-int/2addr v1, v3

    .line 722
    monitor-exit v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_0
    return v1
.end method

.method public values()Ljava/util/Collection;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation

    .line 734
    new-instance v0, Lorg/apache/commons/collections4/map/StaticBucketMap$Values;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/collections4/map/StaticBucketMap$Values;-><init>(Lorg/apache/commons/collections4/map/StaticBucketMap;Lorg/apache/commons/collections4/map/StaticBucketMap$1;)V

    return-object v0
.end method
