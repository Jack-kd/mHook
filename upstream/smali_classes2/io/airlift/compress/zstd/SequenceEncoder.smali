.class Lio/airlift/compress/zstd/SequenceEncoder;
.super Ljava/lang/Object;
.source "SequenceEncoder.java"


# static fields
.field private static final DEFAULT_LITERAL_LENGTHS_TABLE:Lio/airlift/compress/zstd/FseCompressionTable;

.field private static final DEFAULT_LITERAL_LENGTH_NORMALIZED_COUNTS:[S

.field private static final DEFAULT_LITERAL_LENGTH_NORMALIZED_COUNTS_LOG:I = 0x6

.field private static final DEFAULT_MATCH_LENGTHS_TABLE:Lio/airlift/compress/zstd/FseCompressionTable;

.field private static final DEFAULT_MATCH_LENGTH_NORMALIZED_COUNTS:[S

.field private static final DEFAULT_MATCH_LENGTH_NORMALIZED_COUNTS_LOG:I = 0x6

.field private static final DEFAULT_OFFSETS_TABLE:Lio/airlift/compress/zstd/FseCompressionTable;

.field private static final DEFAULT_OFFSET_NORMALIZED_COUNTS:[S

.field private static final DEFAULT_OFFSET_NORMALIZED_COUNTS_LOG:I = 0x5


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v0, 0x24

    .line 37
    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Lio/airlift/compress/zstd/SequenceEncoder;->DEFAULT_LITERAL_LENGTH_NORMALIZED_COUNTS:[S

    const/16 v1, 0x35

    .line 44
    new-array v1, v1, [S

    fill-array-data v1, :array_1

    sput-object v1, Lio/airlift/compress/zstd/SequenceEncoder;->DEFAULT_MATCH_LENGTH_NORMALIZED_COUNTS:[S

    const/16 v2, 0x1d

    .line 53
    new-array v2, v2, [S

    fill-array-data v2, :array_2

    sput-object v2, Lio/airlift/compress/zstd/SequenceEncoder;->DEFAULT_OFFSET_NORMALIZED_COUNTS:[S

    const/16 v3, 0x23

    const/4 v4, 0x6

    .line 58
    invoke-static {v0, v3, v4}, Lio/airlift/compress/zstd/FseCompressionTable;->newInstance([SII)Lio/airlift/compress/zstd/FseCompressionTable;

    move-result-object v0

    sput-object v0, Lio/airlift/compress/zstd/SequenceEncoder;->DEFAULT_LITERAL_LENGTHS_TABLE:Lio/airlift/compress/zstd/FseCompressionTable;

    const/16 v0, 0x34

    .line 59
    invoke-static {v1, v0, v4}, Lio/airlift/compress/zstd/FseCompressionTable;->newInstance([SII)Lio/airlift/compress/zstd/FseCompressionTable;

    move-result-object v0

    sput-object v0, Lio/airlift/compress/zstd/SequenceEncoder;->DEFAULT_MATCH_LENGTHS_TABLE:Lio/airlift/compress/zstd/FseCompressionTable;

    const/16 v0, 0x1c

    const/4 v1, 0x5

    .line 60
    invoke-static {v2, v0, v1}, Lio/airlift/compress/zstd/FseCompressionTable;->newInstance([SII)Lio/airlift/compress/zstd/FseCompressionTable;

    move-result-object v0

    sput-object v0, Lio/airlift/compress/zstd/SequenceEncoder;->DEFAULT_OFFSETS_TABLE:Lio/airlift/compress/zstd/FseCompressionTable;

    return-void

    :array_0
    .array-data 2
        0x4s
        0x3s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x1s
        0x1s
        0x1s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x3s
        0x2s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        -0x1s
        -0x1s
        -0x1s
        -0x1s
    .end array-data

    :array_1
    .array-data 2
        0x1s
        0x4s
        0x3s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x2s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        -0x1s
        -0x1s
        -0x1s
        -0x1s
        -0x1s
        -0x1s
        -0x1s
    .end array-data

    nop

    :array_2
    .array-data 2
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x2s
        0x2s
        0x2s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        0x1s
        -0x1s
        -0x1s
        -0x1s
        -0x1s
        -0x1s
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildCompressionTable(Lio/airlift/compress/zstd/FseCompressionTable;Ljava/lang/Object;JJII[B[II[S)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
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
            "table",
            "outputBase",
            "output",
            "outputLimit",
            "sequenceCount",
            "maxTableLog",
            "codes",
            "counts",
            "maxSymbol",
            "normalizedCounts"
        }
    .end annotation

    .line 222
    invoke-static {p7, p6, p10}, Lio/airlift/compress/zstd/FiniteStateEntropy;->optimalTableLog(III)I

    move-result p7

    add-int/lit8 v0, p6, -0x1

    .line 226
    aget-byte p8, p8, v0

    aget v0, p9, p8

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    sub-int/2addr v0, v1

    .line 227
    aput v0, p9, p8

    add-int/lit8 p6, p6, -0x1

    .line 231
    :cond_0
    invoke-static {p11, p7, p9, p6, p10}, Lio/airlift/compress/zstd/FiniteStateEntropy;->normalizeCounts([SI[III)I

    .line 232
    invoke-virtual {p0, p11, p10, p7}, Lio/airlift/compress/zstd/FseCompressionTable;->initialize([SII)V

    sub-long/2addr p4, p2

    long-to-int p0, p4

    move-wide p4, p2

    move p3, p0

    move-object p0, p1

    move-wide p1, p4

    move p6, p7

    move p5, p10

    move-object p4, p11

    .line 234
    invoke-static/range {p0 .. p6}, Lio/airlift/compress/zstd/FiniteStateEntropy;->writeNormalizedCounts(Ljava/lang/Object;JI[SII)I

    move-result p0

    return p0
.end method

.method public static compressSequences(Ljava/lang/Object;JILio/airlift/compress/zstd/SequenceStore;Lio/airlift/compress/zstd/CompressionParameters$Strategy;Lio/airlift/compress/zstd/SequenceEncodingContext;)I
    .locals 35
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "outputBase",
            "outputAddress",
            "outputSize",
            "sequences",
            "strategy",
            "workspace"
        }
    .end annotation

    move-object/from16 v1, p0

    move-wide/from16 v12, p1

    move-object/from16 v14, p4

    move-object/from16 v15, p5

    move/from16 v0, p3

    move-object/from16 v2, p6

    int-to-long v3, v0

    move-wide v6, v3

    add-long v4, v12, v6

    sub-long v8, v4, v12

    const-wide/16 v10, 0x4

    cmp-long v0, v8, v10

    const/16 v16, 0x0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move/from16 v0, v16

    .line 71
    :goto_0
    const-string v8, "Output buffer too small"

    invoke-static {v0, v8}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    move-wide v7, v6

    .line 73
    iget v6, v14, Lio/airlift/compress/zstd/SequenceStore;->sequenceCount:I

    const/16 v0, 0x7f

    const-wide/16 v17, 0x1

    if-ge v6, v0, :cond_1

    .line 75
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    int-to-byte v11, v6

    invoke-virtual {v0, v1, v12, v13, v11}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    add-long v19, v12, v17

    move-wide/from16 v9, v19

    const-wide/16 v19, 0x2

    goto :goto_1

    :cond_1
    const/16 v0, 0x7f00

    if-ge v6, v0, :cond_2

    .line 79
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    ushr-int/lit8 v11, v6, 0x8

    or-int/lit16 v11, v11, 0x80

    int-to-byte v11, v11

    invoke-virtual {v0, v1, v12, v13, v11}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 80
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v19, 0x2

    add-long v9, v12, v17

    int-to-byte v11, v6

    invoke-virtual {v0, v1, v9, v10, v11}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    add-long v9, v12, v19

    goto :goto_1

    :cond_2
    const-wide/16 v19, 0x2

    .line 84
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const/4 v9, -0x1

    invoke-virtual {v0, v1, v12, v13, v9}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    add-long v9, v12, v17

    .line 86
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-int/lit16 v11, v6, -0x7f00

    int-to-short v11, v11

    invoke-virtual {v0, v1, v9, v10, v11}, Lsun/misc/Unsafe;->putShort(Ljava/lang/Object;JS)V

    const-wide/16 v9, 0x3

    add-long/2addr v9, v12

    :goto_1
    if-nez v6, :cond_3

    sub-long/2addr v9, v12

    long-to-int v0, v9

    return v0

    :cond_3
    add-long v21, v9, v17

    .line 101
    iget-object v0, v2, Lio/airlift/compress/zstd/SequenceEncodingContext;->counts:[I

    .line 102
    iget-object v11, v14, Lio/airlift/compress/zstd/SequenceStore;->literalLengthCodes:[B

    iget-object v3, v2, Lio/airlift/compress/zstd/SequenceEncodingContext;->counts:[I

    invoke-static {v11, v6, v3}, Lio/airlift/compress/zstd/Histogram;->count([BI[I)V

    const/16 v3, 0x23

    .line 103
    invoke-static {v0, v3}, Lio/airlift/compress/zstd/Histogram;->findMaxSymbol([II)I

    move-result v3

    .line 104
    invoke-static {v0, v3}, Lio/airlift/compress/zstd/Histogram;->findLargestCount([II)I

    move-result v11

    move-wide/from16 v23, v7

    const/4 v7, 0x6

    const/4 v8, 0x1

    .line 106
    invoke-static {v11, v6, v7, v8, v15}, Lio/airlift/compress/zstd/SequenceEncoder;->selectEncodingType(IIIZLio/airlift/compress/zstd/CompressionParameters$Strategy;)I

    move-result v11

    .line 109
    const-string v7, "not yet implemented"

    move-object/from16 v25, v7

    const/4 v7, 0x2

    if-eqz v11, :cond_6

    if-eq v11, v8, :cond_5

    if-ne v11, v7, :cond_4

    move-object/from16 v19, v0

    .line 120
    iget-object v0, v2, Lio/airlift/compress/zstd/SequenceEncodingContext;->literalLengthTable:Lio/airlift/compress/zstd/FseCompressionTable;

    move/from16 v20, v8

    iget-object v8, v14, Lio/airlift/compress/zstd/SequenceStore;->literalLengthCodes:[B

    move-wide/from16 v26, v9

    iget-object v9, v2, Lio/airlift/compress/zstd/SequenceEncodingContext;->counts:[I

    move v10, v11

    iget-object v11, v2, Lio/airlift/compress/zstd/SequenceEncodingContext;->normalizedCounts:[S

    move/from16 v28, v7

    const/16 v7, 0x9

    move-object v13, v2

    move-object/from16 v12, v19

    move-object/from16 v15, v25

    move-wide/from16 v29, v26

    move/from16 v33, v10

    move v10, v3

    move-wide/from16 v2, v21

    move/from16 v21, v33

    invoke-static/range {v0 .. v11}, Lio/airlift/compress/zstd/SequenceEncoder;->buildCompressionTable(Lio/airlift/compress/zstd/FseCompressionTable;Ljava/lang/Object;JJII[B[II[S)I

    move-result v0

    move-wide/from16 v25, v4

    int-to-long v4, v0

    add-long/2addr v2, v4

    .line 131
    iget-object v0, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->literalLengthTable:Lio/airlift/compress/zstd/FseCompressionTable;

    goto :goto_2

    :cond_4
    move-object/from16 v15, v25

    .line 134
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0, v15}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    move-object v12, v0

    move-object v13, v2

    move-wide/from16 v29, v9

    move-object/from16 v15, v25

    move v10, v3

    move-wide/from16 v25, v4

    move-wide/from16 v2, v21

    move/from16 v21, v11

    .line 111
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v4, v14, Lio/airlift/compress/zstd/SequenceStore;->literalLengthCodes:[B

    aget-byte v4, v4, v16

    invoke-virtual {v0, v1, v2, v3, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    add-long v2, v29, v19

    .line 113
    iget-object v0, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->literalLengthTable:Lio/airlift/compress/zstd/FseCompressionTable;

    invoke-virtual {v0, v10}, Lio/airlift/compress/zstd/FseCompressionTable;->initializeRleTable(I)V

    .line 114
    iget-object v0, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->literalLengthTable:Lio/airlift/compress/zstd/FseCompressionTable;

    goto :goto_2

    :cond_6
    move-object v12, v0

    move-object v13, v2

    move-wide/from16 v29, v9

    move-wide/from16 v2, v21

    move-object/from16 v15, v25

    move-wide/from16 v25, v4

    move/from16 v21, v11

    .line 117
    sget-object v0, Lio/airlift/compress/zstd/SequenceEncoder;->DEFAULT_LITERAL_LENGTHS_TABLE:Lio/airlift/compress/zstd/FseCompressionTable;

    :goto_2
    move-object/from16 v19, v0

    .line 138
    iget-object v0, v14, Lio/airlift/compress/zstd/SequenceStore;->offsetCodes:[B

    iget-object v4, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->counts:[I

    invoke-static {v0, v6, v4}, Lio/airlift/compress/zstd/Histogram;->count([BI[I)V

    const/16 v0, 0x1f

    .line 139
    invoke-static {v12, v0}, Lio/airlift/compress/zstd/Histogram;->findMaxSymbol([II)I

    move-result v10

    .line 140
    invoke-static {v12, v10}, Lio/airlift/compress/zstd/Histogram;->findLargestCount([II)I

    move-result v0

    const/16 v4, 0x1c

    if-ge v10, v4, :cond_7

    const/4 v4, 0x1

    goto :goto_3

    :cond_7
    move/from16 v4, v16

    :goto_3
    const/4 v5, 0x5

    move-object/from16 v7, p5

    .line 145
    invoke-static {v0, v6, v5, v4, v7}, Lio/airlift/compress/zstd/SequenceEncoder;->selectEncodingType(IIIZLio/airlift/compress/zstd/CompressionParameters$Strategy;)I

    move-result v0

    if-eqz v0, :cond_a

    const/4 v8, 0x1

    if-eq v0, v8, :cond_9

    const/4 v4, 0x2

    if-ne v0, v4, :cond_8

    move v5, v0

    .line 159
    iget-object v0, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->offsetCodeTable:Lio/airlift/compress/zstd/FseCompressionTable;

    add-long v8, v2, v23

    move/from16 v28, v4

    move-wide/from16 v33, v8

    move v9, v5

    move-wide/from16 v4, v33

    iget-object v8, v14, Lio/airlift/compress/zstd/SequenceStore;->offsetCodes:[B

    move v11, v9

    iget-object v9, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->counts:[I

    move/from16 v20, v11

    iget-object v11, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->normalizedCounts:[S

    const/16 v7, 0x8

    move-wide/from16 v31, v29

    invoke-static/range {v0 .. v11}, Lio/airlift/compress/zstd/SequenceEncoder;->buildCompressionTable(Lio/airlift/compress/zstd/FseCompressionTable;Ljava/lang/Object;JJII[B[II[S)I

    move-result v0

    int-to-long v4, v0

    add-long/2addr v2, v4

    .line 170
    iget-object v0, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->offsetCodeTable:Lio/airlift/compress/zstd/FseCompressionTable;

    goto :goto_4

    .line 173
    :cond_8
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0, v15}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    move/from16 v20, v0

    move-wide/from16 v31, v29

    .line 150
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v4, v14, Lio/airlift/compress/zstd/SequenceStore;->offsetCodes:[B

    aget-byte v4, v4, v16

    invoke-virtual {v0, v1, v2, v3, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    add-long v2, v2, v17

    .line 152
    iget-object v0, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->offsetCodeTable:Lio/airlift/compress/zstd/FseCompressionTable;

    invoke-virtual {v0, v10}, Lio/airlift/compress/zstd/FseCompressionTable;->initializeRleTable(I)V

    .line 153
    iget-object v0, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->offsetCodeTable:Lio/airlift/compress/zstd/FseCompressionTable;

    goto :goto_4

    :cond_a
    move/from16 v20, v0

    move-wide/from16 v31, v29

    .line 156
    sget-object v0, Lio/airlift/compress/zstd/SequenceEncoder;->DEFAULT_OFFSETS_TABLE:Lio/airlift/compress/zstd/FseCompressionTable;

    :goto_4
    move-object/from16 v22, v0

    .line 177
    iget-object v0, v14, Lio/airlift/compress/zstd/SequenceStore;->matchLengthCodes:[B

    iget-object v4, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->counts:[I

    invoke-static {v0, v6, v4}, Lio/airlift/compress/zstd/Histogram;->count([BI[I)V

    const/16 v0, 0x34

    .line 178
    invoke-static {v12, v0}, Lio/airlift/compress/zstd/Histogram;->findMaxSymbol([II)I

    move-result v10

    .line 179
    invoke-static {v12, v10}, Lio/airlift/compress/zstd/Histogram;->findLargestCount([II)I

    move-result v0

    move-object/from16 v7, p5

    const/4 v8, 0x1

    const/4 v12, 0x6

    .line 181
    invoke-static {v0, v6, v12, v8, v7}, Lio/airlift/compress/zstd/SequenceEncoder;->selectEncodingType(IIIZLio/airlift/compress/zstd/CompressionParameters$Strategy;)I

    move-result v0

    if-eqz v0, :cond_d

    if-eq v0, v8, :cond_c

    const/4 v4, 0x2

    if-ne v0, v4, :cond_b

    move v5, v0

    .line 195
    iget-object v0, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->matchLengthTable:Lio/airlift/compress/zstd/FseCompressionTable;

    iget-object v8, v14, Lio/airlift/compress/zstd/SequenceStore;->matchLengthCodes:[B

    iget-object v9, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->counts:[I

    iget-object v11, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->normalizedCounts:[S

    const/16 v7, 0x9

    move/from16 v28, v4

    move/from16 v23, v5

    move-wide/from16 v4, v25

    invoke-static/range {v0 .. v11}, Lio/airlift/compress/zstd/SequenceEncoder;->buildCompressionTable(Lio/airlift/compress/zstd/FseCompressionTable;Ljava/lang/Object;JJII[B[II[S)I

    move-result v0

    int-to-long v6, v0

    add-long/2addr v2, v6

    .line 206
    iget-object v0, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->matchLengthTable:Lio/airlift/compress/zstd/FseCompressionTable;

    goto :goto_5

    .line 209
    :cond_b
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0, v15}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    move/from16 v23, v0

    move-wide/from16 v4, v25

    const/16 v28, 0x2

    .line 186
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v6, v14, Lio/airlift/compress/zstd/SequenceStore;->matchLengthCodes:[B

    aget-byte v6, v6, v16

    invoke-virtual {v0, v1, v2, v3, v6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    add-long v2, v2, v17

    .line 188
    iget-object v0, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->matchLengthTable:Lio/airlift/compress/zstd/FseCompressionTable;

    invoke-virtual {v0, v10}, Lio/airlift/compress/zstd/FseCompressionTable;->initializeRleTable(I)V

    .line 189
    iget-object v0, v13, Lio/airlift/compress/zstd/SequenceEncodingContext;->matchLengthTable:Lio/airlift/compress/zstd/FseCompressionTable;

    goto :goto_5

    :cond_d
    move/from16 v23, v0

    move-wide/from16 v4, v25

    const/16 v28, 0x2

    .line 192
    sget-object v0, Lio/airlift/compress/zstd/SequenceEncoder;->DEFAULT_MATCH_LENGTHS_TABLE:Lio/airlift/compress/zstd/FseCompressionTable;

    .line 213
    :goto_5
    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    shl-int/lit8 v7, v21, 0x6

    shl-int/lit8 v8, v20, 0x4

    or-int/2addr v7, v8

    shl-int/lit8 v8, v23, 0x2

    or-int/2addr v7, v8

    int-to-byte v7, v7

    move-wide/from16 v9, v31

    invoke-virtual {v6, v1, v9, v10, v7}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    move-wide v6, v4

    move-object v5, v0

    move-object v0, v1

    move-wide v1, v2

    move-wide v3, v6

    move-object v8, v14

    move-object/from16 v7, v19

    move-object/from16 v6, v22

    .line 215
    invoke-static/range {v0 .. v8}, Lio/airlift/compress/zstd/SequenceEncoder;->encodeSequences(Ljava/lang/Object;JJLio/airlift/compress/zstd/FseCompressionTable;Lio/airlift/compress/zstd/FseCompressionTable;Lio/airlift/compress/zstd/FseCompressionTable;Lio/airlift/compress/zstd/SequenceStore;)I

    move-result v0

    int-to-long v3, v0

    add-long v2, v1, v3

    sub-long v2, v2, p1

    long-to-int v0, v2

    return v0
.end method

.method private static encodeSequences(Ljava/lang/Object;JJLio/airlift/compress/zstd/FseCompressionTable;Lio/airlift/compress/zstd/FseCompressionTable;Lio/airlift/compress/zstd/FseCompressionTable;Lio/airlift/compress/zstd/SequenceStore;)I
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
            "output",
            "outputLimit",
            "matchLengthTable",
            "offsetsTable",
            "literalLengthTable",
            "sequences"
        }
    .end annotation

    move-wide/from16 v0, p1

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    .line 246
    iget-object v6, v5, Lio/airlift/compress/zstd/SequenceStore;->matchLengthCodes:[B

    .line 247
    iget-object v7, v5, Lio/airlift/compress/zstd/SequenceStore;->offsetCodes:[B

    .line 248
    iget-object v8, v5, Lio/airlift/compress/zstd/SequenceStore;->literalLengthCodes:[B

    .line 250
    new-instance v9, Lio/airlift/compress/zstd/BitOutputStream;

    sub-long v10, p3, v0

    long-to-int v10, v10

    move-object/from16 v11, p0

    invoke-direct {v9, v11, v0, v1, v10}, Lio/airlift/compress/zstd/BitOutputStream;-><init>(Ljava/lang/Object;JI)V

    .line 252
    iget v0, v5, Lio/airlift/compress/zstd/SequenceStore;->sequenceCount:I

    add-int/lit8 v1, v0, -0x1

    .line 255
    aget-byte v10, v6, v1

    invoke-virtual {v2, v10}, Lio/airlift/compress/zstd/FseCompressionTable;->begin(B)I

    move-result v10

    .line 256
    aget-byte v11, v7, v1

    invoke-virtual {v3, v11}, Lio/airlift/compress/zstd/FseCompressionTable;->begin(B)I

    move-result v11

    .line 257
    aget-byte v12, v8, v1

    invoke-virtual {v4, v12}, Lio/airlift/compress/zstd/FseCompressionTable;->begin(B)I

    move-result v12

    .line 259
    iget-object v13, v5, Lio/airlift/compress/zstd/SequenceStore;->literalLengths:[I

    aget v13, v13, v1

    sget-object v14, Lio/airlift/compress/zstd/Constants;->LITERALS_LENGTH_BITS:[I

    aget-byte v15, v8, v1

    aget v14, v14, v15

    invoke-virtual {v9, v13, v14}, Lio/airlift/compress/zstd/BitOutputStream;->addBits(II)V

    .line 260
    iget-object v13, v5, Lio/airlift/compress/zstd/SequenceStore;->matchLengths:[I

    aget v13, v13, v1

    sget-object v14, Lio/airlift/compress/zstd/Constants;->MATCH_LENGTH_BITS:[I

    aget-byte v15, v6, v1

    aget v14, v14, v15

    invoke-virtual {v9, v13, v14}, Lio/airlift/compress/zstd/BitOutputStream;->addBits(II)V

    .line 261
    iget-object v13, v5, Lio/airlift/compress/zstd/SequenceStore;->offsets:[I

    aget v13, v13, v1

    aget-byte v1, v7, v1

    invoke-virtual {v9, v13, v1}, Lio/airlift/compress/zstd/BitOutputStream;->addBits(II)V

    .line 262
    invoke-virtual {v9}, Lio/airlift/compress/zstd/BitOutputStream;->flush()V

    const/4 v1, 0x2

    if-lt v0, v1, :cond_3

    sub-int/2addr v0, v1

    :goto_0
    if-ltz v0, :cond_3

    .line 266
    aget-byte v1, v8, v0

    .line 267
    aget-byte v13, v7, v0

    .line 268
    aget-byte v14, v6, v0

    .line 270
    sget-object v15, Lio/airlift/compress/zstd/Constants;->LITERALS_LENGTH_BITS:[I

    aget v15, v15, v1

    .line 272
    sget-object v16, Lio/airlift/compress/zstd/Constants;->MATCH_LENGTH_BITS:[I

    move/from16 p0, v0

    aget v0, v16, v14

    .line 275
    invoke-virtual {v3, v9, v11, v13}, Lio/airlift/compress/zstd/FseCompressionTable;->encode(Lio/airlift/compress/zstd/BitOutputStream;II)I

    move-result v11

    .line 276
    invoke-virtual {v2, v9, v10, v14}, Lio/airlift/compress/zstd/FseCompressionTable;->encode(Lio/airlift/compress/zstd/BitOutputStream;II)I

    move-result v10

    .line 277
    invoke-virtual {v4, v9, v12, v1}, Lio/airlift/compress/zstd/FseCompressionTable;->encode(Lio/airlift/compress/zstd/BitOutputStream;II)I

    move-result v12

    add-int v1, v13, v0

    add-int/2addr v1, v15

    const/16 v14, 0x1f

    if-lt v1, v14, :cond_0

    .line 280
    invoke-virtual {v9}, Lio/airlift/compress/zstd/BitOutputStream;->flush()V

    .line 283
    :cond_0
    iget-object v14, v5, Lio/airlift/compress/zstd/SequenceStore;->literalLengths:[I

    aget v14, v14, p0

    invoke-virtual {v9, v14, v15}, Lio/airlift/compress/zstd/BitOutputStream;->addBits(II)V

    add-int/2addr v15, v0

    const/16 v14, 0x18

    if-le v15, v14, :cond_1

    .line 285
    invoke-virtual {v9}, Lio/airlift/compress/zstd/BitOutputStream;->flush()V

    .line 288
    :cond_1
    iget-object v14, v5, Lio/airlift/compress/zstd/SequenceStore;->matchLengths:[I

    aget v14, v14, p0

    invoke-virtual {v9, v14, v0}, Lio/airlift/compress/zstd/BitOutputStream;->addBits(II)V

    const/16 v0, 0x38

    if-le v1, v0, :cond_2

    .line 290
    invoke-virtual {v9}, Lio/airlift/compress/zstd/BitOutputStream;->flush()V

    .line 293
    :cond_2
    iget-object v0, v5, Lio/airlift/compress/zstd/SequenceStore;->offsets:[I

    aget v0, v0, p0

    invoke-virtual {v9, v0, v13}, Lio/airlift/compress/zstd/BitOutputStream;->addBits(II)V

    .line 294
    invoke-virtual {v9}, Lio/airlift/compress/zstd/BitOutputStream;->flush()V

    add-int/lit8 v0, p0, -0x1

    goto :goto_0

    .line 298
    :cond_3
    invoke-virtual {v2, v9, v10}, Lio/airlift/compress/zstd/FseCompressionTable;->finish(Lio/airlift/compress/zstd/BitOutputStream;I)V

    .line 299
    invoke-virtual {v3, v9, v11}, Lio/airlift/compress/zstd/FseCompressionTable;->finish(Lio/airlift/compress/zstd/BitOutputStream;I)V

    .line 300
    invoke-virtual {v4, v9, v12}, Lio/airlift/compress/zstd/FseCompressionTable;->finish(Lio/airlift/compress/zstd/BitOutputStream;I)V

    .line 302
    invoke-virtual {v9}, Lio/airlift/compress/zstd/BitOutputStream;->close()I

    move-result v0

    if-lez v0, :cond_4

    const/4 v1, 0x1

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    .line 303
    :goto_1
    const-string v2, "Output buffer too small"

    invoke-static {v1, v2}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    return v0
.end method

.method private static selectEncodingType(IIIZLio/airlift/compress/zstd/CompressionParameters$Strategy;)I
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
            "largestCount",
            "sequenceCount",
            "defaultNormalizedCountsLog",
            "isDefaultTableAllowed",
            "strategy"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne p0, p1, :cond_1

    if-eqz p3, :cond_0

    if-gt p1, v1, :cond_0

    return v0

    :cond_0
    return v2

    .line 327
    :cond_1
    invoke-virtual {p4}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->ordinal()I

    move-result v3

    sget-object v4, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->LAZY:Lio/airlift/compress/zstd/CompressionParameters$Strategy;

    invoke-virtual {v4}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->ordinal()I

    move-result v4

    if-ge v3, v4, :cond_4

    if-eqz p3, :cond_3

    .line 329
    invoke-virtual {p4}, Lio/airlift/compress/zstd/CompressionParameters$Strategy;->ordinal()I

    move-result p3

    rsub-int/lit8 p3, p3, 0xa

    const-wide/16 v3, 0x1

    shl-long/2addr v3, p2

    int-to-long p3, p3

    mul-long/2addr v3, p3

    const/4 p3, 0x3

    shr-long p3, v3, p3

    int-to-long v3, p1

    cmp-long p3, v3, p3

    if-ltz p3, :cond_2

    sub-int/2addr p2, v2

    shr-int/2addr p1, p2

    if-ge p0, p1, :cond_3

    :cond_2
    return v0

    :cond_3
    return v1

    .line 346
    :cond_4
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "not yet implemented"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
