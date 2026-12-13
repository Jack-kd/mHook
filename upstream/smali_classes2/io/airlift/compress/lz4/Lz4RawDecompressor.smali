.class public final Lio/airlift/compress/lz4/Lz4RawDecompressor;
.super Ljava/lang/Object;
.source "Lz4RawDecompressor.java"


# static fields
.field private static final DEC_32_TABLE:[I

.field private static final DEC_64_TABLE:[I

.field private static final OFFSET_SIZE:I = 0x2

.field private static final TOKEN_SIZE:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x8

    .line 27
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lio/airlift/compress/lz4/Lz4RawDecompressor;->DEC_32_TABLE:[I

    .line 28
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lio/airlift/compress/lz4/Lz4RawDecompressor;->DEC_64_TABLE:[I

    return-void

    nop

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
.end method

.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decompress(Ljava/lang/Object;JJLjava/lang/Object;JJ)I
    .locals 33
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

    move-wide/from16 v2, p1

    const-wide/16 v10, 0x8

    sub-long v12, p8, v10

    cmp-long v0, v2, p3

    if-eqz v0, :cond_18

    cmp-long v0, p6, p8

    const/4 v14, 0x0

    const-wide/16 v15, 0x1

    if-nez v0, :cond_1

    sub-long v4, p3, v2

    cmp-long v0, v4, v15

    if-nez v0, :cond_0

    .line 53
    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v1, v2, v3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    if-nez v0, :cond_0

    return v14

    :cond_0
    const/4 v0, -0x1

    return v0

    :cond_1
    move-wide/from16 v6, p6

    move-wide v4, v2

    :goto_0
    cmp-long v0, v4, p3

    if-gez v0, :cond_17

    .line 60
    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v8, v4, v15

    invoke-virtual {v0, v1, v4, v5}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    and-int/lit16 v4, v0, 0xff

    ushr-int/lit8 v4, v4, 0x4

    const/16 v5, 0xf

    move-wide/from16 v17, v10

    const/16 v10, 0xff

    if-ne v4, v5, :cond_5

    cmp-long v11, v8, p3

    if-gez v11, :cond_4

    .line 70
    :goto_1
    sget-object v11, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v19, v8, v15

    invoke-virtual {v11, v1, v8, v9}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v8

    and-int/2addr v8, v10

    add-int/2addr v4, v8

    if-ne v8, v10, :cond_3

    const-wide/16 v8, 0xf

    sub-long v8, p3, v8

    cmp-long v8, v19, v8

    if-ltz v8, :cond_2

    goto :goto_2

    :cond_2
    move-wide/from16 v8, v19

    goto :goto_1

    :cond_3
    :goto_2
    move-wide/from16 v8, v19

    goto :goto_3

    .line 66
    :cond_4
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long/2addr v8, v2

    invoke-direct {v0, v8, v9}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_5
    :goto_3
    move v11, v4

    if-ltz v11, :cond_16

    move v4, v5

    move-wide v5, v6

    move-wide v2, v8

    int-to-long v7, v11

    move-wide/from16 v19, v15

    add-long v14, v2, v7

    move/from16 v22, v11

    add-long v10, v5, v7

    const-wide/16 v23, 0xc

    sub-long v23, p8, v23

    cmp-long v9, v10, v23

    if-gtz v9, :cond_13

    sub-long v25, p3, v17

    cmp-long v9, v14, v25

    if-lez v9, :cond_6

    goto/16 :goto_b

    :cond_6
    move-wide v6, v5

    const/16 v25, 0x0

    move v5, v4

    .line 101
    :goto_4
    sget-object v4, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v8, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v8, v1, v2, v3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    move/from16 v26, v0

    move v0, v5

    move-object/from16 v5, p5

    invoke-virtual/range {v4 .. v9}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-long v6, v6, v17

    add-long v2, v2, v17

    const/16 v4, 0x8

    add-int/lit8 v8, v25, 0x8

    move/from16 v9, v22

    if-lt v8, v9, :cond_12

    .line 113
    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v1, v14, v15}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v2

    const v3, 0xffff

    and-int/2addr v2, v3

    const-wide/16 v6, 0x2

    add-long/2addr v14, v6

    int-to-long v8, v2

    sub-long v8, v10, v8

    cmp-long v3, v8, p6

    if-ltz v3, :cond_11

    and-int/lit8 v3, v26, 0xf

    const-wide/16 v25, 0x5

    if-ne v3, v0, :cond_9

    :goto_5
    sub-long v27, p3, v25

    cmp-long v0, v14, v27

    if-gtz v0, :cond_8

    .line 130
    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v27, v14, v19

    invoke-virtual {v0, v1, v14, v15}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    const/16 v14, 0xff

    and-int/2addr v0, v14

    add-int/2addr v3, v0

    if-eq v0, v14, :cond_7

    goto :goto_6

    :cond_7
    move-wide/from16 v14, v27

    goto :goto_5

    .line 127
    :cond_8
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v14, v14, p1

    invoke-direct {v0, v14, v15}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_9
    move-wide/from16 v27, v14

    :goto_6
    add-int/lit8 v0, v3, 0x4

    if-ltz v0, :cond_10

    int-to-long v14, v0

    add-long/2addr v14, v10

    if-ge v2, v4, :cond_a

    .line 148
    sget-object v0, Lio/airlift/compress/lz4/Lz4RawDecompressor;->DEC_32_TABLE:[I

    aget v0, v0, v2

    .line 149
    sget-object v21, Lio/airlift/compress/lz4/Lz4RawDecompressor;->DEC_64_TABLE:[I

    aget v2, v21, v2

    .line 151
    sget-object v4, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide/from16 v29, v6

    sget-object v6, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, v5, v8, v9}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v6

    invoke-virtual {v4, v5, v10, v11, v6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 152
    sget-object v4, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v6, v10, v19

    sget-object v1, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide/from16 v31, v10

    add-long v10, v8, v19

    invoke-virtual {v1, v5, v10, v11}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v1

    invoke-virtual {v4, v5, v6, v7, v1}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 153
    sget-object v1, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v10, v31, v29

    sget-object v4, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v6, v8, v29

    invoke-virtual {v4, v5, v6, v7}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    invoke-virtual {v1, v5, v10, v11, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 154
    sget-object v1, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v6, 0x3

    add-long v10, v31, v6

    sget-object v4, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v6, v8

    invoke-virtual {v4, v5, v6, v7}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    invoke-virtual {v1, v5, v10, v11, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    const-wide/16 v6, 0x4

    add-long v10, v31, v6

    int-to-long v0, v0

    add-long/2addr v8, v0

    .line 158
    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v1, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, v5, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    invoke-virtual {v0, v5, v10, v11, v1}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    add-long v10, v31, v17

    int-to-long v0, v2

    sub-long/2addr v8, v0

    const/16 v22, 0x8

    goto :goto_7

    :cond_a
    move-wide/from16 v31, v10

    .line 163
    sget-object v4, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v5, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    move-wide v10, v8

    move-wide/from16 v6, v31

    const/16 v22, 0x8

    move-wide v8, v0

    invoke-virtual/range {v4 .. v9}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-long v8, v10, v17

    add-long v10, v31, v17

    :goto_7
    cmp-long v0, v14, v23

    if-lez v0, :cond_d

    sub-long v0, p8, v25

    cmp-long v0, v14, v0

    if-gtz v0, :cond_c

    move-wide v0, v8

    move-wide v6, v10

    :goto_8
    cmp-long v2, v6, v12

    if-gez v2, :cond_b

    .line 174
    sget-object v4, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v5, v0, v1}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-virtual/range {v4 .. v9}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-long v0, v0, v17

    add-long v6, v6, v17

    goto :goto_8

    :cond_b
    :goto_9
    cmp-long v2, v6, v14

    if-gez v2, :cond_e

    .line 180
    sget-object v2, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v3, v6, v19

    sget-object v8, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v9, v0, v19

    invoke-virtual {v8, v5, v0, v1}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    invoke-virtual {v2, v5, v6, v7, v0}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    move-wide v6, v3

    move-wide v0, v9

    goto :goto_9

    .line 170
    :cond_c
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v1, v27, p1

    const/4 v3, 0x5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "last %s bytes must be literals"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw v0

    :cond_d
    move-wide v0, v8

    move-wide v6, v10

    const/4 v2, 0x0

    .line 186
    :goto_a
    sget-object v4, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v8, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v8, v5, v0, v1}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-virtual/range {v4 .. v9}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-long v6, v6, v17

    add-long v0, v0, v17

    add-int/lit8 v2, v2, 0x8

    add-int/lit8 v4, v3, -0x4

    if-lt v2, v4, :cond_f

    :cond_e
    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide v6, v14

    move-wide/from16 v10, v17

    move-wide/from16 v15, v19

    move-wide/from16 v4, v27

    const/4 v14, 0x0

    goto/16 :goto_0

    :cond_f
    move-object/from16 v5, p5

    goto :goto_a

    .line 137
    :cond_10
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v1, v27, p1

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    .line 118
    :cond_11
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v14, v14, p1

    const-string v1, "offset outside destination buffer"

    invoke-direct {v0, v14, v15, v1}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw v0

    :cond_12
    const/16 v21, 0xff

    move-object/from16 v1, p0

    move v5, v0

    move/from16 v25, v8

    move/from16 v22, v9

    move/from16 v0, v26

    goto/16 :goto_4

    :cond_13
    :goto_b
    move-wide/from16 v31, v10

    cmp-long v0, v31, p8

    if-gtz v0, :cond_15

    cmp-long v0, v14, p3

    if-nez v0, :cond_14

    .line 93
    sget-object v0, Lio/airlift/compress/lz4/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-object/from16 v1, p0

    move-object/from16 v4, p5

    invoke-virtual/range {v0 .. v8}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    move-wide/from16 v6, v31

    goto :goto_c

    .line 89
    :cond_14
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v8, v2, p1

    const-string v1, "all input must be consumed"

    invoke-direct {v0, v8, v9, v1}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw v0

    .line 85
    :cond_15
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v8, v2, p1

    const-string v1, "attempt to write last literal outside of destination buffer"

    invoke-direct {v0, v8, v9, v1}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw v0

    :cond_16
    move-wide v2, v8

    .line 76
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v8, v2, p1

    invoke-direct {v0, v8, v9}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_17
    move-wide v5, v6

    move-wide v6, v5

    :goto_c
    sub-long v6, v6, p6

    long-to-int v0, v6

    return v0

    .line 49
    :cond_18
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    const-wide/16 v1, 0x0

    const-string v3, "input is empty"

    invoke-direct {v0, v1, v2, v3}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw v0
.end method
