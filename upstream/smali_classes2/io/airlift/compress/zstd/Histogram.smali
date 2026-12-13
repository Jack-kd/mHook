.class Lio/airlift/compress/zstd/Histogram;
.super Ljava/lang/Object;
.source "Histogram.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static count(Ljava/lang/Object;JI[I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "inputBase",
            "inputAddress",
            "inputSize",
            "counts"
        }
    .end annotation

    const/4 v0, 0x0

    .line 32
    invoke-static {p4, v0}, Ljava/util/Arrays;->fill([II)V

    :goto_0
    if-ge v0, p3, :cond_0

    .line 35
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, p0, p1, p2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    const-wide/16 v2, 0x1

    add-long/2addr p1, v2

    .line 37
    aget v2, p4, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, p4, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static count([BI[I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "input",
            "length",
            "counts"
        }
    .end annotation

    .line 63
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v0, v0

    invoke-static {p0, v0, v1, p1, p2}, Lio/airlift/compress/zstd/Histogram;->count(Ljava/lang/Object;JI[I)V

    return-void
.end method

.method public static findLargestCount([II)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "counts",
            "maxSymbol"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-gt v0, p1, :cond_1

    .line 45
    aget v2, p0, v0

    if-le v2, v1, :cond_0

    move v1, v2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static findMaxSymbol([II)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "counts",
            "maxSymbol"
        }
    .end annotation

    .line 55
    :goto_0
    aget v0, p0, p1

    if-nez v0, :cond_0

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    return p1
.end method
