.class Lio/airlift/compress/zstd/ZstdFrameCompressor;
.super Ljava/lang/Object;
.source "ZstdFrameCompressor.java"


# static fields
.field private static final CHECKSUM_FLAG:I = 0x4

.field static final MAX_FRAME_HEADER_SIZE:I = 0xe

.field private static final MAX_HUFFMAN_TABLE_LOG:I = 0xb

.field private static final MINIMUM_LITERALS_SIZE:I = 0x3f

.field private static final SINGLE_SEGMENT_FLAG:I = 0x20


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static calculateMinimumGain(ILio/airlift/compress/zstd/CompressionParameters$Strategy;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "inputSize",
            "strategy"
        }
    .end annotation

    .line 410
    sget-object v0, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->BTULTRA:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x7

    goto :goto_0

    :cond_0
    const/4 p1, 0x6

    :goto_0
    ushr-int/2addr p0, p1

    add-int/lit8 p0, p0, 0x2

    return p0
.end method

.method public static compress(Ljava/lang/Object;JJLjava/lang/Object;JJI)I
    .locals 19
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
            "inputBase",
            "inputAddress",
            "inputLimit",
            "outputBase",
            "outputAddress",
            "outputLimit",
            "compressionLevel"
        }
    .end annotation

    sub-long v0, p3, p1

    long-to-int v7, v0

    move/from16 v0, p10

    .line 141
    invoke-static {v0, v7}, Lio/airlift/compress/zstd/CompressionParameters;->compute(II)Lio/airlift/compress/zstd/CompressionParameters;

    move-result-object v18

    .line 145
    invoke-static/range {p5 .. p9}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->writeMagic(Ljava/lang/Object;JJ)I

    move-result v0

    int-to-long v0, v0

    add-long v3, p6, v0

    .line 146
    invoke-virtual/range {v18 .. v18}, Lio/airlift/compress/zstd/CompressionParameters;->getWindowSize()I

    move-result v8

    move-object/from16 v2, p5

    move-wide/from16 v5, p8

    invoke-static/range {v2 .. v8}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->writeFrameHeader(Ljava/lang/Object;JJII)I

    move-result v0

    int-to-long v0, v0

    add-long v14, v3, v0

    move-object/from16 v8, p0

    move-wide/from16 v9, p1

    move-wide/from16 v11, p3

    move-object/from16 v13, p5

    move-wide/from16 v16, p8

    .line 147
    invoke-static/range {v8 .. v18}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->compressFrame(Ljava/lang/Object;JJLjava/lang/Object;JJLio/airlift/compress/zstd/CompressionParameters;)I

    move-result v0

    int-to-long v0, v0

    add-long v6, v14, v0

    move-object/from16 v10, p0

    move-wide/from16 v11, p1

    move-wide/from16 v13, p3

    move-object/from16 v5, p5

    move-wide/from16 v8, p8

    .line 148
    invoke-static/range {v5 .. v14}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->writeChecksum(Ljava/lang/Object;JJLjava/lang/Object;JJ)I

    move-result v0

    int-to-long v0, v0

    add-long/2addr v6, v0

    sub-long v6, v6, p6

    long-to-int v0, v6

    return v0
.end method

.method private static compressBlock(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/CompressionContext;)I
    .locals 21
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
            "inputBase",
            "inputAddress",
            "inputSize",
            "outputBase",
            "outputAddress",
            "outputSize",
            "context"
        }
    .end annotation

    move/from16 v4, p3

    move-object/from16 v9, p8

    const/4 v0, 0x7

    const/4 v10, 0x0

    if-ge v4, v0, :cond_0

    return v10

    .line 214
    :cond_0
    iget-object v8, v9, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    .line 215
    iget-object v0, v9, Lio/airlift/compress/zstd/CompressionContext;->blockCompressionState:Lio/airlift/compress/zstd/BlockCompressionState;

    int-to-long v1, v4

    add-long v11, p1, v1

    invoke-virtual {v8}, Lio/airlift/compress/zstd/CompressionParameters;->getWindowSize()I

    move-result v1

    invoke-virtual {v0, v11, v12, v1}, Lio/airlift/compress/zstd/BlockCompressionState;->enforceMaxDistance(JI)V

    .line 216
    iget-object v0, v9, Lio/airlift/compress/zstd/CompressionContext;->sequenceStore:Lio/airlift/compress/zstd/SequenceStore;

    invoke-virtual {v0}, Lio/airlift/compress/zstd/SequenceStore;->reset()V

    .line 218
    invoke-virtual {v8}, Lio/airlift/compress/zstd/CompressionParameters;->getStrategy()Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    move-result-object v0

    .line 219
    invoke-virtual {v0}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->getCompressor()Lio/airlift/compress/zstd/BlockCompressor;

    move-result-object v0

    iget-object v5, v9, Lio/airlift/compress/zstd/CompressionContext;->sequenceStore:Lio/airlift/compress/zstd/SequenceStore;

    iget-object v6, v9, Lio/airlift/compress/zstd/CompressionContext;->blockCompressionState:Lio/airlift/compress/zstd/BlockCompressionState;

    iget-object v7, v9, Lio/airlift/compress/zstd/CompressionContext;->offsets:Lio/airlift/compress/zstd/RepeatedOffsets;

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    .line 220
    invoke-interface/range {v0 .. v8}, Lio/airlift/compress/zstd/BlockCompressor;->compressBlock(Ljava/lang/Object;JILio/airlift/compress/zstd/SequenceStore;Lio/airlift/compress/zstd/BlockCompressionState;Lio/airlift/compress/zstd/RepeatedOffsets;Lio/airlift/compress/zstd/CompressionParameters;)I

    move-result v0

    move v13, v4

    int-to-long v1, v0

    sub-long/2addr v11, v1

    .line 225
    iget-object v1, v9, Lio/airlift/compress/zstd/CompressionContext;->sequenceStore:Lio/airlift/compress/zstd/SequenceStore;

    move-object/from16 v2, p0

    invoke-virtual {v1, v2, v11, v12, v0}, Lio/airlift/compress/zstd/SequenceStore;->appendLiterals(Ljava/lang/Object;JI)V

    .line 228
    iget-object v0, v9, Lio/airlift/compress/zstd/CompressionContext;->sequenceStore:Lio/airlift/compress/zstd/SequenceStore;

    invoke-virtual {v0}, Lio/airlift/compress/zstd/SequenceStore;->generateCodes()V

    move/from16 v0, p7

    int-to-long v0, v0

    add-long v11, p5, v0

    .line 233
    iget-object v1, v9, Lio/airlift/compress/zstd/CompressionContext;->huffmanContext:Lio/airlift/compress/zstd/HuffmanCompressionContext;

    sub-long v2, v11, p5

    long-to-int v6, v2

    iget-object v0, v9, Lio/airlift/compress/zstd/CompressionContext;->sequenceStore:Lio/airlift/compress/zstd/SequenceStore;

    iget-object v7, v0, Lio/airlift/compress/zstd/SequenceStore;->literalsBuffer:[B

    iget-object v0, v9, Lio/airlift/compress/zstd/CompressionContext;->sequenceStore:Lio/airlift/compress/zstd/SequenceStore;

    iget v0, v0, Lio/airlift/compress/zstd/SequenceStore;->literalsLength:I

    move-object/from16 v3, p4

    move-wide/from16 v4, p5

    move-object v2, v8

    move v8, v0

    invoke-static/range {v1 .. v8}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->encodeLiterals(Lio/airlift/compress/zstd/HuffmanCompressionContext;Lio/airlift/compress/zstd/CompressionParameters;Ljava/lang/Object;JI[BI)I

    move-result v0

    move-object v8, v2

    int-to-long v1, v0

    add-long v15, p5, v1

    sub-long/2addr v11, v15

    long-to-int v1, v11

    .line 243
    iget-object v2, v9, Lio/airlift/compress/zstd/CompressionContext;->sequenceStore:Lio/airlift/compress/zstd/SequenceStore;

    invoke-virtual {v8}, Lio/airlift/compress/zstd/CompressionParameters;->getStrategy()Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    move-result-object v19

    iget-object v3, v9, Lio/airlift/compress/zstd/CompressionContext;->sequenceEncodingContext:Lio/airlift/compress/zstd/SequenceEncodingContext;

    move-object/from16 v14, p4

    move/from16 v17, v1

    move-object/from16 v18, v2

    move-object/from16 v20, v3

    invoke-static/range {v14 .. v20}, Lio/airlift/compress/zstd/SequenceEncoder;->compressSequences(Ljava/lang/Object;JILio/airlift/compress/zstd/SequenceStore;Lio/airlift/compress/zstd/CompressionParameters$Strategy;Lio/airlift/compress/zstd/SequenceEncodingContext;)I

    move-result v1

    add-int/2addr v0, v1

    if-nez v0, :cond_1

    return v0

    .line 252
    :cond_1
    invoke-virtual {v8}, Lio/airlift/compress/zstd/CompressionParameters;->getStrategy()Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    move-result-object v1

    invoke-static {v13, v1}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->calculateMinimumGain(ILio/airlift/compress/zstd/CompressionParameters$Strategy;)I

    move-result v1

    sub-int v1, v13, v1

    if-le v0, v1, :cond_2

    return v10

    .line 258
    :cond_2
    invoke-virtual {v9}, Lio/airlift/compress/zstd/CompressionContext;->commit()V

    return v0
.end method

.method private static compressFrame(Ljava/lang/Object;JJLjava/lang/Object;JJLio/airlift/compress/zstd/CompressionParameters;)I
    .locals 15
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
            "inputBase",
            "inputAddress",
            "inputLimit",
            "outputBase",
            "outputAddress",
            "outputLimit",
            "parameters"
        }
    .end annotation

    move-wide/from16 v0, p1

    .line 155
    invoke-virtual/range {p10 .. p10}, Lio/airlift/compress/zstd/CompressionParameters;->getBlockSize()I

    move-result v2

    sub-long v3, p8, p6

    long-to-int v3, v3

    sub-long v4, p3, v0

    long-to-int v4, v4

    .line 163
    new-instance v13, Lio/airlift/compress/zstd/CompressionContext;

    move-object/from16 v5, p10

    invoke-direct {v13, v5, v0, v1, v4}, Lio/airlift/compress/zstd/CompressionContext;-><init>(Lio/airlift/compress/zstd/CompressionParameters;JI)V

    move-wide/from16 v10, p6

    move-wide v6, v0

    move v12, v3

    :goto_0
    const/4 v0, 0x6

    const/4 v1, 0x1

    const/4 v3, 0x0

    if-lt v12, v0, :cond_0

    move v0, v1

    goto :goto_1

    :cond_0
    move v0, v3

    .line 165
    :goto_1
    const-string v5, "Output buffer too small"

    invoke-static {v0, v5}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    if-lt v2, v4, :cond_1

    move v14, v1

    goto :goto_2

    :cond_1
    move v14, v3

    .line 168
    :goto_2
    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v8

    move-object v5, p0

    move-object/from16 v9, p5

    .line 170
    invoke-static/range {v5 .. v14}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->writeCompressedBlock(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/CompressionContext;Z)I

    move-result v0

    int-to-long v1, v8

    add-long/2addr v6, v1

    sub-int/2addr v4, v8

    int-to-long v1, v0

    add-long/2addr v10, v1

    sub-int/2addr v12, v0

    if-gtz v4, :cond_2

    sub-long v10, v10, p6

    long-to-int p0, v10

    return p0

    :cond_2
    move v2, v8

    goto :goto_0
.end method

.method private static encodeLiterals(Lio/airlift/compress/zstd/HuffmanCompressionContext;Lio/airlift/compress/zstd/CompressionParameters;Ljava/lang/Object;JI[BI)I
    .locals 21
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
            "context",
            "parameters",
            "outputBase",
            "outputAddress",
            "outputSize",
            "literals",
            "literalsSize"
        }
    .end annotation

    move/from16 v7, p7

    .line 273
    invoke-virtual/range {p1 .. p1}, Lio/airlift/compress/zstd/CompressionParameters;->getStrategy()Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    move-result-object v0

    sget-object v1, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->FAST:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    if-ne v0, v1, :cond_0

    invoke-virtual/range {p1 .. p1}, Lio/airlift/compress/zstd/CompressionParameters;->getTargetLength()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x3f

    if-gt v7, v0, :cond_1

    .line 275
    :goto_0
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v5, v0

    move-object/from16 v0, p2

    move-wide/from16 v1, p3

    move/from16 v3, p5

    move-object/from16 v4, p6

    invoke-static/range {v0 .. v7}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->rawLiterals(Ljava/lang/Object;JILjava/lang/Object;JI)I

    move-result v0

    return v0

    :cond_1
    move/from16 v3, p5

    const/16 v0, 0x400

    if-lt v7, v0, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    const/4 v10, 0x3

    add-int/2addr v1, v10

    const/16 v2, 0x4000

    if-lt v7, v2, :cond_3

    const/4 v2, 0x1

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :goto_2
    add-int v11, v1, v2

    add-int/lit8 v1, v11, 0x1

    if-gt v1, v3, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    .line 280
    :goto_3
    const-string v2, "Output buffer too small"

    invoke-static {v1, v2}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    const/16 v8, 0x100

    .line 282
    new-array v12, v8, [I

    move-object/from16 v4, p6

    .line 283
    invoke-static {v4, v7, v12}, Lio/airlift/compress/zstd/Histogram;->count([BI[I)V

    const/16 v1, 0xff

    .line 284
    invoke-static {v12, v1}, Lio/airlift/compress/zstd/Histogram;->findMaxSymbol([II)I

    move-result v13

    .line 285
    invoke-static {v12, v13}, Lio/airlift/compress/zstd/Histogram;->findLargestCount([II)I

    move-result v1

    .line 287
    sget v2, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v14, v2

    if-ne v1, v7, :cond_5

    .line 290
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v5, v0

    move-object/from16 v0, p2

    move-wide/from16 v1, p3

    invoke-static/range {v0 .. v7}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->rleLiterals(Ljava/lang/Object;JILjava/lang/Object;JI)I

    move-result v0

    return v0

    :cond_5
    ushr-int/lit8 v2, p7, 0x7

    const/4 v7, 0x4

    add-int/2addr v2, v7

    if-gt v1, v2, :cond_6

    .line 294
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v5, v0

    move-object/from16 v0, p2

    move-wide/from16 v1, p3

    move/from16 v3, p5

    move-object/from16 v4, p6

    move/from16 v7, p7

    invoke-static/range {v0 .. v7}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->rawLiterals(Ljava/lang/Object;JILjava/lang/Object;JI)I

    move-result v0

    return v0

    :cond_6
    move/from16 v16, v7

    move/from16 v7, p7

    .line 297
    invoke-virtual/range {p0 .. p0}, Lio/airlift/compress/zstd/HuffmanCompressionContext;->getPreviousTable()Lio/airlift/compress/zstd/HuffmanCompressionTable;

    move-result-object v1

    .line 302
    invoke-virtual {v1, v12, v13}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->isValid([II)Z

    move-result v17

    .line 306
    invoke-virtual/range {p1 .. p1}, Lio/airlift/compress/zstd/CompressionParameters;->getStrategy()Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    move-result-object v2

    invoke-virtual {v2}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->ordinal()I

    move-result v2

    sget-object v3, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    invoke-virtual {v3}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->ordinal()I

    move-result v3

    if-ge v2, v3, :cond_7

    if-gt v7, v0, :cond_7

    if-eqz v17, :cond_7

    move-wide/from16 v9, p3

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/16 v19, 0x1

    goto :goto_4

    .line 313
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lio/airlift/compress/zstd/HuffmanCompressionContext;->borrowTemporaryTable()Lio/airlift/compress/zstd/HuffmanCompressionTable;

    move-result-object v0

    const/16 v2, 0xb

    .line 318
    invoke-static {v2, v7, v13}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->optimalNumberOfBits(III)I

    move-result v2

    .line 319
    invoke-virtual/range {p0 .. p0}, Lio/airlift/compress/zstd/HuffmanCompressionContext;->getCompressionTableWorkspace()Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;

    move-result-object v3

    .line 315
    invoke-virtual {v0, v12, v13, v2, v3}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->initialize([IIILio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;)V

    int-to-long v2, v11

    add-long v2, p3, v2

    sub-int v4, p5, v11

    .line 321
    invoke-virtual/range {p0 .. p0}, Lio/airlift/compress/zstd/HuffmanCompressionContext;->getTableWriterWorkspace()Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;

    move-result-object v5

    move-wide/from16 v9, p3

    move-object v6, v1

    const/16 v19, 0x1

    move-object/from16 v1, p2

    invoke-virtual/range {v0 .. v5}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->write(Ljava/lang/Object;JILio/airlift/compress/zstd/HuffmanTableWriterWorkspace;)I

    move-result v2

    if-eqz v17, :cond_8

    .line 324
    invoke-virtual {v6, v12, v13}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->estimateCompressedSize([II)I

    move-result v1

    invoke-virtual {v0, v12, v13}, Lio/airlift/compress/zstd/HuffmanCompressionTable;->estimateCompressedSize([II)I

    move-result v3

    add-int/2addr v3, v2

    if-gt v1, v3, :cond_8

    .line 328
    invoke-virtual/range {p0 .. p0}, Lio/airlift/compress/zstd/HuffmanCompressionContext;->discardTemporaryTable()V

    move-object v1, v6

    move/from16 v13, v19

    const/4 v12, 0x0

    goto :goto_4

    :cond_8
    move-object v1, v0

    move v12, v2

    const/4 v13, 0x0

    :goto_4
    if-ge v7, v8, :cond_9

    move/from16 v18, v19

    goto :goto_5

    :cond_9
    const/16 v18, 0x0

    :goto_5
    if-eqz v18, :cond_a

    int-to-long v2, v11

    add-long/2addr v2, v9

    int-to-long v4, v12

    add-long/2addr v2, v4

    sub-int v0, p5, v11

    sub-int/2addr v0, v12

    move-object/from16 v4, p6

    move-object v8, v1

    move-wide v1, v2

    move-wide v5, v14

    move/from16 v14, v16

    move v3, v0

    move-object/from16 v0, p2

    .line 339
    invoke-static/range {v0 .. v8}, Lio/airlift/compress/zstd/HuffmanCompressor;->compressSingleStream(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/HuffmanCompressionTable;)I

    move-result v1

    move/from16 v7, p7

    goto :goto_6

    :cond_a
    move-object v8, v1

    move-wide v5, v14

    move/from16 v14, v16

    int-to-long v0, v11

    add-long/2addr v0, v9

    int-to-long v2, v12

    add-long v1, v0, v2

    sub-int v0, p5, v11

    sub-int v3, v0, v12

    move-object/from16 v0, p2

    move-object/from16 v4, p6

    move/from16 v7, p7

    .line 342
    invoke-static/range {v0 .. v8}, Lio/airlift/compress/zstd/HuffmanCompressor;->compress4streams(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/HuffmanCompressionTable;)I

    move-result v1

    :goto_6
    add-int/2addr v12, v1

    .line 346
    invoke-virtual/range {p1 .. p1}, Lio/airlift/compress/zstd/CompressionParameters;->getStrategy()Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    move-result-object v2

    invoke-static {v7, v2}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->calculateMinimumGain(ILio/airlift/compress/zstd/CompressionParameters$Strategy;)I

    move-result v2

    if-eqz v1, :cond_10

    sub-int v1, v7, v2

    if-lt v12, v1, :cond_b

    goto :goto_9

    :cond_b
    const/4 v1, 0x2

    if-eqz v13, :cond_c

    const/16 v20, 0x3

    goto :goto_7

    :cond_c
    move/from16 v20, v1

    :goto_7
    const/4 v2, 0x3

    if-eq v11, v2, :cond_f

    if-eq v11, v14, :cond_e

    const/4 v1, 0x5

    if-ne v11, v1, :cond_d

    or-int/lit8 v1, v20, 0xc

    shl-int/lit8 v2, v7, 0x4

    or-int/2addr v1, v2

    shl-int/lit8 v2, v12, 0x16

    or-int/2addr v1, v2

    .line 373
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v0, v9, v10, v1}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 374
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v2, 0x4

    add-long/2addr v2, v9

    ushr-int/lit8 v4, v12, 0xa

    int-to-byte v4, v4

    invoke-virtual {v1, v0, v2, v3, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    goto :goto_8

    .line 378
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_e
    or-int/lit8 v1, v20, 0x8

    shl-int/lit8 v2, v7, 0x4

    or-int/2addr v1, v2

    shl-int/lit8 v2, v12, 0x12

    or-int/2addr v1, v2

    .line 368
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, v0, v9, v10, v1}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_8

    :cond_f
    xor-int/lit8 v2, v18, 0x1

    shl-int/lit8 v1, v2, 0x2

    or-int v1, v20, v1

    shl-int/lit8 v2, v7, 0x4

    or-int/2addr v1, v2

    shl-int/lit8 v2, v12, 0xe

    or-int/2addr v1, v2

    .line 363
    invoke-static {v0, v9, v10, v1}, Lio/airlift/compress/zstd/Util;->put24BitLittleEndian(Ljava/lang/Object;JI)V

    :goto_8
    add-int/2addr v11, v12

    return v11

    .line 352
    :cond_10
    :goto_9
    invoke-virtual/range {p0 .. p0}, Lio/airlift/compress/zstd/HuffmanCompressionContext;->discardTemporaryTable()V

    .line 354
    sget v1, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v5, v1

    move/from16 v3, p5

    move-object/from16 v4, p6

    move-wide v1, v9

    invoke-static/range {v0 .. v7}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->rawLiterals(Ljava/lang/Object;JILjava/lang/Object;JI)I

    move-result v0

    return v0
.end method

.method private static rawLiterals(Ljava/lang/Object;JILjava/lang/Object;JI)I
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
            "outputBase",
            "outputAddress",
            "outputSize",
            "inputBase",
            "inputAddress",
            "inputSize"
        }
    .end annotation

    move/from16 v3, p7

    const/16 v5, 0x20

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-lt v3, v5, :cond_0

    move v5, v6

    goto :goto_0

    :cond_0
    move v5, v7

    :goto_0
    const/16 v8, 0x1000

    if-lt v3, v8, :cond_1

    add-int/lit8 v5, v5, 0x1

    :cond_1
    add-int v9, v3, v5

    const/4 v8, 0x0

    if-gt v9, p3, :cond_2

    move v10, v7

    goto :goto_1

    :cond_2
    move v10, v8

    .line 424
    :goto_1
    const-string v11, "Output buffer too small"

    invoke-static {v10, v11}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    if-eq v5, v7, :cond_5

    if-eq v5, v6, :cond_4

    const/4 v6, 0x3

    if-ne v5, v6, :cond_3

    shl-int/lit8 v6, v3, 0x4

    or-int/lit8 v6, v6, 0xc

    .line 434
    invoke-static {p0, p1, p2, v6}, Lio/airlift/compress/zstd/Util;->put24BitLittleEndian(Ljava/lang/Object;JI)V

    goto :goto_2

    .line 437
    :cond_3
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 431
    :cond_4
    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    shl-int/lit8 v10, v3, 0x4

    or-int/lit8 v10, v10, 0x4

    int-to-short v10, v10

    invoke-virtual {v6, p0, p1, p2, v10}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    goto :goto_2

    .line 428
    :cond_5
    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    shl-int/lit8 v10, v3, 0x3

    int-to-byte v10, v10

    invoke-virtual {v6, p0, p1, p2, v10}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    :goto_2
    add-int/lit8 v6, v3, 0x1

    if-gt v6, p3, :cond_6

    goto :goto_3

    :cond_6
    move v7, v8

    .line 441
    :goto_3
    invoke-static {v7, v11}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    .line 443
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long v1, v5

    add-long v5, p1, v1

    int-to-long v7, v3

    move-object v4, p0

    move-object/from16 v1, p4

    move-wide/from16 v2, p5

    invoke-virtual/range {v0 .. v8}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    return v9
.end method

.method private static rleLiterals(Ljava/lang/Object;JILjava/lang/Object;JI)I
    .locals 4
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
            "inputBase",
            "inputAddress",
            "inputSize"
        }
    .end annotation

    const/16 p3, 0x1f

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-le p7, p3, :cond_0

    move p3, v1

    goto :goto_0

    :cond_0
    move p3, v0

    :goto_0
    add-int/2addr p3, v1

    const/16 v2, 0xfff

    if-le p7, v2, :cond_1

    move v0, v1

    :cond_1
    add-int/2addr p3, v0

    const/4 v0, 0x3

    if-eq p3, v1, :cond_4

    const/4 v2, 0x2

    if-eq p3, v2, :cond_3

    if-ne p3, v0, :cond_2

    .line 396
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    shl-int/lit8 p7, p7, 0x4

    or-int/lit8 p7, p7, 0xd

    invoke-virtual {v0, p0, p1, p2, p7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_1

    .line 399
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    .line 393
    :cond_3
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    shl-int/lit8 p7, p7, 0x4

    or-int/lit8 p7, p7, 0x5

    int-to-short p7, p7

    invoke-virtual {v0, p0, p1, p2, p7}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    goto :goto_1

    .line 390
    :cond_4
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    shl-int/2addr p7, v0

    or-int/2addr p7, v1

    int-to-byte p7, p7

    invoke-virtual {v2, p0, p1, p2, p7}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 402
    :goto_1
    sget-object p7, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long v2, p3

    add-long/2addr p1, v2

    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, p4, p5, p6}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p4

    invoke-virtual {p7, p0, p1, p2, p4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    add-int/2addr p3, v1

    return p3
.end method

.method static writeChecksum(Ljava/lang/Object;JJLjava/lang/Object;JJ)I
    .locals 6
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
            "outputLimit",
            "inputBase",
            "inputAddress",
            "inputLimit"
        }
    .end annotation

    sub-long/2addr p3, p1

    const-wide/16 v0, 0x4

    cmp-long p3, p3, v0

    if-ltz p3, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 126
    :goto_0
    const-string p4, "Output buffer too small"

    invoke-static {p3, p4}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    sub-long/2addr p8, p6

    long-to-int v5, p8

    const-wide/16 v0, 0x0

    move-object v2, p5

    move-wide v3, p6

    .line 130
    invoke-static/range {v0 .. v5}, Lio/airlift/compress/zstd/XxHash64;->hash(JLjava/lang/Object;JI)J

    move-result-wide p3

    .line 132
    sget-object p5, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    long-to-int p3, p3

    invoke-virtual {p5, p0, p1, p2, p3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    const/4 p0, 0x4

    return p0
.end method

.method static writeCompressedBlock(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/CompressionContext;Z)I
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "inputBase",
            "input",
            "blockSize",
            "outputBase",
            "output",
            "outputSize",
            "context",
            "lastBlock"
        }
    .end annotation

    move/from16 v3, p3

    move-wide/from16 v9, p5

    move/from16 v11, p7

    const/4 v12, 0x1

    const/4 v13, 0x0

    move-object/from16 v8, p8

    if-nez p9, :cond_1

    .line 184
    iget-object v0, v8, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    invoke-virtual {v0}, Lio/airlift/compress/zstd/CompressionParameters;->getBlockSize()I

    move-result v0

    if-ne v3, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v13

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v12

    :goto_1
    const-string v1, "Only last block can be smaller than block size"

    invoke-static {v0, v1}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    const-wide/16 v14, 0x3

    if-lez v3, :cond_2

    add-long v5, v9, v14

    add-int/lit8 v7, v11, -0x3

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v4, p4

    .line 188
    invoke-static/range {v0 .. v8}, Lio/airlift/compress/zstd/ZstdFrameCompressor;->compressBlock(Ljava/lang/Object;JILjava/lang/Object;JILio/airlift/compress/zstd/CompressionContext;)I

    move-result v5

    goto :goto_2

    :cond_2
    move-object/from16 v4, p4

    move v5, v13

    :goto_2
    if-nez v5, :cond_4

    add-int/lit8 v0, v3, 0x3

    if-gt v0, v11, :cond_3

    goto :goto_3

    :cond_3
    move v12, v13

    .line 192
    :goto_3
    const-string v1, "Output size too small"

    invoke-static {v12, v1}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    shl-int/lit8 v1, v3, 0x3

    or-int v1, p9, v1

    .line 195
    invoke-static {v4, v9, v10, v1}, Lio/airlift/compress/zstd/Util;->put24BitLittleEndian(Ljava/lang/Object;JI)V

    move v1, v0

    .line 196
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v5, v9, v14

    int-to-long v7, v3

    move-wide/from16 v2, p1

    move v9, v1

    move-object/from16 v1, p0

    invoke-virtual/range {v0 .. v8}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    return v9

    :cond_4
    or-int/lit8 v0, p9, 0x4

    shl-int/lit8 v1, v5, 0x3

    or-int/2addr v0, v1

    .line 201
    invoke-static {v4, v9, v10, v0}, Lio/airlift/compress/zstd/Util;->put24BitLittleEndian(Ljava/lang/Object;JI)V

    add-int/lit8 v5, v5, 0x3

    return v5
.end method

.method static writeFrameHeader(Ljava/lang/Object;JJII)I
    .locals 17
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x0,
            0x0
        }
        names = {
            "outputBase",
            "outputAddress",
            "outputLimit",
            "inputSize",
            "windowSize"
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move/from16 v3, p5

    move/from16 v4, p6

    sub-long v5, p3, v1

    const-wide/16 v7, 0xe

    cmp-long v5, v5, v7

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-ltz v5, :cond_0

    move v5, v6

    goto :goto_0

    :cond_0
    move v5, v7

    .line 63
    :goto_0
    const-string v8, "Output buffer too small"

    invoke-static {v5, v8}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    const/16 v5, 0x100

    const/4 v8, -0x1

    if-eq v3, v8, :cond_3

    if-lt v3, v5, :cond_1

    move v9, v6

    goto :goto_1

    :cond_1
    move v9, v7

    :goto_1
    const v10, 0x10100

    if-lt v3, v10, :cond_2

    move v10, v6

    goto :goto_2

    :cond_2
    move v10, v7

    :goto_2
    add-int/2addr v9, v10

    goto :goto_3

    :cond_3
    move v9, v7

    :goto_3
    shl-int/lit8 v10, v9, 0x6

    or-int/lit8 v11, v10, 0x4

    if-eq v3, v8, :cond_4

    if-lt v4, v3, :cond_4

    move v7, v6

    :cond_4
    if-eqz v7, :cond_5

    or-int/lit8 v11, v10, 0x24

    .line 78
    :cond_5
    sget-object v8, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-byte v10, v11

    invoke-virtual {v8, v0, v1, v2, v10}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    const-wide/16 v10, 0x1

    add-long v12, v1, v10

    const-wide/16 v14, 0x2

    if-nez v7, :cond_8

    .line 82
    invoke-static {v4}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v8

    .line 84
    invoke-static {v8}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v16

    move-wide/from16 p3, v10

    rsub-int/lit8 v10, v16, 0x1f

    const/16 v11, 0xa

    if-lt v10, v11, :cond_7

    sub-int/2addr v4, v8

    .line 90
    div-int/lit8 v8, v8, 0x8

    rem-int v11, v4, v8

    if-nez v11, :cond_6

    .line 95
    div-int/2addr v4, v8

    rsub-int/lit8 v8, v16, 0x15

    shl-int/lit8 v8, v8, 0x3

    or-int/2addr v4, v8

    .line 98
    sget-object v8, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-byte v4, v4

    invoke-virtual {v8, v0, v12, v13, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    add-long v12, v1, v14

    goto :goto_4

    .line 91
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Window size of magnitude 2^"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " must be multiple of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 86
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Minimum window size is 1024"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    move-wide/from16 p3, v10

    :goto_4
    if-eqz v9, :cond_b

    if-eq v9, v6, :cond_a

    const/4 v4, 0x2

    if-ne v9, v4, :cond_9

    .line 113
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v0, v12, v13, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    const-wide/16 v3, 0x4

    add-long/2addr v12, v3

    goto :goto_5

    .line 117
    :cond_9
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 109
    :cond_a
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sub-int/2addr v3, v5

    int-to-short v3, v3

    invoke-virtual {v4, v0, v12, v13, v3}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    add-long/2addr v12, v14

    goto :goto_5

    :cond_b
    if-eqz v7, :cond_c

    .line 105
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v10, v12, p3

    int-to-byte v3, v3

    invoke-virtual {v4, v0, v12, v13, v3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    move-wide v12, v10

    :cond_c
    :goto_5
    sub-long/2addr v12, v1

    long-to-int v0, v12

    return v0
.end method

.method static writeMagic(Ljava/lang/Object;JJ)I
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
            "outputLimit"
        }
    .end annotation

    sub-long/2addr p3, p1

    const-wide/16 v0, 0x4

    cmp-long p3, p3, v0

    if-ltz p3, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 54
    :goto_0
    const-string p4, "Output buffer too small"

    invoke-static {p3, p4}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    .line 56
    sget-object p3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const p4, -0x2d04ad8

    invoke-virtual {p3, p0, p1, p2, p4}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    const/4 p0, 0x4

    return p0
.end method
