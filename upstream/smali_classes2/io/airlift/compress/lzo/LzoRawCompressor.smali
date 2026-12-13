.class public final Lio/airlift/compress/lzo/LzoRawCompressor;
.super Ljava/lang/Object;
.source "LzoRawCompressor.java"


# static fields
.field private static final COPY_LENGTH:I = 0x8

.field private static final HASH_LOG:I = 0xc

.field public static final LAST_LITERAL_SIZE:I = 0x5

.field private static final MATCH_FIND_LIMIT:I = 0xc

.field private static final MAX_DISTANCE:I = 0xbfff

.field private static final MAX_INPUT_SIZE:I = 0x7e000000

.field public static final MAX_TABLE_SIZE:I = 0x1000

.field private static final MIN_LENGTH:I = 0xd

.field public static final MIN_MATCH:I = 0x4

.field private static final MIN_TABLE_SIZE:I = 0x10

.field private static final ML_BITS:I = 0x4

.field private static final RUN_BITS:I = 0x4

.field private static final RUN_MASK:I = 0xf

.field private static final SKIP_TRIGGER:I = 0x6


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compress(Ljava/lang/Object;JILjava/lang/Object;JJ[I)I
    .locals 32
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

    move-object/from16 v8, p9

    .line 78
    invoke-static {v0}, Lio/airlift/compress/lzo/LzoRawCompressor;->computeTableSize(I)I

    move-result v1

    const/4 v9, 0x0

    .line 79
    invoke-static {v8, v9, v1, v9}, Ljava/util/Arrays;->fill([IIII)V

    const/4 v10, 0x1

    add-int/lit8 v11, v1, -0x1

    const/high16 v1, 0x7e000000

    if-gt v0, v1, :cond_a

    .line 87
    invoke-static {v0}, Lio/airlift/compress/lzo/LzoRawCompressor;->maxCompressedLength(I)I

    move-result v1

    int-to-long v1, v1

    cmp-long v1, p7, v1

    if-ltz v1, :cond_9

    if-nez v0, :cond_0

    return v9

    :cond_0
    int-to-long v1, v0

    add-long v12, p1, v1

    const-wide/16 v1, 0xc

    sub-long v14, v12, v1

    const-wide/16 v1, 0x5

    sub-long v16, v12, v1

    const/16 v1, 0xd

    if-ge v0, v1, :cond_1

    const/4 v0, 0x1

    sub-long v7, v12, p1

    move-object/from16 v4, p0

    move-wide/from16 v5, p1

    move-object/from16 v1, p4

    move-wide/from16 v2, p5

    .line 104
    invoke-static/range {v0 .. v8}, Lio/airlift/compress/lzo/LzoRawCompressor;->emitLastLiteral(ZLjava/lang/Object;JLjava/lang/Object;JJ)J

    move-result-wide v0

    :goto_0
    sub-long v0, v0, p5

    long-to-int v0, v0

    return v0

    :cond_1
    move-object/from16 v4, p0

    move-wide/from16 v0, p1

    .line 112
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v4, v0, v1}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {v2, v3, v11}, Lio/airlift/compress/lzo/LzoRawCompressor;->hash(JI)I

    move-result v2

    const-wide/16 v5, 0x0

    long-to-int v3, v5

    aput v3, v8, v2

    const-wide/16 v18, 0x1

    add-long v2, v0, v18

    .line 115
    sget-object v5, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, v4, v2, v3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v5

    invoke-static {v5, v6, v11}, Lio/airlift/compress/lzo/LzoRawCompressor;->hash(JI)I

    move-result v5

    move-wide/from16 v20, p5

    move v7, v5

    move/from16 v22, v9

    move-wide v5, v2

    move-wide v2, v0

    move v0, v10

    :goto_1
    const/16 v1, 0x40

    move v9, v10

    move/from16 v23, v11

    :goto_2
    int-to-long v10, v9

    add-long v9, v5, v10

    add-int/lit8 v11, v1, 0x1

    ushr-int/lit8 v1, v1, 0x6

    cmp-long v24, v9, v14

    if-lez v24, :cond_2

    sub-long v7, v12, v2

    move-object/from16 v1, p4

    move-wide v5, v2

    move-wide/from16 v2, v20

    .line 134
    invoke-static/range {v0 .. v8}, Lio/airlift/compress/lzo/LzoRawCompressor;->emitLastLiteral(ZLjava/lang/Object;JLjava/lang/Object;JJ)J

    move-result-wide v0

    goto :goto_0

    :cond_2
    move-wide/from16 v30, v20

    move-wide/from16 v20, v2

    move-wide/from16 v2, v30

    move/from16 p3, v0

    .line 139
    aget v0, v8, v7

    move/from16 p7, v1

    int-to-long v0, v0

    add-long v0, p1, v0

    move-wide/from16 v24, v2

    .line 140
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v4, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    move/from16 v8, v23

    invoke-static {v2, v3, v8}, Lio/airlift/compress/lzo/LzoRawCompressor;->hash(JI)I

    move-result v23

    sub-long v2, v5, p1

    long-to-int v2, v2

    .line 143
    aput v2, p9, v7

    .line 145
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v4, v0, v1}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v2

    sget-object v3, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, v4, v5, v6}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    if-ne v2, v3, :cond_8

    const-wide/32 v26, 0xbfff

    add-long v2, v0, v26

    cmp-long v2, v2, v5

    if-ltz v2, :cond_8

    move-wide v9, v0

    :goto_3
    move-wide/from16 v28, v5

    cmp-long v0, v28, v20

    if-lez v0, :cond_3

    cmp-long v0, v9, p1

    if-lez v0, :cond_3

    .line 148
    sget-object v0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sub-long v5, v28, v18

    invoke-virtual {v0, v4, v5, v6}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    sget-object v1, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sub-long v2, v9, v18

    invoke-virtual {v1, v4, v2, v3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v1

    if-ne v0, v1, :cond_3

    move-wide v9, v2

    goto :goto_3

    :cond_3
    sub-long v0, v28, v20

    long-to-int v7, v0

    move/from16 v0, p3

    move-object v1, v4

    move-wide/from16 v2, v20

    move-wide/from16 v5, v24

    move-object/from16 v4, p4

    .line 155
    invoke-static/range {v0 .. v7}, Lio/airlift/compress/lzo/LzoRawCompressor;->emitLiteral(ZLjava/lang/Object;JLjava/lang/Object;JI)J

    move-result-wide v2

    move-wide v0, v9

    move-wide v9, v2

    :goto_4
    sub-long v2, v28, v0

    long-to-int v7, v2

    const-wide/16 v2, 0x4

    add-long v28, v28, v2

    add-long v3, v0, v2

    move-object/from16 v0, p0

    move-wide/from16 v5, v16

    move-wide/from16 v1, v28

    .line 164
    invoke-static/range {v0 .. v6}, Lio/airlift/compress/lzo/LzoRawCompressor;->count(Ljava/lang/Object;JJJ)I

    move-result v3

    move-object v4, v0

    move-wide/from16 p7, v1

    int-to-long v0, v3

    add-long v0, p7, v0

    add-int/lit8 v3, v3, 0x4

    move-object/from16 v2, p4

    .line 168
    invoke-static {v2, v9, v10, v7, v3}, Lio/airlift/compress/lzo/LzoRawCompressor;->emitCopy(Ljava/lang/Object;JII)J

    move-result-wide v9

    cmp-long v3, v0, v14

    if-lez v3, :cond_4

    move-wide/from16 v16, v5

    move/from16 v7, v23

    const/16 v22, 0x1

    move-wide v5, v0

    goto :goto_6

    :cond_4
    const-wide/16 v16, 0x2

    sub-long v2, v0, v16

    .line 178
    sget-object v7, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide/from16 v16, v5

    invoke-virtual {v7, v4, v2, v3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v5

    invoke-static {v5, v6, v8}, Lio/airlift/compress/lzo/LzoRawCompressor;->hash(JI)I

    move-result v5

    sub-long v2, v2, p1

    long-to-int v2, v2

    aput v2, p9, v5

    .line 181
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v4, v0, v1}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {v2, v3, v8}, Lio/airlift/compress/lzo/LzoRawCompressor;->hash(JI)I

    move-result v2

    .line 182
    aget v3, p9, v2

    int-to-long v5, v3

    add-long v5, p1, v5

    move/from16 p3, v2

    sub-long v2, v0, p1

    long-to-int v2, v2

    .line 183
    aput v2, p9, p3

    add-long v2, v5, v26

    cmp-long v2, v2, v0

    if-ltz v2, :cond_6

    .line 185
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v4, v5, v6}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v2

    sget-object v3, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, v4, v0, v1}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    if-eq v2, v3, :cond_5

    goto :goto_5

    :cond_5
    move-wide/from16 v28, v0

    move-wide v0, v5

    goto :goto_4

    :cond_6
    :goto_5
    add-long v2, v0, v18

    .line 187
    sget-object v5, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, v4, v2, v3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v5

    invoke-static {v5, v6, v8}, Lio/airlift/compress/lzo/LzoRawCompressor;->hash(JI)I

    move-result v5

    move v7, v5

    move-wide v5, v2

    :goto_6
    move-wide/from16 v28, v0

    if-eqz v22, :cond_7

    const/4 v0, 0x0

    sub-long v7, v12, v28

    move-object/from16 v1, p4

    move-wide v2, v9

    move-wide/from16 v5, v28

    .line 197
    invoke-static/range {v0 .. v8}, Lio/airlift/compress/lzo/LzoRawCompressor;->emitLastLiteral(ZLjava/lang/Object;JLjava/lang/Object;JJ)J

    move-result-wide v0

    goto/16 :goto_0

    :cond_7
    move-wide v2, v9

    move-object/from16 v4, p0

    move-wide/from16 v20, v2

    move v11, v8

    move-wide/from16 v2, v28

    const/4 v0, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object/from16 v8, p9

    goto/16 :goto_1

    :cond_8
    move/from16 v1, p3

    move-wide/from16 v2, v24

    move-wide/from16 v4, v20

    move-wide/from16 v20, v2

    move-wide v2, v4

    move-object/from16 v4, p0

    move v0, v1

    move-wide v5, v9

    move v1, v11

    move/from16 v7, v23

    move/from16 v9, p7

    move/from16 v23, v8

    move-object/from16 v8, p9

    goto/16 :goto_2

    .line 88
    :cond_9
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Max output length must be larger than "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lio/airlift/compress/lzo/LzoRawCompressor;->maxCompressedLength(I)I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 84
    :cond_a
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

    .line 384
    invoke-static {p0}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result p0

    shl-int/lit8 p0, p0, 0x1

    const/16 v0, 0x1000

    .line 387
    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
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

    .line 208
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p0, p3, p4}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    sget-object v4, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, p0, v0, v1}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    xor-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-eqz v4, :cond_1

    .line 210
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

    .line 218
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p0, p3, p4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v2

    sget-object v3, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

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

    .line 223
    sget-object v4, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, p0, p3, p4}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v4

    sget-object v5, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p0, v0, v1}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v5

    if-ne v4, v5, :cond_4

    const-wide/16 v4, 0x2

    add-long/2addr v0, v4

    add-long/2addr p3, v4

    :cond_4
    cmp-long p5, v0, p5

    if-gez p5, :cond_0

    .line 228
    sget-object p5, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p5, p0, p3, p4}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p3

    sget-object p4, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p4, p0, v0, v1}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p0

    if-ne p3, p0, :cond_0

    add-long/2addr v0, v2

    goto :goto_1
.end method

.method private static emitCopy(Ljava/lang/Object;JII)J
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "outputBase",
            "output",
            "matchOffset",
            "matchLength"
        }
    .end annotation

    const v0, 0xbfff

    if-gt p3, v0, :cond_3

    const/4 v0, 0x1

    if-lt p3, v0, :cond_3

    const/16 v0, 0x8

    if-gt p4, v0, :cond_0

    const/16 v0, 0x800

    if-gt p3, v0, :cond_0

    add-int/lit8 p4, p4, -0x1

    add-int/lit8 p3, p3, -0x1

    .line 324
    sget-object v0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v1, 0x1

    add-long/2addr v1, p1

    shl-int/lit8 p4, p4, 0x5

    and-int/lit8 v3, p3, 0x7

    shl-int/lit8 v3, v3, 0x2

    or-int/2addr p4, v3

    int-to-byte p4, p4

    invoke-virtual {v0, p0, p1, p2, p4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 325
    sget-object p4, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v3, 0x2

    add-long/2addr p1, v3

    ushr-int/lit8 p3, p3, 0x3

    int-to-byte p3, p3

    invoke-virtual {p4, p0, v1, v2, p3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide p1

    :cond_0
    add-int/lit8 v6, p4, -0x2

    const p4, 0x8000

    if-lt p3, p4, :cond_1

    const/4 v7, 0x7

    const/16 v8, 0x18

    move-object v3, p0

    move-wide v4, p1

    .line 335
    invoke-static/range {v3 .. v8}, Lio/airlift/compress/lzo/LzoRawCompressor;->encodeMatchLength(Ljava/lang/Object;JIII)J

    move-result-wide p0

    goto :goto_0

    :cond_1
    move-object v3, p0

    move-wide v4, p1

    const/16 p0, 0x4000

    if-le p3, p0, :cond_2

    const/4 v7, 0x7

    const/16 v8, 0x10

    .line 339
    invoke-static/range {v3 .. v8}, Lio/airlift/compress/lzo/LzoRawCompressor;->encodeMatchLength(Ljava/lang/Object;JIII)J

    move-result-wide p0

    goto :goto_0

    :cond_2
    const/16 v7, 0x1f

    const/16 v8, 0x20

    .line 343
    invoke-static/range {v3 .. v8}, Lio/airlift/compress/lzo/LzoRawCompressor;->encodeMatchLength(Ljava/lang/Object;JIII)J

    move-result-wide p0

    add-int/lit8 p3, p3, -0x1

    .line 349
    :goto_0
    invoke-static {v3, p0, p1, p3}, Lio/airlift/compress/lzo/LzoRawCompressor;->encodeOffset(Ljava/lang/Object;JI)J

    move-result-wide p0

    return-wide p0

    .line 313
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unsupported copy offset: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static emitLastLiteral(ZLjava/lang/Object;JLjava/lang/Object;JJ)J
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x0,
            0x10,
            0x10,
            0x10
        }
        names = {
            "firstLiteral",
            "outputBase",
            "output",
            "inputBase",
            "inputAddress",
            "literalLength"
        }
    .end annotation

    move v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p7

    .line 243
    invoke-static/range {v0 .. v5}, Lio/airlift/compress/lzo/LzoRawCompressor;->encodeLiteralLength(ZLjava/lang/Object;JJ)J

    move-result-wide p0

    move-wide p2, p5

    move-wide p5, p0

    .line 244
    sget-object p0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-object p1, p4

    move-object p4, v1

    invoke-virtual/range {p0 .. p8}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    add-long p0, p5, p7

    .line 249
    sget-object p2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 p3, 0x1

    add-long/2addr p3, p0

    const/16 p5, 0x11

    invoke-virtual {p2, v1, p0, p1, p5}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 250
    sget-object p2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const/4 p5, 0x0

    invoke-virtual {p2, v1, p3, p4, p5}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    const-wide/16 p2, 0x3

    add-long/2addr p0, p2

    return-wide p0
.end method

.method private static emitLiteral(ZLjava/lang/Object;JLjava/lang/Object;JI)J
    .locals 12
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
            "firstLiteral",
            "inputBase",
            "input",
            "outputBase",
            "output",
            "literalLength"
        }
    .end annotation

    move/from16 v0, p7

    int-to-long v4, v0

    move v0, p0

    move-object/from16 v1, p4

    move-wide/from16 v2, p5

    .line 264
    invoke-static/range {v0 .. v5}, Lio/airlift/compress/lzo/LzoRawCompressor;->encodeLiteralLength(ZLjava/lang/Object;JJ)J

    move-result-wide v2

    add-long/2addr v4, v2

    move-wide v8, v2

    .line 268
    :cond_0
    sget-object v6, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object p0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p0, p1, p2, p3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v10

    move-object/from16 v7, p4

    invoke-virtual/range {v6 .. v11}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    const-wide/16 v0, 0x8

    add-long/2addr p2, v0

    add-long/2addr v8, v0

    cmp-long p0, v8, v4

    if-ltz p0, :cond_0

    return-wide v4
.end method

.method private static encodeLiteralLength(ZLjava/lang/Object;JJ)J
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x0,
            0x0
        }
        names = {
            "firstLiteral",
            "outBase",
            "output",
            "length"
        }
    .end annotation

    const-wide/16 v0, 0x1

    if-eqz p0, :cond_0

    const-wide/16 v2, 0xee

    cmp-long p0, p4, v2

    if-gez p0, :cond_0

    .line 284
    sget-object p0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v0, p2

    const-wide/16 v2, 0x11

    add-long/2addr p4, v2

    long-to-int p4, p4

    int-to-byte p4, p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide v0

    :cond_0
    const-wide/16 v2, 0x4

    cmp-long p0, p4, v2

    if-gez p0, :cond_1

    .line 289
    sget-object p0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v0, 0x2

    sub-long v0, p2, v0

    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p1, v0, v1}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    int-to-long v2, v2

    or-long/2addr p4, v2

    long-to-int p4, p4

    int-to-byte p4, p4

    invoke-virtual {p0, p1, v0, v1, p4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide p2

    :cond_1
    const-wide/16 v2, 0x3

    sub-long v2, p4, v2

    const-wide/16 v4, 0xf

    cmp-long p0, v2, v4

    if-lez p0, :cond_3

    .line 294
    sget-object p0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v2, p2, v0

    const/4 v4, 0x0

    invoke-virtual {p0, p1, p2, p3, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    const-wide/16 p2, 0x12

    sub-long/2addr p4, p2

    :goto_0
    const-wide/16 p2, 0xff

    cmp-long p0, p4, p2

    if-lez p0, :cond_2

    .line 298
    sget-object p0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v5, v2, v0

    invoke-virtual {p0, p1, v2, v3, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    sub-long/2addr p4, p2

    move-wide v2, v5

    goto :goto_0

    .line 301
    :cond_2
    sget-object p0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v0, v2

    long-to-int p2, p4

    int-to-byte p2, p2

    invoke-virtual {p0, p1, v2, v3, p2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide v0

    .line 304
    :cond_3
    sget-object p0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v0, p2

    long-to-int p4, v2

    int-to-byte p4, p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide v0
.end method

.method private static encodeMatchLength(Ljava/lang/Object;JIII)J
    .locals 7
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
            "matchLength",
            "baseMatchLength",
            "command"
        }
    .end annotation

    const-wide/16 v0, 0x1

    if-gt p3, p4, :cond_0

    .line 362
    sget-object p4, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v0, p1

    or-int/2addr p3, p5

    int-to-byte p3, p3

    invoke-virtual {p4, p0, p1, p2, p3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide v0

    .line 365
    :cond_0
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v3, p1, v0

    int-to-byte p5, p5

    invoke-virtual {v2, p0, p1, p2, p5}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    sub-int/2addr p3, p4

    int-to-long p1, p3

    :goto_0
    const-wide/16 p3, 0x1fe

    cmp-long p5, p1, p3

    const/4 v2, 0x0

    if-lez p5, :cond_1

    .line 368
    sget-object p5, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p5, p0, v3, v4, v2}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    const-wide/16 v5, 0x2

    add-long/2addr v3, v5

    sub-long/2addr p1, p3

    goto :goto_0

    :cond_1
    const-wide/16 p3, 0xff

    cmp-long p5, p1, p3

    if-lez p5, :cond_2

    .line 373
    sget-object p5, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v5, v3, v0

    invoke-virtual {p5, p0, v3, v4, v2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    sub-long/2addr p1, p3

    move-wide v3, v5

    .line 376
    :cond_2
    sget-object p3, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v0, v3

    long-to-int p1, p1

    int-to-byte p1, p1

    invoke-virtual {p3, p0, v3, v4, p1}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    return-wide v0
.end method

.method private static encodeOffset(Ljava/lang/Object;JI)J
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "outputBase",
            "outputAddress",
            "offset"
        }
    .end annotation

    .line 355
    sget-object v0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    shl-int/lit8 p3, p3, 0x2

    int-to-short p3, p3

    invoke-virtual {v0, p0, p1, p2, p3}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    const-wide/16 v0, 0x2

    add-long/2addr p1, v0

    return-wide p1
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

    .line 66
    div-int/lit16 v0, p0, 0xff

    add-int/2addr p0, v0

    add-int/lit8 p0, p0, 0x10

    return p0
.end method
