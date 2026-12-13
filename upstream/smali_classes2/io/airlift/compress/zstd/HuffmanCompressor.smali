.class Lio/airlift/compress/zstd/HuffmanCompressor;
.super Ljava/lang/Object;
.source "HuffmanCompressor.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compress4streams(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/HuffmanCompressionTable;)I
    .locals 20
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

    move-wide/from16 v9, p1

    move/from16 v0, p3

    move/from16 v1, p7

    int-to-long v2, v1

    add-long v11, p5, v2

    int-to-long v2, v0

    add-long v13, v9, v2

    add-int/lit8 v2, v1, 0x3

    .line 33
    div-int/lit8 v7, v2, 0x4

    const/16 v2, 0x11

    const/4 v15, 0x0

    if-ge v0, v2, :cond_0

    return v15

    :cond_0
    const/16 v0, 0x9

    if-gt v1, v0, :cond_1

    return v15

    :cond_1
    const-wide/16 v0, 0x6

    add-long v1, v9, v0

    sub-long v3, v13, v1

    long-to-int v3, v3

    move-object/from16 v0, p0

    move-object/from16 v4, p4

    move-wide/from16 v5, p5

    move-object/from16 v8, p8

    .line 48
    invoke-static/range {v0 .. v8}, Lio/airlift/compress/zstd/HuffmanCompressor;->compressSingleStream(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/HuffmanCompressionTable;)I

    move-result v3

    if-nez v3, :cond_2

    return v15

    .line 52
    :cond_2
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-short v5, v3

    invoke-virtual {v4, v0, v9, v10, v5}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    int-to-long v3, v3

    add-long/2addr v1, v3

    int-to-long v3, v7

    add-long v5, p5, v3

    move-wide/from16 v16, v1

    sub-long v0, v13, v16

    long-to-int v0, v0

    move-object/from16 v8, p8

    move-wide/from16 v1, v16

    move-wide/from16 v16, v3

    move-object/from16 v4, p4

    move v3, v0

    move-object/from16 v0, p0

    .line 57
    invoke-static/range {v0 .. v8}, Lio/airlift/compress/zstd/HuffmanCompressor;->compressSingleStream(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/HuffmanCompressionTable;)I

    move-result v3

    if-nez v3, :cond_3

    return v15

    .line 61
    :cond_3
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v18, 0x2

    move-wide/from16 p5, v1

    add-long v1, v9, v18

    int-to-short v8, v3

    invoke-virtual {v4, v0, v1, v2, v8}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    int-to-long v1, v3

    add-long v1, p5, v1

    add-long v5, v5, v16

    sub-long v3, v13, v1

    long-to-int v3, v3

    move-object/from16 v4, p4

    move-object/from16 v8, p8

    .line 66
    invoke-static/range {v0 .. v8}, Lio/airlift/compress/zstd/HuffmanCompressor;->compressSingleStream(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/HuffmanCompressionTable;)I

    move-result v3

    if-nez v3, :cond_4

    return v15

    .line 70
    :cond_4
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v7, 0x4

    add-long/2addr v7, v9

    move/from16 v18, v15

    int-to-short v15, v3

    invoke-virtual {v4, v0, v7, v8, v15}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    int-to-long v3, v3

    add-long/2addr v1, v3

    add-long v5, v5, v16

    sub-long/2addr v13, v1

    long-to-int v3, v13

    sub-long/2addr v11, v5

    long-to-int v7, v11

    move-object/from16 v4, p4

    move-object/from16 v8, p8

    .line 75
    invoke-static/range {v0 .. v8}, Lio/airlift/compress/zstd/HuffmanCompressor;->compressSingleStream(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/HuffmanCompressionTable;)I

    move-result v0

    if-nez v0, :cond_5

    return v18

    :cond_5
    int-to-long v3, v0

    add-long/2addr v1, v3

    sub-long/2addr v1, v9

    long-to-int v0, v1

    return v0
.end method

.method public static compressSingleStream(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/HuffmanCompressionTable;)I
    .locals 7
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

    const/16 v0, 0x8

    if-ge p3, v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 90
    :cond_0
    new-instance v0, Lio/airlift/compress/zstd/BitOutputStream;

    invoke-direct {v0, p0, p1, p2, p3}, Lio/airlift/compress/zstd/BitOutputStream;-><init>(Ljava/lang/Object;JI)V

    and-int/lit8 p0, p7, -0x4

    const/4 p1, 0x3

    and-int/lit8 p2, p7, 0x3

    const/4 p3, 0x1

    const-wide/16 v1, 0x2

    const-wide/16 v3, 0x1

    if-eq p2, p3, :cond_3

    const/4 p3, 0x2

    if-eq p2, p3, :cond_2

    if-eq p2, p1, :cond_1

    goto :goto_0

    .line 97
    :cond_1
    sget-object p1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long p2, p0

    add-long/2addr p2, p5

    add-long/2addr p2, v1

    invoke-virtual {p1, p4, p2, p3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p8, v0, p1}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->encodeSymbol(Lio/airlift/compress/zstd/BitOutputStream;I)V

    .line 103
    :cond_2
    sget-object p1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long p2, p0

    add-long/2addr p2, p5

    add-long/2addr p2, v3

    invoke-virtual {p1, p4, p2, p3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p8, v0, p1}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->encodeSymbol(Lio/airlift/compress/zstd/BitOutputStream;I)V

    .line 109
    :cond_3
    sget-object p1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long p2, p0

    add-long/2addr p2, p5

    invoke-virtual {p1, p4, p2, p3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p8, v0, p1}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->encodeSymbol(Lio/airlift/compress/zstd/BitOutputStream;I)V

    .line 110
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitOutputStream;->flush()V

    :goto_0
    if-lez p0, :cond_4

    .line 118
    sget-object p1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long p2, p0

    add-long/2addr p2, p5

    sub-long v5, p2, v3

    invoke-virtual {p1, p4, v5, v6}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p8, v0, p1}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->encodeSymbol(Lio/airlift/compress/zstd/BitOutputStream;I)V

    .line 122
    sget-object p1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sub-long v5, p2, v1

    invoke-virtual {p1, p4, v5, v6}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p8, v0, p1}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->encodeSymbol(Lio/airlift/compress/zstd/BitOutputStream;I)V

    .line 126
    sget-object p1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v5, 0x3

    sub-long v5, p2, v5

    invoke-virtual {p1, p4, v5, v6}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p8, v0, p1}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->encodeSymbol(Lio/airlift/compress/zstd/BitOutputStream;I)V

    .line 130
    sget-object p1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v5, 0x4

    sub-long/2addr p2, v5

    invoke-virtual {p1, p4, p2, p3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p8, v0, p1}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->encodeSymbol(Lio/airlift/compress/zstd/BitOutputStream;I)V

    .line 131
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitOutputStream;->flush()V

    add-int/lit8 p0, p0, -0x4

    goto :goto_0

    .line 134
    :cond_4
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitOutputStream;->close()I

    move-result p0

    return p0
.end method
