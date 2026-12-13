.class public final Lio/airlift/compress/lzo/LzoRawDecompressor;
.super Ljava/lang/Object;
.source "LzoRawDecompressor.java"


# static fields
.field private static final DEC_32_TABLE:[I

.field private static final DEC_64_TABLE:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x8

    .line 26
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lio/airlift/compress/lzo/LzoRawDecompressor;->DEC_32_TABLE:[I

    .line 27
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lio/airlift/compress/lzo/LzoRawDecompressor;->DEC_64_TABLE:[I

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

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decompress(Ljava/lang/Object;JJLjava/lang/Object;JJ)I
    .locals 30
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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lio/airlift/compress/MalformedInputException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v3, p5

    cmp-long v0, p1, p3

    const/4 v9, 0x0

    if-nez v0, :cond_0

    return v9

    :cond_0
    const-wide/16 v10, 0x8

    sub-long v12, p8, v10

    move-wide/from16 v4, p1

    move-wide/from16 v6, p6

    :goto_0
    cmp-long v0, v4, p3

    if-gez v0, :cond_27

    move v2, v9

    const/4 v0, 0x1

    :goto_1
    cmp-long v8, v4, p3

    if-gez v8, :cond_26

    .line 59
    sget-object v8, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v15, 0x1

    move-wide/from16 v17, v10

    add-long v9, v4, v15

    invoke-virtual {v8, v1, v4, v5}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v8

    and-int/lit16 v11, v8, 0xff

    const/16 v19, 0x1

    and-int/lit16 v14, v8, 0xf0

    const-wide/16 v20, 0x2

    move-wide/from16 v22, v15

    const/4 v15, 0x3

    const/16 v16, 0x2

    if-nez v14, :cond_8

    if-nez v2, :cond_4

    and-int/lit8 v0, v8, 0xf

    if-nez v0, :cond_3

    const/16 v0, 0xf

    const/4 v2, 0x0

    :goto_2
    cmp-long v4, v9, p3

    if-gez v4, :cond_2

    .line 92
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v4, v9, v22

    invoke-virtual {v2, v1, v9, v10}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    if-nez v2, :cond_1

    add-int/lit16 v0, v0, 0xff

    move-wide v9, v4

    goto :goto_2

    :cond_1
    move-wide v9, v4

    :cond_2
    add-int/2addr v0, v2

    :cond_3
    add-int/2addr v0, v15

    move v11, v0

    goto :goto_4

    :cond_4
    if-gt v2, v15, :cond_6

    cmp-long v0, v9, p3

    if-gez v0, :cond_5

    and-int/lit8 v0, v8, 0xc

    ushr-int/lit8 v0, v0, 0x2

    .line 115
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v4, v4, v20

    invoke-virtual {v2, v1, v9, v10}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x2

    or-int/2addr v0, v2

    and-int/lit8 v2, v8, 0x3

    move v11, v2

    move-wide v9, v4

    move/from16 v15, v16

    goto/16 :goto_8

    .line 112
    :cond_5
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v9, v9, p1

    invoke-direct {v0, v9, v10}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_6
    cmp-long v0, v9, p3

    if-gez v0, :cond_7

    and-int/lit8 v0, v8, 0xc

    ushr-int/lit8 v0, v0, 0x2

    .line 136
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v4, v4, v20

    invoke-virtual {v2, v1, v9, v10}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x2

    or-int/2addr v0, v2

    or-int/lit16 v0, v0, 0x800

    and-int/lit8 v2, v8, 0x3

    move v11, v2

    :goto_3
    move-wide v9, v4

    goto/16 :goto_8

    .line 133
    :cond_7
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v9, v9, p1

    invoke-direct {v0, v9, v10}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_8
    if-eqz v0, :cond_9

    add-int/lit8 v11, v11, -0x11

    :goto_4
    const/4 v0, 0x0

    const/4 v15, 0x0

    goto/16 :goto_8

    :cond_9
    const/16 v0, 0x10

    const v2, 0xffff

    if-ne v14, v0, :cond_f

    and-int/lit8 v0, v8, 0x7

    if-nez v0, :cond_c

    const/4 v0, 0x7

    const/4 v4, 0x0

    :goto_5
    cmp-long v5, v9, p3

    if-gez v5, :cond_b

    .line 160
    sget-object v4, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v14, v9, v22

    invoke-virtual {v4, v1, v9, v10}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    if-nez v4, :cond_a

    add-int/lit16 v0, v0, 0xff

    move-wide v9, v14

    goto :goto_5

    :cond_a
    move-wide v9, v14

    :cond_b
    add-int/2addr v0, v4

    :cond_c
    add-int/lit8 v15, v0, 0x2

    add-long v4, v9, v20

    cmp-long v0, v4, p3

    if-gtz v0, :cond_e

    .line 171
    sget-object v0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v1, v9, v10}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v0

    and-int/2addr v2, v0

    and-int/lit8 v8, v8, 0x8

    shl-int/lit8 v8, v8, 0xb

    shr-int/lit8 v2, v2, 0x2

    add-int/2addr v8, v2

    if-nez v8, :cond_d

    move-wide/from16 v10, v17

    const/4 v9, 0x0

    goto/16 :goto_0

    :cond_d
    add-int/lit16 v2, v8, 0x3fff

    and-int/lit8 v0, v0, 0x3

    move v11, v0

    move v0, v2

    goto :goto_3

    .line 169
    :cond_e
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v9, v9, p1

    invoke-direct {v0, v9, v10}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_f
    and-int/lit16 v0, v8, 0xe0

    const/16 v14, 0x20

    if-ne v0, v14, :cond_14

    and-int/lit8 v0, v8, 0x1f

    if-nez v0, :cond_12

    const/16 v0, 0x1f

    const/4 v4, 0x0

    :goto_6
    cmp-long v5, v9, p3

    if-gez v5, :cond_11

    .line 201
    sget-object v4, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v24, v9, v22

    invoke-virtual {v4, v1, v9, v10}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    if-nez v4, :cond_10

    add-int/lit16 v0, v0, 0xff

    move-wide/from16 v9, v24

    goto :goto_6

    :cond_10
    move-wide/from16 v9, v24

    :cond_11
    add-int/2addr v0, v4

    :cond_12
    add-int/lit8 v0, v0, 0x2

    add-long v4, v9, v20

    cmp-long v8, v4, p3

    if-gtz v8, :cond_13

    .line 212
    sget-object v8, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v8, v1, v9, v10}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v8

    and-int/2addr v2, v8

    ushr-int/lit8 v2, v2, 0x2

    and-int/2addr v8, v15

    goto :goto_7

    .line 210
    :cond_13
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v9, v9, p1

    invoke-direct {v0, v9, v10}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_14
    and-int/lit16 v2, v8, 0xc0

    if-eqz v2, :cond_25

    ushr-int/lit8 v0, v0, 0x5

    add-int/lit8 v0, v0, 0x1

    cmp-long v2, v9, p3

    if-gez v2, :cond_24

    and-int/lit8 v2, v8, 0x1c

    ushr-int/lit8 v2, v2, 0x2

    .line 239
    sget-object v11, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v4, v4, v20

    invoke-virtual {v11, v1, v9, v10}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v9

    and-int/lit16 v9, v9, 0xff

    shl-int/2addr v9, v15

    or-int/2addr v2, v9

    and-int/lit8 v8, v8, 0x3

    :goto_7
    move v15, v0

    move v0, v2

    move-wide v9, v4

    move v11, v8

    :goto_8
    if-ltz v15, :cond_23

    if-eqz v15, :cond_1d

    add-int/lit8 v0, v0, 0x1

    int-to-long v4, v0

    sub-long v4, v6, v4

    cmp-long v2, v4, p6

    if-ltz v2, :cond_1c

    int-to-long v14, v15

    add-long/2addr v14, v6

    cmp-long v8, v14, p8

    if-gtz v8, :cond_1c

    cmp-long v2, v6, v12

    if-lez v2, :cond_16

    :goto_9
    cmp-long v0, v6, v14

    if-gez v0, :cond_15

    .line 269
    sget-object v0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v20, v6, v22

    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v24, v4, v22

    invoke-virtual {v2, v3, v4, v5}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    invoke-virtual {v0, v3, v6, v7, v2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    move-wide/from16 v6, v20

    move-wide/from16 v4, v24

    goto :goto_9

    :cond_15
    move-wide/from16 v24, v9

    move-wide/from16 v28, v12

    goto/16 :goto_e

    :cond_16
    const/16 v2, 0x8

    if-ge v0, v2, :cond_17

    .line 276
    sget-object v2, Lio/airlift/compress/lzo/LzoRawDecompressor;->DEC_32_TABLE:[I

    aget v2, v2, v0

    .line 277
    sget-object v16, Lio/airlift/compress/lzo/LzoRawDecompressor;->DEC_64_TABLE:[I

    aget v0, v16, v0

    move/from16 v16, v8

    .line 279
    sget-object v8, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide/from16 v24, v9

    sget-object v9, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v9, v3, v4, v5}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v9

    invoke-virtual {v8, v3, v6, v7, v9}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 280
    sget-object v8, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v9, v6, v22

    move-wide/from16 v26, v6

    sget-object v6, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-wide/from16 v28, v12

    add-long v12, v4, v22

    invoke-virtual {v6, v3, v12, v13}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v6

    invoke-virtual {v8, v3, v9, v10, v6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 281
    sget-object v6, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v7, v26, v20

    sget-object v9, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v12, v4, v20

    invoke-virtual {v9, v3, v12, v13}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v9

    invoke-virtual {v6, v3, v7, v8, v9}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 282
    sget-object v6, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v7, 0x3

    add-long v9, v26, v7

    sget-object v12, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v7, v4

    invoke-virtual {v12, v3, v7, v8}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v7

    invoke-virtual {v6, v3, v9, v10, v7}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    const-wide/16 v6, 0x4

    add-long v6, v26, v6

    int-to-long v8, v2

    add-long/2addr v4, v8

    .line 286
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v8, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v8, v3, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v8

    invoke-virtual {v2, v3, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    add-long v6, v26, v17

    int-to-long v8, v0

    sub-long/2addr v4, v8

    goto :goto_a

    :cond_17
    move-wide/from16 v26, v6

    move/from16 v16, v8

    move-wide/from16 v24, v9

    move-wide/from16 v28, v12

    .line 291
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v3, v4, v5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    move-wide v8, v4

    move-wide/from16 v4, v26

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-long v4, v8, v17

    add-long v6, v26, v17

    :goto_a
    cmp-long v0, v14, v28

    if-ltz v0, :cond_1a

    if-gtz v16, :cond_19

    move-wide v8, v4

    move-wide v4, v6

    :goto_b
    cmp-long v0, v4, v28

    if-gez v0, :cond_18

    .line 302
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v3, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-long v8, v8, v17

    add-long v4, v4, v17

    goto :goto_b

    :cond_18
    :goto_c
    cmp-long v0, v4, v14

    if-gez v0, :cond_1b

    .line 308
    sget-object v0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v6, v4, v22

    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v12, v8, v22

    invoke-virtual {v2, v3, v8, v9}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    move-wide v4, v6

    move-wide v8, v12

    goto :goto_c

    .line 298
    :cond_19
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v9, v24, p1

    invoke-direct {v0, v9, v10}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_1a
    move-wide v8, v4

    move-wide v4, v6

    :goto_d
    cmp-long v0, v4, v14

    if-gez v0, :cond_1b

    .line 313
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v3, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-long v8, v8, v17

    add-long v4, v4, v17

    move-object/from16 v3, p5

    goto :goto_d

    :cond_1b
    :goto_e
    move-wide v5, v14

    goto :goto_f

    :cond_1c
    move-wide/from16 v24, v9

    .line 262
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v9, v24, p1

    invoke-direct {v0, v9, v10}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_1d
    move-wide/from16 v26, v6

    move-wide/from16 v24, v9

    move-wide/from16 v28, v12

    move-wide/from16 v5, v26

    :goto_f
    if-ltz v11, :cond_22

    int-to-long v7, v11

    add-long v9, v5, v7

    cmp-long v0, v9, v28

    if-gtz v0, :cond_20

    add-long v2, v24, v7

    sub-long v12, p3, v17

    cmp-long v0, v2, v12

    if-lez v0, :cond_1e

    goto :goto_10

    :cond_1e
    move-wide v4, v5

    move-wide/from16 v12, v24

    .line 340
    :cond_1f
    sget-object v2, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    move-object/from16 v3, p5

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-long v12, v12, v17

    add-long v4, v4, v17

    cmp-long v0, v4, v9

    if-ltz v0, :cond_1f

    sub-long/2addr v4, v9

    sub-long/2addr v12, v4

    goto :goto_11

    :cond_20
    :goto_10
    cmp-long v0, v9, p8

    if-gtz v0, :cond_21

    add-long v12, v24, v7

    cmp-long v0, v12, p3

    if-gtz v0, :cond_21

    .line 333
    sget-object v0, Lio/airlift/compress/lzo/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-object/from16 v4, p5

    move-wide/from16 v2, v24

    invoke-virtual/range {v0 .. v8}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    :goto_11
    move-wide v4, v12

    move-object/from16 v1, p0

    move-object/from16 v3, p5

    move-wide v6, v9

    move v2, v11

    move-wide/from16 v10, v17

    move-wide/from16 v12, v28

    const/4 v0, 0x0

    const/4 v9, 0x0

    goto/16 :goto_1

    .line 329
    :cond_21
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v9, v24, p1

    invoke-direct {v0, v9, v10}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    .line 324
    :cond_22
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v9, v24, p1

    invoke-direct {v0, v9, v10}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_23
    move-wide/from16 v24, v9

    .line 252
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v9, v24, p1

    invoke-direct {v0, v9, v10}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    .line 236
    :cond_24
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v9, v9, p1

    invoke-direct {v0, v9, v10}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    .line 246
    :cond_25
    invoke-static {v11}, Lio/airlift/compress/lzo/LzoRawDecompressor;->toBinary(I)Ljava/lang/String;

    move-result-object v0

    .line 247
    new-instance v1, Lio/airlift/compress/MalformedInputException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid LZO command "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v4, v5, v0}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw v1

    .line 57
    :cond_26
    new-instance v0, Lio/airlift/compress/MalformedInputException;

    sub-long v4, v4, p1

    invoke-direct {v0, v4, v5}, Lio/airlift/compress/MalformedInputException;-><init>(J)V

    throw v0

    :cond_27
    sub-long v6, v6, p6

    long-to-int v0, v6

    return v0
.end method

.method private static toBinary(I)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "command"
        }
    .end annotation

    .line 356
    invoke-static {p0}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%8s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x20

    const/16 v1, 0x30

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 357
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0b"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
