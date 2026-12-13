.class Lorg/apache/commons/collections4/bloomfilter/IndexFilter$BitMapTracker;
.super Ljava/lang/Object;
.source "IndexFilter.java"

# interfaces
.implements Ljava/util/function/IntPredicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/bloomfilter/IndexFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "BitMapTracker"
.end annotation


# instance fields
.field private final bits:[J


# direct methods
.method constructor <init>(Lorg/apache/commons/collections4/bloomfilter/Shape;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    invoke-static {p1}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->newBitMap(Lorg/apache/commons/collections4/bloomfilter/Shape;)[J

    move-result-object p1

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/IndexFilter$BitMapTracker;->bits:[J

    return-void
.end method


# virtual methods
.method public test(I)Z
    .locals 2

    .line 81
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/IndexFilter$BitMapTracker;->bits:[J

    invoke-static {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->contains([JI)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 82
    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/IndexFilter$BitMapTracker;->bits:[J

    invoke-static {v1, p1}, Lorg/apache/commons/collections4/bloomfilter/BitMaps;->set([JI)V

    return v0
.end method
