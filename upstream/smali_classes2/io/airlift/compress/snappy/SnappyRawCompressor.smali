.class public final Lio/airlift/compress/snappy/SnappyRawCompressor;
.super Ljava/lang/Object;
.source "SnappyRawCompressor.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final BLOCK_LOG:I = 0x10

.field private static final BLOCK_SIZE:I = 0x10000

.field private static final HIGH_BIT_MASK:I = 0x80

.field private static final INPUT_MARGIN_BYTES:I = 0xf

.field private static final MAX_HASH_TABLE_BITS:I = 0xe

.field public static final MAX_HASH_TABLE_SIZE:I = 0x4000


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compress(Ljava/lang/Object;JJLjava/lang/Object;JJ[S)I
    .locals 33
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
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
            "outputLimit",
            "table"
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v9, p3

    move-object/from16 v3, p5

    move-wide/from16 v11, p6

    move-object/from16 v13, p10

    sub-long v1, v9, p1

    long-to-int v1, v1

    .line 84
    invoke-static {v1}, Lio/airlift/compress/snappy/SnappyRawCompressor;->maxCompressedLength(I)I

    move-result v2

    sub-long v4, p8, v11

    int-to-long v6, v2

    cmp-long v4, v4, v6

    if-ltz v4, :cond_8

    .line 90
    invoke-static {v3, v11, v12, v1}, Lio/airlift/compress/snappy/SnappyRawCompressor;->writeUncompressedLength(Ljava/lang/Object;JI)J

    move-result-wide v1

    move-wide/from16 v14, p1

    :goto_0
    cmp-long v4, v14, v9

    if-gez v4, :cond_7

    const-wide/32 v4, 0x10000

    add-long v7, v14, v4

    .line 93
    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v16

    sub-long v4, v16, v14

    long-to-int v4, v4

    .line 97
    invoke-static {v4}, Lio/airlift/compress/snappy/SnappyRawCompressor;->getHashTableSize(I)I

    move-result v4

    const/4 v5, 0x0

    .line 98
    invoke-static {v13, v5, v4, v5}, Ljava/util/Arrays;->fill([SIIS)V

    .line 101
    invoke-static {v4}, Lio/airlift/compress/snappy/SnappyRawCompressor;->log2Floor(I)I

    move-result v4

    const/16 v18, 0x20

    rsub-int/lit8 v4, v4, 0x20

    const-wide/16 v5, 0xf

    sub-long v19, v16, v5

    move-wide v5, v14

    :goto_1
    cmp-long v21, v5, v19

    if-gtz v21, :cond_5

    const-wide/16 v21, 0x1

    add-long v23, v5, v21

    const-wide/16 v25, 0x0

    move-wide/from16 p1, v7

    move-wide/from16 v7, v23

    move/from16 v23, v18

    :goto_2
    move-wide/from16 p8, v5

    ushr-int/lit8 v5, v23, 0x5

    int-to-long v5, v5

    add-long/2addr v5, v7

    cmp-long v24, v5, v19

    const v27, 0xffff

    if-gtz v24, :cond_1

    move-wide/from16 v28, v5

    .line 142
    sget-object v5, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, v0, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v5

    .line 143
    invoke-static {v5, v4}, Lio/airlift/compress/snappy/SnappyRawCompressor;->hashBytes(II)I

    move-result v6

    .line 146
    aget-short v25, v13, v6

    move/from16 v30, v4

    and-int v4, v25, v27

    move-wide/from16 v31, v7

    move v8, v6

    int-to-long v6, v4

    add-long/2addr v6, v14

    move v4, v8

    sub-long v8, v31, v14

    long-to-int v8, v8

    int-to-short v8, v8

    .line 151
    aput-short v8, v13, v4

    .line 155
    sget-object v4, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v0, v6, v7}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    if-ne v5, v4, :cond_0

    move-wide/from16 v25, v6

    goto :goto_3

    :cond_0
    add-int/lit8 v23, v23, 0x1

    move-wide/from16 v9, p3

    move-wide/from16 v25, v6

    move-wide/from16 v7, v28

    move/from16 v4, v30

    move-wide/from16 v5, p8

    goto :goto_2

    :cond_1
    move/from16 v30, v4

    move-wide/from16 v31, v7

    :goto_3
    if-lez v24, :cond_2

    move-wide/from16 v23, p1

    move-wide/from16 v31, p8

    goto/16 :goto_6

    :cond_2
    sub-long v7, v31, p8

    long-to-int v6, v7

    .line 169
    invoke-static {v3, v1, v2, v6}, Lio/airlift/compress/snappy/SnappyRawCompressor;->emitLiteralLength(Ljava/lang/Object;JI)J

    move-result-wide v4

    move-wide/from16 v1, p8

    move/from16 v8, v30

    .line 174
    invoke-static/range {v0 .. v6}, Lio/airlift/compress/snappy/SnappyRawCompressor;->fastCopy(Ljava/lang/Object;JLjava/lang/Object;JI)J

    move-result-wide v1

    move-wide v9, v1

    :goto_4
    const-wide/16 v0, 0x4

    move-wide v3, v0

    add-long v1, v31, v3

    add-long v3, v25, v3

    move-object/from16 v0, p0

    move-wide/from16 v5, v16

    .line 191
    invoke-static/range {v0 .. v6}, Lio/airlift/compress/snappy/SnappyRawCompressor;->count(Ljava/lang/Object;JJJ)I

    move-result v1

    add-int/lit8 v7, v1, 0x4

    move-wide/from16 v23, p1

    move-object/from16 v0, p5

    move-wide v1, v9

    move-wide/from16 v5, v25

    move-wide/from16 v3, v31

    move-object/from16 v9, p0

    .line 195
    invoke-static/range {v0 .. v7}, Lio/airlift/compress/snappy/SnappyRawCompressor;->emitCopy(Ljava/lang/Object;JJJI)J

    move-result-wide v1

    move-object v3, v0

    int-to-long v4, v7

    add-long v31, v31, v4

    cmp-long v0, v31, v19

    if-ltz v0, :cond_3

    move-wide/from16 p1, v1

    goto :goto_5

    .line 205
    :cond_3
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sub-long v4, v31, v21

    invoke-virtual {v0, v9, v4, v5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    long-to-int v0, v4

    const/16 v6, 0x8

    ushr-long/2addr v4, v6

    long-to-int v4, v4

    .line 210
    invoke-static {v0, v8}, Lio/airlift/compress/snappy/SnappyRawCompressor;->hashBytes(II)I

    move-result v0

    sub-long v5, v31, v14

    move/from16 p8, v0

    move-wide/from16 p1, v1

    sub-long v0, v5, v21

    long-to-int v0, v0

    int-to-short v0, v0

    .line 211
    aput-short v0, v13, p8

    .line 214
    invoke-static {v4, v8}, Lio/airlift/compress/snappy/SnappyRawCompressor;->hashBytes(II)I

    move-result v0

    .line 216
    aget-short v1, v13, v0

    and-int v1, v1, v27

    int-to-long v1, v1

    add-long/2addr v1, v14

    long-to-int v5, v5

    int-to-short v5, v5

    .line 217
    aput-short v5, v13, v0

    .line 218
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v9, v1, v2}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    if-eq v4, v0, :cond_4

    :goto_5
    move-wide/from16 v1, p1

    move v4, v8

    move-object v0, v9

    move-wide/from16 v7, v23

    move-wide/from16 v5, v31

    move-wide/from16 v9, p3

    goto/16 :goto_1

    :cond_4
    move-wide/from16 v9, p1

    move-wide/from16 v25, v1

    move-wide/from16 p1, v23

    goto :goto_4

    :cond_5
    move-wide/from16 v31, v5

    move-wide/from16 v23, v7

    :goto_6
    move-object v9, v0

    cmp-long v0, v31, v16

    if-gez v0, :cond_6

    sub-long v4, v16, v31

    long-to-int v0, v4

    .line 225
    invoke-static {v3, v1, v2, v0}, Lio/airlift/compress/snappy/SnappyRawCompressor;->emitLiteralLength(Ljava/lang/Object;JI)J

    move-result-wide v5

    .line 226
    sget-object v1, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long v7, v0

    move-object v0, v1

    move-object v4, v3

    move-object v1, v9

    move-wide/from16 v2, v31

    invoke-virtual/range {v0 .. v8}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    add-long/2addr v5, v7

    move-wide v1, v5

    :cond_6
    move-object/from16 v0, p0

    move-wide/from16 v9, p3

    move-object/from16 v3, p5

    move-wide/from16 v14, v23

    goto/16 :goto_0

    :cond_7
    sub-long/2addr v1, v11

    long-to-int v0, v1

    return v0

    .line 86
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Output buffer must be at least "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " bytes"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static count(Ljava/lang/Object;JJJ)I
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x0,
            0x0
        }
        names = {
            "inputBase",
            "start",
            "matchStart",
            "matchLimit"
        }
    .end annotation

    move-wide v0, p1

    :goto_0
    const-wide/16 v2, 0x7

    sub-long v2, p5, v2

    cmp-long v2, v0, v2

    if-gez v2, :cond_2

    .line 240
    sget-object v2, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p0, p3, p4}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    sget-object v4, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, p0, v0, v1}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    xor-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-eqz v4, :cond_1

    .line 242
    invoke-static {v2, v3}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result p0

    shr-int/lit8 p0, p0, 0x3

    int-to-long p3, p0

    add-long/2addr v0, p3

    :cond_0
    :goto_1
    sub-long/2addr v0, p1

    long-to-int p0, v0

    return p0

    :cond_1
    const-wide/16 v2, 0x8

    add-long/2addr v0, v2

    add-long/2addr p3, v2

    goto :goto_0

    :cond_2
    const-wide/16 v2, 0x3

    sub-long v2, p5, v2

    cmp-long v2, v0, v2

    if-gez v2, :cond_3

    .line 250
    sget-object v2, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p0, p3, p4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v2

    sget-object v3, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, p0, v0, v1}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    if-ne v2, v3, :cond_3

    const-wide/16 v2, 0x4

    add-long/2addr v0, v2

    add-long/2addr p3, v2

    :cond_3
    const-wide/16 v2, 0x1

    sub-long v4, p5, v2

    cmp-long v4, v0, v4

    if-gez v4, :cond_4

    .line 255
    sget-object v4, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, p0, p3, p4}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v4

    sget-object v5, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p0, v0, v1}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v5

    if-ne v4, v5, :cond_4

    const-wide/16 v4, 0x2

    add-long/2addr v0, v4

    add-long/2addr p3, v4

    :cond_4
    cmp-long p5, v0, p5

    if-gez p5, :cond_0

    .line 260
    sget-object p5, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p5, p0, p3, p4}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p3

    sget-object p4, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p4, p0, v0, v1}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p0

    if-ne p3, p0, :cond_0

    add-long/2addr v0, v2

    goto :goto_1
.end method

.method private static emitCopy(Ljava/lang/Object;JJJI)J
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
            "outputBase",
            "output",
            "input",
            "matchIndex",
            "matchLength"
        }
    .end annotation

    sub-long/2addr p3, p5

    :goto_0
    const/16 p5, 0x44

    const-wide/16 v0, 0x3

    const-wide/16 v2, 0x1

    if-lt p7, p5, :cond_0

    .line 317
    sget-object p5, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v2, p1

    const/4 p6, -0x2

    invoke-virtual {p5, p0, p1, p2, p6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 318
    sget-object p5, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    long-to-int p6, p3

    int-to-short p6, p6

    invoke-virtual {p5, p0, v2, v3, p6}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    add-long/2addr p1, v0

    add-int/lit8 p7, p7, -0x40

    goto :goto_0

    :cond_0
    const/16 p5, 0x40

    if-le p7, p5, :cond_1

    .line 326
    sget-object p5, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v4, p1, v2

    const/16 p6, -0x12

    invoke-virtual {p5, p0, p1, p2, p6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 327
    sget-object p5, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    long-to-int p6, p3

    int-to-short p6, p6

    invoke-virtual {p5, p0, v4, v5, p6}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    add-long/2addr p1, v0

    add-int/lit8 p7, p7, -0x3c

    :cond_1
    const/16 p5, 0xc

    if-ge p7, p5, :cond_2

    const-wide/16 p5, 0x800

    cmp-long p5, p3, p5

    if-gez p5, :cond_2

    add-int/lit8 p7, p7, -0x4

    .line 335
    sget-object p5, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v2, p1

    shl-int/lit8 p6, p7, 0x2

    add-int/lit8 p6, p6, 0x1

    int-to-long p6, p6

    const/16 v0, 0x8

    ushr-long v0, p3, v0

    const/4 v4, 0x5

    shl-long/2addr v0, v4

    add-long/2addr p6, v0

    long-to-int p6, p6

    int-to-byte p6, p6

    invoke-virtual {p5, p0, p1, p2, p6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 336
    sget-object p5, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 p6, 0x2

    add-long/2addr p1, p6

    long-to-int p3, p3

    int-to-byte p3, p3

    invoke-virtual {p5, p0, v2, v3, p3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide p1

    .line 339
    :cond_2
    sget-object p5, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v2, p1

    add-int/lit8 p7, p7, -0x1

    shl-int/lit8 p6, p7, 0x2

    add-int/lit8 p6, p6, 0x2

    int-to-byte p6, p6

    invoke-virtual {p5, p0, p1, p2, p6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 340
    sget-object p5, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    long-to-int p3, p3

    int-to-short p3, p3

    invoke-virtual {p5, p0, v2, v3, p3}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    add-long/2addr p1, v0

    return-wide p1
.end method

.method private static emitLiteralLength(Ljava/lang/Object;JI)J
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "outputBase",
            "output",
            "literalLength"
        }
    .end annotation

    const/4 v0, 0x1

    sub-int/2addr p3, v0

    const/16 v1, 0x3c

    const/4 v2, 0x2

    const-wide/16 v3, 0x1

    if-ge p3, v1, :cond_0

    .line 272
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v3, p1

    shl-int/2addr p3, v2

    int-to-byte p3, p3

    invoke-virtual {v0, p0, p1, p2, p3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide v3

    :cond_0
    const/16 v1, 0x100

    if-ge p3, v1, :cond_1

    .line 277
    sget-object v1, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v3, p1

    const/16 v2, -0x10

    invoke-virtual {v1, p0, p1, p2, v2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    goto :goto_0

    :cond_1
    const/high16 v0, 0x10000

    if-ge p3, v0, :cond_2

    .line 281
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v3, p1

    const/16 v1, -0xc

    invoke-virtual {v0, p0, p1, p2, v1}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    move v0, v2

    goto :goto_0

    :cond_2
    const/high16 v0, 0x1000000

    if-ge p3, v0, :cond_3

    .line 285
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v3, p1

    const/4 v1, -0x8

    invoke-virtual {v0, p0, p1, p2, v1}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    const/4 v0, 0x3

    goto :goto_0

    .line 289
    :cond_3
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v3, p1

    const/4 v1, -0x4

    invoke-virtual {v0, p0, p1, p2, v1}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    const/4 v0, 0x4

    .line 293
    :goto_0
    sget-object p1, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p1, p0, v3, v4, p3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    int-to-long p0, v0

    add-long/2addr v3, p0

    return-wide v3
.end method

.method private static fastCopy(Ljava/lang/Object;JLjava/lang/Object;JI)J
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0,
            0x10,
            0x0,
            0x10
        }
        names = {
            "inputBase",
            "input",
            "outputBase",
            "output",
            "literalLength"
        }
    .end annotation

    int-to-long v0, p6

    add-long/2addr v0, p4

    move-wide v4, p4

    .line 303
    :goto_0
    sget-object v2, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object p4, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p4, p0, p1, p2}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    move-object v3, p3

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    const-wide/16 p3, 0x8

    add-long/2addr p1, p3

    add-long/2addr v4, p3

    cmp-long p3, v4, v0

    if-ltz p3, :cond_0

    return-wide v0

    :cond_0
    move-object p3, v3

    goto :goto_0
.end method

.method private static getHashTableSize(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "inputSize"
        }
    .end annotation

    add-int/lit8 p0, p0, -0x1

    .line 356
    invoke-static {p0}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result p0

    shl-int/lit8 p0, p0, 0x1

    const/16 v0, 0x4000

    .line 359
    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x100

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static hashBytes(II)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "value",
            "shift"
        }
    .end annotation

    const v0, 0x1e35a7bd

    mul-int/2addr p0, v0

    ushr-int/2addr p0, p1

    return p0
.end method

.method private static log2Floor(I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "n"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 374
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result p0

    xor-int/lit8 p0, p0, 0x1f

    return p0
.end method

.method public static maxCompressedLength(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sourceLength"
        }
    .end annotation

    add-int/lit8 v0, p0, 0x20

    .line 68
    div-int/lit8 p0, p0, 0x6

    add-int/2addr v0, p0

    return v0
.end method

.method private static writeUncompressedLength(Ljava/lang/Object;JI)J
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "outputBase",
            "outputAddress",
            "uncompressedLength"
        }
    .end annotation

    const-wide/16 v0, 0x1

    const/16 v2, 0x80

    if-ge p3, v2, :cond_0

    if-ltz p3, :cond_0

    .line 385
    sget-object v2, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v0, p1

    int-to-byte p3, p3

    invoke-virtual {v2, p0, p1, p2, p3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide v0

    :cond_0
    const/16 v3, 0x4000

    const-wide/16 v4, 0x2

    if-ge p3, v3, :cond_1

    if-lez p3, :cond_1

    .line 388
    sget-object v2, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v0, p1

    or-int/lit16 v3, p3, 0x80

    int-to-byte v3, v3

    invoke-virtual {v2, p0, p1, p2, v3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 389
    sget-object v2, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr p1, v4

    ushr-int/lit8 p3, p3, 0x7

    int-to-byte p3, p3

    invoke-virtual {v2, p0, v0, v1, p3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide p1

    :cond_1
    const/high16 v3, 0x200000

    const-wide/16 v6, 0x3

    if-ge p3, v3, :cond_2

    if-lez p3, :cond_2

    .line 392
    sget-object v3, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v0, p1

    or-int/lit16 v8, p3, 0x80

    int-to-byte v8, v8

    invoke-virtual {v3, p0, p1, p2, v8}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 393
    sget-object v3, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v4, p1

    ushr-int/lit8 v8, p3, 0x7

    or-int/2addr v2, v8

    int-to-byte v2, v2

    invoke-virtual {v3, p0, v0, v1, v2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 394
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr p1, v6

    ushr-int/lit8 p3, p3, 0xe

    int-to-byte p3, p3

    invoke-virtual {v0, p0, v4, v5, p3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide p1

    :cond_2
    const/high16 v3, 0x10000000

    const-wide/16 v8, 0x4

    if-ge p3, v3, :cond_3

    if-lez p3, :cond_3

    .line 397
    sget-object v3, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v0, p1

    or-int/lit16 v10, p3, 0x80

    int-to-byte v10, v10

    invoke-virtual {v3, p0, p1, p2, v10}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 398
    sget-object v3, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v4, p1

    ushr-int/lit8 v10, p3, 0x7

    or-int/2addr v10, v2

    int-to-byte v10, v10

    invoke-virtual {v3, p0, v0, v1, v10}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 399
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v6, p1

    ushr-int/lit8 v1, p3, 0xe

    or-int/2addr v1, v2

    int-to-byte v1, v1

    invoke-virtual {v0, p0, v4, v5, v1}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 400
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr p1, v8

    ushr-int/lit8 p3, p3, 0x15

    int-to-byte p3, p3

    invoke-virtual {v0, p0, v6, v7, p3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide p1

    .line 403
    :cond_3
    sget-object v3, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v0, p1

    or-int/lit16 v10, p3, 0x80

    int-to-byte v10, v10

    invoke-virtual {v3, p0, p1, p2, v10}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 404
    sget-object v3, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v4, p1

    ushr-int/lit8 v10, p3, 0x7

    or-int/2addr v10, v2

    int-to-byte v10, v10

    invoke-virtual {v3, p0, v0, v1, v10}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 405
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v6, p1

    ushr-int/lit8 v1, p3, 0xe

    or-int/2addr v1, v2

    int-to-byte v1, v1

    invoke-virtual {v0, p0, v4, v5, v1}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 406
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v8, p1

    ushr-int/lit8 v1, p3, 0x15

    or-int/2addr v1, v2

    int-to-byte v1, v1

    invoke-virtual {v0, p0, v6, v7, v1}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 407
    sget-object v0, Lio/airlift/compress/snappy/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v1, 0x5

    add-long/2addr p1, v1

    ushr-int/lit8 p3, p3, 0x1c

    int-to-byte p3, p3

    invoke-virtual {v0, p0, v8, v9, p3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide p1
.end method
