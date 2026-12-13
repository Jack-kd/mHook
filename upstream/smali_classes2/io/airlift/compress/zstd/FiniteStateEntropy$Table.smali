.class public final Lio/airlift/compress/zstd/FiniteStateEntropy$Table;
.super Ljava/lang/Object;
.source "FiniteStateEntropy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/zstd/FiniteStateEntropy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Table"
.end annotation


# instance fields
.field log2Size:I

.field final newState:[I

.field final numberOfBits:[B

.field final symbol:[B


# direct methods
.method public constructor <init>(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "log2Capacity"
        }
    .end annotation

    .line 531
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    shl-int p1, v0, p1

    .line 533
    new-array v0, p1, [I

    iput-object v0, p0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->newState:[I

    .line 534
    new-array v0, p1, [B

    iput-object v0, p0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->symbol:[B

    .line 535
    new-array p1, p1, [B

    iput-object p1, p0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->numberOfBits:[B

    return-void
.end method

.method public constructor <init>(I[I[B[B)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "log2Size",
            "newState",
            "symbol",
            "numberOfBits"
        }
    .end annotation

    .line 539
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    shl-int/2addr v0, p1

    .line 541
    array-length v1, p2

    if-ne v1, v0, :cond_0

    array-length v1, p3

    if-ne v1, v0, :cond_0

    array-length v1, p4

    if-ne v1, v0, :cond_0

    .line 545
    iput p1, p0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->log2Size:I

    .line 546
    iput-object p2, p0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->newState:[I

    .line 547
    iput-object p3, p0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->symbol:[B

    .line 548
    iput-object p4, p0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->numberOfBits:[B

    return-void

    .line 542
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Expected arrays to match provided size"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
