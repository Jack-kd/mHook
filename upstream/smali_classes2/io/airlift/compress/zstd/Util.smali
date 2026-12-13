.class final Lio/airlift/compress/zstd/Util;
.super Ljava/lang/Object;
.source "Util.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static badPositionIndex(IILjava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "index",
            "size",
            "desc"
        }
    .end annotation

    if-gez p0, :cond_0

    .line 79
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p2, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%s (%s) must not be negative"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    if-ltz p1, :cond_1

    .line 85
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p2, p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%s (%s) must not be greater than size (%s)"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 82
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "negative size: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static badPositionIndexes(III)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "start",
            "end",
            "size"
        }
    .end annotation

    if-ltz p0, :cond_3

    if-le p0, p2, :cond_0

    goto :goto_1

    :cond_0
    if-ltz p1, :cond_2

    if-le p1, p2, :cond_1

    goto :goto_0

    .line 73
    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "end index (%s) must not be less than start index (%s)"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 70
    :cond_2
    :goto_0
    const-string p0, "end index"

    invoke-static {p1, p2, p0}, Lio/airlift/compress/zstd/Util;->badPositionIndex(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 67
    :cond_3
    :goto_1
    const-string p1, "start index"

    invoke-static {p0, p2, p1}, Lio/airlift/compress/zstd/Util;->badPositionIndex(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static checkArgument(ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "condition",
            "reason"
        }
    .end annotation

    if-eqz p0, :cond_0

    return-void

    .line 52
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static checkPositionIndexes(III)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "start",
            "end",
            "size"
        }
    .end annotation

    if-ltz p0, :cond_0

    if-lt p1, p0, :cond_0

    if-gt p1, p2, :cond_0

    return-void

    .line 60
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-static {p0, p1, p2}, Lio/airlift/compress/zstd/Util;->badPositionIndexes(III)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static checkState(ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "condition",
            "reason"
        }
    .end annotation

    if-eqz p0, :cond_0

    return-void

    .line 92
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static cycleLog(ILio/airlift/compress/zstd/CompressionParameters$Strategy;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "hashLog",
            "strategy"
        }
    .end annotation

    .line 104
    sget-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTLAZY2:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    if-eq p1, v0, :cond_1

    sget-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTOPT:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    if-eq p1, v0, :cond_1

    sget-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    return p0

    :cond_1
    :goto_0
    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method public static fail(JLjava/lang/String;)Lio/airlift/compress/MalformedInputException;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "offset",
            "reason"
        }
    .end annotation

    .line 98
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    invoke-direct {v0, p0, p1, p2}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw v0
.end method

.method public static get24BitLittleEndian(Ljava/lang/Object;J)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "inputBase",
            "inputAddress"
        }
    .end annotation

    .line 112
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, p0, p1, p2}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v2, 0x2

    add-long/2addr p1, v2

    .line 113
    invoke-virtual {v1, p0, p1, p2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method public static highestBit(I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 29
    invoke-static {p0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result p0

    rsub-int/lit8 p0, p0, 0x1f

    return p0
.end method

.method public static isPowerOf2(I)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    add-int/lit8 v0, p0, -0x1

    and-int/2addr p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static mask(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bits"
        }
    .end annotation

    const/4 v0, 0x1

    shl-int p0, v0, p0

    sub-int/2addr p0, v0

    return p0
.end method

.method public static minTableLog(II)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "inputSize",
            "maxSymbolValue"
        }
    .end annotation

    const/4 v0, 0x1

    if-le p0, v0, :cond_0

    sub-int/2addr p0, v0

    .line 129
    invoke-static {p0}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result p0

    add-int/2addr p0, v0

    .line 130
    invoke-static {p1}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x2

    .line 131
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    .line 126
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Not supported. RLE should be used instead"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static put24BitLittleEndian(Ljava/lang/Object;JI)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "outputBase",
            "outputAddress",
            "value"
        }
    .end annotation

    .line 118
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-short v1, p3

    invoke-virtual {v0, p0, p1, p2, v1}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    .line 119
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v1, 0x2

    add-long/2addr p1, v1

    ushr-int/lit8 p3, p3, 0x10

    int-to-byte p3, p3

    invoke-virtual {v0, p0, p1, p2, p3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-void
.end method

.method public static verify(ZJLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "condition",
            "offset",
            "reason"
        }
    .end annotation

    if-eqz p0, :cond_0

    return-void

    .line 45
    :cond_0
    new-instance p0, Lio/airlift/compress/MalformedInputException;

    invoke-direct {p0, p1, p2, p3}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw p0
.end method
