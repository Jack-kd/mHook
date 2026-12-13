.class public Lio/airlift/compress/zstd/ZstdDecompressor;
.super Ljava/lang/Object;
.source "ZstdDecompressor.java"

# interfaces
.implements Lio/airlift/compress/Decompressor;


# instance fields
.field private final decompressor:Lio/airlift/compress/zstd/ZstdFrameDecompressor;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;

    invoke-direct {v0}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdDecompressor;->decompressor:Lio/airlift/compress/zstd/ZstdFrameDecompressor;

    return-void
.end method

.method public static getDecompressedSize([BII)J
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "input",
            "offset",
            "length"
        }
    .end annotation

    .line 108
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    add-int/2addr v0, p1

    int-to-long v1, v0

    add-int/2addr v0, p2

    int-to-long p1, v0

    .line 109
    invoke-static {p0, v1, v2, p1, p2}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->getDecompressedSize(Ljava/lang/Object;JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method private static verifyRange([BII)V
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

    .line 114
    const-string v0, "data is null"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    if-ltz p1, :cond_0

    if-ltz p2, :cond_0

    add-int v0, p1, p2

    .line 115
    array-length v1, p0

    if-gt v0, v1, :cond_0

    return-void

    .line 116
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    array-length p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p2, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid offset or length (%s, %s) in array of length %s"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public decompress([BII[BII)I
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
            "input",
            "inputOffset",
            "inputLength",
            "output",
            "outputOffset",
            "maxOutputLength"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lio/airlift/compress/MalformedInputException;
        }
    .end annotation

    .line 36
    invoke-static/range {p1 .. p3}, Lio/airlift/compress/zstd/ZstdDecompressor;->verifyRange([BII)V

    .line 37
    invoke-static/range {p4 .. p6}, Lio/airlift/compress/zstd/ZstdDecompressor;->verifyRange([BII)V

    .line 39
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    add-int/2addr v0, p2

    int-to-long v3, v0

    int-to-long p2, p3

    add-long v5, v3, p2

    .line 41
    sget p2, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    add-int p2, p2, p5

    int-to-long v8, p2

    move/from16 p2, p6

    int-to-long p2, p2

    add-long v10, v8, p2

    .line 44
    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdDecompressor;->decompressor:Lio/airlift/compress/zstd/ZstdFrameDecompressor;

    move-object v2, p1

    move-object/from16 v7, p4

    invoke-virtual/range {v1 .. v11}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->decompress(Ljava/lang/Object;JJLjava/lang/Object;JJ)I

    move-result p1

    return p1
.end method

.method public decompress(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V
    .locals 18
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "inputBuffer",
            "outputBuffer"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lio/airlift/compress/MalformedInputException;
        }
    .end annotation

    move-object/from16 v1, p2

    .line 61
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->isDirect()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 63
    invoke-static/range {p1 .. p1}, Lio/airlift/compress/zstd/UnsafeUtil;->getAddress(Ljava/nio/Buffer;)J

    move-result-wide v3

    .line 64
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    move-result v0

    int-to-long v5, v0

    add-long/2addr v5, v3

    .line 65
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->limit()I

    move-result v0

    int-to-long v7, v0

    add-long/2addr v3, v7

    move-object v8, v2

    :goto_0
    move-wide v11, v3

    move-wide v9, v5

    goto :goto_1

    .line 67
    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 68
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->array()Ljava/lang/Object;

    move-result-object v0

    .line 69
    sget v3, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->arrayOffset()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    move-result v4

    add-int/2addr v3, v4

    int-to-long v5, v3

    .line 70
    sget v3, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->arrayOffset()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->limit()I

    move-result v4

    add-int/2addr v3, v4

    int-to-long v3, v3

    move-object v8, v0

    goto :goto_0

    .line 79
    :goto_1
    invoke-virtual {v1}, Ljava/nio/Buffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 81
    invoke-static {v1}, Lio/airlift/compress/zstd/UnsafeUtil;->getAddress(Ljava/nio/Buffer;)J

    move-result-wide v3

    .line 82
    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    move-result v0

    int-to-long v5, v0

    add-long/2addr v5, v3

    .line 83
    invoke-virtual {v1}, Ljava/nio/Buffer;->limit()I

    move-result v0

    int-to-long v13, v0

    add-long/2addr v3, v13

    :goto_2
    move-object v13, v2

    move-wide/from16 v16, v3

    move-wide v14, v5

    goto :goto_3

    .line 85
    :cond_1
    invoke-virtual {v1}, Ljava/nio/Buffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 86
    invoke-virtual {v1}, Ljava/nio/Buffer;->array()Ljava/lang/Object;

    move-result-object v2

    .line 87
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    invoke-virtual {v1}, Ljava/nio/Buffer;->arrayOffset()I

    move-result v3

    add-int/2addr v0, v3

    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    move-result v3

    add-int/2addr v0, v3

    int-to-long v5, v0

    .line 88
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    invoke-virtual {v1}, Ljava/nio/Buffer;->arrayOffset()I

    move-result v3

    add-int/2addr v0, v3

    invoke-virtual {v1}, Ljava/nio/Buffer;->limit()I

    move-result v3

    add-int/2addr v0, v3

    int-to-long v3, v0

    goto :goto_2

    .line 98
    :goto_3
    monitor-enter p1

    .line 99
    :try_start_0
    monitor-enter p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v2, p0

    .line 100
    :try_start_1
    iget-object v7, v2, Lio/airlift/compress/zstd/ZstdDecompressor;->decompressor:Lio/airlift/compress/zstd/ZstdFrameDecompressor;

    invoke-virtual/range {v7 .. v17}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->decompress(Ljava/lang/Object;JJLjava/lang/Object;JJ)I

    move-result v0

    .line 101
    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {v1, v3}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    .line 102
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 103
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-void

    :catchall_0
    move-exception v0

    .line 102
    :try_start_3
    monitor-exit p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0

    :catchall_1
    move-exception v0

    move-object/from16 v2, p0

    .line 103
    :goto_4
    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw v0

    :catchall_2
    move-exception v0

    goto :goto_4

    :cond_2
    move-object/from16 v2, p0

    .line 91
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unsupported output ByteBuffer implementation "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    move-object/from16 v2, p0

    .line 73
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unsupported input ByteBuffer implementation "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
