.class Lio/airlift/compress/zstd/Huffman;
.super Ljava/lang/Object;
.source "Huffman.java"


# static fields
.field public static final MAX_FSE_TABLE_LOG:I = 0x6

.field public static final MAX_SYMBOL:I = 0xff

.field public static final MAX_SYMBOL_COUNT:I = 0x100

.field public static final MAX_TABLE_LOG:I = 0xc

.field public static final MIN_TABLE_LOG:I = 0x5


# instance fields
.field private final fseTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

.field private final numbersOfBits:[B

.field private final ranks:[I

.field private final reader:Lio/airlift/compress/zstd/FseTableReader;

.field private final symbols:[B

.field private tableLog:I

.field private final weights:[B


# direct methods
.method constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    .line 36
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/zstd/Huffman;->weights:[B

    const/16 v0, 0xd

    .line 37
    new-array v0, v0, [I

    iput-object v0, p0, Lio/airlift/compress/zstd/Huffman;->ranks:[I

    const/4 v0, -0x1

    .line 40
    iput v0, p0, Lio/airlift/compress/zstd/Huffman;->tableLog:I

    const/16 v0, 0x1000

    .line 41
    new-array v1, v0, [B

    iput-object v1, p0, Lio/airlift/compress/zstd/Huffman;->symbols:[B

    .line 42
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/zstd/Huffman;->numbersOfBits:[B

    .line 44
    new-instance v0, Lio/airlift/compress/zstd/FseTableReader;

    invoke-direct {v0}, Lio/airlift/compress/zstd/FseTableReader;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/zstd/Huffman;->reader:Lio/airlift/compress/zstd/FseTableReader;

    .line 45
    new-instance v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;-><init>(I)V

    iput-object v0, p0, Lio/airlift/compress/zstd/Huffman;->fseTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    return-void
.end method

.method private static decodeSymbol(Ljava/lang/Object;JJII[B[B)I
    .locals 0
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
            "bitContainer",
            "bitsConsumed",
            "tableLog",
            "numbersOfBits",
            "symbols"
        }
    .end annotation

    .line 321
    invoke-static {p5, p3, p4, p6}, Lio/airlift/compress/zstd/BitInputStream;->peekBitsFast(IJI)J

    move-result-wide p3

    long-to-int p3, p3

    .line 322
    sget-object p4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    aget-byte p6, p8, p3

    invoke-virtual {p4, p0, p1, p2, p6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 323
    aget-byte p0, p7, p3

    add-int/2addr p5, p0

    return p5
.end method

.method private decodeTail(Ljava/lang/Object;JJIJLjava/lang/Object;JJ)V
    .locals 21
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x0,
            0x0,
            0x0,
            0x10,
            0x0,
            0x10
        }
        names = {
            "inputBase",
            "startAddress",
            "currentAddress",
            "bitsConsumed",
            "bits",
            "outputBase",
            "outputAddress",
            "outputLimit"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 293
    iget v10, v0, Lio/airlift/compress/zstd/Huffman;->tableLog:I

    .line 294
    iget-object v11, v0, Lio/airlift/compress/zstd/Huffman;->numbersOfBits:[B

    .line 295
    iget-object v12, v0, Lio/airlift/compress/zstd/Huffman;->symbols:[B

    move-wide/from16 v5, p4

    move/from16 v9, p6

    move-wide/from16 v7, p7

    move-wide/from16 v13, p10

    :goto_0
    cmp-long v1, v13, p12

    const-wide/16 v15, 0x1

    if-gez v1, :cond_1

    .line 299
    new-instance v1, Lio/airlift/compress/zstd/BitInputStream$Loader;

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    invoke-direct/range {v1 .. v9}, Lio/airlift/compress/zstd/BitInputStream$Loader;-><init>(Ljava/lang/Object;JJJI)V

    .line 300
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->load()Z

    move-result v2

    .line 301
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBitsConsumed()I

    move-result v6

    .line 302
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBits()J

    move-result-wide v4

    .line 303
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getCurrentAddress()J

    move-result-wide v17

    if-eqz v2, :cond_0

    move v7, v10

    move-object v8, v11

    move-object v9, v12

    move-wide v2, v13

    move-wide/from16 v12, v17

    move-wide/from16 v10, p2

    goto :goto_1

    :cond_0
    add-long/2addr v15, v13

    move-object/from16 v1, p9

    move v7, v10

    move-object v8, v11

    move-object v9, v12

    move-wide v2, v13

    move-wide/from16 v10, p2

    .line 308
    invoke-static/range {v1 .. v9}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v2

    move v10, v7

    move-object v11, v8

    move-wide v13, v15

    move v9, v2

    move-wide v7, v4

    move-wide/from16 v5, v17

    goto :goto_0

    :cond_1
    move-wide v1, v7

    move v3, v9

    move v7, v10

    move-object v8, v11

    move-object v9, v12

    move-wide/from16 v10, p2

    move-wide/from16 v19, v5

    move v6, v3

    move-wide v4, v1

    move-wide v2, v13

    move-wide/from16 v12, v19

    :goto_1
    cmp-long v1, v2, p12

    if-gez v1, :cond_2

    add-long v17, v2, v15

    move-object/from16 v1, p9

    .line 313
    invoke-static/range {v1 .. v9}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v6

    move-wide/from16 v2, v17

    goto :goto_1

    .line 316
    :cond_2
    invoke-static {v10, v11, v12, v13, v6}, Lio/airlift/compress/zstd/BitInputStream;->isEndOfStream(JJI)Z

    move-result v1

    const-string v2, "Bit stream is not fully consumed"

    invoke-static {v1, v10, v11, v2}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public decode4Streams(Ljava/lang/Object;JJLjava/lang/Object;JJ)V
    .locals 71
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

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-wide/from16 v10, p2

    sub-long v3, p4, v10

    const-wide/16 v5, 0xa

    cmp-long v1, v3, v5

    if-ltz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 168
    :goto_0
    const-string v14, "Input is corrupted"

    invoke-static {v1, v10, v11, v14}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    const-wide/16 v3, 0x6

    add-long/2addr v3, v10

    .line 171
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, v2, v10, v11}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v1

    const v5, 0xffff

    and-int/2addr v1, v5

    int-to-long v6, v1

    add-long/2addr v6, v3

    .line 172
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v15, 0x2

    add-long v8, v10, v15

    invoke-virtual {v1, v2, v8, v9}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v1

    and-int/2addr v1, v5

    int-to-long v8, v1

    add-long/2addr v8, v6

    .line 173
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v17, 0x4

    move/from16 v19, v5

    move-wide/from16 v20, v6

    add-long v5, v10, v17

    invoke-virtual {v1, v2, v5, v6}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v1

    and-int v1, v1, v19

    int-to-long v5, v1

    add-long v22, v8, v5

    cmp-long v1, v20, v8

    if-gez v1, :cond_1

    cmp-long v1, v8, v22

    if-gez v1, :cond_1

    cmp-long v1, v22, p4

    if-gez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 175
    :goto_1
    invoke-static {v1, v10, v11, v14}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 177
    new-instance v1, Lio/airlift/compress/zstd/BitInputStream$Initializer;

    move-wide/from16 v5, v20

    invoke-direct/range {v1 .. v6}, Lio/airlift/compress/zstd/BitInputStream$Initializer;-><init>(Ljava/lang/Object;JJ)V

    move-wide/from16 v19, v3

    move-wide v3, v5

    .line 178
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->initialize()V

    .line 179
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBitsConsumed()I

    move-result v7

    .line 180
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getCurrentAddress()J

    move-result-wide v24

    .line 181
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBits()J

    move-result-wide v26

    .line 183
    new-instance v1, Lio/airlift/compress/zstd/BitInputStream$Initializer;

    move-object/from16 v2, p1

    move-wide v5, v8

    invoke-direct/range {v1 .. v6}, Lio/airlift/compress/zstd/BitInputStream$Initializer;-><init>(Ljava/lang/Object;JJ)V

    move-wide/from16 v28, v3

    move-wide v3, v5

    .line 184
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->initialize()V

    .line 185
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBitsConsumed()I

    move-result v8

    .line 186
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getCurrentAddress()J

    move-result-wide v30

    .line 187
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBits()J

    move-result-wide v32

    .line 189
    new-instance v1, Lio/airlift/compress/zstd/BitInputStream$Initializer;

    move-wide/from16 v5, v22

    invoke-direct/range {v1 .. v6}, Lio/airlift/compress/zstd/BitInputStream$Initializer;-><init>(Ljava/lang/Object;JJ)V

    move-wide/from16 v21, v3

    move-wide v3, v5

    .line 190
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->initialize()V

    .line 191
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBitsConsumed()I

    move-result v9

    .line 192
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getCurrentAddress()J

    move-result-wide v34

    .line 193
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBits()J

    move-result-wide v36

    .line 195
    new-instance v1, Lio/airlift/compress/zstd/BitInputStream$Initializer;

    move-wide/from16 v5, p4

    invoke-direct/range {v1 .. v6}, Lio/airlift/compress/zstd/BitInputStream$Initializer;-><init>(Ljava/lang/Object;JJ)V

    move-wide/from16 v38, v3

    .line 196
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->initialize()V

    .line 197
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBitsConsumed()I

    move-result v2

    .line 198
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getCurrentAddress()J

    move-result-wide v3

    .line 199
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBits()J

    move-result-wide v5

    sub-long v40, p9, p7

    const-wide/16 v42, 0x3

    add-long v40, v40, v42

    .line 201
    div-long v12, v40, v17

    long-to-int v1, v12

    int-to-long v12, v1

    move-wide/from16 v40, v12

    add-long v12, p7, v40

    add-long v44, v12, v40

    add-long v40, v44, v40

    const-wide/16 v46, 0x7

    sub-long v46, p9, v46

    .line 213
    iget v1, v0, Lio/airlift/compress/zstd/Huffman;->tableLog:I

    move-wide/from16 v57, v15

    .line 214
    iget-object v15, v0, Lio/airlift/compress/zstd/Huffman;->numbersOfBits:[B

    move/from16 v54, v1

    .line 215
    iget-object v1, v0, Lio/airlift/compress/zstd/Huffman;->symbols:[B

    move-wide/from16 v49, p7

    move/from16 v53, v7

    move-wide/from16 v59, v12

    move-wide/from16 v51, v26

    move-wide/from16 v26, v40

    move-wide/from16 v61, v44

    move-wide/from16 v69, v3

    move v3, v8

    move-wide v7, v5

    move-wide/from16 v5, v24

    move-wide/from16 v24, v69

    :goto_2
    cmp-long v4, v26, v46

    if-gez v4, :cond_6

    move-object/from16 v48, p6

    move-object/from16 v56, v1

    move-object/from16 v55, v15

    .line 218
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v1

    move/from16 v53, v3

    move-wide/from16 v3, v49

    move-wide/from16 v15, v51

    move-wide/from16 v49, v59

    move-wide/from16 v51, v32

    .line 219
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v32

    move-wide/from16 v59, v51

    move-wide/from16 v51, v36

    move-wide/from16 v36, v59

    move/from16 v53, v9

    move-wide/from16 v59, v49

    move-wide/from16 v49, v61

    .line 220
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v9

    move-wide/from16 v61, v51

    move-wide/from16 v51, v7

    move-wide/from16 v7, v61

    move/from16 v53, v2

    move-wide/from16 v61, v49

    move-wide/from16 v49, v26

    .line 221
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v2

    move-wide/from16 v63, v51

    const-wide/16 v65, 0x1

    add-long v49, v3, v65

    move/from16 v53, v1

    move-wide/from16 v51, v15

    .line 223
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v1

    add-long v49, v59, v65

    move/from16 v53, v32

    move-wide/from16 v51, v36

    .line 224
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v32

    add-long v49, v61, v65

    move-wide/from16 v51, v7

    move/from16 v53, v9

    .line 225
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v7

    move-wide/from16 v8, v51

    add-long v49, v26, v65

    move/from16 v53, v2

    move-wide/from16 v51, v63

    .line 226
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v2

    add-long v49, v3, v57

    move/from16 v53, v1

    move-wide/from16 v51, v15

    .line 228
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v1

    add-long v49, v59, v57

    move/from16 v53, v32

    move-wide/from16 v51, v36

    .line 229
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v32

    add-long v49, v61, v57

    move/from16 v53, v7

    move-wide/from16 v51, v8

    .line 230
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v7

    add-long v49, v26, v57

    move/from16 v53, v2

    move-wide/from16 v51, v63

    .line 231
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v2

    add-long v49, v3, v42

    move/from16 v53, v1

    move-wide/from16 v51, v15

    .line 233
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v1

    add-long v49, v59, v42

    move/from16 v53, v32

    move-wide/from16 v51, v36

    .line 234
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v32

    add-long v49, v61, v42

    move/from16 v53, v7

    move-wide/from16 v51, v8

    .line 235
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v33

    move-wide/from16 v65, v51

    add-long v49, v26, v42

    move/from16 v53, v2

    move-wide/from16 v51, v63

    .line 236
    invoke-static/range {v48 .. v56}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v49

    add-long v63, v3, v17

    add-long v59, v59, v17

    add-long v61, v61, v17

    add-long v26, v26, v17

    move v9, v1

    .line 243
    new-instance v1, Lio/airlift/compress/zstd/BitInputStream$Loader;

    move-object/from16 v2, p1

    move-wide v7, v15

    move-wide/from16 v3, v19

    invoke-direct/range {v1 .. v9}, Lio/airlift/compress/zstd/BitInputStream$Loader;-><init>(Ljava/lang/Object;JJJI)V

    .line 244
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->load()Z

    move-result v2

    .line 245
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBitsConsumed()I

    move-result v53

    .line 246
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBits()J

    move-result-wide v15

    .line 247
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getCurrentAddress()J

    move-result-wide v67

    if-eqz v2, :cond_2

    move-wide/from16 v4, v30

    move/from16 v30, v32

    move-wide/from16 v31, v36

    move-wide/from16 v36, v4

    :goto_3
    move-wide v7, v15

    move/from16 v6, v53

    move-wide/from16 v4, v67

    goto/16 :goto_4

    .line 253
    :cond_2
    new-instance v1, Lio/airlift/compress/zstd/BitInputStream$Loader;

    move-object/from16 v2, p1

    move-wide/from16 v3, v28

    move-wide/from16 v5, v30

    move/from16 v9, v32

    move-wide/from16 v7, v36

    invoke-direct/range {v1 .. v9}, Lio/airlift/compress/zstd/BitInputStream$Loader;-><init>(Ljava/lang/Object;JJJI)V

    .line 254
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->load()Z

    move-result v2

    .line 255
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBitsConsumed()I

    move-result v30

    .line 256
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBits()J

    move-result-wide v31

    .line 257
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getCurrentAddress()J

    move-result-wide v36

    if-eqz v2, :cond_3

    goto :goto_3

    .line 263
    :cond_3
    new-instance v1, Lio/airlift/compress/zstd/BitInputStream$Loader;

    move-object/from16 v2, p1

    move-wide/from16 v3, v21

    move/from16 v9, v33

    move-wide/from16 v5, v34

    move-wide/from16 v7, v65

    invoke-direct/range {v1 .. v9}, Lio/airlift/compress/zstd/BitInputStream$Loader;-><init>(Ljava/lang/Object;JJJI)V

    .line 264
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->load()Z

    move-result v2

    .line 265
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBitsConsumed()I

    move-result v33

    .line 266
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBits()J

    move-result-wide v34

    .line 267
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getCurrentAddress()J

    move-result-wide v65

    if-eqz v2, :cond_4

    move-wide/from16 v4, v65

    move-wide/from16 v65, v34

    move-wide/from16 v34, v4

    goto :goto_3

    .line 272
    :cond_4
    new-instance v1, Lio/airlift/compress/zstd/BitInputStream$Loader;

    move-object/from16 v2, p1

    move-wide/from16 v5, v24

    move-wide/from16 v3, v38

    move/from16 v9, v49

    move-wide/from16 v7, v51

    invoke-direct/range {v1 .. v9}, Lio/airlift/compress/zstd/BitInputStream$Loader;-><init>(Ljava/lang/Object;JJJI)V

    .line 273
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->load()Z

    move-result v2

    .line 274
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBitsConsumed()I

    move-result v3

    .line 275
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBits()J

    move-result-wide v7

    .line 276
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getCurrentAddress()J

    move-result-wide v24

    if-eqz v2, :cond_5

    move-wide/from16 v4, v65

    move-wide/from16 v65, v34

    move-wide/from16 v34, v4

    move/from16 v49, v3

    move-wide/from16 v51, v7

    goto :goto_3

    :cond_5
    move v2, v3

    move-wide/from16 v51, v15

    move/from16 v3, v30

    move/from16 v9, v33

    move-object/from16 v15, v55

    move-object/from16 v1, v56

    move-wide/from16 v49, v63

    move-wide/from16 v5, v67

    move-wide/from16 v32, v31

    move-wide/from16 v30, v36

    move-wide/from16 v36, v34

    move-wide/from16 v34, v65

    goto/16 :goto_2

    :cond_6
    move-wide/from16 v65, v36

    move-wide/from16 v15, v51

    move-wide/from16 v51, v7

    move-wide/from16 v36, v32

    move/from16 v7, v53

    move/from16 v53, v2

    move v8, v3

    move-wide/from16 v3, v49

    move-wide/from16 v63, v36

    move-wide/from16 v36, v30

    move-wide/from16 v31, v63

    move-wide/from16 v63, v3

    move-wide v4, v5

    move v6, v7

    move/from16 v30, v8

    move/from16 v33, v9

    move-wide v7, v15

    move/from16 v49, v53

    :goto_4
    cmp-long v1, v63, v12

    if-gtz v1, :cond_7

    cmp-long v1, v59, v44

    if-gtz v1, :cond_7

    cmp-long v1, v61, v40

    if-gtz v1, :cond_7

    const/4 v1, 0x1

    goto :goto_5

    :cond_7
    const/4 v1, 0x0

    .line 282
    :goto_5
    invoke-static {v1, v10, v11, v14}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    move-object/from16 v1, p1

    move-object/from16 v9, p6

    move-wide/from16 v2, v19

    move-wide/from16 v10, v63

    .line 285
    invoke-direct/range {v0 .. v13}, Lio/airlift/compress/zstd/Huffman;->decodeTail(Ljava/lang/Object;JJIJLjava/lang/Object;JJ)V

    move-wide/from16 v2, v28

    move/from16 v6, v30

    move-wide/from16 v7, v31

    move-wide/from16 v4, v36

    move-wide/from16 v12, v44

    move-wide/from16 v10, v59

    .line 286
    invoke-direct/range {v0 .. v13}, Lio/airlift/compress/zstd/Huffman;->decodeTail(Ljava/lang/Object;JJIJLjava/lang/Object;JJ)V

    move-wide/from16 v2, v21

    move/from16 v6, v33

    move-wide/from16 v4, v34

    move-wide/from16 v12, v40

    move-wide/from16 v10, v61

    move-wide/from16 v7, v65

    .line 287
    invoke-direct/range {v0 .. v13}, Lio/airlift/compress/zstd/Huffman;->decodeTail(Ljava/lang/Object;JJIJLjava/lang/Object;JJ)V

    move-wide/from16 v12, p9

    move-wide/from16 v4, v24

    move-wide/from16 v10, v26

    move-wide/from16 v2, v38

    move/from16 v6, v49

    move-wide/from16 v7, v51

    .line 288
    invoke-direct/range {v0 .. v13}, Lio/airlift/compress/zstd/Huffman;->decodeTail(Ljava/lang/Object;JJIJLjava/lang/Object;JJ)V

    return-void
.end method

.method public decodeSingleStream(Ljava/lang/Object;JJLjava/lang/Object;JJ)V
    .locals 22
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

    move-object/from16 v0, p0

    .line 132
    new-instance v1, Lio/airlift/compress/zstd/BitInputStream$Initializer;

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move-wide/from16 v5, p4

    invoke-direct/range {v1 .. v6}, Lio/airlift/compress/zstd/BitInputStream$Initializer;-><init>(Ljava/lang/Object;JJ)V

    .line 133
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->initialize()V

    .line 135
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBits()J

    move-result-wide v2

    .line 136
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBitsConsumed()I

    move-result v4

    .line 137
    invoke-virtual {v1}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getCurrentAddress()J

    move-result-wide v5

    .line 139
    iget v13, v0, Lio/airlift/compress/zstd/Huffman;->tableLog:I

    .line 140
    iget-object v14, v0, Lio/airlift/compress/zstd/Huffman;->numbersOfBits:[B

    .line 141
    iget-object v15, v0, Lio/airlift/compress/zstd/Huffman;->symbols:[B

    const-wide/16 v16, 0x4

    sub-long v18, p9, v16

    move-wide/from16 v11, p7

    move-wide v8, v2

    move v10, v4

    move-wide v6, v5

    :goto_0
    cmp-long v1, v11, v18

    if-gez v1, :cond_1

    .line 147
    new-instance v2, Lio/airlift/compress/zstd/BitInputStream$Loader;

    move-object/from16 v3, p1

    move-wide/from16 v4, p2

    invoke-direct/range {v2 .. v10}, Lio/airlift/compress/zstd/BitInputStream$Loader;-><init>(Ljava/lang/Object;JJJI)V

    .line 148
    invoke-virtual {v2}, Lio/airlift/compress/zstd/BitInputStream$Loader;->load()Z

    move-result v1

    .line 149
    invoke-virtual {v2}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBits()J

    move-result-wide v8

    .line 150
    invoke-virtual {v2}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBitsConsumed()I

    move-result v10

    .line 151
    invoke-virtual {v2}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getCurrentAddress()J

    move-result-wide v2

    if-eqz v1, :cond_0

    move-wide v4, v2

    move-object/from16 v1, p1

    move-wide v7, v8

    move v6, v10

    move-wide v10, v11

    move-wide/from16 v2, p2

    goto :goto_1

    :cond_0
    move-wide/from16 v20, v11

    move v12, v10

    move-wide v10, v8

    move-wide/from16 v8, v20

    move-object/from16 v7, p6

    .line 156
    invoke-static/range {v7 .. v15}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v12

    move-wide v4, v8

    const-wide/16 v6, 0x1

    add-long v8, v4, v6

    move-object/from16 v7, p6

    .line 157
    invoke-static/range {v7 .. v15}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v12

    const-wide/16 v6, 0x2

    add-long v8, v4, v6

    move-object/from16 v7, p6

    .line 158
    invoke-static/range {v7 .. v15}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v12

    const-wide/16 v6, 0x3

    add-long v8, v4, v6

    move-object/from16 v7, p6

    .line 159
    invoke-static/range {v7 .. v15}, Lio/airlift/compress/zstd/Huffman;->decodeSymbol(Ljava/lang/Object;JJII[B[B)I

    move-result v1

    add-long v4, v4, v16

    move-wide v6, v2

    move-wide v8, v10

    move v10, v1

    move-wide v11, v4

    goto :goto_0

    :cond_1
    move-wide v4, v6

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide v7, v8

    move v6, v10

    move-wide v10, v11

    :goto_1
    move-object/from16 v9, p6

    move-wide/from16 v12, p9

    .line 163
    invoke-direct/range {v0 .. v13}, Lio/airlift/compress/zstd/Huffman;->decodeTail(Ljava/lang/Object;JJIJLjava/lang/Object;JJ)V

    return-void
.end method

.method public isLoaded()Z
    .locals 2

    .line 49
    iget v0, p0, Lio/airlift/compress/zstd/Huffman;->tableLog:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public readTable(Ljava/lang/Object;JI)I
    .locals 19
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "inputBase",
            "inputAddress",
            "size"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move/from16 v1, p4

    .line 54
    iget-object v5, v0, Lio/airlift/compress/zstd/Huffman;->ranks:[I

    const/4 v10, 0x0

    invoke-static {v5, v10}, Ljava/util/Arrays;->fill([II)V

    const/4 v11, 0x1

    if-lez v1, :cond_0

    move v5, v11

    goto :goto_0

    :cond_0
    move v5, v10

    .line 58
    :goto_0
    const-string v6, "Not enough input bytes"

    invoke-static {v5, v3, v4, v6}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 59
    sget-object v5, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v7, 0x1

    add-long/2addr v7, v3

    invoke-virtual {v5, v2, v3, v4}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v3

    and-int/lit16 v12, v3, 0xff

    const/16 v3, 0x80

    const/4 v13, 0x2

    .line 62
    const-string v14, "Input is corrupted"

    if-lt v12, v3, :cond_3

    add-int/lit8 v3, v12, -0x7f

    add-int/lit8 v12, v12, -0x7e

    .line 64
    div-int/2addr v12, v13

    add-int/lit8 v4, v12, 0x1

    if-gt v4, v1, :cond_1

    move v1, v11

    goto :goto_1

    :cond_1
    move v1, v10

    .line 66
    :goto_1
    invoke-static {v1, v7, v8, v6}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    const/16 v1, 0x100

    if-gt v3, v1, :cond_2

    move v1, v11

    goto :goto_2

    :cond_2
    move v1, v10

    .line 67
    :goto_2
    invoke-static {v1, v7, v8, v14}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    move v1, v10

    :goto_3
    if-ge v1, v3, :cond_5

    .line 70
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    div-int/lit8 v5, v1, 0x2

    int-to-long v5, v5

    add-long/2addr v5, v7

    invoke-virtual {v4, v2, v5, v6}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    and-int/lit16 v5, v4, 0xff

    .line 71
    iget-object v6, v0, Lio/airlift/compress/zstd/Huffman;->weights:[B

    ushr-int/lit8 v5, v5, 0x4

    int-to-byte v5, v5

    aput-byte v5, v6, v1

    add-int/lit8 v5, v1, 0x1

    and-int/lit8 v4, v4, 0xf

    int-to-byte v4, v4

    .line 72
    aput-byte v4, v6, v5

    add-int/lit8 v1, v1, 0x2

    goto :goto_3

    :cond_3
    add-int/lit8 v3, v12, 0x1

    if-gt v3, v1, :cond_4

    move v1, v11

    goto :goto_4

    :cond_4
    move v1, v10

    .line 76
    :goto_4
    invoke-static {v1, v7, v8, v6}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    int-to-long v3, v12

    add-long v5, v7, v3

    .line 79
    iget-object v1, v0, Lio/airlift/compress/zstd/Huffman;->reader:Lio/airlift/compress/zstd/FseTableReader;

    iget-object v2, v0, Lio/airlift/compress/zstd/Huffman;->fseTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    move-wide/from16 v17, v7

    move-wide v6, v5

    move-wide/from16 v4, v17

    const/16 v8, 0xff

    const/4 v9, 0x6

    move-object/from16 v3, p1

    invoke-virtual/range {v1 .. v9}, Lio/airlift/compress/zstd/FseTableReader;->readFseTable(Lio/airlift/compress/zstd/FiniteStateEntropy$Table;Ljava/lang/Object;JJII)I

    move-result v1

    int-to-long v1, v1

    add-long v3, v4, v1

    .line 80
    iget-object v1, v0, Lio/airlift/compress/zstd/Huffman;->fseTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    move-wide v5, v6

    iget-object v7, v0, Lio/airlift/compress/zstd/Huffman;->weights:[B

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v7}, Lio/airlift/compress/zstd/FiniteStateEntropy;->decompress(Lio/airlift/compress/zstd/FiniteStateEntropy$Table;Ljava/lang/Object;JJ[B)I

    move-result v1

    move-wide v7, v3

    move v3, v1

    :cond_5
    move v1, v10

    move v2, v1

    :goto_5
    if-ge v1, v3, :cond_6

    .line 85
    iget-object v4, v0, Lio/airlift/compress/zstd/Huffman;->ranks:[I

    iget-object v5, v0, Lio/airlift/compress/zstd/Huffman;->weights:[B

    aget-byte v5, v5, v1

    aget v6, v4, v5

    add-int/2addr v6, v11

    aput v6, v4, v5

    shl-int v4, v11, v5

    shr-int/2addr v4, v11

    add-int/2addr v2, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_6
    if-eqz v2, :cond_7

    move v1, v11

    goto :goto_6

    :cond_7
    move v1, v10

    .line 88
    :goto_6
    invoke-static {v1, v7, v8, v14}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 90
    invoke-static {v2}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result v1

    add-int/2addr v1, v11

    iput v1, v0, Lio/airlift/compress/zstd/Huffman;->tableLog:I

    const/16 v4, 0xc

    if-gt v1, v4, :cond_8

    move v1, v11

    goto :goto_7

    :cond_8
    move v1, v10

    .line 91
    :goto_7
    invoke-static {v1, v7, v8, v14}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 93
    iget v1, v0, Lio/airlift/compress/zstd/Huffman;->tableLog:I

    shl-int v1, v11, v1

    sub-int/2addr v1, v2

    .line 95
    invoke-static {v1}, Lio/airlift/compress/zstd/Util;->isPowerOf2(I)Z

    move-result v2

    invoke-static {v2, v7, v8, v14}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 97
    invoke-static {v1}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result v1

    add-int/2addr v1, v11

    .line 99
    iget-object v2, v0, Lio/airlift/compress/zstd/Huffman;->weights:[B

    int-to-byte v4, v1

    aput-byte v4, v2, v3

    .line 100
    iget-object v2, v0, Lio/airlift/compress/zstd/Huffman;->ranks:[I

    aget v4, v2, v1

    add-int/2addr v4, v11

    aput v4, v2, v1

    add-int/2addr v3, v11

    move v2, v10

    move v1, v11

    .line 106
    :goto_8
    iget v4, v0, Lio/airlift/compress/zstd/Huffman;->tableLog:I

    add-int/2addr v4, v11

    if-ge v1, v4, :cond_9

    .line 108
    iget-object v4, v0, Lio/airlift/compress/zstd/Huffman;->ranks:[I

    aget v5, v4, v1

    add-int/lit8 v6, v1, -0x1

    shl-int/2addr v5, v6

    add-int/2addr v5, v2

    .line 109
    aput v2, v4, v1

    add-int/lit8 v1, v1, 0x1

    move v2, v5

    goto :goto_8

    :cond_9
    move v1, v10

    :goto_9
    if-ge v1, v3, :cond_b

    .line 113
    iget-object v2, v0, Lio/airlift/compress/zstd/Huffman;->weights:[B

    aget-byte v2, v2, v1

    shl-int v4, v11, v2

    shr-int/2addr v4, v11

    int-to-byte v5, v1

    .line 117
    iget v6, v0, Lio/airlift/compress/zstd/Huffman;->tableLog:I

    add-int/2addr v6, v11

    sub-int/2addr v6, v2

    int-to-byte v6, v6

    .line 118
    iget-object v9, v0, Lio/airlift/compress/zstd/Huffman;->ranks:[I

    aget v9, v9, v2

    :goto_a
    iget-object v15, v0, Lio/airlift/compress/zstd/Huffman;->ranks:[I

    aget v16, v15, v2

    add-int v10, v16, v4

    if-ge v9, v10, :cond_a

    .line 119
    iget-object v10, v0, Lio/airlift/compress/zstd/Huffman;->symbols:[B

    aput-byte v5, v10, v9

    .line 120
    iget-object v10, v0, Lio/airlift/compress/zstd/Huffman;->numbersOfBits:[B

    aput-byte v6, v10, v9

    add-int/lit8 v9, v9, 0x1

    const/4 v10, 0x0

    goto :goto_a

    :cond_a
    add-int v16, v16, v4

    .line 122
    aput v16, v15, v2

    add-int/lit8 v1, v1, 0x1

    const/4 v10, 0x0

    goto :goto_9

    .line 125
    :cond_b
    iget-object v1, v0, Lio/airlift/compress/zstd/Huffman;->ranks:[I

    aget v1, v1, v11

    if-lt v1, v13, :cond_c

    and-int/2addr v1, v11

    if-nez v1, :cond_c

    move v10, v11

    goto :goto_b

    :cond_c
    const/4 v10, 0x0

    :goto_b
    invoke-static {v10, v7, v8, v14}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    add-int/2addr v12, v11

    return v12
.end method
