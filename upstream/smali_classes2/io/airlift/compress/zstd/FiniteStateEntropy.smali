.class Lio/airlift/compress/zstd/FiniteStateEntropy;
.super Ljava/lang/Object;
.source "FiniteStateEntropy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/airlift/compress/zstd/FiniteStateEntropy$Table;
    }
.end annotation


# static fields
.field public static final MAX_SYMBOL:I = 0xff

.field public static final MAX_TABLE_LOG:I = 0xc

.field public static final MIN_TABLE_LOG:I = 0x5

.field private static final REST_TO_BEAT:[I

.field private static final UNASSIGNED:S = -0x2s


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    .line 31
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lio/airlift/compress/zstd/FiniteStateEntropy;->REST_TO_BEAT:[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x7386b
        0x7b20d
        0x7f29c
        0x86470
        0xaae60
        0xb71b0
        0xcaa30
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compress(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/FseCompressionTable;)I
    .locals 17
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "outputBase",
            "outputAddress",
            "outputSize",
            "inputBase",
            "inputAddress",
            "inputSize",
            "table"
        }
    .end annotation

    move/from16 v0, p3

    move-object/from16 v1, p4

    move/from16 v2, p7

    move-object/from16 v3, p8

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-lt v0, v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    move v4, v5

    .line 160
    :goto_0
    const-string v6, "Output buffer too small"

    invoke-static {v4, v6}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    int-to-long v6, v2

    add-long v6, p5, v6

    const/4 v4, 0x2

    if-gt v2, v4, :cond_1

    return v5

    .line 171
    :cond_1
    new-instance v5, Lio/airlift/compress/zstd/BitOutputStream;

    move-object/from16 v8, p0

    move-wide/from16 v9, p1

    invoke-direct {v5, v8, v9, v10, v0}, Lio/airlift/compress/zstd/BitOutputStream;-><init>(Ljava/lang/Object;JI)V

    and-int/lit8 v0, v2, 0x1

    const-wide/16 v8, 0x3

    const-wide/16 v10, 0x2

    const-wide/16 v12, 0x1

    if-eqz v0, :cond_2

    sub-long v14, v6, v12

    .line 178
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v1, v14, v15}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    invoke-virtual {v3, v0}, Lio/airlift/compress/zstd/FseCompressionTable;->begin(B)I

    move-result v0

    sub-long v14, v6, v10

    move/from16 v16, v4

    .line 181
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v1, v14, v15}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    invoke-virtual {v3, v4}, Lio/airlift/compress/zstd/FseCompressionTable;->begin(B)I

    move-result v4

    sub-long/2addr v6, v8

    .line 184
    sget-object v14, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v14, v1, v6, v7}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v14

    invoke-virtual {v3, v5, v0, v14}, Lio/airlift/compress/zstd/FseCompressionTable;->encode(Lio/airlift/compress/zstd/BitOutputStream;II)I

    move-result v0

    .line 186
    invoke-virtual {v5}, Lio/airlift/compress/zstd/BitOutputStream;->flush()V

    goto :goto_1

    :cond_2
    move/from16 v16, v4

    sub-long v14, v6, v12

    .line 190
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v1, v14, v15}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    invoke-virtual {v3, v0}, Lio/airlift/compress/zstd/FseCompressionTable;->begin(B)I

    move-result v4

    sub-long/2addr v6, v10

    .line 193
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v1, v6, v7}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    invoke-virtual {v3, v0}, Lio/airlift/compress/zstd/FseCompressionTable;->begin(B)I

    move-result v0

    :goto_1
    add-int/lit8 v2, v2, -0x2

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_3

    sub-long v14, v6, v12

    .line 201
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v1, v14, v15}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    invoke-virtual {v3, v5, v4, v2}, Lio/airlift/compress/zstd/FseCompressionTable;->encode(Lio/airlift/compress/zstd/BitOutputStream;II)I

    move-result v4

    sub-long/2addr v6, v10

    .line 204
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v1, v6, v7}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    invoke-virtual {v3, v5, v0, v2}, Lio/airlift/compress/zstd/FseCompressionTable;->encode(Lio/airlift/compress/zstd/BitOutputStream;II)I

    move-result v0

    .line 206
    invoke-virtual {v5}, Lio/airlift/compress/zstd/BitOutputStream;->flush()V

    :cond_3
    :goto_2
    cmp-long v2, v6, p5

    if-lez v2, :cond_4

    sub-long v14, v6, v12

    .line 212
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v1, v14, v15}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    invoke-virtual {v3, v5, v4, v2}, Lio/airlift/compress/zstd/FseCompressionTable;->encode(Lio/airlift/compress/zstd/BitOutputStream;II)I

    move-result v2

    sub-long v14, v6, v10

    .line 219
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v1, v14, v15}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    invoke-virtual {v3, v5, v0, v4}, Lio/airlift/compress/zstd/FseCompressionTable;->encode(Lio/airlift/compress/zstd/BitOutputStream;II)I

    move-result v0

    sub-long v14, v6, v8

    .line 223
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v1, v14, v15}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    invoke-virtual {v3, v5, v2, v4}, Lio/airlift/compress/zstd/FseCompressionTable;->encode(Lio/airlift/compress/zstd/BitOutputStream;II)I

    move-result v4

    const-wide/16 v14, 0x4

    sub-long/2addr v6, v14

    .line 226
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v1, v6, v7}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    invoke-virtual {v3, v5, v0, v2}, Lio/airlift/compress/zstd/FseCompressionTable;->encode(Lio/airlift/compress/zstd/BitOutputStream;II)I

    move-result v0

    .line 229
    invoke-virtual {v5}, Lio/airlift/compress/zstd/BitOutputStream;->flush()V

    goto :goto_2

    .line 232
    :cond_4
    invoke-virtual {v3, v5, v4}, Lio/airlift/compress/zstd/FseCompressionTable;->finish(Lio/airlift/compress/zstd/BitOutputStream;I)V

    .line 233
    invoke-virtual {v3, v5, v0}, Lio/airlift/compress/zstd/FseCompressionTable;->finish(Lio/airlift/compress/zstd/BitOutputStream;I)V

    .line 235
    invoke-virtual {v5}, Lio/airlift/compress/zstd/BitOutputStream;->close()I

    move-result v0

    return v0
.end method

.method public static compress(Ljava/lang/Object;JI[BILio/airlift/compress/zstd/FseCompressionTable;)I
    .locals 10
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
            "outputBase",
            "outputAddress",
            "outputSize",
            "input",
            "inputSize",
            "table"
        }
    .end annotation

    .line 155
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v6, v0

    move-object v1, p0

    move-wide v2, p1

    move v4, p3

    move-object v5, p4

    move v8, p5

    move-object/from16 v9, p6

    invoke-static/range {v1 .. v9}, Lio/airlift/compress/zstd/FiniteStateEntropy;->compress(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/FseCompressionTable;)I

    move-result p0

    return p0
.end method

.method public static decompress(Lio/airlift/compress/zstd/FiniteStateEntropy$Table;Ljava/lang/Object;JJ[B)I
    .locals 36
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x10,
            0x10,
            0x0
        }
        names = {
            "table",
            "inputBase",
            "inputAddress",
            "inputLimit",
            "outputBuffer"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v10, p6

    .line 41
    sget v1, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v11, v1

    .line 42
    array-length v1, v10

    int-to-long v1, v1

    add-long v13, v11, v1

    .line 48
    new-instance v1, Lio/airlift/compress/zstd/BitInputStream$Initializer;

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move-wide/from16 v5, p4

    invoke-direct/range {v1 .. v6}, Lio/airlift/compress/zstd/BitInputStream$Initializer;-><init>(Ljava/lang/Object;JJ)V

    .line 49
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->initialize()V

    .line 50
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBitsConsumed()I

    move-result v2

    .line 51
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getCurrentAddress()J

    move-result-wide v5

    .line 52
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBits()J

    move-result-wide v7

    .line 55
    iget v1, v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->log2Size:I

    invoke-static {v2, v7, v8, v1}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v3

    long-to-int v15, v3

    .line 56
    iget v1, v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->log2Size:I

    add-int v9, v2, v1

    .line 58
    new-instance v1, Lio/airlift/compress/zstd/BitInputStream$Loader;

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    invoke-direct/range {v1 .. v9}, Lio/airlift/compress/zstd/BitInputStream$Loader;-><init>(Ljava/lang/Object;JJJI)V

    .line 59
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->load()Z

    .line 60
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBits()J

    move-result-wide v7

    .line 61
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBitsConsumed()I

    move-result v2

    .line 62
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getCurrentAddress()J

    move-result-wide v5

    .line 65
    iget v1, v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->log2Size:I

    invoke-static {v2, v7, v8, v1}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v3

    long-to-int v1, v3

    .line 66
    iget v3, v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->log2Size:I

    add-int v9, v2, v3

    move v2, v1

    .line 68
    new-instance v1, Lio/airlift/compress/zstd/BitInputStream$Loader;

    move-wide/from16 v3, p2

    move/from16 v16, v2

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v9}, Lio/airlift/compress/zstd/BitInputStream$Loader;-><init>(Ljava/lang/Object;JJJI)V

    .line 69
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->load()Z

    .line 70
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBits()J

    move-result-wide v2

    .line 71
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBitsConsumed()I

    move-result v4

    .line 72
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getCurrentAddress()J

    move-result-wide v5

    .line 74
    iget-object v9, v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->symbol:[B

    .line 75
    iget-object v1, v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->numberOfBits:[B

    .line 76
    iget-object v0, v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->newState:[I

    move-wide/from16 v34, v5

    move-wide v6, v2

    move-wide/from16 v2, v34

    move-object v8, v0

    move-object v5, v1

    move-wide v0, v11

    :goto_0
    const-wide/16 v17, 0x4

    sub-long v19, v13, v17

    cmp-long v19, v0, v19

    const-wide/16 v20, 0x3

    const-wide/16 v22, 0x1

    const-wide/16 v24, 0x2

    if-gtz v19, :cond_1

    move-wide/from16 p4, v2

    .line 82
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    aget-byte v3, v9, v15

    invoke-virtual {v2, v10, v0, v1, v3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 83
    aget-byte v2, v5, v15

    .line 84
    aget v3, v8, v15

    move-wide/from16 v26, v0

    int-to-long v0, v3

    invoke-static {v4, v6, v7, v2}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v28

    add-long v0, v0, v28

    long-to-int v0, v0

    add-int/2addr v4, v2

    .line 87
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v2, v26, v22

    aget-byte v15, v9, v16

    invoke-virtual {v1, v10, v2, v3, v15}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 88
    aget-byte v1, v5, v16

    .line 89
    aget v2, v8, v16

    int-to-long v2, v2

    invoke-static {v4, v6, v7, v1}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v15

    add-long/2addr v2, v15

    long-to-int v2, v2

    add-int/2addr v4, v1

    .line 92
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move v15, v2

    add-long v2, v26, v24

    move/from16 v19, v0

    aget-byte v0, v9, v19

    invoke-virtual {v1, v10, v2, v3, v0}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 93
    aget-byte v0, v5, v19

    .line 94
    aget v1, v8, v19

    int-to-long v1, v1

    invoke-static {v4, v6, v7, v0}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v28

    add-long v1, v1, v28

    long-to-int v1, v1

    add-int/2addr v4, v0

    .line 97
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v2, v26, v20

    move/from16 v16, v1

    aget-byte v1, v9, v15

    invoke-virtual {v0, v10, v2, v3, v1}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 98
    aget-byte v0, v5, v15

    .line 99
    aget v1, v8, v15

    int-to-long v1, v1

    invoke-static {v4, v6, v7, v0}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v28

    add-long v1, v1, v28

    long-to-int v15, v1

    add-int/2addr v4, v0

    add-long v17, v26, v17

    .line 104
    new-instance v0, Lio/airlift/compress/zstd/BitInputStream$Loader;

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-object/from16 v19, v5

    move-object/from16 v28, v8

    move v8, v4

    move-wide/from16 v4, p4

    invoke-direct/range {v0 .. v8}, Lio/airlift/compress/zstd/BitInputStream$Loader;-><init>(Ljava/lang/Object;JJJI)V

    .line 105
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->load()Z

    move-result v1

    .line 106
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBitsConsumed()I

    move-result v4

    .line 107
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBits()J

    move-result-wide v6

    .line 108
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getCurrentAddress()J

    move-result-wide v26

    if-eqz v1, :cond_0

    move/from16 v0, v16

    move/from16 v16, v15

    move v15, v0

    move-wide v7, v6

    move-wide/from16 v0, v17

    move v6, v4

    move-wide/from16 v4, v26

    goto :goto_1

    :cond_0
    move/from16 v0, v16

    move/from16 v16, v15

    move v15, v0

    move-wide/from16 v0, v17

    move-object/from16 v5, v19

    move-wide/from16 v2, v26

    move-object/from16 v8, v28

    goto/16 :goto_0

    :cond_1
    move-wide/from16 v26, v0

    move-object/from16 v19, v5

    move-wide v0, v6

    move-object/from16 v28, v8

    move-wide v5, v2

    move-wide/from16 v2, p2

    move-wide v7, v5

    move v6, v4

    move-wide v4, v7

    move-wide v7, v0

    move-wide/from16 v0, v26

    :goto_1
    sub-long v17, v13, v24

    cmp-long v26, v0, v17

    const/16 v27, 0x1

    const/16 v29, 0x0

    move-wide/from16 p4, v4

    if-gtz v26, :cond_2

    move/from16 v4, v27

    goto :goto_2

    :cond_2
    move/from16 v4, v29

    .line 115
    :goto_2
    const-string v5, "Output buffer is too small"

    invoke-static {v4, v2, v3, v5}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 116
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide/from16 v30, v11

    add-long v11, v0, v22

    aget-byte v2, v9, v15

    invoke-virtual {v4, v10, v0, v1, v2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 117
    aget-byte v2, v19, v15

    .line 118
    aget v3, v28, v15

    int-to-long v3, v3

    invoke-static {v6, v7, v8, v2}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v32

    add-long v3, v3, v32

    long-to-int v15, v3

    add-int/2addr v6, v2

    move-wide v1, v0

    .line 121
    new-instance v0, Lio/airlift/compress/zstd/BitInputStream$Loader;

    move-wide v3, v7

    move v8, v6

    move-wide v6, v3

    move-wide/from16 v32, v1

    move-object/from16 v26, v9

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-object v9, v5

    move-wide/from16 v4, p4

    invoke-direct/range {v0 .. v8}, Lio/airlift/compress/zstd/BitInputStream$Loader;-><init>(Ljava/lang/Object;JJJI)V

    .line 122
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->load()Z

    .line 123
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBitsConsumed()I

    move-result v1

    .line 124
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBits()J

    move-result-wide v6

    .line 125
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getCurrentAddress()J

    move-result-wide v4

    .line 127
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->isOverflow()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 128
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v1, v32, v24

    aget-byte v3, v26, v16

    invoke-virtual {v0, v10, v11, v12, v3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    goto :goto_4

    :cond_3
    cmp-long v0, v11, v17

    if-gtz v0, :cond_4

    move/from16 v0, v27

    goto :goto_3

    :cond_4
    move/from16 v0, v29

    .line 132
    :goto_3
    invoke-static {v0, v2, v3, v9}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 133
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v8, v32, v24

    aget-byte v2, v26, v16

    invoke-virtual {v0, v10, v11, v12, v2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 134
    aget-byte v0, v19, v16

    .line 135
    aget v2, v28, v16

    int-to-long v2, v2

    invoke-static {v1, v6, v7, v0}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v11

    add-long/2addr v2, v11

    long-to-int v11, v2

    add-int/2addr v1, v0

    .line 138
    new-instance v0, Lio/airlift/compress/zstd/BitInputStream$Loader;

    move-wide/from16 v2, p2

    move/from16 v16, v11

    move-wide v11, v8

    move v8, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lio/airlift/compress/zstd/BitInputStream$Loader;-><init>(Ljava/lang/Object;JJJI)V

    .line 139
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->load()Z

    .line 140
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBitsConsumed()I

    move-result v6

    .line 141
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBits()J

    move-result-wide v7

    .line 142
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getCurrentAddress()J

    move-result-wide v4

    .line 144
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->isOverflow()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 145
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v1, v32, v20

    aget-byte v3, v26, v15

    invoke-virtual {v0, v10, v11, v12, v3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    :goto_4
    sub-long v1, v1, v30

    long-to-int v0, v1

    return v0

    :cond_5
    move-wide/from16 v2, p2

    move-wide v0, v11

    move-object/from16 v9, v26

    move-wide/from16 v11, v30

    goto/16 :goto_1
.end method

.method public static normalizeCounts([SI[III)I
    .locals 22
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "normalizedCounts",
            "tableLog",
            "counts",
            "total",
            "maxSymbol"
        }
    .end annotation

    move/from16 v0, p1

    move/from16 v1, p3

    const/4 v2, 0x5

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lt v0, v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    .line 259
    :goto_0
    const-string v5, "Unsupported FSE table size"

    invoke-static {v2, v5}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    const/16 v2, 0xc

    if-gt v0, v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v4

    .line 260
    :goto_1
    const-string v5, "FSE table size too large"

    invoke-static {v2, v5}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    .line 261
    invoke-static/range {p3 .. p4}, Lio/airlift/compress/zstd/Util;->minTableLog(II)I

    move-result v2

    if-lt v0, v2, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    move v2, v4

    :goto_2
    const-string v5, "FSE table size too small"

    invoke-static {v2, v5}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    rsub-int/lit8 v2, v0, 0x3e

    int-to-long v5, v2

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    int-to-long v9, v1

    .line 264
    div-long/2addr v7, v9

    const-wide/16 v9, 0x14

    sub-long v9, v5, v9

    long-to-int v2, v9

    const-wide/16 v9, 0x1

    shl-long/2addr v9, v2

    shl-int v2, v3, v0

    ushr-int v3, v1, v0

    move/from16 v11, p4

    move v12, v4

    move v13, v12

    move v14, v13

    :goto_3
    if-gt v12, v11, :cond_9

    .line 274
    aget v15, p2, v12

    if-eq v15, v1, :cond_8

    if-nez v15, :cond_3

    .line 278
    aput-short v4, p0, v12

    :goto_4
    move/from16 v16, v3

    goto :goto_6

    :cond_3
    if-gt v15, v3, :cond_4

    const/4 v15, -0x1

    .line 282
    aput-short v15, p0, v12

    add-int/lit8 v2, v2, -0x1

    goto :goto_4

    :cond_4
    int-to-long v0, v15

    mul-long/2addr v0, v7

    long-to-int v4, v5

    ushr-long/2addr v0, v4

    long-to-int v0, v0

    int-to-short v0, v0

    const/16 v1, 0x8

    if-ge v0, v1, :cond_5

    .line 288
    sget-object v1, Lio/airlift/compress/zstd/FiniteStateEntropy;->REST_TO_BEAT:[I

    aget v1, v1, v0

    move/from16 v16, v3

    move/from16 v17, v4

    int-to-long v3, v1

    mul-long/2addr v3, v9

    move-wide/from16 v18, v3

    int-to-long v3, v15

    mul-long/2addr v3, v7

    move-wide/from16 v20, v3

    int-to-long v3, v0

    shl-long v3, v3, v17

    sub-long v3, v20, v3

    cmp-long v1, v3, v18

    if-lez v1, :cond_6

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    goto :goto_5

    :cond_5
    move/from16 v16, v3

    :cond_6
    :goto_5
    if-le v0, v14, :cond_7

    move v14, v0

    move v13, v12

    .line 298
    :cond_7
    aput-short v0, p0, v12

    sub-int/2addr v2, v0

    :goto_6
    add-int/lit8 v12, v12, 0x1

    move/from16 v0, p1

    move/from16 v1, p3

    move/from16 v3, v16

    const/4 v4, 0x0

    goto :goto_3

    .line 275
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    :cond_9
    neg-int v0, v2

    .line 303
    aget-short v1, p0, v13

    ushr-int/lit8 v3, v1, 0x1

    if-lt v0, v3, :cond_a

    .line 306
    invoke-static/range {p0 .. p4}, Lio/airlift/compress/zstd/FiniteStateEntropy;->normalizeCounts2([SI[III)I

    return p1

    :cond_a
    int-to-short v0, v2

    add-int/2addr v1, v0

    int-to-short v0, v1

    .line 309
    aput-short v0, p0, v13

    return p1
.end method

.method private static normalizeCounts2([SI[III)I
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "normalizedCounts",
            "tableLog",
            "counts",
            "total",
            "maxSymbol"
        }
    .end annotation

    ushr-int v0, p3, p1

    mul-int/lit8 v1, p3, 0x3

    add-int/lit8 v2, p1, 0x1

    ushr-int/2addr v1, v2

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    const/4 v5, -0x2

    const/4 v6, 0x1

    if-gt v3, p4, :cond_3

    .line 323
    aget v7, p2, v3

    if-nez v7, :cond_0

    .line 324
    aput-short v2, p0, v3

    goto :goto_2

    :cond_0
    if-gt v7, v0, :cond_1

    const/4 v5, -0x1

    .line 327
    aput-short v5, p0, v3

    :goto_1
    add-int/lit8 v4, v4, 0x1

    sub-int/2addr p3, v7

    goto :goto_2

    :cond_1
    if-gt v7, v1, :cond_2

    .line 332
    aput-short v6, p0, v3

    goto :goto_1

    .line 337
    :cond_2
    aput-short v5, p0, v3

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    shl-int v0, v6, p1

    sub-int v3, v0, v4

    .line 344
    div-int v7, p3, v3

    if-le v7, v1, :cond_6

    mul-int/lit8 v1, p3, 0x3

    mul-int/lit8 v3, v3, 0x2

    .line 346
    div-int/2addr v1, v3

    move v3, v2

    :goto_3
    if-gt v3, p4, :cond_5

    .line 348
    aget-short v7, p0, v3

    if-ne v7, v5, :cond_4

    aget v7, p2, v3

    if-gt v7, v1, :cond_4

    .line 349
    aput-short v6, p0, v3

    add-int/lit8 v4, v4, 0x1

    sub-int/2addr p3, v7

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_5
    sub-int v3, v0, v4

    :cond_6
    add-int/lit8 v0, p4, 0x1

    if-ne v4, v0, :cond_9

    move p1, v2

    move p3, p1

    move v0, p3

    :goto_4
    if-gt p1, p4, :cond_8

    .line 364
    aget v1, p2, p1

    if-le v1, v0, :cond_7

    move p3, p1

    move v0, v1

    :cond_7
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    .line 369
    :cond_8
    aget-short p1, p0, p3

    int-to-short p2, v3

    add-int/2addr p1, p2

    int-to-short p1, p1

    aput-short p1, p0, p3

    return v2

    :cond_9
    if-nez p3, :cond_c

    move p1, v2

    :goto_5
    if-lez v3, :cond_b

    .line 376
    aget-short p2, p0, p1

    if-lez p2, :cond_a

    add-int/lit8 v3, v3, -0x1

    add-int/lit8 p2, p2, 0x1

    int-to-short p2, p2

    .line 378
    aput-short p2, p0, p1

    :cond_a
    add-int/lit8 p1, p1, 0x1

    .line 375
    rem-int/2addr p1, v0

    goto :goto_5

    :cond_b
    return v2

    :cond_c
    rsub-int/lit8 p1, p1, 0x3e

    int-to-long v0, p1

    const-wide/16 v7, 0x1

    sub-long v9, v0, v7

    long-to-int p1, v9

    shl-long v9, v7, p1

    sub-long/2addr v9, v7

    long-to-int p1, v0

    shl-long v0, v7, p1

    int-to-long v3, v3

    mul-long/2addr v0, v3

    add-long/2addr v0, v9

    int-to-long v3, p3

    .line 387
    div-long/2addr v0, v3

    move p3, v2

    :goto_6
    if-gt p3, p4, :cond_f

    .line 390
    aget-short v3, p0, p3

    if-ne v3, v5, :cond_e

    .line 391
    aget v3, p2, p3

    int-to-long v3, v3

    mul-long/2addr v3, v0

    add-long/2addr v3, v9

    ushr-long v7, v9, p1

    long-to-int v7, v7

    ushr-long v8, v3, p1

    long-to-int v8, v8

    sub-int/2addr v8, v7

    if-lt v8, v6, :cond_d

    int-to-short v7, v8

    .line 399
    aput-short v7, p0, p3

    move-wide v9, v3

    goto :goto_7

    .line 397
    :cond_d
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    :cond_e
    :goto_7
    add-int/lit8 p3, p3, 0x1

    goto :goto_6

    :cond_f
    return v2
.end method

.method public static optimalTableLog(III)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "maxTableLog",
            "inputSize",
            "maxSymbol"
        }
    .end annotation

    const/4 v0, 0x1

    if-le p1, v0, :cond_0

    add-int/lit8 v0, p1, -0x1

    .line 246
    invoke-static {v0}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 249
    invoke-static {p1, p2}, Lio/airlift/compress/zstd/Util;->minTableLog(II)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 p1, 0x5

    .line 251
    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/16 p1, 0xc

    .line 252
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    .line 241
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public static writeNormalizedCounts(Ljava/lang/Object;JI[SII)I
    .locals 21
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
            "outputBase",
            "outputAddress",
            "outputSize",
            "normalizedCounts",
            "maxSymbol",
            "tableLog"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p6

    const/16 v2, 0xc

    const/4 v4, 0x1

    if-gt v1, v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 409
    :goto_0
    const-string v5, "FSE table too large"

    invoke-static {v2, v5}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    const/4 v2, 0x5

    if-lt v1, v2, :cond_1

    move v2, v4

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 410
    :goto_1
    const-string v5, "FSE table too small"

    invoke-static {v2, v5}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    move/from16 v2, p3

    int-to-long v5, v2

    add-long v5, p1, v5

    shl-int v2, v4, v1

    add-int/lit8 v7, v1, -0x5

    add-int/lit8 v8, v2, 0x1

    add-int/2addr v1, v4

    const/4 v9, 0x4

    move-wide/from16 v10, p1

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 430
    :goto_2
    const-string v14, "Output buffer too small"

    if-le v8, v4, :cond_11

    const/16 v3, 0x10

    if-eqz v12, :cond_8

    move v12, v13

    .line 440
    :goto_3
    aget-short v17, p4, v12

    if-nez v17, :cond_2

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_2
    :goto_4
    const-wide/16 v17, 0x2

    add-int/lit8 v15, v13, 0x18

    if-lt v12, v15, :cond_4

    const v13, 0xffff

    shl-int/2addr v13, v9

    or-int/2addr v7, v13

    add-long v19, v10, v17

    cmp-long v13, v19, v5

    if-gtz v13, :cond_3

    move v13, v4

    goto :goto_5

    :cond_3
    const/4 v13, 0x0

    .line 448
    :goto_5
    invoke-static {v13, v14}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    .line 450
    sget-object v13, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move/from16 v16, v4

    int-to-short v4, v7

    invoke-virtual {v13, v0, v10, v11, v4}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    ushr-int/2addr v7, v3

    move v13, v15

    move/from16 v4, v16

    move-wide/from16 v10, v19

    goto :goto_4

    :cond_4
    move/from16 v16, v4

    :goto_6
    add-int/lit8 v4, v13, 0x3

    if-lt v12, v4, :cond_5

    const/4 v13, 0x3

    shl-int/2addr v13, v9

    or-int/2addr v7, v13

    add-int/lit8 v9, v9, 0x2

    move v13, v4

    goto :goto_6

    :cond_5
    sub-int v4, v12, v13

    shl-int/2addr v4, v9

    or-int/2addr v7, v4

    add-int/lit8 v4, v9, 0x2

    if-le v4, v3, :cond_7

    add-long v19, v10, v17

    cmp-long v4, v19, v5

    if-gtz v4, :cond_6

    move/from16 v4, v16

    goto :goto_7

    :cond_6
    const/4 v4, 0x0

    .line 470
    :goto_7
    invoke-static {v4, v14}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    .line 472
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-short v13, v7

    invoke-virtual {v4, v0, v10, v11, v13}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    ushr-int/lit8 v7, v7, 0x10

    add-int/lit8 v9, v9, -0xe

    move v13, v12

    move-wide/from16 v10, v19

    goto :goto_8

    :cond_7
    move v9, v4

    move v13, v12

    goto :goto_8

    :cond_8
    move/from16 v16, v4

    const-wide/16 v17, 0x2

    :goto_8
    add-int/lit8 v4, v13, 0x1

    .line 480
    aget-short v12, p4, v13

    mul-int/lit8 v13, v2, 0x2

    add-int/lit8 v13, v13, -0x1

    sub-int/2addr v13, v8

    if-gez v12, :cond_9

    neg-int v15, v12

    goto :goto_9

    :cond_9
    move v15, v12

    :goto_9
    sub-int/2addr v8, v15

    add-int/lit8 v12, v12, 0x1

    if-lt v12, v2, :cond_a

    add-int/2addr v12, v13

    :cond_a
    shl-int v15, v12, v9

    or-int/2addr v7, v15

    add-int/2addr v9, v1

    if-ge v12, v13, :cond_b

    move/from16 v13, v16

    goto :goto_a

    :cond_b
    const/4 v13, 0x0

    :goto_a
    sub-int/2addr v9, v13

    move/from16 v13, v16

    if-ne v12, v13, :cond_c

    move v12, v13

    goto :goto_b

    :cond_c
    const/4 v12, 0x0

    :goto_b
    if-lt v8, v13, :cond_10

    :goto_c
    if-ge v8, v2, :cond_d

    add-int/lit8 v1, v1, -0x1

    shr-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_d
    if-le v9, v3, :cond_f

    add-long v17, v10, v17

    cmp-long v3, v17, v5

    if-gtz v3, :cond_e

    const/4 v13, 0x1

    goto :goto_d

    :cond_e
    const/4 v13, 0x0

    .line 503
    :goto_d
    invoke-static {v13, v14}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    .line 505
    sget-object v3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-short v13, v7

    invoke-virtual {v3, v0, v10, v11, v13}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    ushr-int/lit8 v3, v7, 0x10

    add-int/lit8 v9, v9, -0x10

    move v7, v3

    move-wide/from16 v10, v17

    :cond_f
    move v13, v4

    const/4 v4, 0x1

    goto/16 :goto_2

    .line 493
    :cond_10
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_11
    const-wide/16 v17, 0x2

    add-long v1, v10, v17

    cmp-long v1, v1, v5

    if-gtz v1, :cond_12

    const/4 v1, 0x1

    goto :goto_e

    :cond_12
    const/4 v1, 0x0

    .line 514
    :goto_e
    invoke-static {v1, v14}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    .line 515
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-short v2, v7

    invoke-virtual {v1, v0, v10, v11, v2}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    add-int/lit8 v9, v9, 0x7

    .line 516
    div-int/lit8 v9, v9, 0x8

    int-to-long v0, v9

    add-long/2addr v10, v0

    const/16 v16, 0x1

    add-int/lit8 v0, p5, 0x1

    if-gt v13, v0, :cond_13

    move/from16 v3, v16

    goto :goto_f

    :cond_13
    const/4 v3, 0x0

    .line 518
    :goto_f
    const-string v0, "Error"

    invoke-static {v3, v0}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    sub-long v10, v10, p1

    long-to-int v0, v10

    return v0
.end method
