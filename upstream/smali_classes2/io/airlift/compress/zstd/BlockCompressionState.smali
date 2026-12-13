.class Lio/airlift/compress/zstd/BlockCompressionState;
.super Ljava/lang/Object;
.source "BlockCompressionState.java"


# instance fields
.field private final baseAddress:J

.field public final chainTable:[I

.field public final hashTable:[I

.field private windowBaseOffset:I


# direct methods
.method public constructor <init>(Lio/airlift/compress/zstd/CompressionParameters;J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "parameters",
            "baseAddress"
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-wide p2, p0, Lio/airlift/compress/zstd/BlockCompressionState;->baseAddress:J

    .line 31
    invoke-virtual {p1}, Lio/airlift/compress/zstd/CompressionParameters;->getHashLog()I

    move-result p2

    const/4 p3, 0x1

    shl-int p2, p3, p2

    new-array p2, p2, [I

    iput-object p2, p0, Lio/airlift/compress/zstd/BlockCompressionState;->hashTable:[I

    .line 32
    invoke-virtual {p1}, Lio/airlift/compress/zstd/CompressionParameters;->getChainLog()I

    move-result p1

    shl-int p1, p3, p1

    new-array p1, p1, [I

    iput-object p1, p0, Lio/airlift/compress/zstd/BlockCompressionState;->chainTable:[I

    return-void
.end method


# virtual methods
.method public enforceMaxDistance(JI)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "inputLimit",
            "maxDistance"
        }
    .end annotation

    .line 59
    iget-wide v0, p0, Lio/airlift/compress/zstd/BlockCompressionState;->baseAddress:J

    sub-long/2addr p1, v0

    long-to-int p1, p1

    sub-int/2addr p1, p3

    .line 62
    iget p2, p0, Lio/airlift/compress/zstd/BlockCompressionState;->windowBaseOffset:I

    if-ge p2, p1, :cond_0

    .line 63
    iput p1, p0, Lio/airlift/compress/zstd/BlockCompressionState;->windowBaseOffset:I

    :cond_0
    return-void
.end method

.method public getBaseAddress()J
    .locals 2

    .line 69
    iget-wide v0, p0, Lio/airlift/compress/zstd/BlockCompressionState;->baseAddress:J

    return-wide v0
.end method

.method public getWindowBaseOffset()I
    .locals 1

    .line 74
    iget v0, p0, Lio/airlift/compress/zstd/BlockCompressionState;->windowBaseOffset:I

    return v0
.end method

.method public reset()V
    .locals 2

    .line 53
    iget-object v0, p0, Lio/airlift/compress/zstd/BlockCompressionState;->hashTable:[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 54
    iget-object v0, p0, Lio/airlift/compress/zstd/BlockCompressionState;->chainTable:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    return-void
.end method

.method public slideWindow(I)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "slideWindowSize"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 37
    :goto_0
    iget-object v2, p0, Lio/airlift/compress/zstd/BlockCompressionState;->hashTable:[I

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 38
    aget v3, v2, v1

    sub-int/2addr v3, p1

    shr-int/lit8 v4, v3, 0x1f

    not-int v4, v4

    and-int/2addr v3, v4

    .line 41
    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 43
    :cond_0
    :goto_1
    iget-object v1, p0, Lio/airlift/compress/zstd/BlockCompressionState;->chainTable:[I

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 44
    aget v2, v1, v0

    sub-int/2addr v2, p1

    shr-int/lit8 v3, v2, 0x1f

    not-int v3, v3

    and-int/2addr v2, v3

    .line 47
    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method
