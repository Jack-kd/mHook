.class final Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;
.super Ljava/util/concurrent/locks/ReentrantLock;
.source "ConcurrentReferenceHashMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Segment"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/concurrent/locks/ReentrantLock;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private volatile transient count:I

.field private final identityComparisons:Z

.field private final keyType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

.field private final loadFactor:F

.field private transient modCount:I

.field private volatile transient refQueue:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private volatile transient table:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private transient threshold:I

.field private final valueType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;


# direct methods
.method constructor <init>(IFLorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Z)V
    .locals 0

    .line 734
    invoke-direct {p0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    .line 735
    iput p2, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->loadFactor:F

    .line 736
    iput-object p3, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->keyType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    .line 737
    iput-object p4, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->valueType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    .line 738
    iput-boolean p5, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->identityComparisons:Z

    .line 739
    invoke-static {p1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->newArray(I)[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->setTable([Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)V

    return-void
.end method

.method static synthetic access$1500(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;)I
    .locals 0

    .line 681
    iget p0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->modCount:I

    return p0
.end method

.method static synthetic access$800(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;)I
    .locals 0

    .line 681
    iget p0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->count:I

    return p0
.end method

.method static synthetic access$900(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;)[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;
    .locals 0

    .line 681
    iget-object p0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->table:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    return-object p0
.end method

.method private keyEq(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 1

    .line 873
    iget-boolean v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->identityComparisons:Z

    if-eqz v0, :cond_1

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method static newArray(I)[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(I)[",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment<",
            "TK;TV;>;"
        }
    .end annotation

    .line 687
    new-array p0, p0, [Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;

    return-object p0
.end method

.method private putInternal(Ljava/lang/Object;ILjava/lang/Object;Ljava/util/function/Function;Z)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;ITV;",
            "Ljava/util/function/Function<",
            "-TK;+TV;>;Z)TV;"
        }
    .end annotation

    .line 893
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->removeStale()V

    .line 894
    iget v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->count:I

    add-int/lit8 v1, v0, 0x1

    .line 896
    iget v2, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->threshold:I

    if-le v0, v2, :cond_0

    .line 897
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->rehash()I

    move-result v0

    if-lez v0, :cond_0

    sub-int/2addr v1, v0

    add-int/lit8 v0, v1, -0x1

    .line 901
    iput v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->count:I

    .line 904
    :cond_0
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->table:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    .line 905
    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v2, p2

    .line 906
    aget-object v3, v0, v2

    move-object v4, v3

    :goto_0
    if-eqz v4, :cond_2

    .line 908
    invoke-static {v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1100(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)I

    move-result v5

    if-ne v5, p2, :cond_1

    invoke-virtual {v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->key()Ljava/lang/Object;

    move-result-object v5

    invoke-direct {p0, p1, v5}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->keyEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 909
    :cond_1
    invoke-static {v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v4

    goto :goto_0

    :cond_2
    if-eqz v4, :cond_4

    .line 913
    invoke-virtual {v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->value()Ljava/lang/Object;

    move-result-object p2

    if-nez p5, :cond_3

    .line 915
    invoke-virtual {p0, p1, p3, p4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->getValue(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    iget-object p3, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->valueType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    iget-object p4, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->refQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v4, p1, p3, p4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->setValue(Ljava/lang/Object;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Ljava/lang/ref/ReferenceQueue;)V

    :cond_3
    return-object p2

    .line 918
    :cond_4
    invoke-virtual {p0, p1, p3, p4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->getValue(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p3

    if-eqz p4, :cond_5

    move-object p4, p3

    goto :goto_1

    :cond_5
    const/4 p4, 0x0

    :goto_1
    if-eqz p3, :cond_6

    .line 922
    iget p5, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->modCount:I

    add-int/lit8 p5, p5, 0x1

    iput p5, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->modCount:I

    .line 923
    invoke-virtual {p0, p1, p2, v3, p3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->newHashEntry(Ljava/lang/Object;ILorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;Ljava/lang/Object;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object p1

    aput-object p1, v0, v2

    .line 925
    iput v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->count:I

    :cond_6
    return-object p4
.end method

.method private removeInternal(Ljava/lang/Object;ILjava/lang/Object;Z)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "I",
            "Ljava/lang/Object;",
            "Z)TV;"
        }
    .end annotation

    if-nez p4, :cond_0

    .line 1017
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->removeStale()V

    .line 1019
    :cond_0
    iget v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->count:I

    add-int/lit8 v0, v0, -0x1

    .line 1020
    iget-object v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->table:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    .line 1021
    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v2, p2

    .line 1022
    aget-object v3, v1, v2

    move-object v4, v3

    :goto_0
    if-eqz v4, :cond_2

    .line 1025
    invoke-static {v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1300(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Ljava/lang/Object;

    move-result-object v5

    if-eq p1, v5, :cond_2

    if-nez p4, :cond_1

    invoke-static {v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1100(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)I

    move-result v5

    if-ne p2, v5, :cond_1

    invoke-virtual {v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->key()Ljava/lang/Object;

    move-result-object v5

    invoke-direct {p0, p1, v5}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->keyEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 1026
    :cond_1
    invoke-static {v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v4

    goto :goto_0

    :cond_2
    if-eqz v4, :cond_6

    .line 1031
    invoke-virtual {v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->value()Ljava/lang/Object;

    move-result-object p1

    if-eqz p3, :cond_3

    .line 1032
    invoke-virtual {p3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 1037
    :cond_3
    iget p2, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->modCount:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->modCount:I

    .line 1038
    invoke-static {v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object p2

    :goto_1
    if-eq v3, v4, :cond_5

    .line 1040
    invoke-virtual {v3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->key()Ljava/lang/Object;

    move-result-object p3

    if-nez p3, :cond_4

    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    .line 1046
    :cond_4
    invoke-static {v3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1100(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)I

    move-result p4

    invoke-virtual {v3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->value()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p0, p3, p4, p2, v5}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->newHashEntry(Ljava/lang/Object;ILorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;Ljava/lang/Object;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object p2

    .line 1039
    :goto_2
    invoke-static {v3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v3

    goto :goto_1

    .line 1048
    :cond_5
    aput-object p2, v1, v2

    .line 1050
    iput v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->count:I

    return-object p1

    :cond_6
    const/4 p1, 0x0

    return-object p1
.end method

.method private replaceInternal(Ljava/lang/Object;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;ITV;)TV;"
        }
    .end annotation

    .line 1082
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->removeStale()V

    .line 1083
    invoke-virtual {p0, p2}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->getFirst(I)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 1084
    invoke-static {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1100(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)I

    move-result v1

    if-ne v1, p2, :cond_0

    invoke-virtual {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->key()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->keyEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1085
    :cond_0
    invoke-static {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v0

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 1089
    invoke-virtual {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->value()Ljava/lang/Object;

    move-result-object p1

    .line 1090
    iget-object p2, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->valueType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    iget-object v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->refQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0, p3, p2, v1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->setValue(Ljava/lang/Object;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Ljava/lang/ref/ReferenceQueue;)V

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private replaceInternal2(Ljava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;ITV;TV;)Z"
        }
    .end annotation

    .line 1096
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->removeStale()V

    .line 1097
    invoke-virtual {p0, p2}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->getFirst(I)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 1098
    invoke-static {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1100(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)I

    move-result v1

    if-ne v1, p2, :cond_0

    invoke-virtual {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->key()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->keyEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1099
    :cond_0
    invoke-static {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v0

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 1102
    invoke-virtual {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->value()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p3, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1104
    iget-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->valueType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    iget-object p2, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->refQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0, p4, p1, p2}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->setValue(Ljava/lang/Object;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Ljava/lang/ref/ReferenceQueue;)V

    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method apply(Ljava/lang/Object;ILjava/util/function/BiFunction;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;I",
            "Ljava/util/function/BiFunction<",
            "-TK;-TV;+TV;>;)TV;"
        }
    .end annotation

    .line 743
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->lock()V

    .line 745
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    .line 746
    invoke-interface {p3, p1, v0}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_1

    if-eqz v0, :cond_0

    const/4 p3, 0x0

    .line 752
    invoke-direct {p0, p1, p2, v0, p3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->removeInternal(Ljava/lang/Object;ILjava/lang/Object;Z)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 760
    :cond_0
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    const/4 p1, 0x0

    return-object p1

    :cond_1
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    .line 757
    :try_start_1
    invoke-direct/range {v1 .. v6}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->putInternal(Ljava/lang/Object;ILjava/lang/Object;Ljava/util/function/Function;Z)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 760
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    return-object v4

    :catchall_0
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    .line 761
    throw p1
.end method

.method applyIfPresent(Ljava/lang/Object;ILjava/util/function/BiFunction;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;I",
            "Ljava/util/function/BiFunction<",
            "-TK;-TV;+TV;>;)TV;"
        }
    .end annotation

    .line 765
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->lock()V

    .line 767
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 781
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    return-object v1

    .line 772
    :cond_0
    :try_start_1
    invoke-interface {p3, p1, v0}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_1

    const/4 p3, 0x0

    .line 775
    invoke-direct {p0, p1, p2, v0, p3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->removeInternal(Ljava/lang/Object;ILjava/lang/Object;Z)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 781
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    return-object v1

    :cond_1
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    .line 778
    :try_start_2
    invoke-direct/range {v2 .. v7}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->putInternal(Ljava/lang/Object;ILjava/lang/Object;Ljava/util/function/Function;Z)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 781
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    return-object v5

    :catchall_0
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    .line 782
    throw p1
.end method

.method clear()V
    .locals 2

    .line 786
    iget v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->count:I

    if-eqz v0, :cond_0

    .line 787
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->lock()V

    .line 789
    :try_start_0
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->table:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    const/4 v1, 0x0

    .line 790
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 791
    iget v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->modCount:I

    .line 793
    new-instance v0, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->refQueue:Ljava/lang/ref/ReferenceQueue;

    const/4 v0, 0x0

    .line 795
    iput v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->count:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 797
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    .line 798
    throw v0

    :cond_0
    return-void
.end method

.method containsKey(Ljava/lang/Object;I)Z
    .locals 2

    .line 804
    iget v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->count:I

    if-eqz v0, :cond_1

    .line 805
    invoke-virtual {p0, p2}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->getFirst(I)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 807
    invoke-static {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1100(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)I

    move-result v1

    if-ne v1, p2, :cond_0

    invoke-virtual {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->key()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->keyEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 810
    :cond_0
    invoke-static {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method containsValue(Ljava/lang/Object;)Z
    .locals 6

    .line 818
    iget v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->count:I

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 819
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->table:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    .line 820
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_3

    .line 822
    aget-object v4, v0, v3

    :goto_1
    if-eqz v4, :cond_2

    .line 823
    invoke-static {v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1200(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_0

    .line 827
    invoke-virtual {p0, v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->readValueUnderLock(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Ljava/lang/Object;

    move-result-object v5

    goto :goto_2

    .line 829
    :cond_0
    invoke-virtual {v4, v5}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->dereferenceValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 831
    :goto_2
    invoke-static {p1, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 p1, 0x1

    return p1

    .line 822
    :cond_1
    invoke-static {v4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v4

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method get(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "I)TV;"
        }
    .end annotation

    .line 843
    iget v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->count:I

    if-eqz v0, :cond_2

    .line 844
    invoke-virtual {p0, p2}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->getFirst(I)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_2

    .line 846
    invoke-static {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1100(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)I

    move-result v1

    if-ne v1, p2, :cond_1

    invoke-virtual {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->key()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->keyEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 847
    invoke-static {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1200(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 849
    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->dereferenceValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 852
    :cond_0
    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->readValueUnderLock(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 854
    :cond_1
    invoke-static {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method getFirst(I)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry<",
            "TK;TV;>;"
        }
    .end annotation

    .line 864
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->table:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    .line 865
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    and-int/2addr p1, v1

    aget-object p1, v0, p1

    return-object p1
.end method

.method getValue(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;",
            "Ljava/util/function/Function<",
            "-TK;+TV;>;)TV;"
        }
    .end annotation

    if-eqz p2, :cond_0

    return-object p2

    .line 869
    :cond_0
    invoke-interface {p3, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method newHashEntry(Ljava/lang/Object;ILorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;Ljava/lang/Object;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;I",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry<",
            "TK;TV;>;TV;)",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry<",
            "TK;TV;>;"
        }
    .end annotation

    .line 877
    new-instance v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    iget-object v5, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->keyType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    iget-object v6, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->valueType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    iget-object v7, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->refQueue:Ljava/lang/ref/ReferenceQueue;

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v7}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;-><init>(Ljava/lang/Object;ILorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;Ljava/lang/Object;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Ljava/lang/ref/ReferenceQueue;)V

    return-object v0
.end method

.method put(Ljava/lang/Object;ILjava/lang/Object;Ljava/util/function/Function;Z)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;ITV;",
            "Ljava/util/function/Function<",
            "-TK;+TV;>;Z)TV;"
        }
    .end annotation

    .line 884
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->lock()V

    .line 886
    :try_start_0
    invoke-direct/range {p0 .. p5}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->putInternal(Ljava/lang/Object;ILjava/lang/Object;Ljava/util/function/Function;Z)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 888
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    return-object p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    .line 889
    throw p1
.end method

.method readValueUnderLock(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry<",
            "TK;TV;>;)TV;"
        }
    .end annotation

    .line 936
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->lock()V

    .line 938
    :try_start_0
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->removeStale()V

    .line 939
    invoke-virtual {p1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->value()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 941
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    .line 942
    throw p1
.end method

.method rehash()I
    .locals 13

    .line 946
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->table:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    .line 947
    array-length v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    const/4 v3, 0x0

    if-lt v1, v2, :cond_0

    return v3

    :cond_0
    shl-int/lit8 v2, v1, 0x1

    .line 958
    invoke-static {v2}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->newArray(I)[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v2

    .line 959
    array-length v4, v2

    int-to-float v4, v4

    iget v5, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->loadFactor:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    iput v4, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->threshold:I

    .line 960
    array-length v4, v2

    add-int/lit8 v4, v4, -0x1

    move v5, v3

    :goto_0
    if-ge v3, v1, :cond_6

    .line 965
    aget-object v6, v0, v3

    if-eqz v6, :cond_5

    .line 967
    invoke-static {v6}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v7

    .line 968
    invoke-static {v6}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1100(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)I

    move-result v8

    and-int/2addr v8, v4

    if-nez v7, :cond_1

    .line 971
    aput-object v6, v2, v8

    goto :goto_4

    :cond_1
    move-object v9, v6

    :goto_1
    if-eqz v7, :cond_3

    .line 977
    invoke-static {v7}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1100(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)I

    move-result v10

    and-int/2addr v10, v4

    if-eq v10, v8, :cond_2

    move-object v9, v7

    move v8, v10

    .line 976
    :cond_2
    invoke-static {v7}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v7

    goto :goto_1

    .line 983
    :cond_3
    aput-object v9, v2, v8

    :goto_2
    if-eq v6, v9, :cond_5

    .line 987
    invoke-virtual {v6}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->key()Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_4

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 992
    :cond_4
    invoke-static {v6}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1100(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)I

    move-result v8

    and-int/2addr v8, v4

    .line 993
    aget-object v10, v2, v8

    .line 994
    invoke-static {v6}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$1100(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)I

    move-result v11

    invoke-virtual {v6}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->value()Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {p0, v7, v11, v10, v12}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->newHashEntry(Ljava/lang/Object;ILorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;Ljava/lang/Object;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v7

    aput-object v7, v2, v8

    .line 985
    :goto_3
    invoke-static {v6}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    move-result-object v6

    goto :goto_2

    :cond_5
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 999
    :cond_6
    iput-object v2, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->table:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    return v5
.end method

.method remove(Ljava/lang/Object;ILjava/lang/Object;Z)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "I",
            "Ljava/lang/Object;",
            "Z)TV;"
        }
    .end annotation

    .line 1007
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->lock()V

    .line 1009
    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->removeInternal(Ljava/lang/Object;ILjava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1011
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    .line 1012
    throw p1
.end method

.method removeStale()V
    .locals 4

    .line 1058
    :goto_0
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->refQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    check-cast v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$KeyReference;

    if-eqz v0, :cond_0

    .line 1059
    invoke-interface {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$KeyReference;->keyRef()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$KeyReference;->keyHash()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v0, v2, v3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->remove(Ljava/lang/Object;ILjava/lang/Object;Z)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method replace(Ljava/lang/Object;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;ITV;)TV;"
        }
    .end annotation

    .line 1064
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->lock()V

    .line 1066
    :try_start_0
    invoke-direct {p0, p1, p2, p3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->replaceInternal(Ljava/lang/Object;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1068
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    .line 1069
    throw p1
.end method

.method replace(Ljava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;ITV;TV;)Z"
        }
    .end annotation

    .line 1073
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->lock()V

    .line 1075
    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->replaceInternal2(Ljava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1077
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    return p1

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->unlock()V

    .line 1078
    throw p1
.end method

.method setTable([Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry<",
            "TK;TV;>;)V"
        }
    .end annotation

    .line 1113
    array-length v0, p1

    int-to-float v0, v0

    iget v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->loadFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->threshold:I

    .line 1114
    iput-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->table:[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    .line 1115
    new-instance p1, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {p1}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Segment;->refQueue:Ljava/lang/ref/ReferenceQueue;

    return-void
.end method
