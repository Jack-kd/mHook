.class Lio/airlift/compress/zstd/DoubleFastBlockCompressor;
.super Ljava/lang/Object;
.source "DoubleFastBlockCompressor.java"

# interfaces
.implements Lio/airlift/compress/zstd/BlockCompressor;


# static fields
.field private static final MIN_MATCH:I = 0x3

.field private static final PRIME_4_BYTES:I = -0x61c8864f

.field private static final PRIME_5_BYTES:J = 0xcf1bbcdcbbL

.field private static final PRIME_6_BYTES:J = 0xcf1bbcdcbf9bL

.field private static final PRIME_7_BYTES:J = 0xcf1bbcdcbfa563L

.field private static final PRIME_8_BYTES:J = -0x30e44323485a9b9dL

.field private static final REP_MOVE:I = 0x2

.field private static final SEARCH_STRENGTH:I = 0x8


# direct methods
.method constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static count(Ljava/lang/Object;JJJ)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x10,
            0x10
        }
        names = {
            "inputBase",
            "inputAddress",
            "inputLimit",
            "matchAddress"
        }
    .end annotation

    sub-long/2addr p3, p1

    long-to-int p3, p3

    const/4 p4, 0x0

    :goto_0
    add-int/lit8 v0, p3, -0x7

    if-ge p4, v0, :cond_1

    .line 196
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, p0, p5, p6}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p0, p1, p2}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    xor-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 198
    invoke-static {v0, v1}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result p0

    shr-int/lit8 p0, p0, 0x3

    add-int/2addr p4, p0

    return p4

    :cond_0
    add-int/lit8 p4, p4, 0x8

    const-wide/16 v0, 0x8

    add-long/2addr p1, v0

    add-long/2addr p5, v0

    goto :goto_0

    :cond_1
    :goto_1
    if-ge p4, p3, :cond_2

    .line 206
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, p0, p5, p6}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, p0, p1, p2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v1

    if-ne v0, v1, :cond_2

    add-int/lit8 p4, p4, 0x1

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    add-long/2addr p5, v0

    goto :goto_1

    :cond_2
    return p4
.end method

.method private static hash(Ljava/lang/Object;JII)I
    .locals 1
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
            "bits",
            "matchSearchLength"
        }
    .end annotation

    const/4 v0, 0x5

    if-eq p4, v0, :cond_3

    const/4 v0, 0x6

    if-eq p4, v0, :cond_2

    const/4 v0, 0x7

    if-eq p4, v0, :cond_1

    const/16 v0, 0x8

    if-eq p4, v0, :cond_0

    .line 227
    sget-object p4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p4, p0, p1, p2}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result p0

    invoke-static {p0, p3}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash4(II)I

    move-result p0

    return p0

    .line 219
    :cond_0
    sget-object p4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p4, p0, p1, p2}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p0, p1, p3}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash8(JI)I

    move-result p0

    return p0

    .line 221
    :cond_1
    sget-object p4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p4, p0, p1, p2}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p0, p1, p3}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash7(JI)I

    move-result p0

    return p0

    .line 223
    :cond_2
    sget-object p4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p4, p0, p1, p2}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p0, p1, p3}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash6(JI)I

    move-result p0

    return p0

    .line 225
    :cond_3
    sget-object p4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p4, p0, p1, p2}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide p0

    invoke-static {p0, p1, p3}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash5(JI)I

    move-result p0

    return p0
.end method

.method private static hash4(II)I
    .locals 1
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

    const v0, -0x61c8864f

    mul-int/2addr p0, v0

    rsub-int/lit8 p1, p1, 0x20

    ushr-int/2addr p0, p1

    return p0
.end method

.method private static hash5(JI)I
    .locals 2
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

    const/16 v0, 0x18

    shl-long/2addr p0, v0

    const-wide v0, 0xcf1bbcdcbbL

    mul-long/2addr p0, v0

    rsub-int/lit8 p2, p2, 0x40

    ushr-long/2addr p0, p2

    long-to-int p0, p0

    return p0
.end method

.method private static hash6(JI)I
    .locals 2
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

    const/16 v0, 0x10

    shl-long/2addr p0, v0

    const-wide v0, 0xcf1bbcdcbf9bL

    mul-long/2addr p0, v0

    rsub-int/lit8 p2, p2, 0x40

    ushr-long/2addr p0, p2

    long-to-int p0, p0

    return p0
.end method

.method private static hash7(JI)I
    .locals 2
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

    const/16 v0, 0x8

    shl-long/2addr p0, v0

    const-wide v0, 0xcf1bbcdcbfa563L

    mul-long/2addr p0, v0

    rsub-int/lit8 p2, p2, 0x40

    ushr-long/2addr p0, p2

    long-to-int p0, p0

    return p0
.end method

.method private static hash8(JI)I
    .locals 2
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

    const-wide v0, -0x30e44323485a9b9dL    # -1.2252087397666882E73

    mul-long/2addr p0, v0

    rsub-int/lit8 p2, p2, 0x40

    ushr-long/2addr p0, p2

    long-to-int p0, p0

    return p0
.end method


# virtual methods
.method public compressBlock(Ljava/lang/Object;JILio/airlift/compress/zstd/SequenceStore;Lio/airlift/compress/zstd/BlockCompressionState;Lio/airlift/compress/zstd/RepeatedOffsets;Lio/airlift/compress/zstd/CompressionParameters;)I
    .locals 41
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "inputBase",
            "inputAddress",
            "inputSize",
            "output",
            "state",
            "offsets",
            "parameters"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p6

    .line 29
    invoke-virtual/range {p8 .. p8}, Lio/airlift/compress/zstd/CompressionParameters;->getSearchLength()I

    move-result v2

    const/4 v8, 0x4

    invoke-static {v2, v8}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 35
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BlockCompressionState;->getBaseAddress()J

    move-result-wide v10

    .line 36
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BlockCompressionState;->getWindowBaseOffset()I

    move-result v2

    int-to-long v2, v2

    add-long v12, v10, v2

    .line 38
    iget-object v14, v1, Lio/airlift/compress/zstd/BlockCompressionState;->hashTable:[I

    .line 39
    invoke-virtual/range {p8 .. p8}, Lio/airlift/compress/zstd/CompressionParameters;->getHashLog()I

    move-result v15

    .line 41
    iget-object v1, v1, Lio/airlift/compress/zstd/BlockCompressionState;->chainTable:[I

    .line 42
    invoke-virtual/range {p8 .. p8}, Lio/airlift/compress/zstd/CompressionParameters;->getChainLog()I

    move-result v2

    move/from16 v3, p4

    int-to-long v3, v3

    add-long v3, p2, v3

    const-wide/16 v16, 0x8

    sub-long v18, v3, v16

    .line 50
    invoke-virtual/range {p7 .. p7}, Lio/airlift/compress/zstd/RepeatedOffsets;->getOffset0()I

    move-result v5

    .line 51
    invoke-virtual/range {p7 .. p7}, Lio/airlift/compress/zstd/RepeatedOffsets;->getOffset1()I

    move-result v6

    sub-long v20, p2, v12

    const-wide/16 v22, 0x0

    cmp-long v20, v20, v22

    const-wide/16 v21, 0x1

    if-nez v20, :cond_0

    add-long v23, p2, v21

    goto :goto_0

    :cond_0
    move-wide/from16 v23, p2

    :goto_0
    move/from16 v20, v8

    move/from16 v25, v9

    sub-long v8, v23, v12

    long-to-int v8, v8

    const/4 v9, 0x0

    if-le v6, v8, :cond_1

    move/from16 v26, v6

    move v6, v9

    goto :goto_1

    :cond_1
    move/from16 v26, v9

    :goto_1
    if-le v5, v8, :cond_2

    move/from16 v26, v5

    move v5, v9

    :cond_2
    move-wide/from16 v8, v23

    move/from16 v23, v6

    :goto_2
    cmp-long v6, v8, v18

    if-gez v6, :cond_12

    move/from16 v6, v25

    .line 71
    invoke-static {v0, v8, v9, v2, v6}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash(Ljava/lang/Object;JII)I

    move-result v24

    move-object/from16 v25, v1

    .line 72
    aget v1, v25, v24

    move/from16 p6, v2

    int-to-long v1, v1

    add-long/2addr v1, v10

    move-wide/from16 v27, v3

    .line 74
    sget-object v3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, v0, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v3, v4, v15}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash8(JI)I

    move-result v3

    .line 75
    aget v4, v14, v3

    move/from16 p4, v3

    int-to-long v3, v4

    add-long/2addr v3, v10

    move-wide/from16 v29, v10

    sub-long v10, v8, v29

    long-to-int v10, v10

    .line 79
    aput v10, v14, p4

    .line 80
    aput v10, v25, v24

    const-wide/16 v31, 0x4

    if-lez v5, :cond_4

    .line 85
    sget-object v11, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide/from16 v33, v12

    add-long v12, v8, v21

    move/from16 v24, v6

    int-to-long v6, v5

    move/from16 p4, v5

    move-wide/from16 v35, v6

    sub-long v5, v12, v35

    invoke-virtual {v11, v0, v5, v6}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v5

    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, v0, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v6

    if-ne v5, v6, :cond_3

    const-wide/16 v1, 0x5

    add-long/2addr v1, v8

    sub-long v5, v1, v35

    move/from16 v7, p4

    move/from16 v8, p6

    move/from16 v11, v24

    move-wide/from16 v3, v27

    .line 87
    invoke-static/range {v0 .. v6}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->count(Ljava/lang/Object;JJJ)I

    move-result v1

    add-int/lit8 v9, v1, 0x4

    sub-long v2, v12, p2

    long-to-int v4, v2

    const/4 v5, 0x0

    add-int/lit8 v6, v1, 0x1

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-object/from16 v0, p5

    .line 89
    invoke-virtual/range {v0 .. v6}, Lio/airlift/compress/zstd/SequenceStore;->storeSequence(Ljava/lang/Object;JIII)V

    move v5, v7

    move-wide/from16 v39, v12

    move v12, v8

    move-wide/from16 v7, v27

    move-wide/from16 v27, v39

    :goto_3
    move-object v0, v1

    goto/16 :goto_a

    :cond_3
    move/from16 v7, p4

    move/from16 v11, v24

    goto :goto_4

    :cond_4
    move v7, v5

    move v11, v6

    move-wide/from16 v33, v12

    :goto_4
    move-wide/from16 v35, p2

    move/from16 v12, p6

    cmp-long v5, v3, v33

    if-lez v5, :cond_7

    .line 93
    sget-object v5, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, v0, v3, v4}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v5

    const/16 p2, 0x8

    sget-object v13, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v13, v0, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v37

    cmp-long v5, v5, v37

    if-nez v5, :cond_8

    add-long v1, v8, v16

    add-long v5, v3, v16

    move-wide/from16 v23, v3

    move-wide/from16 v3, v27

    .line 94
    invoke-static/range {v0 .. v6}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->count(Ljava/lang/Object;JJJ)I

    move-result v1

    add-int/lit8 v1, v1, 0x8

    sub-long v5, v8, v23

    long-to-int v2, v5

    :goto_5
    cmp-long v5, v8, v35

    if-lez v5, :cond_5

    cmp-long v5, v23, v33

    if-lez v5, :cond_5

    .line 96
    sget-object v5, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move/from16 p2, v1

    move v6, v2

    sub-long v1, v8, v21

    invoke-virtual {v5, v0, v1, v2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v5

    sget-object v13, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide/from16 p3, v1

    sub-long v1, v23, v21

    invoke-virtual {v13, v0, v1, v2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v13

    if-ne v5, v13, :cond_6

    add-int/lit8 v5, p2, 0x1

    move-wide/from16 v8, p3

    move-wide/from16 v23, v1

    move v1, v5

    move v2, v6

    goto :goto_5

    :cond_5
    move/from16 p2, v1

    move v6, v2

    :cond_6
    move/from16 v13, p2

    move/from16 p4, v7

    move-wide/from16 v27, v8

    move-wide v7, v3

    move v9, v6

    goto/16 :goto_9

    :cond_7
    const/16 p2, 0x8

    :cond_8
    move-wide/from16 v3, v27

    cmp-long v5, v1, v33

    if-lez v5, :cond_11

    .line 104
    sget-object v5, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, v0, v1, v2}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v5

    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, v0, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v6

    if-ne v5, v6, :cond_11

    .line 105
    sget-object v5, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move/from16 p4, v7

    move-wide/from16 v27, v8

    add-long v7, v27, v21

    invoke-virtual {v5, v0, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v5

    invoke-static {v5, v6, v15}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash8(JI)I

    move-result v5

    .line 106
    aget v6, v14, v5

    move-wide/from16 v37, v1

    int-to-long v1, v6

    add-long v1, v29, v1

    add-int/lit8 v6, v10, 0x1

    .line 107
    aput v6, v14, v5

    cmp-long v5, v1, v33

    if-lez v5, :cond_b

    .line 110
    sget-object v5, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, v0, v1, v2}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v5

    sget-object v9, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v9, v0, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v23

    cmp-long v5, v5, v23

    if-nez v5, :cond_b

    const-wide/16 v5, 0x9

    add-long v5, v27, v5

    move-wide/from16 v23, v1

    move-wide v1, v5

    add-long v5, v23, v16

    .line 111
    invoke-static/range {v0 .. v6}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->count(Ljava/lang/Object;JJJ)I

    move-result v1

    add-int/lit8 v1, v1, 0x8

    sub-long v5, v7, v23

    long-to-int v2, v5

    :goto_6
    cmp-long v5, v7, v35

    if-lez v5, :cond_9

    cmp-long v5, v23, v33

    if-lez v5, :cond_9

    .line 114
    sget-object v5, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move/from16 p2, v1

    move v6, v2

    sub-long v1, v7, v21

    invoke-virtual {v5, v0, v1, v2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v5

    sget-object v9, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide/from16 v27, v1

    sub-long v1, v23, v21

    invoke-virtual {v9, v0, v1, v2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v9

    if-ne v5, v9, :cond_a

    add-int/lit8 v5, p2, 0x1

    move-wide/from16 v23, v1

    move v1, v5

    move v2, v6

    move-wide/from16 v7, v27

    goto :goto_6

    :cond_9
    move/from16 p2, v1

    move v6, v2

    :cond_a
    move v2, v6

    move-wide/from16 v27, v7

    move-wide v7, v3

    goto :goto_8

    :cond_b
    add-long v1, v27, v31

    add-long v5, v37, v31

    .line 122
    invoke-static/range {v0 .. v6}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->count(Ljava/lang/Object;JJJ)I

    move-result v1

    move-wide v7, v3

    add-int/lit8 v1, v1, 0x4

    sub-long v2, v27, v37

    long-to-int v2, v2

    :goto_7
    cmp-long v3, v27, v35

    if-lez v3, :cond_c

    cmp-long v3, v37, v33

    if-lez v3, :cond_c

    .line 124
    sget-object v3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sub-long v4, v27, v21

    invoke-virtual {v3, v0, v4, v5}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v3

    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move/from16 p2, v1

    move v9, v2

    sub-long v1, v37, v21

    invoke-virtual {v6, v0, v1, v2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v6

    if-ne v3, v6, :cond_d

    add-int/lit8 v3, p2, 0x1

    move-wide/from16 v37, v1

    move v1, v3

    move-wide/from16 v27, v4

    move v2, v9

    goto :goto_7

    :cond_c
    move/from16 p2, v1

    move v9, v2

    :cond_d
    move v2, v9

    :goto_8
    move/from16 v1, p2

    move v13, v1

    move v9, v2

    :goto_9
    sub-long v1, v27, v35

    long-to-int v4, v1

    add-int/lit8 v5, v9, 0x2

    add-int/lit8 v6, v13, -0x3

    move-object v1, v0

    move-wide/from16 v2, v35

    move-object/from16 v0, p5

    .line 140
    invoke-virtual/range {v0 .. v6}, Lio/airlift/compress/zstd/SequenceStore;->storeSequence(Ljava/lang/Object;JIII)V

    move/from16 v23, p4

    move v5, v9

    move v9, v13

    goto/16 :goto_3

    :goto_a
    int-to-long v1, v9

    add-long v27, v27, v1

    cmp-long v1, v27, v18

    if-gtz v1, :cond_10

    .line 148
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long v2, v10

    add-long v2, v29, v2

    const-wide/16 v35, 0x2

    add-long v2, v2, v35

    move/from16 p2, v5

    invoke-virtual {v1, v0, v2, v3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5, v15}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash8(JI)I

    move-result v1

    add-int/lit8 v10, v10, 0x2

    aput v10, v14, v1

    .line 149
    invoke-static {v0, v2, v3, v12, v11}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash(Ljava/lang/Object;JII)I

    move-result v1

    aput v10, v25, v1

    .line 151
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sub-long v2, v27, v35

    invoke-virtual {v1, v0, v2, v3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5, v15}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash8(JI)I

    move-result v1

    sub-long v4, v2, v29

    long-to-int v4, v4

    aput v4, v14, v1

    .line 152
    invoke-static {v0, v2, v3, v12, v11}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash(Ljava/lang/Object;JII)I

    move-result v1

    aput v4, v25, v1

    move/from16 v10, p2

    move/from16 v9, v23

    move-wide/from16 v1, v27

    :goto_b
    cmp-long v3, v1, v18

    if-gtz v3, :cond_f

    if-lez v9, :cond_f

    .line 154
    sget-object v3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, v0, v1, v2}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long v5, v9

    move-wide/from16 p2, v1

    sub-long v1, p2, v5

    invoke-virtual {v4, v0, v1, v2}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    if-ne v3, v1, :cond_e

    add-long v1, p2, v31

    sub-long v5, v1, v5

    move-wide v3, v7

    move-wide/from16 v7, p2

    .line 155
    invoke-static/range {v0 .. v6}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->count(Ljava/lang/Object;JJJ)I

    move-result v1

    move-wide/from16 v35, v3

    add-int/lit8 v13, v1, 0x4

    .line 162
    invoke-static {v0, v7, v8, v12, v11}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash(Ljava/lang/Object;JII)I

    move-result v2

    sub-long v3, v7, v29

    long-to-int v3, v3

    aput v3, v25, v2

    .line 163
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v0, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5, v15}, Lio/airlift/compress/zstd/DoubleFastBlockCompressor;->hash8(JI)I

    move-result v2

    aput v3, v14, v2

    const/4 v5, 0x0

    add-int/lit8 v6, v1, 0x1

    const/4 v4, 0x0

    move-object v1, v0

    move-wide v2, v7

    move-object/from16 v0, p5

    .line 165
    invoke-virtual/range {v0 .. v6}, Lio/airlift/compress/zstd/SequenceStore;->storeSequence(Ljava/lang/Object;JIII)V

    int-to-long v0, v13

    add-long v1, v7, v0

    move v0, v10

    move v10, v9

    move v9, v0

    move-object/from16 v0, p1

    move-wide/from16 v7, v35

    goto :goto_b

    :cond_e
    move-wide/from16 v35, v7

    move-wide/from16 v7, p2

    goto :goto_c

    :cond_f
    move-wide/from16 v35, v7

    move-wide v7, v1

    :goto_c
    move-wide/from16 v27, v7

    move/from16 v23, v9

    move v5, v10

    goto :goto_d

    :cond_10
    move/from16 p2, v5

    move-wide/from16 v35, v7

    move-wide/from16 v7, v27

    :goto_d
    move-object/from16 v0, p1

    move-wide/from16 p2, v7

    move v2, v12

    move-object/from16 v1, v25

    move-wide/from16 v8, v27

    goto :goto_e

    :cond_11
    move-wide/from16 v27, v35

    move-wide/from16 v35, v3

    move-wide/from16 v2, v27

    move/from16 p4, v7

    move-wide/from16 v27, v8

    sub-long v8, v27, v2

    shr-long v0, v8, p2

    add-long v0, v0, v21

    add-long v8, v27, v0

    move-object/from16 v0, p1

    move/from16 v5, p4

    move-wide/from16 p2, v2

    move v2, v12

    move-object/from16 v1, v25

    :goto_e
    move-wide/from16 v12, v33

    move-wide/from16 v3, v35

    move/from16 v25, v11

    move-wide/from16 v10, v29

    goto/16 :goto_2

    :cond_12
    move-wide/from16 v35, v3

    move/from16 p4, v5

    move-wide/from16 v2, p2

    if-eqz p4, :cond_13

    move/from16 v5, p4

    goto :goto_f

    :cond_13
    move/from16 v5, v26

    :goto_f
    move-object/from16 v7, p7

    .line 174
    invoke-virtual {v7, v5}, Lio/airlift/compress/zstd/RepeatedOffsets;->saveOffset0(I)V

    if-eqz v23, :cond_14

    move/from16 v0, v23

    goto :goto_10

    :cond_14
    move/from16 v0, v26

    .line 175
    :goto_10
    invoke-virtual {v7, v0}, Lio/airlift/compress/zstd/RepeatedOffsets;->saveOffset1(I)V

    sub-long v3, v35, v2

    long-to-int v0, v3

    return v0
.end method
