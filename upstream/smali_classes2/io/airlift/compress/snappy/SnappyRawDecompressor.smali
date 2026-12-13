.class public final Lio/airlift/compress/snappy/SnappyRawDecompressor;
.super Ljava/lang/Object;
.source "SnappyRawDecompressor.java"


# static fields
.field private static final DEC_32_TABLE:[I

.field private static final DEC_64_TABLE:[I

.field private static final opLookupTable:[S

.field private static final wordmask:[I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v0, 0x8

    .line 25
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lio/airlift/compress/snappy/SnappyRawDecompressor;->DEC_32_TABLE:[I

    .line 26
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lio/airlift/compress/snappy/SnappyRawDecompressor;->DEC_64_TABLE:[I

    const v0, 0xffff

    const v1, 0xffffff

    const/4 v2, 0x0

    const/16 v3, 0xff

    const/4 v4, -0x1

    .line 223
    filled-new-array {v2, v3, v0, v1, v4}, [I

    move-result-object v0

    sput-object v0, Lio/airlift/compress/snappy/SnappyRawDecompressor;->wordmask:[I

    const/16 v0, 0x100

    .line 238
    new-array v0, v0, [S

    fill-array-data v0, :array_2

    sput-object v0, Lio/airlift/compress/snappy/SnappyRawDecompressor;->opLookupTable:[S

    return-void

    :array_0
    .array-data 4
        0x4
        0x1
        0x2
        0x1
        0x4
        0x4
        0x4
        0x4
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x0
        -0x1
        0x0
        0x1
        0x2
        0x3
    .end array-data

    :array_2
    .array-data 2
        0x1s
        0x804s
        0x1001s
        0x2001s
        0x2s
        0x805s
        0x1002s
        0x2002s
        0x3s
        0x806s
        0x1003s
        0x2003s
        0x4s
        0x807s
        0x1004s
        0x2004s
        0x5s
        0x808s
        0x1005s
        0x2005s
        0x6s
        0x809s
        0x1006s
        0x2006s
        0x7s
        0x80as
        0x1007s
        0x2007s
        0x8s
        0x80bs
        0x1008s
        0x2008s
        0x9s
        0x904s
        0x1009s
        0x2009s
        0xas
        0x905s
        0x100as
        0x200as
        0xbs
        0x906s
        0x100bs
        0x200bs
        0xcs
        0x907s
        0x100cs
        0x200cs
        0xds
        0x908s
        0x100ds
        0x200ds
        0xes
        0x909s
        0x100es
        0x200es
        0xfs
        0x90as
        0x100fs
        0x200fs
        0x10s
        0x90bs
        0x1010s
        0x2010s
        0x11s
        0xa04s
        0x1011s
        0x2011s
        0x12s
        0xa05s
        0x1012s
        0x2012s
        0x13s
        0xa06s
        0x1013s
        0x2013s
        0x14s
        0xa07s
        0x1014s
        0x2014s
        0x15s
        0xa08s
        0x1015s
        0x2015s
        0x16s
        0xa09s
        0x1016s
        0x2016s
        0x17s
        0xa0as
        0x1017s
        0x2017s
        0x18s
        0xa0bs
        0x1018s
        0x2018s
        0x19s
        0xb04s
        0x1019s
        0x2019s
        0x1as
        0xb05s
        0x101as
        0x201as
        0x1bs
        0xb06s
        0x101bs
        0x201bs
        0x1cs
        0xb07s
        0x101cs
        0x201cs
        0x1ds
        0xb08s
        0x101ds
        0x201ds
        0x1es
        0xb09s
        0x101es
        0x201es
        0x1fs
        0xb0as
        0x101fs
        0x201fs
        0x20s
        0xb0bs
        0x1020s
        0x2020s
        0x21s
        0xc04s
        0x1021s
        0x2021s
        0x22s
        0xc05s
        0x1022s
        0x2022s
        0x23s
        0xc06s
        0x1023s
        0x2023s
        0x24s
        0xc07s
        0x1024s
        0x2024s
        0x25s
        0xc08s
        0x1025s
        0x2025s
        0x26s
        0xc09s
        0x1026s
        0x2026s
        0x27s
        0xc0as
        0x1027s
        0x2027s
        0x28s
        0xc0bs
        0x1028s
        0x2028s
        0x29s
        0xd04s
        0x1029s
        0x2029s
        0x2as
        0xd05s
        0x102as
        0x202as
        0x2bs
        0xd06s
        0x102bs
        0x202bs
        0x2cs
        0xd07s
        0x102cs
        0x202cs
        0x2ds
        0xd08s
        0x102ds
        0x202ds
        0x2es
        0xd09s
        0x102es
        0x202es
        0x2fs
        0xd0as
        0x102fs
        0x202fs
        0x30s
        0xd0bs
        0x1030s
        0x2030s
        0x31s
        0xe04s
        0x1031s
        0x2031s
        0x32s
        0xe05s
        0x1032s
        0x2032s
        0x33s
        0xe06s
        0x1033s
        0x2033s
        0x34s
        0xe07s
        0x1034s
        0x2034s
        0x35s
        0xe08s
        0x1035s
        0x2035s
        0x36s
        0xe09s
        0x1036s
        0x2036s
        0x37s
        0xe0as
        0x1037s
        0x2037s
        0x38s
        0xe0bs
        0x1038s
        0x2038s
        0x39s
        0xf04s
        0x1039s
        0x2039s
        0x3as
        0xf05s
        0x103as
        0x203as
        0x3bs
        0xf06s
        0x103bs
        0x203bs
        0x3cs
        0xf07s
        0x103cs
        0x203cs
        0x801s
        0xf08s
        0x103ds
        0x203ds
        0x1001s
        0xf09s
        0x103es
        0x203es
        0x1801s
        0xf0as
        0x103fs
        0x203fs
        0x2001s
        0xf0bs
        0x1040s
        0x2040s
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decompress(Ljava/lang/Object;JJLjava/lang/Object;JJ)I
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "inputBase",
            "inputAddress",
            "inputLimit",
            "outputBase",
            "outputAddress",
            "outputLimit"
        }
    .end annotation

    .line 45
    invoke-static/range {p0 .. p4}, Lio/airlift/compress/snappy/SnappyRawDecompressor;->readUncompressedLength(Ljava/lang/Object;JJ)[I

    move-result-object v0

    const/4 v1, 0x0

    .line 46
    aget v2, v0, v1

    const/4 v3, 0x1

    .line 47
    aget v0, v0, v3

    int-to-long v4, v0

    add-long v7, p1, v4

    int-to-long v4, v2

    sub-long v9, p8, p6

    cmp-long v0, v4, v9

    if-gtz v0, :cond_0

    move v1, v3

    .line 50
    :cond_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 49
    const-string v3, "Uncompressed length %s must be less than %s"

    invoke-static {v1, v3, v0}, Lio/airlift/compress/snappy/SnappyInternalUtils;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    move-object/from16 v6, p0

    move-wide/from16 v9, p3

    move-object/from16 v11, p5

    move-wide/from16 v12, p6

    move-wide/from16 v14, p8

    .line 53
    invoke-static/range {v6 .. v15}, Lio/airlift/compress/snappy/SnappyRawDecompressor;->uncompressAll(Ljava/lang/Object;JJLjava/lang/Object;JJ)I

    move-result v0

    if-ne v2, v0, :cond_1

    return v2

    .line 62
    :cond_1
    new-instance v1, Lio/airlift/compress/MalformedInputException;

    .line 63
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 64
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 62
    const-string v2, "Recorded length is %s bytes but actual length after decompression is %s bytes "

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-wide/16 v2, 0x0

    invoke-direct {v1, v2, v3, v0}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw v1
.end method

.method public static getUncompressedLength(Ljava/lang/Object;JJ)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "compressed",
            "compressedAddress",
            "compressedLimit"
        }
    .end annotation

    .line 32
    invoke-static {p0, p1, p2, p3, p4}, Lio/airlift/compress/snappy/SnappyRawDecompressor;->readUncompressedLength(Ljava/lang/Object;JJ)[I

    move-result-object p0

    const/4 p1, 0x0

    aget p0, p0, p1

    return p0
.end method

.method private static getUnsignedByteSafe(Ljava/lang/Object;JJ)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "base",
            "address",
            "limit"
        }
    .end annotation

    cmp-long v0, p1, p3

    if-gez v0, :cond_0

    .line 320
    sget-object p3, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p3, p0, p1, p2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    return p0

    .line 318
    :cond_0
    new-instance p0, Lio/airlift/compress/MalformedInputException;

    sub-long/2addr p3, p1

    const-string p1, "Input is truncated"

    invoke-direct {p0, p3, p4, p1}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw p0
.end method

.method static readUncompressedLength(Ljava/lang/Object;JJ)[I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "compressed",
            "compressedAddress",
            "compressedLimit"
        }
    .end annotation

    const/4 v0, 0x0

    int-to-long v0, v0

    add-long/2addr v0, p1

    .line 282
    invoke-static {p0, v0, v1, p3, p4}, Lio/airlift/compress/snappy/SnappyRawDecompressor;->getUnsignedByteSafe(Ljava/lang/Object;JJ)I

    move-result v0

    and-int/lit8 v1, v0, 0x7f

    and-int/lit16 v0, v0, 0x80

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    int-to-long v2, v2

    add-long/2addr v2, p1

    .line 286
    invoke-static {p0, v2, v3, p3, p4}, Lio/airlift/compress/snappy/SnappyRawDecompressor;->getUnsignedByteSafe(Ljava/lang/Object;JJ)I

    move-result v0

    and-int/lit8 v2, v0, 0x7f

    shl-int/lit8 v2, v2, 0x7

    or-int/2addr v1, v2

    and-int/lit16 v0, v0, 0x80

    const/4 v2, 0x2

    if-eqz v0, :cond_1

    int-to-long v2, v2

    add-long/2addr v2, p1

    .line 290
    invoke-static {p0, v2, v3, p3, p4}, Lio/airlift/compress/snappy/SnappyRawDecompressor;->getUnsignedByteSafe(Ljava/lang/Object;JJ)I

    move-result v0

    and-int/lit8 v2, v0, 0x7f

    shl-int/lit8 v2, v2, 0xe

    or-int/2addr v1, v2

    and-int/lit16 v0, v0, 0x80

    const/4 v2, 0x3

    if-eqz v0, :cond_1

    int-to-long v2, v2

    add-long/2addr v2, p1

    .line 294
    invoke-static {p0, v2, v3, p3, p4}, Lio/airlift/compress/snappy/SnappyRawDecompressor;->getUnsignedByteSafe(Ljava/lang/Object;JJ)I

    move-result v0

    and-int/lit8 v2, v0, 0x7f

    shl-int/lit8 v2, v2, 0x15

    or-int/2addr v1, v2

    and-int/lit16 v0, v0, 0x80

    const/4 v2, 0x4

    if-eqz v0, :cond_1

    int-to-long v2, v2

    add-long/2addr v2, p1

    .line 298
    invoke-static {p0, v2, v3, p3, p4}, Lio/airlift/compress/snappy/SnappyRawDecompressor;->getUnsignedByteSafe(Ljava/lang/Object;JJ)I

    move-result p0

    and-int/lit8 p3, p0, 0x7f

    shl-int/lit8 p3, p3, 0x1c

    or-int/2addr v1, p3

    and-int/lit16 p0, p0, 0x80

    const/4 v2, 0x5

    if-nez p0, :cond_0

    goto :goto_0

    .line 302
    :cond_0
    new-instance p0, Lio/airlift/compress/MalformedInputException;

    int-to-long p3, v2

    add-long/2addr p1, p3

    const-string p3, "last byte of compressed length int has high bit set"

    invoke-direct {p0, p1, p2, p3}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    if-ltz v1, :cond_2

    .line 312
    filled-new-array {v1, v2}, [I

    move-result-object p0

    return-object p0

    .line 310
    :cond_2
    new-instance p0, Lio/airlift/compress/MalformedInputException;

    const-string p3, "negative compressed length"

    invoke-direct {p0, p1, p2, p3}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw p0
.end method

.method private static uncompressAll(Ljava/lang/Object;JJLjava/lang/Object;JJ)I
    .locals 31
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "inputBase",
            "inputAddress",
            "inputLimit",
            "outputBase",
            "outputAddress",
            "outputLimit"
        }
    .end annotation

    move-object/from16 v1, p0

    const-wide/16 v9, 0x8

    sub-long v11, p8, v9

    move-wide/from16 v2, p1

    move-wide/from16 v5, p6

    :goto_0
    cmp-long v0, v2, p3

    if-gez v0, :cond_17

    .line 84
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v7, 0x1

    add-long v13, v2, v7

    invoke-virtual {v0, v1, v2, v3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    and-int/lit16 v4, v0, 0xff

    .line 85
    sget-object v15, Lio/airlift/compress/snappy/SnappyRawDecompressor;->opLookupTable:[S

    aget-short v4, v15, v4

    const v15, 0xffff

    and-int/2addr v15, v4

    ushr-int/lit8 v15, v15, 0xb

    const-wide/16 v16, 0x5

    add-long v16, v2, v16

    cmp-long v16, v16, p3

    const-wide/16 v17, 0x4

    move-wide/from16 v19, v7

    const-wide/16 v21, 0x3

    const-wide/16 v23, 0x2

    if-gez v16, :cond_0

    .line 90
    sget-object v2, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v2

    sget-object v3, Lio/airlift/compress/snappy/SnappyRawDecompressor;->wordmask:[I

    aget v3, v3, v15

    and-int/2addr v2, v3

    move-wide/from16 v25, v9

    :goto_1
    const/16 v3, 0x8

    goto :goto_4

    :cond_0
    move-wide/from16 v25, v9

    int-to-long v9, v15

    add-long/2addr v9, v13

    cmp-long v8, v9, p3

    if-gtz v8, :cond_16

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eq v15, v8, :cond_4

    const/4 v8, 0x2

    if-eq v15, v8, :cond_3

    const/4 v8, 0x3

    if-eq v15, v8, :cond_2

    const/4 v8, 0x4

    if-eq v15, v8, :cond_1

    move v2, v9

    goto :goto_1

    .line 98
    :cond_1
    sget-object v8, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v9, v2, v17

    invoke-virtual {v8, v1, v9, v10}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v8

    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v9, v8, 0x18

    .line 100
    :cond_2
    sget-object v8, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide/from16 v27, v2

    add-long v2, v27, v21

    invoke-virtual {v8, v1, v2, v3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v9, v2

    goto :goto_2

    :cond_3
    move-wide/from16 v27, v2

    .line 102
    :goto_2
    sget-object v2, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const/16 v3, 0x8

    add-long v7, v27, v23

    invoke-virtual {v2, v1, v7, v8}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    shl-int/2addr v2, v3

    or-int/2addr v9, v2

    goto :goto_3

    :cond_4
    const/16 v3, 0x8

    .line 104
    :goto_3
    sget-object v2, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v1, v13, v14}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v2, v9

    :goto_4
    if-ltz v2, :cond_15

    int-to-long v7, v15

    add-long/2addr v7, v13

    and-int/lit16 v9, v4, 0xff

    if-nez v9, :cond_5

    move-wide v2, v7

    :goto_5
    move-wide/from16 v9, v25

    goto/16 :goto_0

    :cond_5
    and-int/lit8 v0, v0, 0x3

    if-nez v0, :cond_b

    add-int/2addr v9, v2

    if-ltz v9, :cond_a

    int-to-long v2, v9

    add-long v9, v5, v2

    cmp-long v0, v9, v11

    if-gtz v0, :cond_8

    add-long v13, v7, v2

    sub-long v15, p3, v25

    cmp-long v0, v13, v15

    if-lez v0, :cond_6

    goto :goto_6

    :cond_6
    move-wide v4, v5

    move-wide v13, v7

    .line 138
    :cond_7
    sget-object v2, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v1, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    move-object/from16 v3, p5

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-long v13, v13, v25

    add-long v4, v4, v25

    cmp-long v0, v4, v9

    if-ltz v0, :cond_7

    sub-long/2addr v4, v9

    sub-long/2addr v13, v4

    move-object/from16 v1, p5

    goto :goto_7

    :cond_8
    :goto_6
    cmp-long v0, v9, p8

    if-gtz v0, :cond_9

    add-long v13, v7, v2

    cmp-long v0, v13, p3

    if-gtz v0, :cond_9

    .line 131
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide/from16 v29, v7

    move-wide v7, v2

    move-wide/from16 v2, v29

    move-object/from16 v4, p5

    invoke-virtual/range {v0 .. v8}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    move-object v1, v4

    :goto_7
    move-wide v5, v9

    :goto_8
    move-wide v2, v13

    goto/16 :goto_f

    :cond_9
    move-wide v13, v7

    .line 127
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v7, v13, p1

    invoke-direct {v0, v7, v8}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_a
    move-wide v13, v7

    .line 120
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v7, v13, p1

    invoke-direct {v0, v7, v8}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_b
    move-object/from16 v1, p5

    move-wide v13, v7

    and-int/lit16 v0, v4, 0x700

    add-int/2addr v0, v2

    if-ltz v0, :cond_14

    int-to-long v7, v0

    sub-long v7, v5, v7

    cmp-long v2, v7, p6

    if-ltz v2, :cond_13

    int-to-long v9, v9

    add-long/2addr v9, v5

    cmp-long v2, v9, p8

    if-gtz v2, :cond_13

    if-gtz v2, :cond_12

    cmp-long v2, v5, v11

    if-lez v2, :cond_d

    :goto_9
    cmp-long v0, v5, v9

    if-gez v0, :cond_c

    .line 169
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v2, v5, v19

    sget-object v4, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v15, v7, v19

    invoke-virtual {v4, v1, v7, v8}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    invoke-virtual {v0, v1, v5, v6, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    move-wide v5, v2

    move-wide v7, v15

    goto :goto_9

    :cond_c
    move-wide/from16 v27, v9

    goto/16 :goto_e

    :cond_d
    if-ge v0, v3, :cond_e

    .line 176
    sget-object v2, Lio/airlift/compress/snappy/SnappyRawDecompressor;->DEC_32_TABLE:[I

    aget v2, v2, v0

    .line 177
    sget-object v3, Lio/airlift/compress/snappy/SnappyRawDecompressor;->DEC_64_TABLE:[I

    aget v0, v3, v0

    .line 179
    sget-object v3, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v4, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v1, v7, v8}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    invoke-virtual {v3, v1, v5, v6, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 180
    sget-object v3, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide v15, v5

    add-long v4, v15, v19

    sget-object v6, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide/from16 v27, v9

    add-long v9, v7, v19

    invoke-virtual {v6, v1, v9, v10}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v6

    invoke-virtual {v3, v1, v4, v5, v6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 181
    sget-object v3, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v5, v15, v23

    sget-object v4, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v9, v7, v23

    invoke-virtual {v4, v1, v9, v10}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    invoke-virtual {v3, v1, v5, v6, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 182
    sget-object v3, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v5, v15, v21

    sget-object v4, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v9, v7, v21

    invoke-virtual {v4, v1, v9, v10}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    invoke-virtual {v3, v1, v5, v6, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    add-long v5, v15, v17

    int-to-long v2, v2

    add-long/2addr v7, v2

    .line 186
    sget-object v2, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v3, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    invoke-virtual {v2, v1, v5, v6, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    add-long v5, v15, v25

    int-to-long v2, v0

    sub-long/2addr v7, v2

    goto :goto_a

    :cond_e
    move-wide v15, v5

    move-wide/from16 v27, v9

    .line 191
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v2, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    move-wide v2, v15

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move-wide v5, v2

    add-long v7, v7, v25

    add-long v5, v5, v25

    :goto_a
    cmp-long v0, v27, v11

    move-wide v2, v5

    if-lez v0, :cond_10

    :goto_b
    cmp-long v0, v2, v11

    if-gez v0, :cond_f

    .line 198
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v4, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-long v7, v7, v25

    add-long v2, v2, v25

    goto :goto_b

    :cond_f
    :goto_c
    cmp-long v0, v2, v27

    if-gez v0, :cond_11

    .line 204
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v4, v2, v19

    sget-object v6, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v9, v7, v19

    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v6

    invoke-virtual {v0, v1, v2, v3, v6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    move-wide v2, v4

    move-wide v7, v9

    goto :goto_c

    :cond_10
    :goto_d
    cmp-long v0, v2, v27

    if-gez v0, :cond_11

    .line 209
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v4, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-long v7, v7, v25

    add-long v2, v2, v25

    move-object/from16 v1, p5

    goto :goto_d

    :cond_11
    :goto_e
    move-wide/from16 v5, v27

    goto/16 :goto_8

    :goto_f
    move-object/from16 v1, p0

    goto/16 :goto_5

    .line 163
    :cond_12
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v7, v13, p1

    invoke-direct {v0, v7, v8}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    .line 159
    :cond_13
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v7, v13, p1

    invoke-direct {v0, v7, v8}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    .line 154
    :cond_14
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v7, v13, p1

    invoke-direct {v0, v7, v8}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    .line 108
    :cond_15
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v13, v13, p1

    invoke-direct {v0, v13, v14}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    .line 94
    :cond_16
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v13, v13, p1

    invoke-direct {v0, v13, v14}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_17
    sub-long v5, v5, p6

    long-to-int v0, v5

    return v0
.end method
