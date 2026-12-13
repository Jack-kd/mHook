.class final Lio/airlift/compress/zstd/XxHash64;
.super Ljava/lang/Object;
.source "XxHash64.java"


# static fields
.field private static final BUFFER_ADDRESS:J

.field private static final DEFAULT_SEED:J = 0x0L

.field private static final PRIME64_1:J = -0x61c8864e7a143579L

.field private static final PRIME64_2:J = -0x3d4d51c2d82b14b1L

.field private static final PRIME64_3:J = 0x165667b19e3779f9L

.field private static final PRIME64_4:J = -0x7a1435883d4d519dL

.field private static final PRIME64_5:J = 0x27d4eb2f165667c5L


# instance fields
.field private bodyLength:J

.field private final buffer:[B

.field private bufferSize:I

.field private final seed:J

.field private v1:J

.field private v2:J

.field private v3:J

.field private v4:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 39
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v0, v0

    sput-wide v0, Lio/airlift/compress/zstd/XxHash64;->BUFFER_ADDRESS:J

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 52
    invoke-direct {p0, v0, v1}, Lio/airlift/compress/zstd/XxHash64;-><init>(J)V

    return-void
.end method

.method private constructor <init>(J)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "seed"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    .line 40
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/zstd/XxHash64;->buffer:[B

    .line 57
    iput-wide p1, p0, Lio/airlift/compress/zstd/XxHash64;->seed:J

    const-wide v0, 0x60ea27eeadc0b5d6L    # 7.182221976795547E158

    add-long/2addr v0, p1

    .line 58
    iput-wide v0, p0, Lio/airlift/compress/zstd/XxHash64;->v1:J

    const-wide v0, -0x3d4d51c2d82b14b1L    # -2.053955963005931E13

    add-long/2addr v0, p1

    .line 59
    iput-wide v0, p0, Lio/airlift/compress/zstd/XxHash64;->v2:J

    .line 60
    iput-wide p1, p0, Lio/airlift/compress/zstd/XxHash64;->v3:J

    const-wide v0, -0x61c8864e7a143579L

    sub-long/2addr p1, v0

    .line 61
    iput-wide p1, p0, Lio/airlift/compress/zstd/XxHash64;->v4:J

    return-void
.end method

.method private computeBody()J
    .locals 5

    .line 93
    iget-wide v0, p0, Lio/airlift/compress/zstd/XxHash64;->v1:J

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v0

    iget-wide v2, p0, Lio/airlift/compress/zstd/XxHash64;->v2:J

    const/4 v4, 0x7

    invoke-static {v2, v3, v4}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v2

    add-long/2addr v0, v2

    iget-wide v2, p0, Lio/airlift/compress/zstd/XxHash64;->v3:J

    const/16 v4, 0xc

    invoke-static {v2, v3, v4}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v2

    add-long/2addr v0, v2

    iget-wide v2, p0, Lio/airlift/compress/zstd/XxHash64;->v4:J

    const/16 v4, 0x12

    invoke-static {v2, v3, v4}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v2

    add-long/2addr v0, v2

    .line 95
    iget-wide v2, p0, Lio/airlift/compress/zstd/XxHash64;->v1:J

    invoke-static {v0, v1, v2, v3}, Lio/airlift/compress/zstd/XxHash64;->update(JJ)J

    move-result-wide v0

    .line 96
    iget-wide v2, p0, Lio/airlift/compress/zstd/XxHash64;->v2:J

    invoke-static {v0, v1, v2, v3}, Lio/airlift/compress/zstd/XxHash64;->update(JJ)J

    move-result-wide v0

    .line 97
    iget-wide v2, p0, Lio/airlift/compress/zstd/XxHash64;->v3:J

    invoke-static {v0, v1, v2, v3}, Lio/airlift/compress/zstd/XxHash64;->update(JJ)J

    move-result-wide v0

    .line 98
    iget-wide v2, p0, Lio/airlift/compress/zstd/XxHash64;->v4:J

    invoke-static {v0, v1, v2, v3}, Lio/airlift/compress/zstd/XxHash64;->update(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method private static finalShuffle(J)J
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hash"
        }
    .end annotation

    const/16 v0, 0x21

    ushr-long v0, p0, v0

    xor-long/2addr p0, v0

    const-wide v0, -0x3d4d51c2d82b14b1L    # -2.053955963005931E13

    mul-long/2addr p0, v0

    const/16 v0, 0x1d

    ushr-long v0, p0, v0

    xor-long/2addr p0, v0

    const-wide v0, 0x165667b19e3779f9L    # 4.573502279054734E-201

    mul-long/2addr p0, v0

    const/16 v0, 0x20

    ushr-long v0, p0, v0

    xor-long/2addr p0, v0

    return-wide p0
.end method

.method public static hash(J)J
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    const-wide v0, 0x27d4eb2f165667cdL    # 8.295376803055141E-117

    .line 153
    invoke-static {v0, v1, p0, p1}, Lio/airlift/compress/zstd/XxHash64;->updateTail(JJ)J

    move-result-wide p0

    .line 154
    invoke-static {p0, p1}, Lio/airlift/compress/zstd/XxHash64;->finalShuffle(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static hash(JLjava/io/InputStream;)J
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "seed",
            "in"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 168
    new-instance v0, Lio/airlift/compress/zstd/XxHash64;

    invoke-direct {v0, p0, p1}, Lio/airlift/compress/zstd/XxHash64;-><init>(J)V

    const/16 p0, 0x2000

    .line 169
    new-array p0, p0, [B

    .line 171
    :goto_0
    invoke-virtual {p2, p0}, Ljava/io/InputStream;->read([B)I

    move-result p1

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    .line 177
    invoke-virtual {v0}, Lio/airlift/compress/zstd/XxHash64;->hash()J

    move-result-wide p0

    return-wide p0

    :cond_0
    const/4 v1, 0x0

    .line 175
    invoke-virtual {v0, p0, v1, p1}, Lio/airlift/compress/zstd/XxHash64;->update([BII)Lio/airlift/compress/zstd/XxHash64;

    goto :goto_0
.end method

.method public static hash(JLjava/lang/Object;JI)J
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "seed",
            "base",
            "address",
            "length"
        }
    .end annotation

    const/16 v0, 0x20

    if-lt p5, v0, :cond_0

    .line 184
    invoke-static/range {p0 .. p5}, Lio/airlift/compress/zstd/XxHash64;->updateBody(JLjava/lang/Object;JI)J

    move-result-wide p0

    goto :goto_0

    :cond_0
    const-wide v0, 0x27d4eb2f165667c5L    # 8.29537680305513E-117

    add-long/2addr p0, v0

    :goto_0
    int-to-long v0, p5

    add-long/2addr v0, p0

    and-int/lit8 v5, p5, -0x20

    move-object v2, p2

    move-wide v3, p3

    move v6, p5

    .line 196
    invoke-static/range {v0 .. v6}, Lio/airlift/compress/zstd/XxHash64;->updateTail(JLjava/lang/Object;JII)J

    move-result-wide p0

    return-wide p0
.end method

.method public static hash(Ljava/io/InputStream;)J
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 162
    invoke-static {v0, v1, p0}, Lio/airlift/compress/zstd/XxHash64;->hash(JLjava/io/InputStream;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static mix(JJ)J
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "current",
            "value"
        }
    .end annotation

    const-wide v0, -0x3d4d51c2d82b14b1L    # -2.053955963005931E13

    mul-long/2addr p2, v0

    add-long/2addr p0, p2

    const/16 p2, 0x1f

    .line 251
    invoke-static {p0, p1, p2}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide p0

    const-wide p2, -0x61c8864e7a143579L

    mul-long/2addr p0, p2

    return-wide p0
.end method

.method private static update(JJ)J
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "hash",
            "value"
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 256
    invoke-static {v0, v1, p2, p3}, Lio/airlift/compress/zstd/XxHash64;->mix(JJ)J

    move-result-wide p2

    xor-long/2addr p0, p2

    const-wide p2, -0x61c8864e7a143579L

    mul-long/2addr p0, p2

    const-wide p2, -0x7a1435883d4d519dL    # -3.827511455475344E-280

    add-long/2addr p0, p2

    return-wide p0
.end method

.method private updateBody(Ljava/lang/Object;JI)I
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "base",
            "address",
            "length"
        }
    .end annotation

    move v0, p4

    :goto_0
    const/16 v1, 0x20

    if-lt v0, v1, :cond_0

    .line 136
    iget-wide v1, p0, Lio/airlift/compress/zstd/XxHash64;->v1:J

    sget-object v3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, p1, p2, p3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lio/airlift/compress/zstd/XxHash64;->mix(JJ)J

    move-result-wide v1

    iput-wide v1, p0, Lio/airlift/compress/zstd/XxHash64;->v1:J

    .line 137
    iget-wide v1, p0, Lio/airlift/compress/zstd/XxHash64;->v2:J

    sget-object v3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v4, 0x8

    add-long/2addr v4, p2

    invoke-virtual {v3, p1, v4, v5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lio/airlift/compress/zstd/XxHash64;->mix(JJ)J

    move-result-wide v1

    iput-wide v1, p0, Lio/airlift/compress/zstd/XxHash64;->v2:J

    .line 138
    iget-wide v1, p0, Lio/airlift/compress/zstd/XxHash64;->v3:J

    sget-object v3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v4, 0x10

    add-long/2addr v4, p2

    invoke-virtual {v3, p1, v4, v5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lio/airlift/compress/zstd/XxHash64;->mix(JJ)J

    move-result-wide v1

    iput-wide v1, p0, Lio/airlift/compress/zstd/XxHash64;->v3:J

    .line 139
    iget-wide v1, p0, Lio/airlift/compress/zstd/XxHash64;->v4:J

    sget-object v3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v4, 0x18

    add-long/2addr v4, p2

    invoke-virtual {v3, p1, v4, v5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lio/airlift/compress/zstd/XxHash64;->mix(JJ)J

    move-result-wide v1

    iput-wide v1, p0, Lio/airlift/compress/zstd/XxHash64;->v4:J

    const-wide/16 v1, 0x20

    add-long/2addr p2, v1

    add-int/lit8 v0, v0, -0x20

    goto :goto_0

    :cond_0
    sub-int/2addr p4, v0

    .line 146
    iget-wide p1, p0, Lio/airlift/compress/zstd/XxHash64;->bodyLength:J

    int-to-long v0, p4

    add-long/2addr p1, v0

    iput-wide p1, p0, Lio/airlift/compress/zstd/XxHash64;->bodyLength:J

    return p4
.end method

.method private static updateBody(JLjava/lang/Object;JI)J
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "seed",
            "base",
            "address",
            "length"
        }
    .end annotation

    const-wide v0, 0x60ea27eeadc0b5d6L    # 7.182221976795547E158

    add-long/2addr v0, p0

    const-wide v2, -0x3d4d51c2d82b14b1L    # -2.053955963005931E13

    add-long/2addr v2, p0

    const-wide v4, -0x61c8864e7a143579L

    sub-long v4, p0, v4

    :goto_0
    const/16 v6, 0x20

    if-lt p5, v6, :cond_0

    .line 230
    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, p2, p3, p4}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-static {v0, v1, v6, v7}, Lio/airlift/compress/zstd/XxHash64;->mix(JJ)J

    move-result-wide v0

    .line 231
    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v7, 0x8

    add-long/2addr v7, p3

    invoke-virtual {v6, p2, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-static {v2, v3, v6, v7}, Lio/airlift/compress/zstd/XxHash64;->mix(JJ)J

    move-result-wide v2

    .line 232
    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v7, 0x10

    add-long/2addr v7, p3

    invoke-virtual {v6, p2, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-static {p0, p1, v6, v7}, Lio/airlift/compress/zstd/XxHash64;->mix(JJ)J

    move-result-wide p0

    .line 233
    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v7, 0x18

    add-long/2addr v7, p3

    invoke-virtual {v6, p2, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Lio/airlift/compress/zstd/XxHash64;->mix(JJ)J

    move-result-wide v4

    const-wide/16 v6, 0x20

    add-long/2addr p3, v6

    add-int/lit8 p5, p5, -0x20

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    .line 239
    invoke-static {v0, v1, p2}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide p2

    const/4 p4, 0x7

    invoke-static {v2, v3, p4}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide p4

    add-long/2addr p2, p4

    const/16 p4, 0xc

    invoke-static {p0, p1, p4}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide p4

    add-long/2addr p2, p4

    const/16 p4, 0x12

    invoke-static {v4, v5, p4}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide p4

    add-long/2addr p2, p4

    .line 241
    invoke-static {p2, p3, v0, v1}, Lio/airlift/compress/zstd/XxHash64;->update(JJ)J

    move-result-wide p2

    .line 242
    invoke-static {p2, p3, v2, v3}, Lio/airlift/compress/zstd/XxHash64;->update(JJ)J

    move-result-wide p2

    .line 243
    invoke-static {p2, p3, p0, p1}, Lio/airlift/compress/zstd/XxHash64;->update(JJ)J

    move-result-wide p0

    .line 244
    invoke-static {p0, p1, v4, v5}, Lio/airlift/compress/zstd/XxHash64;->update(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method private updateHash(Ljava/lang/Object;JI)V
    .locals 24
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "base",
            "address",
            "length"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p4

    .line 105
    iget v2, v0, Lio/airlift/compress/zstd/XxHash64;->bufferSize:I

    const/16 v3, 0x20

    if-lez v2, :cond_0

    rsub-int/lit8 v2, v2, 0x20

    .line 106
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 108
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v8, v0, Lio/airlift/compress/zstd/XxHash64;->buffer:[B

    sget-wide v13, Lio/airlift/compress/zstd/XxHash64;->BUFFER_ADDRESS:J

    iget v5, v0, Lio/airlift/compress/zstd/XxHash64;->bufferSize:I

    int-to-long v5, v5

    add-long v9, v13, v5

    int-to-long v11, v2

    move-object/from16 v5, p1

    move-wide/from16 v6, p2

    invoke-virtual/range {v4 .. v12}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    .line 110
    iget v4, v0, Lio/airlift/compress/zstd/XxHash64;->bufferSize:I

    add-int/2addr v4, v2

    iput v4, v0, Lio/airlift/compress/zstd/XxHash64;->bufferSize:I

    add-long v5, p2, v11

    sub-int/2addr v1, v2

    if-ne v4, v3, :cond_1

    .line 115
    iget-object v2, v0, Lio/airlift/compress/zstd/XxHash64;->buffer:[B

    invoke-direct {v0, v2, v13, v14, v4}, Lio/airlift/compress/zstd/XxHash64;->updateBody(Ljava/lang/Object;JI)I

    const/4 v2, 0x0

    .line 116
    iput v2, v0, Lio/airlift/compress/zstd/XxHash64;->bufferSize:I

    goto :goto_0

    :cond_0
    move-wide/from16 v5, p2

    :cond_1
    :goto_0
    move-object/from16 v2, p1

    if-lt v1, v3, :cond_2

    .line 121
    invoke-direct {v0, v2, v5, v6, v1}, Lio/airlift/compress/zstd/XxHash64;->updateBody(Ljava/lang/Object;JI)I

    move-result v3

    int-to-long v7, v3

    add-long/2addr v5, v7

    sub-int/2addr v1, v3

    :cond_2
    move-wide/from16 v17, v5

    if-lez v1, :cond_3

    .line 127
    sget-object v15, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v3, v0, Lio/airlift/compress/zstd/XxHash64;->buffer:[B

    sget-wide v20, Lio/airlift/compress/zstd/XxHash64;->BUFFER_ADDRESS:J

    int-to-long v4, v1

    move-object/from16 v16, v2

    move-object/from16 v19, v3

    move-wide/from16 v22, v4

    invoke-virtual/range {v15 .. v23}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    .line 128
    iput v1, v0, Lio/airlift/compress/zstd/XxHash64;->bufferSize:I

    :cond_3
    return-void
.end method

.method private static updateTail(JB)J
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "hash",
            "value"
        }
    .end annotation

    and-int/lit16 p2, p2, 0xff

    int-to-long v0, p2

    const-wide v2, 0x27d4eb2f165667c5L    # 8.29537680305513E-117

    mul-long/2addr v0, v2

    xor-long/2addr p0, v0

    const/16 p2, 0xb

    .line 277
    invoke-static {p0, p1, p2}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide p0

    const-wide v0, -0x61c8864e7a143579L

    mul-long/2addr p0, v0

    return-wide p0
.end method

.method private static updateTail(JI)J
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "hash",
            "value"
        }
    .end annotation

    int-to-long v0, p2

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    const-wide v2, -0x61c8864e7a143579L

    mul-long/2addr v0, v2

    xor-long/2addr p0, v0

    const/16 p2, 0x17

    .line 270
    invoke-static {p0, p1, p2}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide p0

    const-wide v0, -0x3d4d51c2d82b14b1L    # -2.053955963005931E13

    mul-long/2addr p0, v0

    const-wide v0, 0x165667b19e3779f9L    # 4.573502279054734E-201

    add-long/2addr p0, v0

    return-wide p0
.end method

.method private static updateTail(JJ)J
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "hash",
            "value"
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 262
    invoke-static {v0, v1, p2, p3}, Lio/airlift/compress/zstd/XxHash64;->mix(JJ)J

    move-result-wide p2

    xor-long/2addr p0, p2

    const/16 p2, 0x1b

    .line 263
    invoke-static {p0, p1, p2}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide p0

    const-wide p2, -0x61c8864e7a143579L

    mul-long/2addr p0, p2

    const-wide p2, -0x7a1435883d4d519dL    # -3.827511455475344E-280

    add-long/2addr p0, p2

    return-wide p0
.end method

.method private static updateTail(JLjava/lang/Object;JII)J
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "hash",
            "base",
            "address",
            "index",
            "length"
        }
    .end annotation

    :goto_0
    add-int/lit8 v0, p6, -0x8

    if-gt p5, v0, :cond_0

    .line 202
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long v1, p5

    add-long/2addr v1, p3

    invoke-virtual {v0, p2, v1, v2}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lio/airlift/compress/zstd/XxHash64;->updateTail(JJ)J

    move-result-wide p0

    add-int/lit8 p5, p5, 0x8

    goto :goto_0

    :cond_0
    add-int/lit8 v0, p6, -0x4

    if-gt p5, v0, :cond_1

    .line 207
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long v1, p5

    add-long/2addr v1, p3

    invoke-virtual {v0, p2, v1, v2}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {p0, p1, v0}, Lio/airlift/compress/zstd/XxHash64;->updateTail(JI)J

    move-result-wide p0

    add-int/lit8 p5, p5, 0x4

    :cond_1
    :goto_1
    if-ge p5, p6, :cond_2

    .line 212
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long v1, p5

    add-long/2addr v1, p3

    invoke-virtual {v0, p2, v1, v2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    invoke-static {p0, p1, v0}, Lio/airlift/compress/zstd/XxHash64;->updateTail(JB)J

    move-result-wide p0

    add-int/lit8 p5, p5, 0x1

    goto :goto_1

    .line 216
    :cond_2
    invoke-static {p0, p1}, Lio/airlift/compress/zstd/XxHash64;->finalShuffle(J)J

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method public hash()J
    .locals 11

    .line 79
    iget-wide v0, p0, Lio/airlift/compress/zstd/XxHash64;->bodyLength:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 80
    invoke-direct {p0}, Lio/airlift/compress/zstd/XxHash64;->computeBody()J

    move-result-wide v0

    goto :goto_0

    .line 83
    :cond_0
    iget-wide v0, p0, Lio/airlift/compress/zstd/XxHash64;->seed:J

    const-wide v2, 0x27d4eb2f165667c5L    # 8.29537680305513E-117

    add-long/2addr v0, v2

    .line 86
    :goto_0
    iget-wide v2, p0, Lio/airlift/compress/zstd/XxHash64;->bodyLength:J

    iget v10, p0, Lio/airlift/compress/zstd/XxHash64;->bufferSize:I

    int-to-long v4, v10

    add-long/2addr v2, v4

    add-long v4, v0, v2

    .line 88
    iget-object v6, p0, Lio/airlift/compress/zstd/XxHash64;->buffer:[B

    sget-wide v7, Lio/airlift/compress/zstd/XxHash64;->BUFFER_ADDRESS:J

    const/4 v9, 0x0

    invoke-static/range {v4 .. v10}, Lio/airlift/compress/zstd/XxHash64;->updateTail(JLjava/lang/Object;JII)J

    move-result-wide v0

    return-wide v0
.end method

.method public update([B)Lio/airlift/compress/zstd/XxHash64;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "data"
        }
    .end annotation

    const/4 v0, 0x0

    .line 66
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lio/airlift/compress/zstd/XxHash64;->update([BII)Lio/airlift/compress/zstd/XxHash64;

    move-result-object p1

    return-object p1
.end method

.method public update([BII)Lio/airlift/compress/zstd/XxHash64;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "data",
            "offset",
            "length"
        }
    .end annotation

    add-int v0, p2, p3

    .line 71
    array-length v1, p1

    invoke-static {p2, v0, v1}, Lio/airlift/compress/zstd/Util;->checkPositionIndexes(III)V

    .line 72
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    add-int/2addr v0, p2

    int-to-long v0, v0

    invoke-direct {p0, p1, v0, v1, p3}, Lio/airlift/compress/zstd/XxHash64;->updateHash(Ljava/lang/Object;JI)V

    return-object p0
.end method
