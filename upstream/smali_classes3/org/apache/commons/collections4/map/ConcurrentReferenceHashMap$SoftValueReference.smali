.class final Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$SoftValueReference;
.super Ljava/lang/ref/SoftReference;
.source "ConcurrentReferenceHashMap.java"

# interfaces
.implements Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$KeyReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SoftValueReference"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/ref/SoftReference<",
        "TV;>;",
        "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$KeyReference;"
    }
.end annotation


# instance fields
.field private final hash:I

.field private final keyRef:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/ref/ReferenceQueue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;",
            "Ljava/lang/Object;",
            "I",
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 1199
    invoke-direct {p0, p1, p4}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    .line 1200
    iput-object p2, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$SoftValueReference;->keyRef:Ljava/lang/Object;

    .line 1201
    iput p3, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$SoftValueReference;->hash:I

    return-void
.end method


# virtual methods
.method public keyHash()I
    .locals 1

    .line 1206
    iget v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$SoftValueReference;->hash:I

    return v0
.end method

.method public keyRef()Ljava/lang/Object;
    .locals 1

    .line 1211
    iget-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$SoftValueReference;->keyRef:Ljava/lang/Object;

    return-object v0
.end method
