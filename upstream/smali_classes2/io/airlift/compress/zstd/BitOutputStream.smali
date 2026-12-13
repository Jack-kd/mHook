.class Lio/airlift/compress/zstd/BitOutputStream;
.super Ljava/lang/Object;
.source "BitOutputStream.java"


# static fields
.field private static final BIT_MASK:[J


# instance fields
.field private bitCount:I

.field private container:J

.field private currentAddress:J

.field private final outputAddress:J

.field private final outputBase:Ljava/lang/Object;

.field private final outputLimit:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x20

    .line 22
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lio/airlift/compress/zstd/BitOutputStream;->BIT_MASK:[J

    return-void

    :array_0
    .array-data 8
        0x0
        0x1
        0x3
        0x7
        0xf
        0x1f
        0x3f
        0x7f
        0xff
        0x1ff
        0x3ff
        0x7ff
        0xfff
        0x1fff
        0x3fff
        0x7fff
        0xffff
        0x1ffff
        0x3ffff
        0x7ffff
        0xfffff
        0x1fffff
        0x3fffff
        0x7fffff
        0xffffff
        0x1ffffff
        0x3ffffff
        0x7ffffff
        0xfffffff
        0x1fffffff
        0x3fffffff
        0x7fffffff
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/Object;JI)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "outputBase",
            "outputAddress",
            "outputSize"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    if-lt p4, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 40
    :goto_0
    const-string v1, "Output buffer too small"

    invoke-static {v0, v1}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    .line 42
    iput-object p1, p0, Lio/airlift/compress/zstd/BitOutputStream;->outputBase:Ljava/lang/Object;

    .line 43
    iput-wide p2, p0, Lio/airlift/compress/zstd/BitOutputStream;->outputAddress:J

    int-to-long v0, p4

    add-long/2addr v0, p2

    const-wide/16 v2, 0x8

    sub-long/2addr v0, v2

    .line 44
    iput-wide v0, p0, Lio/airlift/compress/zstd/BitOutputStream;->outputLimit:J

    .line 46
    iput-wide p2, p0, Lio/airlift/compress/zstd/BitOutputStream;->currentAddress:J

    return-void
.end method


# virtual methods
.method public addBits(II)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "value",
            "bits"
        }
    .end annotation

    .line 51
    iget-wide v0, p0, Lio/airlift/compress/zstd/BitOutputStream;->container:J

    int-to-long v2, p1

    sget-object p1, Lio/airlift/compress/zstd/BitOutputStream;->BIT_MASK:[J

    aget-wide v4, p1, p2

    and-long/2addr v2, v4

    iget p1, p0, Lio/airlift/compress/zstd/BitOutputStream;->bitCount:I

    shl-long/2addr v2, p1

    or-long/2addr v0, v2

    iput-wide v0, p0, Lio/airlift/compress/zstd/BitOutputStream;->container:J

    add-int/2addr p1, p2

    .line 52
    iput p1, p0, Lio/airlift/compress/zstd/BitOutputStream;->bitCount:I

    return-void
.end method

.method public addBitsFast(II)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "value",
            "bits"
        }
    .end annotation

    .line 60
    iget-wide v0, p0, Lio/airlift/compress/zstd/BitOutputStream;->container:J

    int-to-long v2, p1

    iget p1, p0, Lio/airlift/compress/zstd/BitOutputStream;->bitCount:I

    shl-long/2addr v2, p1

    or-long/2addr v0, v2

    iput-wide v0, p0, Lio/airlift/compress/zstd/BitOutputStream;->container:J

    add-int/2addr p1, p2

    .line 61
    iput p1, p0, Lio/airlift/compress/zstd/BitOutputStream;->bitCount:I

    return-void
.end method

.method public close()I
    .locals 7

    const/4 v0, 0x1

    .line 81
    invoke-virtual {p0, v0, v0}, Lio/airlift/compress/zstd/BitOutputStream;->addBitsFast(II)V

    .line 82
    invoke-virtual {p0}, Lio/airlift/compress/zstd/BitOutputStream;->flush()V

    .line 84
    iget-wide v1, p0, Lio/airlift/compress/zstd/BitOutputStream;->currentAddress:J

    iget-wide v3, p0, Lio/airlift/compress/zstd/BitOutputStream;->outputLimit:J

    cmp-long v3, v1, v3

    const/4 v4, 0x0

    if-ltz v3, :cond_0

    return v4

    .line 88
    :cond_0
    iget-wide v5, p0, Lio/airlift/compress/zstd/BitOutputStream;->outputAddress:J

    sub-long/2addr v1, v5

    iget v3, p0, Lio/airlift/compress/zstd/BitOutputStream;->bitCount:I

    if-lez v3, :cond_1

    goto :goto_0

    :cond_1
    move v0, v4

    :goto_0
    int-to-long v3, v0

    add-long/2addr v1, v3

    long-to-int v0, v1

    return v0
.end method

.method public flush()V
    .locals 7

    .line 66
    iget v0, p0, Lio/airlift/compress/zstd/BitOutputStream;->bitCount:I

    ushr-int/lit8 v0, v0, 0x3

    .line 68
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v2, p0, Lio/airlift/compress/zstd/BitOutputStream;->outputBase:Ljava/lang/Object;

    iget-wide v3, p0, Lio/airlift/compress/zstd/BitOutputStream;->currentAddress:J

    iget-wide v5, p0, Lio/airlift/compress/zstd/BitOutputStream;->container:J

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    .line 69
    iget-wide v1, p0, Lio/airlift/compress/zstd/BitOutputStream;->currentAddress:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lio/airlift/compress/zstd/BitOutputStream;->currentAddress:J

    .line 71
    iget-wide v3, p0, Lio/airlift/compress/zstd/BitOutputStream;->outputLimit:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    .line 72
    iput-wide v3, p0, Lio/airlift/compress/zstd/BitOutputStream;->currentAddress:J

    .line 75
    :cond_0
    iget v1, p0, Lio/airlift/compress/zstd/BitOutputStream;->bitCount:I

    and-int/lit8 v1, v1, 0x7

    iput v1, p0, Lio/airlift/compress/zstd/BitOutputStream;->bitCount:I

    .line 76
    iget-wide v1, p0, Lio/airlift/compress/zstd/BitOutputStream;->container:J

    mul-int/lit8 v0, v0, 0x8

    ushr-long v0, v1, v0

    iput-wide v0, p0, Lio/airlift/compress/zstd/BitOutputStream;->container:J

    return-void
.end method
