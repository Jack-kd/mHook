.class Lorg/apache/commons/collections4/bloomfilter/IndexFilter$ArrayTracker;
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
    name = "ArrayTracker"
.end annotation


# instance fields
.field private populated:I

.field private final seen:[I


# direct methods
.method constructor <init>(Lorg/apache/commons/collections4/bloomfilter/Shape;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-virtual {p1}, Lorg/apache/commons/collections4/bloomfilter/Shape;->getNumberOfHashFunctions()I

    move-result p1

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/IndexFilter$ArrayTracker;->seen:[I

    return-void
.end method


# virtual methods
.method public test(I)Z
    .locals 3

    if-ltz p1, :cond_2

    const/4 v0, 0x0

    move v1, v0

    .line 54
    :goto_0
    iget v2, p0, Lorg/apache/commons/collections4/bloomfilter/IndexFilter$ArrayTracker;->populated:I

    if-ge v1, v2, :cond_1

    .line 55
    iget-object v2, p0, Lorg/apache/commons/collections4/bloomfilter/IndexFilter$ArrayTracker;->seen:[I

    aget v2, v2, v1

    if-ne v2, p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 59
    :cond_1
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/IndexFilter$ArrayTracker;->seen:[I

    add-int/lit8 v1, v2, 0x1

    iput v1, p0, Lorg/apache/commons/collections4/bloomfilter/IndexFilter$ArrayTracker;->populated:I

    aput p1, v0, v2

    const/4 p1, 0x1

    return p1

    .line 52
    :cond_2
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "number may not be less than zero. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
