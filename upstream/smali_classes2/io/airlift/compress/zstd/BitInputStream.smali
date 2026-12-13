.class Lio/airlift/compress/zstd/BitInputStream;
.super Ljava/lang/Object;
.source "BitInputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/airlift/compress/zstd/BitInputStream$Loader;,
        Lio/airlift/compress/zstd/BitInputStream$Initializer;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isEndOfStream(JJI)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "startAddress",
            "currentAddress",
            "bitsConsumed"
        }
    .end annotation

    cmp-long p0, p0, p2

    if-nez p0, :cond_0

    const/16 p0, 0x40

    if-ne p4, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static peekBits(IJI)J
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "bitsConsumed",
            "bitContainer",
            "numberOfBits"
        }
    .end annotation

    shl-long p0, p1, p0

    const/4 p2, 0x1

    ushr-long/2addr p0, p2

    rsub-int/lit8 p2, p3, 0x3f

    ushr-long/2addr p0, p2

    return-wide p0
.end method

.method public static peekBitsFast(IJI)J
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "bitsConsumed",
            "bitContainer",
            "numberOfBits"
        }
    .end annotation

    shl-long p0, p1, p0

    rsub-int/lit8 p2, p3, 0x40

    ushr-long/2addr p0, p2

    return-wide p0
.end method

.method static readTail(Ljava/lang/Object;JI)J
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "inputBase",
            "inputAddress",
            "inputSize"
        }
    .end annotation

    .line 41
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, p0, p1, p2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    packed-switch p3, :pswitch_data_0

    return-wide v0

    .line 45
    :pswitch_0
    sget-object p3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v4, 0x6

    add-long/2addr v4, p1

    invoke-virtual {p3, p0, v4, v5}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p3

    int-to-long v4, p3

    and-long/2addr v4, v2

    const/16 p3, 0x30

    shl-long/2addr v4, p3

    or-long/2addr v0, v4

    .line 47
    :pswitch_1
    sget-object p3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v4, 0x5

    add-long/2addr v4, p1

    invoke-virtual {p3, p0, v4, v5}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p3

    int-to-long v4, p3

    and-long/2addr v4, v2

    const/16 p3, 0x28

    shl-long/2addr v4, p3

    or-long/2addr v0, v4

    .line 49
    :pswitch_2
    sget-object p3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v4, 0x4

    add-long/2addr v4, p1

    invoke-virtual {p3, p0, v4, v5}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p3

    int-to-long v4, p3

    and-long/2addr v4, v2

    const/16 p3, 0x20

    shl-long/2addr v4, p3

    or-long/2addr v0, v4

    .line 51
    :pswitch_3
    sget-object p3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v4, 0x3

    add-long/2addr v4, p1

    invoke-virtual {p3, p0, v4, v5}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p3

    int-to-long v4, p3

    and-long/2addr v4, v2

    const/16 p3, 0x18

    shl-long/2addr v4, p3

    or-long/2addr v0, v4

    .line 53
    :pswitch_4
    sget-object p3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v4, 0x2

    add-long/2addr v4, p1

    invoke-virtual {p3, p0, v4, v5}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p3

    int-to-long v4, p3

    and-long/2addr v4, v2

    const/16 p3, 0x10

    shl-long/2addr v4, p3

    or-long/2addr v0, v4

    .line 55
    :pswitch_5
    sget-object p3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v4, 0x1

    add-long/2addr p1, v4

    invoke-virtual {p3, p0, p1, p2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p0

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 p2, 0x8

    shl-long/2addr p0, p2

    or-long/2addr p0, v0

    return-wide p0

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
