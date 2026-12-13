.class final Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;
.super Ljava/lang/Object;
.source "ConcurrentReferenceHashMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HashEntry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final hash:I

.field private final keyRef:Ljava/lang/Object;

.field private final next:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private volatile valueRef:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;ILorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;Ljava/lang/Object;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Ljava/lang/ref/ReferenceQueue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;I",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry<",
            "TK;TV;>;TV;",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;",
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 421
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 422
    iput p2, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->hash:I

    .line 423
    iput-object p3, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->next:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    .line 424
    invoke-virtual {p0, p1, p5, p7}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->newKeyReference(Ljava/lang/Object;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Ljava/lang/ref/ReferenceQueue;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->keyRef:Ljava/lang/Object;

    .line 425
    invoke-virtual {p0, p4, p6, p7}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->newValueReference(Ljava/lang/Object;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Ljava/lang/ref/ReferenceQueue;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->valueRef:Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$1100(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)I
    .locals 0

    .line 408
    iget p0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->hash:I

    return p0
.end method

.method static synthetic access$1200(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Ljava/lang/Object;
    .locals 0

    .line 408
    iget-object p0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->valueRef:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1300(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Ljava/lang/Object;
    .locals 0

    .line 408
    iget-object p0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->keyRef:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$700(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;
    .locals 0

    .line 408
    iget-object p0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->next:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    return-object p0
.end method

.method static newArray(I)[Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(I)[",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry<",
            "TK;TV;>;"
        }
    .end annotation

    .line 412
    new-array p0, p0, [Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;

    return-object p0
.end method


# virtual methods
.method dereferenceValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .line 430
    instance-of v0, p1, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$KeyReference;

    if-eqz v0, :cond_0

    .line 431
    check-cast p1, Ljava/lang/ref/Reference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method key()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    .line 438
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->keyRef:Ljava/lang/Object;

    instance-of v1, v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$KeyReference;

    if-eqz v1, :cond_0

    .line 439
    check-cast v0, Ljava/lang/ref/Reference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method newKeyReference(Ljava/lang/Object;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Ljava/lang/ref/ReferenceQueue;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;",
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 445
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;->WEAK:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    if-ne p2, v0, :cond_0

    .line 446
    new-instance p2, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$WeakKeyReference;

    iget v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->hash:I

    invoke-direct {p2, p1, v0, p3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$WeakKeyReference;-><init>(Ljava/lang/Object;ILjava/lang/ref/ReferenceQueue;)V

    return-object p2

    .line 448
    :cond_0
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;->SOFT:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    if-ne p2, v0, :cond_1

    .line 449
    new-instance p2, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$SoftKeyReference;

    iget v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->hash:I

    invoke-direct {p2, p1, v0, p3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$SoftKeyReference;-><init>(Ljava/lang/Object;ILjava/lang/ref/ReferenceQueue;)V

    return-object p2

    :cond_1
    return-object p1
.end method

.method newValueReference(Ljava/lang/Object;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Ljava/lang/ref/ReferenceQueue;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;",
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 456
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;->WEAK:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    if-ne p2, v0, :cond_0

    .line 457
    new-instance p2, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$WeakValueReference;

    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->keyRef:Ljava/lang/Object;

    iget v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->hash:I

    invoke-direct {p2, p1, v0, v1, p3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$WeakValueReference;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/ref/ReferenceQueue;)V

    return-object p2

    .line 459
    :cond_0
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;->SOFT:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    if-ne p2, v0, :cond_1

    .line 460
    new-instance p2, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$SoftValueReference;

    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->keyRef:Ljava/lang/Object;

    iget v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->hash:I

    invoke-direct {p2, p1, v0, v1, p3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$SoftValueReference;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/ref/ReferenceQueue;)V

    return-object p2

    :cond_1
    return-object p1
.end method

.method setValue(Ljava/lang/Object;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Ljava/lang/ref/ReferenceQueue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;",
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 467
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->newValueReference(Ljava/lang/Object;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Ljava/lang/ref/ReferenceQueue;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->valueRef:Ljava/lang/Object;

    return-void
.end method

.method value()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .line 471
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->valueRef:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$HashEntry;->dereferenceValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
