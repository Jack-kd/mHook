.class Lorg/apache/commons/collections4/map/AbstractReferenceMap$SoftRef;
.super Ljava/lang/ref/SoftReference;
.source "AbstractReferenceMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/map/AbstractReferenceMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SoftRef"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/ref/SoftReference<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final hash:I


# direct methods
.method constructor <init>(ILjava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;",
            "Ljava/lang/ref/ReferenceQueue<",
            "-TT;>;)V"
        }
    .end annotation

    .line 593
    invoke-direct {p0, p2, p3}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    .line 594
    iput p1, p0, Lorg/apache/commons/collections4/map/AbstractReferenceMap$SoftRef;->hash:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 605
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 608
    :cond_2
    check-cast p1, Lorg/apache/commons/collections4/map/AbstractReferenceMap$SoftRef;

    .line 609
    iget v2, p0, Lorg/apache/commons/collections4/map/AbstractReferenceMap$SoftRef;->hash:I

    iget p1, p1, Lorg/apache/commons/collections4/map/AbstractReferenceMap$SoftRef;->hash:I

    if-ne v2, p1, :cond_3

    return v0

    :cond_3
    return v1
.end method

.method public hashCode()I
    .locals 1

    .line 614
    iget v0, p0, Lorg/apache/commons/collections4/map/AbstractReferenceMap$SoftRef;->hash:I

    return v0
.end method
