.class Lio/airlift/compress/zstd/FseCompressionTable;
.super Ljava/lang/Object;
.source "FseCompressionTable.java"


# instance fields
.field private final deltaFindState:[I

.field private final deltaNumberOfBits:[I

.field private log2Size:I

.field private final nextState:[S


# direct methods
.method public constructor <init>(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "maxTableLog",
            "maxSymbol"
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    shl-int p1, v0, p1

    .line 28
    new-array p1, p1, [S

    iput-object p1, p0, Lio/airlift/compress/zstd/FseCompressionTable;->nextState:[S

    add-int/2addr p2, v0

    .line 29
    new-array p1, p2, [I

    iput-object p1, p0, Lio/airlift/compress/zstd/FseCompressionTable;->deltaNumberOfBits:[I

    .line 30
    new-array p1, p2, [I

    iput-object p1, p0, Lio/airlift/compress/zstd/FseCompressionTable;->deltaFindState:[I

    return-void
.end method

.method private static calculateStep(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "tableSize"
        }
    .end annotation

    ushr-int/lit8 v0, p0, 0x1

    ushr-int/lit8 p0, p0, 0x3

    add-int/2addr v0, p0

    add-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public static newInstance([SII)Lio/airlift/compress/zstd/FseCompressionTable;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "normalizedCounts",
            "maxSymbol",
            "tableLog"
        }
    .end annotation

    .line 35
    new-instance v0, Lio/airlift/compress/zstd/FseCompressionTable;

    invoke-direct {v0, p2, p1}, Lio/airlift/compress/zstd/FseCompressionTable;-><init>(II)V

    .line 36
    invoke-virtual {v0, p0, p1, p2}, Lio/airlift/compress/zstd/FseCompressionTable;->initialize([SII)V

    return-object v0
.end method

.method public static spreadSymbols([SIII[B)I
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "normalizedCounters",
            "maxSymbolValue",
            "tableSize",
            "highThreshold",
            "symbols"
        }
    .end annotation

    add-int/lit8 v0, p2, -0x1

    .line 144
    invoke-static {p2}, Lio/airlift/compress/zstd/FseCompressionTable;->calculateStep(I)I

    move-result p2

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-gt v2, p1, :cond_2

    move v4, v1

    .line 148
    :goto_1
    aget-short v5, p0, v2

    if-ge v4, v5, :cond_1

    .line 149
    aput-byte v2, p4, v3

    :cond_0
    add-int/2addr v3, p2

    and-int/2addr v3, v0

    if-gt v3, p3, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    int-to-byte v2, v2

    goto :goto_0

    :cond_2
    return v3
.end method


# virtual methods
.method public begin(B)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "symbol"
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lio/airlift/compress/zstd/FseCompressionTable;->deltaNumberOfBits:[I

    aget v0, v0, p1

    const v1, 0x8000

    add-int/2addr v1, v0

    ushr-int/lit8 v1, v1, 0x10

    shl-int/lit8 v2, v1, 0x10

    sub-int/2addr v2, v0

    ushr-int v0, v2, v1

    .line 120
    iget-object v1, p0, Lio/airlift/compress/zstd/FseCompressionTable;->nextState:[S

    iget-object v2, p0, Lio/airlift/compress/zstd/FseCompressionTable;->deltaFindState:[I

    aget p1, v2, p1

    add-int/2addr v0, p1

    aget-short p1, v1, v0

    return p1
.end method

.method public encode(Lio/airlift/compress/zstd/BitOutputStream;II)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "stream",
            "state",
            "symbol"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lio/airlift/compress/zstd/FseCompressionTable;->deltaNumberOfBits:[I

    aget v0, v0, p3

    add-int/2addr v0, p2

    ushr-int/lit8 v0, v0, 0x10

    .line 126
    invoke-virtual {p1, p2, v0}, Lio/airlift/compress/zstd/BitOutputStream;->addBits(II)V

    .line 127
    iget-object p1, p0, Lio/airlift/compress/zstd/FseCompressionTable;->nextState:[S

    ushr-int/2addr p2, v0

    iget-object v0, p0, Lio/airlift/compress/zstd/FseCompressionTable;->deltaFindState:[I

    aget p3, v0, p3

    add-int/2addr p2, p3

    aget-short p1, p1, p2

    return p1
.end method

.method public finish(Lio/airlift/compress/zstd/BitOutputStream;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "stream",
            "state"
        }
    .end annotation

    .line 132
    iget v0, p0, Lio/airlift/compress/zstd/FseCompressionTable;->log2Size:I

    invoke-virtual {p1, p2, v0}, Lio/airlift/compress/zstd/BitOutputStream;->addBits(II)V

    .line 133
    invoke-virtual {p1}, Lio/airlift/compress/zstd/BitOutputStream;->flush()V

    return-void
.end method

.method public initialize([SII)V
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "normalizedCounts",
            "maxSymbol",
            "tableLog"
        }
    .end annotation

    const/4 v0, 0x1

    shl-int v1, v0, p3

    .line 56
    new-array v2, v1, [B

    add-int/lit8 v3, v1, -0x1

    .line 60
    iput p3, p0, Lio/airlift/compress/zstd/FseCompressionTable;->log2Size:I

    const/16 v4, 0x101

    .line 66
    new-array v4, v4, [I

    const/4 v5, 0x0

    .line 67
    aput v5, v4, v5

    move v6, v0

    :goto_0
    add-int/lit8 v7, p2, 0x1

    const/4 v8, -0x1

    if-gt v6, v7, :cond_1

    add-int/lit8 v7, v6, -0x1

    .line 69
    aget-short v9, p1, v7

    if-ne v9, v8, :cond_0

    .line 70
    aget v8, v4, v7

    add-int/2addr v8, v0

    aput v8, v4, v6

    add-int/lit8 v8, v3, -0x1

    int-to-byte v7, v7

    .line 71
    aput-byte v7, v2, v3

    move v3, v8

    goto :goto_1

    .line 74
    :cond_0
    aget v7, v4, v7

    add-int/2addr v7, v9

    aput v7, v4, v6

    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v6, v1, 0x1

    .line 77
    aput v6, v4, v7

    .line 80
    invoke-static {p1, p2, v1, v3, v2}, Lio/airlift/compress/zstd/FseCompressionTable;->spreadSymbols([SIII[B)I

    move-result v3

    if-nez v3, :cond_6

    move v3, v5

    :goto_2
    if-ge v3, v1, :cond_2

    .line 88
    aget-byte v6, v2, v3

    .line 89
    iget-object v7, p0, Lio/airlift/compress/zstd/FseCompressionTable;->nextState:[S

    aget v9, v4, v6

    add-int/lit8 v10, v9, 0x1

    aput v10, v4, v6

    add-int v6, v1, v3

    int-to-short v6, v6

    aput-short v6, v7, v9

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    move v2, v5

    :goto_3
    if-gt v5, p2, :cond_5

    .line 95
    aget-short v3, p1, v5

    if-eq v3, v8, :cond_4

    if-eqz v3, :cond_3

    if-eq v3, v0, :cond_4

    add-int/lit8 v3, v3, -0x1

    .line 106
    invoke-static {v3}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result v3

    sub-int v3, p3, v3

    .line 107
    aget-short v4, p1, v5

    shl-int v6, v4, v3

    .line 108
    iget-object v7, p0, Lio/airlift/compress/zstd/FseCompressionTable;->deltaNumberOfBits:[I

    shl-int/lit8 v3, v3, 0x10

    sub-int/2addr v3, v6

    aput v3, v7, v5

    .line 109
    iget-object v3, p0, Lio/airlift/compress/zstd/FseCompressionTable;->deltaFindState:[I

    sub-int v6, v2, v4

    aput v6, v3, v5

    add-int/2addr v2, v4

    goto :goto_4

    .line 97
    :cond_3
    iget-object v3, p0, Lio/airlift/compress/zstd/FseCompressionTable;->deltaNumberOfBits:[I

    add-int/lit8 v4, p3, 0x1

    shl-int/lit8 v4, v4, 0x10

    sub-int/2addr v4, v1

    aput v4, v3, v5

    goto :goto_4

    .line 101
    :cond_4
    iget-object v3, p0, Lio/airlift/compress/zstd/FseCompressionTable;->deltaNumberOfBits:[I

    shl-int/lit8 v4, p3, 0x10

    sub-int/2addr v4, v1

    aput v4, v3, v5

    .line 102
    iget-object v3, p0, Lio/airlift/compress/zstd/FseCompressionTable;->deltaFindState:[I

    add-int/lit8 v4, v2, -0x1

    aput v4, v3, v5

    add-int/lit8 v2, v2, 0x1

    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_5
    return-void

    .line 83
    :cond_6
    new-instance p1, Ljava/lang/AssertionError;

    const-string p2, "Spread symbols failed"

    invoke-direct {p1, p2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method

.method public initializeRleTable(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "symbol"
        }
    .end annotation

    const/4 v0, 0x0

    .line 43
    iput v0, p0, Lio/airlift/compress/zstd/FseCompressionTable;->log2Size:I

    .line 45
    iget-object v1, p0, Lio/airlift/compress/zstd/FseCompressionTable;->nextState:[S

    aput-short v0, v1, v0

    const/4 v2, 0x1

    .line 46
    aput-short v0, v1, v2

    .line 48
    iget-object v1, p0, Lio/airlift/compress/zstd/FseCompressionTable;->deltaFindState:[I

    aput v0, v1, p1

    .line 49
    iget-object v1, p0, Lio/airlift/compress/zstd/FseCompressionTable;->deltaNumberOfBits:[I

    aput v0, v1, p1

    return-void
.end method
