.class public final Lio/airlift/compress/lz4/Lz4RawCompressor;
.super Ljava/lang/Object;
.source "Lz4RawCompressor.java"


# static fields
.field private static final COPY_LENGTH:I = 0x8

.field private static final HASH_LOG:I = 0xc

.field private static final MATCH_FIND_LIMIT:I = 0xc

.field private static final MAX_DISTANCE:I = 0xffff

.field private static final MAX_INPUT_SIZE:I = 0x7e000000

.field public static final MAX_TABLE_SIZE:I = 0x1000

.field private static final MIN_LENGTH:I = 0xd

.field private static final MIN_TABLE_SIZE:I = 0x10

.field private static final ML_BITS:I = 0x4

.field private static final ML_MASK:I = 0xf

.field private static final RUN_BITS:I = 0x4

.field private static final RUN_MASK:I = 0xf

.field private static final SKIP_TRIGGER:I = 0x6


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compress(Ljava/lang/Object;JILjava/lang/Object;JJ[I)I
    .locals 34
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
            "inputLength",
            "outputBase",
            "outputAddress",
            "maxOutputLength",
            "table"
        }
    .end annotation

    move/from16 v0, p3

    move-object/from16 v7, p9

    .line 77
    invoke-static {v0}, Lio/airlift/compress/lz4/Lz4RawCompressor;->computeTableSize(I)I

    move-result v1

    const/4 v8, 0x0

    .line 78
    invoke-static {v7, v8, v1, v8}, Ljava/util/Arrays;->fill([IIII)V

    const/4 v9, 0x1

    add-int/lit8 v10, v1, -0x1

    const/high16 v1, 0x7e000000

    if-gt v0, v1, :cond_9

    .line 86
    invoke-static {v0}, Lio/airlift/compress/lz4/Lz4RawCompressor;->maxCompressedLength(I)I

    move-result v1

    int-to-long v1, v1

    cmp-long v1, p7, v1

    if-ltz v1, :cond_8

    int-to-long v1, v0

    add-long v11, p1, v1

    const-wide/16 v1, 0xc

    sub-long v13, v11, v1

    const-wide/16 v1, 0x5

    sub-long v15, v11, v1

    const/16 v1, 0xd

    if-ge v0, v1, :cond_0

    sub-long v6, v11, p1

    move-object/from16 v3, p0

    move-wide/from16 v4, p1

    move-object/from16 v0, p4

    move-wide/from16 v1, p5

    .line 98
    invoke-static/range {v0 .. v7}, Lio/airlift/compress/lz4/Lz4RawCompressor;->emitLastLiteral(Ljava/lang/Object;JLjava/lang/Object;JJ)J

    move-result-wide v3

    sub-long v3, v3, p5

    long-to-int v0, v3

    return v0

    :cond_0
    move-object/from16 v3, p0

    move-wide/from16 v0, p1

    .line 106
    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v3, v0, v1}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5, v10}, Lio/airlift/compress/lz4/Lz4RawCompressor;->hash(JI)I

    move-result v2

    const-wide/16 v4, 0x0

    long-to-int v4, v4

    aput v4, v7, v2

    const-wide/16 v25, 0x1

    add-long v4, v0, v25

    .line 109
    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v3, v4, v5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9, v10}, Lio/airlift/compress/lz4/Lz4RawCompressor;->hash(JI)I

    move-result v2

    move-wide/from16 v17, p5

    move-wide v8, v4

    const/16 v27, 0x0

    move-wide v4, v0

    :goto_0
    const/16 v6, 0x40

    const/4 v0, 0x1

    :goto_1
    int-to-long v0, v0

    add-long/2addr v0, v8

    add-int/lit8 v19, v6, 0x1

    ushr-int/lit8 v6, v6, 0x6

    cmp-long v20, v0, v13

    if-lez v20, :cond_1

    sub-long v6, v11, v4

    move-object/from16 v0, p4

    move-wide/from16 v1, v17

    .line 127
    invoke-static/range {v0 .. v7}, Lio/airlift/compress/lz4/Lz4RawCompressor;->emitLastLiteral(Ljava/lang/Object;JLjava/lang/Object;JJ)J

    move-result-wide v0

    sub-long v0, v0, p5

    long-to-int v0, v0

    return v0

    :cond_1
    move-wide/from16 v32, v4

    move v4, v6

    move-wide/from16 v5, v17

    move-wide/from16 v17, v32

    move/from16 p3, v2

    .line 131
    aget v2, v7, p3

    move-wide/from16 p7, v5

    move v6, v4

    int-to-long v4, v2

    add-long v4, p1, v4

    .line 132
    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move/from16 v20, v6

    invoke-virtual {v2, v3, v0, v1}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-static {v6, v7, v10}, Lio/airlift/compress/lz4/Lz4RawCompressor;->hash(JI)I

    move-result v7

    move-wide/from16 v21, v0

    sub-long v0, v8, p1

    long-to-int v0, v0

    .line 135
    aput v0, p9, p3

    .line 137
    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v3, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    sget-object v1, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, v3, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    if-ne v0, v1, :cond_7

    const-wide/32 v28, 0xffff

    add-long v0, v4, v28

    cmp-long v0, v0, v8

    if-ltz v0, :cond_7

    move-wide/from16 v19, v8

    move-wide v8, v4

    :goto_2
    cmp-long v0, v19, v17

    if-lez v0, :cond_2

    cmp-long v0, v8, p1

    if-lez v0, :cond_2

    .line 140
    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sub-long v1, v19, v25

    invoke-virtual {v0, v3, v1, v2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    sget-object v4, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sub-long v5, v8, v25

    invoke-virtual {v4, v3, v5, v6}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    if-ne v0, v4, :cond_2

    move-wide/from16 v19, v1

    move-wide v8, v5

    goto :goto_2

    :cond_2
    sub-long v0, v19, v17

    long-to-int v4, v0

    move-object/from16 v1, p4

    move-wide/from16 v5, p7

    move-object v0, v3

    move-wide/from16 v2, v17

    .line 148
    invoke-static/range {v0 .. v6}, Lio/airlift/compress/lz4/Lz4RawCompressor;->emitLiteral(Ljava/lang/Object;Ljava/lang/Object;JIJ)J

    move-result-wide v2

    move-wide/from16 v30, v19

    move-wide/from16 v18, v2

    move-wide/from16 v20, v5

    :goto_3
    const-wide/16 v0, 0x4

    move-wide v3, v0

    add-long v1, v30, v3

    add-long v5, v8, v3

    move-object/from16 v0, p0

    move-wide v3, v15

    .line 153
    invoke-static/range {v0 .. v6}, Lio/airlift/compress/lz4/Lz4RawCompressor;->count(Ljava/lang/Object;JJJ)I

    move-result v1

    move-object v3, v0

    sub-long v4, v30, v8

    long-to-int v0, v4

    int-to-short v0, v0

    int-to-long v4, v1

    move-object/from16 v17, p4

    move/from16 v22, v0

    move-wide/from16 v23, v4

    .line 154
    invoke-static/range {v17 .. v24}, Lio/airlift/compress/lz4/Lz4RawCompressor;->emitMatch(Ljava/lang/Object;JJSJ)J

    move-result-wide v4

    add-int/lit8 v1, v1, 0x4

    int-to-long v0, v1

    add-long v0, v30, v0

    cmp-long v2, v0, v13

    if-lez v2, :cond_3

    move-object/from16 v6, p4

    move-wide/from16 p7, v0

    move-wide/from16 v8, p7

    move v2, v7

    const/4 v7, 0x0

    const/16 v27, 0x1

    goto :goto_5

    :cond_3
    const-wide/16 v8, 0x2

    sub-long v8, v0, v8

    .line 167
    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move/from16 p3, v7

    invoke-virtual {v2, v3, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-static {v6, v7, v10}, Lio/airlift/compress/lz4/Lz4RawCompressor;->hash(JI)I

    move-result v2

    sub-long v8, v8, p1

    long-to-int v6, v8

    aput v6, p9, v2

    .line 170
    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v3, v0, v1}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-static {v6, v7, v10}, Lio/airlift/compress/lz4/Lz4RawCompressor;->hash(JI)I

    move-result v2

    .line 171
    aget v6, p9, v2

    int-to-long v6, v6

    add-long v8, p1, v6

    sub-long v6, v0, p1

    long-to-int v6, v6

    .line 172
    aput v6, p9, v2

    add-long v6, v8, v28

    cmp-long v2, v6, v0

    if-ltz v2, :cond_5

    .line 174
    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v3, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v2

    sget-object v6, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, v3, v0, v1}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v6

    if-eq v2, v6, :cond_4

    goto :goto_4

    :cond_4
    add-long v18, v4, v25

    .line 182
    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-object/from16 v6, p4

    const/4 v7, 0x0

    invoke-virtual {v2, v6, v4, v5, v7}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    move/from16 v7, p3

    move-wide/from16 v30, v0

    move-wide/from16 v20, v4

    goto/16 :goto_3

    :cond_5
    :goto_4
    move-object/from16 v6, p4

    const/4 v7, 0x0

    add-long v8, v0, v25

    .line 176
    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide/from16 p7, v0

    invoke-virtual {v2, v3, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-static {v0, v1, v10}, Lio/airlift/compress/lz4/Lz4RawCompressor;->hash(JI)I

    move-result v0

    move v2, v0

    :goto_5
    if-eqz v27, :cond_6

    sub-long v11, v11, p7

    move-wide v1, v4

    move-object v0, v6

    move-wide v6, v11

    move-wide/from16 v4, p7

    .line 188
    invoke-static/range {v0 .. v7}, Lio/airlift/compress/lz4/Lz4RawCompressor;->emitLastLiteral(Ljava/lang/Object;JLjava/lang/Object;JJ)J

    move-result-wide v0

    sub-long v0, v0, p5

    long-to-int v0, v0

    return v0

    :cond_6
    move-wide/from16 v17, v4

    move-wide/from16 v4, p7

    move-object/from16 v3, p0

    move-wide/from16 v0, p1

    move-object/from16 v7, p9

    goto/16 :goto_0

    :cond_7
    move-wide/from16 v5, p7

    move/from16 p3, v7

    const/4 v7, 0x0

    move-wide/from16 v2, v17

    move-wide/from16 v17, v5

    move-wide v4, v2

    move-object/from16 v3, p0

    move/from16 v2, p3

    move-object/from16 v7, p9

    move/from16 v6, v19

    move/from16 v0, v20

    move-wide/from16 v8, v21

    goto/16 :goto_1

    .line 87
    :cond_8
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Max output length must be larger than "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lio/airlift/compress/lz4/Lz4RawCompressor;->maxCompressedLength(I)I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 83
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Max input length exceeded"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static computeTableSize(I)I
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

    .line 306
    invoke-static {p0}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result p0

    shl-int/lit8 p0, p0, 0x1

    const/16 v0, 0x1000

    .line 309
    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static count(Ljava/lang/Object;JJJ)I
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

    .line 249
    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, p0, p5, p6}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p0, p1, p2}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    xor-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 251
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

    .line 259
    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, p0, p5, p6}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    sget-object v1, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, p0, p1, p2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v1

    if-ne v0, v1, :cond_2

    add-int/lit8 p4, p4, 0x1

    const-wide/16 v0, 0x1

    add-long/2addr p5, v0

    add-long/2addr p1, v0

    goto :goto_1

    :cond_2
    return p4
.end method

.method private static emitLastLiteral(Ljava/lang/Object;JLjava/lang/Object;JJ)J
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "outputBase",
            "outputAddress",
            "inputBase",
            "inputAddress",
            "length"
        }
    .end annotation

    move-wide v7, p6

    .line 275
    invoke-static {p0, p1, p2, v7, v8}, Lio/airlift/compress/lz4/Lz4RawCompressor;->encodeRunLength(Ljava/lang/Object;JJ)J

    move-result-wide v5

    .line 276
    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-object v4, p0

    move-object v1, p3

    move-wide v2, p4

    invoke-virtual/range {v0 .. v8}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    add-long/2addr v5, p6

    return-wide v5
.end method

.method private static emitLiteral(Ljava/lang/Object;Ljava/lang/Object;JIJ)J
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "inputBase",
            "outputBase",
            "input",
            "literalLength",
            "output"
        }
    .end annotation

    int-to-long v0, p4

    .line 195
    invoke-static {p1, p5, p6, v0, v1}, Lio/airlift/compress/lz4/Lz4RawCompressor;->encodeRunLength(Ljava/lang/Object;JJ)J

    move-result-wide p4

    add-long/2addr v0, p4

    move-wide v4, p4

    .line 199
    :goto_0
    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object p4, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p4, p0, p2, p3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    const-wide/16 p4, 0x8

    add-long/2addr p2, p4

    add-long/2addr v4, p4

    cmp-long p1, v4, v0

    if-ltz p1, :cond_0

    return-wide v0

    :cond_0
    move-object p1, v3

    goto :goto_0
.end method

.method private static emitMatch(Ljava/lang/Object;JJSJ)J
    .locals 5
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
            "tokenAddress",
            "offset",
            "matchLength"
        }
    .end annotation

    .line 211
    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, p0, p1, p2, p5}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    const-wide/16 v0, 0x2

    add-long/2addr p1, v0

    const-wide/16 v2, 0xf

    cmp-long p5, p6, v2

    if-ltz p5, :cond_2

    .line 216
    sget-object p5, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v4, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, p0, p3, p4}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    or-int/lit8 v4, v4, 0xf

    int-to-byte v4, v4

    invoke-virtual {p5, p0, p3, p4, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    sub-long/2addr p6, v2

    :goto_0
    const-wide/16 p3, 0x1fe

    cmp-long p5, p6, p3

    const/4 v2, -0x1

    if-ltz p5, :cond_0

    .line 219
    sget-object p5, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p5, p0, p1, p2, v2}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    add-long/2addr p1, v0

    sub-long/2addr p6, p3

    goto :goto_0

    :cond_0
    const-wide/16 p3, 0xff

    cmp-long p5, p6, p3

    const-wide/16 v0, 0x1

    if-ltz p5, :cond_1

    .line 224
    sget-object p5, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v3, p1, v0

    invoke-virtual {p5, p0, p1, p2, v2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    sub-long/2addr p6, p3

    move-wide p1, v3

    .line 227
    :cond_1
    sget-object p3, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v0, p1

    long-to-int p4, p6

    int-to-byte p4, p4

    invoke-virtual {p3, p0, p1, p2, p4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide v0

    .line 230
    :cond_2
    sget-object p5, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, p0, p3, p4}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    int-to-long v0, v0

    or-long/2addr p6, v0

    long-to-int p6, p6

    int-to-byte p6, p6

    invoke-virtual {p5, p0, p3, p4, p6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide p1
.end method

.method private static encodeRunLength(Ljava/lang/Object;JJ)J
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0,
            0x10
        }
        names = {
            "base",
            "output",
            "length"
        }
    .end annotation

    const-wide/16 v0, 0xf

    cmp-long v2, p3, v0

    const-wide/16 v3, 0x1

    if-ltz v2, :cond_1

    .line 287
    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v5, p1, v3

    const/16 v7, -0x10

    invoke-virtual {v2, p0, p1, p2, v7}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    sub-long/2addr p3, v0

    :goto_0
    const-wide/16 p1, 0xff

    cmp-long v0, p3, p1

    if-ltz v0, :cond_0

    .line 291
    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v1, v5, v3

    const/4 v7, -0x1

    invoke-virtual {v0, p0, v5, v6, v7}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    sub-long/2addr p3, p1

    move-wide v5, v1

    goto :goto_0

    .line 294
    :cond_0
    sget-object p1, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v3, v5

    long-to-int p2, p3

    int-to-byte p2, p2

    invoke-virtual {p1, p0, v5, v6, p2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide v3

    .line 297
    :cond_1
    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v3, p1

    const/4 v1, 0x4

    shl-long/2addr p3, v1

    long-to-int p3, p3

    int-to-byte p3, p3

    invoke-virtual {v0, p0, p1, p2, p3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide v3
.end method

.method private static hash(JI)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "value",
            "mask"
        }
    .end annotation

    const-wide v0, 0xcf1bbcdcbbL

    mul-long/2addr p0, v0

    const/16 v0, 0x1c

    ushr-long/2addr p0, v0

    int-to-long v0, p2

    and-long/2addr p0, v0

    long-to-int p0, p0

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

    .line 65
    div-int/lit16 v0, p0, 0xff

    add-int/2addr p0, v0

    add-int/lit8 p0, p0, 0x10

    return p0
.end method
