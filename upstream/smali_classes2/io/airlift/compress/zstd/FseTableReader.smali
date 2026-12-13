.class Lio/airlift/compress/zstd/FseTableReader;
.super Ljava/lang/Object;
.source "FseTableReader.java"


# instance fields
.field private final nextSymbol:[S

.field private final normalizedCounters:[S


# direct methods
.method constructor <init>()V
    .locals 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    .line 24
    new-array v1, v0, [S

    iput-object v1, p0, Lio/airlift/compress/zstd/FseTableReader;->nextSymbol:[S

    .line 25
    new-array v0, v0, [S

    iput-object v0, p0, Lio/airlift/compress/zstd/FseTableReader;->normalizedCounters:[S

    return-void
.end method

.method public static initializeRleTable(Lio/airlift/compress/zstd/FiniteStateEntropy$Table;B)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "table",
            "value"
        }
    .end annotation

    const/4 v0, 0x0

    .line 164
    iput v0, p0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->log2Size:I

    .line 165
    iget-object v1, p0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->symbol:[B

    aput-byte p1, v1, v0

    .line 166
    iget-object p1, p0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->newState:[I

    aput v0, p1, v0

    .line 167
    iget-object p0, p0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->numberOfBits:[B

    aput-byte v0, p0, v0

    return-void
.end method


# virtual methods
.method public readFseTable(Lio/airlift/compress/zstd/FiniteStateEntropy$Table;Ljava/lang/Object;JJII)I
    .locals 25
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "table",
            "inputBase",
            "inputAddress",
            "inputLimit",
            "maxSymbol",
            "maxTableLog"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    move/from16 v5, p7

    sub-long v6, p5, v3

    const-wide/16 v8, 0x4

    cmp-long v6, v6, v8

    const/4 v10, 0x1

    if-ltz v6, :cond_0

    move v6, v10

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 31
    :goto_0
    const-string v11, "Not enough input bytes"

    invoke-static {v6, v3, v4, v11}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 37
    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, v2, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v6

    and-int/lit8 v11, v6, 0xf

    add-int/lit8 v12, v11, 0x5

    add-int/lit8 v11, v11, 0x6

    const/4 v13, 0x4

    ushr-int/2addr v6, v13

    move/from16 v14, p8

    if-gt v12, v14, :cond_1

    move v14, v10

    goto :goto_1

    :cond_1
    const/4 v14, 0x0

    .line 45
    :goto_1
    const-string v15, "FSE table size exceeds maximum allowed size"

    invoke-static {v14, v3, v4, v15}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    shl-int v14, v10, v12

    add-int/lit8 v15, v14, 0x1

    move-wide/from16 v18, v8

    const/4 v7, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-wide v8, v3

    move v3, v14

    :goto_2
    if-le v15, v10, :cond_10

    if-gt v7, v5, :cond_10

    const-wide/16 v20, 0x7

    if-eqz v17, :cond_9

    move/from16 v17, v7

    move/from16 v22, v10

    :goto_3
    const v10, 0xffff

    and-int v4, v6, v10

    if-ne v4, v10, :cond_3

    add-int/lit8 v17, v17, 0x18

    const-wide/16 v23, 0x5

    sub-long v23, p5, v23

    cmp-long v4, v8, v23

    if-gez v4, :cond_2

    const-wide/16 v23, 0x2

    add-long v8, v8, v23

    .line 57
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v2, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    ushr-int v6, v4, v13

    goto :goto_3

    :cond_2
    ushr-int/lit8 v6, v6, 0x10

    add-int/lit8 v13, v13, 0x10

    goto :goto_3

    :cond_3
    :goto_4
    and-int/lit8 v4, v6, 0x3

    const/4 v10, 0x3

    if-ne v4, v10, :cond_4

    add-int/lit8 v17, v17, 0x3

    ushr-int/lit8 v6, v6, 0x2

    add-int/lit8 v13, v13, 0x2

    goto :goto_4

    :cond_4
    add-int v4, v17, v4

    add-int/lit8 v13, v13, 0x2

    if-gt v4, v5, :cond_5

    move/from16 v10, v22

    goto :goto_5

    :cond_5
    move/from16 v10, v16

    .line 73
    :goto_5
    const-string v5, "Symbol larger than max value"

    invoke-static {v10, v8, v9, v5}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    :goto_6
    if-ge v7, v4, :cond_6

    .line 76
    iget-object v5, v0, Lio/airlift/compress/zstd/FseTableReader;->normalizedCounters:[S

    add-int/lit8 v10, v7, 0x1

    aput-short v16, v5, v7

    move v7, v10

    goto :goto_6

    :cond_6
    sub-long v4, p5, v20

    cmp-long v4, v8, v4

    if-lez v4, :cond_8

    ushr-int/lit8 v4, v13, 0x3

    int-to-long v4, v4

    add-long/2addr v4, v8

    sub-long v23, p5, v18

    cmp-long v4, v4, v23

    if-gtz v4, :cond_7

    goto :goto_7

    :cond_7
    ushr-int/lit8 v6, v6, 0x2

    goto :goto_8

    :cond_8
    :goto_7
    ushr-int/lit8 v4, v13, 0x3

    int-to-long v4, v4

    add-long/2addr v8, v4

    and-int/lit8 v13, v13, 0x7

    .line 81
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v2, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    ushr-int v6, v4, v13

    goto :goto_8

    :cond_9
    move/from16 v22, v10

    :goto_8
    mul-int/lit8 v4, v3, 0x2

    add-int/lit8 v4, v4, -0x1

    sub-int v5, v4, v15

    int-to-short v5, v5

    add-int/lit8 v10, v3, -0x1

    and-int/2addr v10, v6

    if-ge v10, v5, :cond_a

    int-to-short v4, v10

    add-int/lit8 v5, v11, -0x1

    add-int/2addr v13, v5

    goto :goto_9

    :cond_a
    and-int/2addr v4, v6

    int-to-short v4, v4

    if-lt v4, v3, :cond_b

    sub-int/2addr v4, v5

    int-to-short v4, v4

    :cond_b
    add-int/2addr v13, v11

    :goto_9
    add-int/lit8 v4, v4, -0x1

    int-to-short v4, v4

    .line 104
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v5

    sub-int/2addr v15, v5

    .line 105
    iget-object v5, v0, Lio/airlift/compress/zstd/FseTableReader;->normalizedCounters:[S

    add-int/lit8 v6, v7, 0x1

    aput-short v4, v5, v7

    if-nez v4, :cond_c

    move/from16 v17, v22

    goto :goto_a

    :cond_c
    move/from16 v17, v16

    :goto_a
    if-ge v15, v3, :cond_d

    add-int/lit8 v11, v11, -0x1

    ushr-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_d
    sub-long v4, p5, v20

    cmp-long v4, v8, v4

    if-lez v4, :cond_f

    shr-int/lit8 v4, v13, 0x3

    int-to-long v4, v4

    add-long/2addr v4, v8

    sub-long v20, p5, v18

    cmp-long v4, v4, v20

    if-gtz v4, :cond_e

    goto :goto_b

    :cond_e
    const-wide/16 v4, 0x8

    sub-long v7, v20, v8

    mul-long/2addr v7, v4

    long-to-int v4, v7

    sub-int/2addr v13, v4

    move-wide/from16 v8, v20

    goto :goto_c

    :cond_f
    :goto_b
    ushr-int/lit8 v4, v13, 0x3

    int-to-long v4, v4

    add-long/2addr v8, v4

    and-int/lit8 v4, v13, 0x7

    move v13, v4

    .line 120
    :goto_c
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v2, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    and-int/lit8 v5, v13, 0x1f

    ushr-int/2addr v4, v5

    move/from16 v5, p7

    move v7, v6

    move/from16 v10, v22

    move v6, v4

    goto/16 :goto_2

    :cond_10
    move v2, v10

    if-ne v15, v2, :cond_11

    const/16 v2, 0x20

    if-gt v13, v2, :cond_11

    const/4 v2, 0x1

    goto :goto_d

    :cond_11
    move/from16 v2, v16

    .line 123
    :goto_d
    const-string v3, "Input is corrupted"

    invoke-static {v2, v8, v9, v3}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    add-int/lit8 v2, v7, -0x1

    const/16 v4, 0xff

    if-gt v2, v4, :cond_12

    const/4 v4, 0x1

    goto :goto_e

    :cond_12
    move/from16 v4, v16

    .line 126
    :goto_e
    const-string v5, "Max symbol value too large (too many symbols for FSE)"

    invoke-static {v4, v8, v9, v5}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    add-int/lit8 v13, v13, 0x7

    const/4 v10, 0x3

    shr-int/lit8 v4, v13, 0x3

    int-to-long v4, v4

    add-long/2addr v8, v4

    add-int/lit8 v4, v14, -0x1

    .line 135
    iput v12, v1, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->log2Size:I

    move/from16 v5, v16

    :goto_f
    if-ge v5, v7, :cond_14

    .line 138
    iget-object v6, v0, Lio/airlift/compress/zstd/FseTableReader;->normalizedCounters:[S

    aget-short v6, v6, v5

    const/4 v10, -0x1

    if-ne v6, v10, :cond_13

    .line 139
    iget-object v6, v1, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->symbol:[B

    add-int/lit8 v10, v4, -0x1

    aput-byte v5, v6, v4

    .line 140
    iget-object v4, v0, Lio/airlift/compress/zstd/FseTableReader;->nextSymbol:[S

    const/16 v22, 0x1

    aput-short v22, v4, v5

    move v4, v10

    goto :goto_10

    :cond_13
    const/16 v22, 0x1

    .line 143
    iget-object v10, v0, Lio/airlift/compress/zstd/FseTableReader;->nextSymbol:[S

    aput-short v6, v10, v5

    :goto_10
    add-int/lit8 v5, v5, 0x1

    int-to-byte v5, v5

    goto :goto_f

    :cond_14
    const/16 v22, 0x1

    .line 147
    iget-object v5, v0, Lio/airlift/compress/zstd/FseTableReader;->normalizedCounters:[S

    iget-object v6, v1, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->symbol:[B

    invoke-static {v5, v2, v14, v4, v6}, Lio/airlift/compress/zstd/FseCompressionTable;->spreadSymbols([SIII[B)I

    move-result v2

    if-nez v2, :cond_15

    move/from16 v10, v22

    goto :goto_11

    :cond_15
    move/from16 v10, v16

    .line 150
    :goto_11
    invoke-static {v10, v8, v9, v3}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    move/from16 v7, v16

    :goto_12
    if-ge v7, v14, :cond_16

    .line 153
    iget-object v2, v1, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->symbol:[B

    aget-byte v2, v2, v7

    .line 154
    iget-object v3, v0, Lio/airlift/compress/zstd/FseTableReader;->nextSymbol:[S

    aget-short v4, v3, v2

    add-int/lit8 v5, v4, 0x1

    int-to-short v5, v5

    aput-short v5, v3, v2

    .line 155
    iget-object v2, v1, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->numberOfBits:[B

    invoke-static {v4}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result v3

    sub-int v3, v12, v3

    int-to-byte v3, v3

    aput-byte v3, v2, v7

    .line 156
    iget-object v2, v1, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->newState:[I

    iget-object v3, v1, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->numberOfBits:[B

    aget-byte v3, v3, v7

    shl-int v3, v4, v3

    sub-int/2addr v3, v14

    int-to-short v3, v3

    aput v3, v2, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_12

    :cond_16
    sub-long v8, v8, p3

    long-to-int v1, v8

    return v1
.end method
