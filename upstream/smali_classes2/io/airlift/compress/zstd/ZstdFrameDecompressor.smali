.class Lio/airlift/compress/zstd/ZstdFrameDecompressor;
.super Ljava/lang/Object;
.source "ZstdFrameDecompressor.java"


# static fields
.field private static final DEC_32_TABLE:[I

.field private static final DEC_64_TABLE:[I

.field private static final DEFAULT_LITERALS_LENGTH_TABLE:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

.field private static final DEFAULT_MATCH_LENGTH_TABLE:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

.field private static final DEFAULT_OFFSET_CODES_TABLE:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

.field private static final LITERALS_LENGTH_BASE:[I

.field private static final MATCH_LENGTH_BASE:[I

.field static final MAX_WINDOW_SIZE:I = 0x800000

.field private static final OFFSET_CODES_BASE:[I

.field private static final V07_MAGIC_NUMBER:I = -0x2d04ad9


# instance fields
.field private currentLiteralsLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

.field private currentMatchLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

.field private currentOffsetCodesTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

.field private final fse:Lio/airlift/compress/zstd/FseTableReader;

.field private final huffman:Lio/airlift/compress/zstd/Huffman;

.field private final literals:[B

.field private literalsAddress:J

.field private literalsBase:Ljava/lang/Object;

.field private final literalsLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

.field private literalsLimit:J

.field private final matchLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

.field private final offsetCodesTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

.field private final previousOffsets:[I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/16 v0, 0x8

    .line 61
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->DEC_32_TABLE:[I

    .line 62
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->DEC_64_TABLE:[I

    const/16 v0, 0x24

    .line 68
    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->LITERALS_LENGTH_BASE:[I

    const/16 v0, 0x35

    .line 73
    new-array v0, v0, [I

    fill-array-data v0, :array_3

    sput-object v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->MATCH_LENGTH_BASE:[I

    const/16 v0, 0x1d

    .line 79
    new-array v0, v0, [I

    fill-array-data v0, :array_4

    sput-object v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->OFFSET_CODES_BASE:[I

    .line 85
    new-instance v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    const/16 v1, 0x40

    new-array v2, v1, [I

    fill-array-data v2, :array_5

    new-array v3, v1, [B

    fill-array-data v3, :array_6

    new-array v4, v1, [B

    fill-array-data v4, :array_7

    const/4 v5, 0x6

    invoke-direct {v0, v5, v2, v3, v4}, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;-><init>(I[I[B[B)V

    sput-object v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->DEFAULT_LITERALS_LENGTH_TABLE:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    .line 97
    new-instance v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    const/16 v2, 0x20

    new-array v3, v2, [I

    fill-array-data v3, :array_8

    new-array v4, v2, [B

    fill-array-data v4, :array_9

    new-array v2, v2, [B

    fill-array-data v2, :array_a

    const/4 v6, 0x5

    invoke-direct {v0, v6, v3, v4, v2}, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;-><init>(I[I[B[B)V

    sput-object v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->DEFAULT_OFFSET_CODES_TABLE:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    .line 103
    new-instance v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    new-array v2, v1, [I

    fill-array-data v2, :array_b

    new-array v3, v1, [B

    fill-array-data v3, :array_c

    new-array v1, v1, [B

    fill-array-data v1, :array_d

    invoke-direct {v0, v5, v2, v3, v1}, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;-><init>(I[I[B[B)V

    sput-object v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->DEFAULT_MATCH_LENGTH_TABLE:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    return-void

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

    :array_2
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x12
        0x14
        0x16
        0x18
        0x1c
        0x20
        0x28
        0x30
        0x40
        0x80
        0x100
        0x200
        0x400
        0x800
        0x1000
        0x2000
        0x4000
        0x8000
        0x10000
    .end array-data

    :array_3
    .array-data 4
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
        0x20
        0x21
        0x22
        0x23
        0x25
        0x27
        0x29
        0x2b
        0x2f
        0x33
        0x3b
        0x43
        0x53
        0x63
        0x83
        0x103
        0x203
        0x403
        0x803
        0x1003
        0x2003
        0x4003
        0x8003
        0x10003
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x1
        0x1
        0x5
        0xd
        0x1d
        0x3d
        0x7d
        0xfd
        0x1fd
        0x3fd
        0x7fd
        0xffd
        0x1ffd
        0x3ffd
        0x7ffd
        0xfffd
        0x1fffd
        0x3fffd
        0x7fffd
        0xffffd
        0x1ffffd
        0x3ffffd
        0x7ffffd
        0xfffffd
        0x1fffffd
        0x3fffffd
        0x7fffffd
        0xffffffd
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x10
        0x20
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x20
        0x0
        0x0
        0x0
        0x0
        0x20
        0x0
        0x0
        0x20
        0x0
        0x20
        0x0
        0x20
        0x0
        0x0
        0x20
        0x0
        0x20
        0x0
        0x20
        0x0
        0x0
        0x10
        0x20
        0x0
        0x0
        0x30
        0x10
        0x20
        0x20
        0x20
        0x20
        0x20
        0x20
        0x20
        0x20
        0x0
        0x20
        0x20
        0x20
        0x20
        0x20
        0x20
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_6
    .array-data 1
        0x0t
        0x0t
        0x1t
        0x3t
        0x4t
        0x6t
        0x7t
        0x9t
        0xat
        0xct
        0xet
        0x10t
        0x12t
        0x13t
        0x15t
        0x16t
        0x18t
        0x19t
        0x1at
        0x1bt
        0x1dt
        0x1ft
        0x0t
        0x1t
        0x2t
        0x4t
        0x5t
        0x7t
        0x8t
        0xat
        0xbt
        0xdt
        0x10t
        0x11t
        0x13t
        0x14t
        0x16t
        0x17t
        0x19t
        0x19t
        0x1at
        0x1ct
        0x1et
        0x0t
        0x1t
        0x2t
        0x3t
        0x5t
        0x6t
        0x8t
        0x9t
        0xbt
        0xct
        0xft
        0x11t
        0x12t
        0x14t
        0x15t
        0x17t
        0x18t
        0x23t
        0x22t
        0x21t
        0x20t
    .end array-data

    :array_7
    .array-data 1
        0x4t
        0x4t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x6t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x6t
        0x6t
        0x6t
        0x4t
        0x4t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x6t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x4t
        0x4t
        0x5t
        0x6t
        0x6t
        0x4t
        0x4t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x6t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x6t
        0x6t
        0x6t
        0x6t
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x10
        0x0
        0x0
        0x0
        0x0
        0x10
        0x0
        0x0
        0x0
        0x10
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_9
    .array-data 1
        0x0t
        0x6t
        0x9t
        0xft
        0x15t
        0x3t
        0x7t
        0xct
        0x12t
        0x17t
        0x5t
        0x8t
        0xet
        0x14t
        0x2t
        0x7t
        0xbt
        0x11t
        0x16t
        0x4t
        0x8t
        0xdt
        0x13t
        0x1t
        0x6t
        0xat
        0x10t
        0x1ct
        0x1bt
        0x1at
        0x19t
        0x18t
    .end array-data

    :array_a
    .array-data 1
        0x5t
        0x4t
        0x5t
        0x5t
        0x5t
        0x5t
        0x4t
        0x5t
        0x5t
        0x5t
        0x5t
        0x4t
        0x5t
        0x5t
        0x5t
        0x4t
        0x5t
        0x5t
        0x5t
        0x5t
        0x4t
        0x5t
        0x5t
        0x5t
        0x4t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
    .end array-data

    :array_b
    .array-data 4
        0x0
        0x0
        0x20
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x10
        0x0
        0x20
        0x0
        0x20
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x20
        0x30
        0x10
        0x20
        0x20
        0x20
        0x20
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_c
    .array-data 1
        0x0t
        0x1t
        0x2t
        0x3t
        0x5t
        0x6t
        0x8t
        0xat
        0xdt
        0x10t
        0x13t
        0x16t
        0x19t
        0x1ct
        0x1ft
        0x21t
        0x23t
        0x25t
        0x27t
        0x29t
        0x2bt
        0x2dt
        0x1t
        0x2t
        0x3t
        0x4t
        0x6t
        0x7t
        0x9t
        0xct
        0xft
        0x12t
        0x15t
        0x18t
        0x1bt
        0x1et
        0x20t
        0x22t
        0x24t
        0x26t
        0x28t
        0x2at
        0x2ct
        0x1t
        0x1t
        0x2t
        0x4t
        0x5t
        0x7t
        0x8t
        0xbt
        0xet
        0x11t
        0x14t
        0x17t
        0x1at
        0x1dt
        0x34t
        0x33t
        0x32t
        0x31t
        0x30t
        0x2ft
        0x2et
    .end array-data

    :array_d
    .array-data 1
        0x6t
        0x4t
        0x5t
        0x5t
        0x5t
        0x5t
        0x5t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x4t
        0x4t
        0x5t
        0x5t
        0x5t
        0x5t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x4t
        0x4t
        0x4t
        0x5t
        0x5t
        0x5t
        0x5t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
        0x6t
    .end array-data
.end method

.method constructor <init>()V
    .locals 3

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x20008

    .line 115
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literals:[B

    const/4 v0, 0x3

    .line 122
    new-array v0, v0, [I

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->previousOffsets:[I

    .line 124
    new-instance v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;-><init>(I)V

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    .line 125
    new-instance v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    const/16 v2, 0x8

    invoke-direct {v0, v2}, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;-><init>(I)V

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->offsetCodesTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    .line 126
    new-instance v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    invoke-direct {v0, v1}, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;-><init>(I)V

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->matchLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    .line 132
    new-instance v0, Lio/airlift/compress/zstd/Huffman;

    invoke-direct {v0}, Lio/airlift/compress/zstd/Huffman;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->huffman:Lio/airlift/compress/zstd/Huffman;

    .line 133
    new-instance v0, Lio/airlift/compress/zstd/FseTableReader;

    invoke-direct {v0}, Lio/airlift/compress/zstd/FseTableReader;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->fse:Lio/airlift/compress/zstd/FseTableReader;

    return-void
.end method

.method private computeLiteralsTable(ILjava/lang/Object;JJ)J
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "literalsLengthType",
            "inputBase",
            "input",
            "inputLimit"
        }
    .end annotation

    if-eqz p1, :cond_6

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 p2, 0x3

    if-ne p1, p2, :cond_1

    .line 682
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentLiteralsLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    if-eqz p1, :cond_0

    move v0, v1

    :cond_0
    const-string p1, "Expected match length table to be present"

    invoke-static {v0, p3, p4, p1}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    return-wide p3

    .line 689
    :cond_1
    const-string p1, "Invalid literals length encoding type"

    invoke-static {p3, p4, p1}, Lio/airlift/compress/zstd/Util;->fail(JLjava/lang/String;)Lio/airlift/compress/MalformedInputException;

    move-result-object p1

    throw p1

    .line 685
    :cond_2
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->fse:Lio/airlift/compress/zstd/FseTableReader;

    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    const/16 v7, 0x23

    const/16 v8, 0x9

    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p5

    invoke-virtual/range {v0 .. v8}, Lio/airlift/compress/zstd/FseTableReader;->readFseTable(Lio/airlift/compress/zstd/FiniteStateEntropy$Table;Ljava/lang/Object;JJII)I

    move-result p1

    int-to-long p1, p1

    add-long p3, v3, p1

    .line 686
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentLiteralsLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    return-wide p3

    :cond_3
    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p5

    cmp-long p1, v3, v5

    if-gez p1, :cond_4

    move p1, v1

    goto :goto_0

    :cond_4
    move p1, v0

    .line 670
    :goto_0
    const-string p2, "Not enough input bytes"

    invoke-static {p1, v3, v4, p2}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 672
    sget-object p1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 p2, 0x1

    add-long p3, v3, p2

    invoke-virtual {p1, v2, v3, v4}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p1

    const/16 p2, 0x23

    if-gt p1, p2, :cond_5

    move v0, v1

    .line 673
    :cond_5
    const-string p2, "Value exceeds expected maximum value"

    invoke-static {v0, p3, p4, p2}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 675
    iget-object p2, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    invoke-static {p2, p1}, Lio/airlift/compress/zstd/FseTableReader;->initializeRleTable(Lio/airlift/compress/zstd/FiniteStateEntropy$Table;B)V

    .line 676
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentLiteralsLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    return-wide p3

    :cond_6
    move-wide v3, p3

    .line 679
    sget-object p1, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->DEFAULT_LITERALS_LENGTH_TABLE:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentLiteralsLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    return-wide v3
.end method

.method private computeMatchLengthTable(ILjava/lang/Object;JJ)J
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "matchLengthType",
            "inputBase",
            "input",
            "inputLimit"
        }
    .end annotation

    if-eqz p1, :cond_6

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 p2, 0x3

    if-ne p1, p2, :cond_1

    .line 626
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentMatchLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    if-eqz p1, :cond_0

    move v0, v1

    :cond_0
    const-string p1, "Expected match length table to be present"

    invoke-static {v0, p3, p4, p1}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    return-wide p3

    .line 633
    :cond_1
    const-string p1, "Invalid match length encoding type"

    invoke-static {p3, p4, p1}, Lio/airlift/compress/zstd/Util;->fail(JLjava/lang/String;)Lio/airlift/compress/MalformedInputException;

    move-result-object p1

    throw p1

    .line 629
    :cond_2
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->fse:Lio/airlift/compress/zstd/FseTableReader;

    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->matchLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    const/16 v7, 0x34

    const/16 v8, 0x9

    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p5

    invoke-virtual/range {v0 .. v8}, Lio/airlift/compress/zstd/FseTableReader;->readFseTable(Lio/airlift/compress/zstd/FiniteStateEntropy$Table;Ljava/lang/Object;JJII)I

    move-result p1

    int-to-long p1, p1

    add-long p3, v3, p1

    .line 630
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->matchLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentMatchLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    return-wide p3

    :cond_3
    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p5

    cmp-long p1, v3, v5

    if-gez p1, :cond_4

    move p1, v1

    goto :goto_0

    :cond_4
    move p1, v0

    .line 614
    :goto_0
    const-string p2, "Not enough input bytes"

    invoke-static {p1, v3, v4, p2}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 616
    sget-object p1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 p2, 0x1

    add-long p3, v3, p2

    invoke-virtual {p1, v2, v3, v4}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p1

    const/16 p2, 0x34

    if-gt p1, p2, :cond_5

    move v0, v1

    .line 617
    :cond_5
    const-string p2, "Value exceeds expected maximum value"

    invoke-static {v0, p3, p4, p2}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 619
    iget-object p2, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->matchLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    invoke-static {p2, p1}, Lio/airlift/compress/zstd/FseTableReader;->initializeRleTable(Lio/airlift/compress/zstd/FiniteStateEntropy$Table;B)V

    .line 620
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->matchLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentMatchLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    return-wide p3

    :cond_6
    move-wide v3, p3

    .line 623
    sget-object p1, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->DEFAULT_MATCH_LENGTH_TABLE:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentMatchLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    return-wide v3
.end method

.method private computeOffsetsTable(ILjava/lang/Object;JJ)J
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "offsetCodesType",
            "inputBase",
            "input",
            "inputLimit"
        }
    .end annotation

    if-eqz p1, :cond_6

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 p2, 0x3

    if-ne p1, p2, :cond_1

    .line 654
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentOffsetCodesTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    if-eqz p1, :cond_0

    move v0, v1

    :cond_0
    const-string p1, "Expected match length table to be present"

    invoke-static {v0, p3, p4, p1}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    return-wide p3

    .line 661
    :cond_1
    const-string p1, "Invalid offset code encoding type"

    invoke-static {p3, p4, p1}, Lio/airlift/compress/zstd/Util;->fail(JLjava/lang/String;)Lio/airlift/compress/MalformedInputException;

    move-result-object p1

    throw p1

    .line 657
    :cond_2
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->fse:Lio/airlift/compress/zstd/FseTableReader;

    iget-object v1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->offsetCodesTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    const/16 v7, 0x1c

    const/16 v8, 0x8

    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p5

    invoke-virtual/range {v0 .. v8}, Lio/airlift/compress/zstd/FseTableReader;->readFseTable(Lio/airlift/compress/zstd/FiniteStateEntropy$Table;Ljava/lang/Object;JJII)I

    move-result p1

    int-to-long p1, p1

    add-long p3, v3, p1

    .line 658
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->offsetCodesTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentOffsetCodesTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    return-wide p3

    :cond_3
    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p5

    cmp-long p1, v3, v5

    if-gez p1, :cond_4

    move p1, v1

    goto :goto_0

    :cond_4
    move p1, v0

    .line 642
    :goto_0
    const-string p2, "Not enough input bytes"

    invoke-static {p1, v3, v4, p2}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 644
    sget-object p1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 p2, 0x1

    add-long p3, v3, p2

    invoke-virtual {p1, v2, v3, v4}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p1

    const/16 p2, 0x1c

    if-gt p1, p2, :cond_5

    move v0, v1

    .line 645
    :cond_5
    const-string p2, "Value exceeds expected maximum value"

    invoke-static {v0, p3, p4, p2}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 647
    iget-object p2, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->offsetCodesTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    invoke-static {p2, p1}, Lio/airlift/compress/zstd/FseTableReader;->initializeRleTable(Lio/airlift/compress/zstd/FiniteStateEntropy$Table;B)V

    .line 648
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->offsetCodesTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentOffsetCodesTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    return-wide p3

    :cond_6
    move-wide v3, p3

    .line 651
    sget-object p1, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->DEFAULT_OFFSET_CODES_TABLE:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentOffsetCodesTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    return-wide v3
.end method

.method private static copyLastLiteral(JLjava/lang/Object;JJLjava/lang/Object;JJ)J
    .locals 4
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
            "input",
            "literalsBase",
            "literalsInput",
            "literalsLimit",
            "outputBase",
            "output",
            "outputLimit"
        }
    .end annotation

    sub-long/2addr p5, p3

    add-long v0, p8, p5

    cmp-long p10, v0, p10

    if-gtz p10, :cond_0

    const/4 p10, 0x1

    goto :goto_0

    :cond_0
    const/4 p10, 0x0

    .line 522
    :goto_0
    const-string p11, "Output buffer too small"

    invoke-static {p10, p0, p1, p11}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 523
    sget-object p0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-object p1, p2

    move-wide p2, p3

    move-object p4, p7

    move-wide v2, p8

    move-wide p7, p5

    move-wide p5, v2

    invoke-virtual/range {p0 .. p8}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    return-wide v0
.end method

.method private static copyLiterals(Ljava/lang/Object;Ljava/lang/Object;JJJ)J
    .locals 6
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
            "literalsBase",
            "output",
            "literalsInput",
            "literalOutputLimit"
        }
    .end annotation

    move-wide v2, p2

    .line 601
    :goto_0
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object p2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p2, p1, p4, p5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    const-wide/16 p2, 0x8

    add-long/2addr v2, p2

    add-long/2addr p4, p2

    cmp-long p0, v2, p6

    if-ltz p0, :cond_0

    return-wide p6

    :cond_0
    move-object p0, v1

    goto :goto_0
.end method

.method private static copyMatch(Ljava/lang/Object;JJIJJIJ)V
    .locals 12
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
            "outputBase",
            "fastOutputLimit",
            "output",
            "offset",
            "matchOutputLimit",
            "matchAddress",
            "matchLength",
            "fastMatchOutputLimit"
        }
    .end annotation

    move-object v0, p0

    move-wide v1, p3

    move/from16 v3, p5

    move-wide/from16 v4, p8

    .line 537
    invoke-static/range {v0 .. v5}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->copyMatchHead(Ljava/lang/Object;JIJ)J

    move-result-wide v7

    const-wide/16 v0, 0x8

    add-long v3, p3, v0

    add-int/lit8 v9, p10, -0x8

    move-object v0, p0

    move-wide v1, p1

    move-wide/from16 v5, p6

    move-wide/from16 v10, p11

    .line 541
    invoke-static/range {v0 .. v11}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->copyMatchTail(Ljava/lang/Object;JJJJIJ)V

    return-void
.end method

.method private static copyMatchHead(Ljava/lang/Object;JIJ)J
    .locals 7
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
            "offset",
            "matchAddress"
        }
    .end annotation

    const/16 v0, 0x8

    if-ge p3, v0, :cond_0

    .line 578
    sget-object v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->DEC_32_TABLE:[I

    aget v0, v0, p3

    .line 579
    sget-object v1, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->DEC_64_TABLE:[I

    aget p3, v1, p3

    .line 581
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p0, p4, p5}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    invoke-virtual {v1, p0, p1, p2, v2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 582
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v2, 0x1

    add-long v4, p1, v2

    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v2, p4

    invoke-virtual {v6, p0, v2, v3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    invoke-virtual {v1, p0, v4, v5, v2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 583
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v2, 0x2

    add-long v4, p1, v2

    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v2, p4

    invoke-virtual {v6, p0, v2, v3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    invoke-virtual {v1, p0, v4, v5, v2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 584
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v2, 0x3

    add-long v4, p1, v2

    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v2, p4

    invoke-virtual {v6, p0, v2, v3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v2

    invoke-virtual {v1, p0, v4, v5, v2}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    int-to-long v0, v0

    add-long/2addr p4, v0

    .line 587
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v1, 0x4

    add-long/2addr p1, v1

    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, p0, p4, p5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    invoke-virtual {v0, p0, p1, p2, v1}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    int-to-long p0, p3

    sub-long/2addr p4, p0

    return-wide p4

    .line 591
    :cond_0
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object p3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p3, p0, p4, p5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    move-object v1, p0

    move-wide v2, p1

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    const-wide/16 p0, 0x8

    add-long/2addr p4, p0

    return-wide p4
.end method

.method private static copyMatchTail(Ljava/lang/Object;JJJJIJ)V
    .locals 11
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
            "fastOutputLimit",
            "output",
            "matchOutputLimit",
            "matchAddress",
            "matchLength",
            "fastMatchOutputLimit"
        }
    .end annotation

    cmp-long v0, p5, p10

    const-wide/16 v6, 0x8

    if-gez v0, :cond_1

    const/4 v0, 0x0

    move-wide v2, p3

    move-wide/from16 v4, p7

    .line 553
    :cond_0
    sget-object v8, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v9, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v9, p0, v4, v5}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v9

    move-object p2, p0

    move-wide p3, v2

    move-object p1, v8

    move-wide/from16 p5, v9

    invoke-virtual/range {p1 .. p6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-long/2addr v2, v6

    add-long/2addr v4, v6

    add-int/lit8 v0, v0, 0x8

    move/from16 v8, p9

    if-lt v0, v8, :cond_0

    goto :goto_2

    :cond_1
    move-wide v2, p3

    move-wide/from16 v8, p7

    :goto_0
    cmp-long v0, v2, p1

    if-gez v0, :cond_2

    .line 562
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, p0, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-long/2addr v8, v6

    add-long/2addr v2, v6

    goto :goto_0

    :cond_2
    :goto_1
    cmp-long v0, v2, p5

    if-gez v0, :cond_3

    .line 568
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v4, 0x1

    add-long v6, v2, v4

    sget-object v10, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v4, v8

    invoke-virtual {v10, p0, v8, v9}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v8

    invoke-virtual {v0, p0, v2, v3, v8}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    move-wide v8, v4

    move-wide v2, v6

    goto :goto_1

    :cond_3
    :goto_2
    return-void
.end method

.method private decodeCompressedLiterals(Ljava/lang/Object;JII)I
    .locals 18
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x0,
            0x0
        }
        names = {
            "inputBase",
            "inputAddress",
            "blockSize",
            "literalsBlockType"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move/from16 v1, p4

    const/4 v6, 0x1

    const/4 v7, 0x5

    if-lt v1, v7, :cond_0

    move v8, v6

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    .line 727
    :goto_0
    const-string v9, "Not enough input bytes"

    invoke-static {v8, v3, v4, v9}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 734
    sget-object v8, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v8, v2, v3, v4}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v8

    const/4 v9, 0x2

    shr-int/2addr v8, v9

    const/4 v10, 0x3

    and-int/2addr v8, v10

    const/16 v11, 0xe

    if-eqz v8, :cond_4

    if-eq v8, v6, :cond_3

    const/16 v12, 0x12

    const/4 v13, 0x4

    if-eq v8, v9, :cond_2

    if-ne v8, v10, :cond_1

    .line 756
    sget-object v8, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v8, v2, v3, v4}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v8

    and-int/lit16 v8, v8, 0xff

    int-to-long v8, v8

    sget-object v11, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v14, 0x1

    add-long/2addr v14, v3

    .line 757
    invoke-virtual {v11, v2, v14, v15}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v11

    int-to-long v14, v11

    const-wide v16, 0xffffffffL

    and-long v14, v14, v16

    const/16 v11, 0x8

    shl-long/2addr v14, v11

    or-long/2addr v8, v14

    ushr-long v13, v8, v13

    .line 760
    invoke-static {v12}, Lio/airlift/compress/zstd/Util;->mask(I)I

    move-result v11

    int-to-long v5, v11

    and-long/2addr v5, v13

    long-to-int v5, v5

    const/16 v6, 0x16

    ushr-long/2addr v8, v6

    .line 761
    invoke-static {v12}, Lio/airlift/compress/zstd/Util;->mask(I)I

    move-result v6

    int-to-long v11, v6

    and-long/2addr v8, v11

    long-to-int v6, v8

    move v13, v7

    move v7, v6

    goto :goto_1

    .line 765
    :cond_1
    const-string v1, "Invalid literals header size type"

    invoke-static {v3, v4, v1}, Lio/airlift/compress/zstd/Util;->fail(JLjava/lang/String;)Lio/airlift/compress/MalformedInputException;

    move-result-object v1

    throw v1

    .line 747
    :cond_2
    sget-object v5, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, v2, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v5

    ushr-int/lit8 v6, v5, 0x4

    .line 750
    invoke-static {v11}, Lio/airlift/compress/zstd/Util;->mask(I)I

    move-result v7

    and-int/2addr v6, v7

    ushr-int/2addr v5, v12

    .line 751
    invoke-static {v11}, Lio/airlift/compress/zstd/Util;->mask(I)I

    move-result v7

    and-int/2addr v5, v7

    move v7, v5

    move v5, v6

    :goto_1
    const/4 v6, 0x0

    goto :goto_3

    :cond_3
    const/4 v5, 0x0

    goto :goto_2

    :cond_4
    const/4 v5, 0x1

    .line 739
    :goto_2
    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, v2, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v6

    ushr-int/lit8 v7, v6, 0x4

    const/16 v8, 0xa

    .line 742
    invoke-static {v8}, Lio/airlift/compress/zstd/Util;->mask(I)I

    move-result v9

    and-int/2addr v7, v9

    ushr-int/2addr v6, v11

    .line 743
    invoke-static {v8}, Lio/airlift/compress/zstd/Util;->mask(I)I

    move-result v8

    and-int/2addr v6, v8

    move v13, v6

    move v6, v5

    move v5, v7

    move v7, v13

    move v13, v10

    :goto_3
    const/high16 v8, 0x20000

    if-gt v5, v8, :cond_5

    const/4 v8, 0x1

    goto :goto_4

    :cond_5
    const/4 v8, 0x0

    .line 768
    :goto_4
    const-string v9, "Block exceeds maximum size"

    invoke-static {v8, v3, v4, v9}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    add-int v12, v13, v7

    if-gt v12, v1, :cond_6

    const/4 v15, 0x1

    goto :goto_5

    :cond_6
    const/4 v15, 0x0

    .line 769
    :goto_5
    const-string v1, "Input is corrupted"

    invoke-static {v15, v3, v4, v1}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    int-to-long v8, v13

    add-long/2addr v3, v8

    int-to-long v8, v7

    add-long/2addr v8, v3

    move/from16 v1, p5

    if-eq v1, v10, :cond_7

    .line 775
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->huffman:Lio/airlift/compress/zstd/Huffman;

    invoke-virtual {v1, v2, v3, v4, v7}, Lio/airlift/compress/zstd/Huffman;->readTable(Ljava/lang/Object;JI)I

    move-result v1

    int-to-long v10, v1

    add-long/2addr v3, v10

    .line 778
    :cond_7
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literals:[B

    iput-object v1, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsBase:Ljava/lang/Object;

    .line 779
    sget v1, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v10, v1

    iput-wide v10, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsAddress:J

    .line 780
    sget v1, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    add-int/2addr v1, v5

    int-to-long v10, v1

    iput-wide v10, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsLimit:J

    if-eqz v6, :cond_8

    .line 783
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->huffman:Lio/airlift/compress/zstd/Huffman;

    iget-object v7, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literals:[B

    move-wide v5, v8

    iget-wide v8, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsAddress:J

    invoke-virtual/range {v1 .. v11}, Lio/airlift/compress/zstd/Huffman;->decodeSingleStream(Ljava/lang/Object;JJLjava/lang/Object;JJ)V

    return v12

    :cond_8
    move-wide v5, v8

    .line 786
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->huffman:Lio/airlift/compress/zstd/Huffman;

    iget-object v7, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literals:[B

    iget-wide v8, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsAddress:J

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v11}, Lio/airlift/compress/zstd/Huffman;->decode4Streams(Ljava/lang/Object;JJLjava/lang/Object;JJ)V

    return v12
.end method

.method static decodeRawBlock(Ljava/lang/Object;JILjava/lang/Object;JJ)I
    .locals 9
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
            "inputBase",
            "inputAddress",
            "blockSize",
            "outputBase",
            "outputAddress",
            "outputLimit"
        }
    .end annotation

    int-to-long v7, p3

    add-long v0, p5, v7

    cmp-long v0, v0, p7

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 226
    :goto_0
    const-string v1, "Output buffer too small"

    invoke-static {v0, p1, p2, v1}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 228
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-object v1, p0

    move-wide v2, p1

    move-object v4, p4

    move-wide v5, p5

    invoke-virtual/range {v0 .. v8}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    return p3
.end method

.method private decodeRawLiterals(Ljava/lang/Object;JJ)I
    .locals 18
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x0
        }
        names = {
            "inputBase",
            "inputAddress",
            "inputLimit"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-wide/from16 v10, p2

    .line 833
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, v2, v10, v11}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v1

    const/4 v3, 0x2

    shr-int/2addr v1, v3

    const/4 v4, 0x3

    and-int/2addr v1, v4

    const-wide/16 v5, 0x1

    const/4 v7, 0x1

    if-eqz v1, :cond_2

    const v8, 0xffff

    if-eq v1, v7, :cond_1

    if-eq v1, v3, :cond_2

    if-ne v1, v4, :cond_0

    .line 848
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, v2, v10, v11}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    sget-object v3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v4, v10, v5

    .line 849
    invoke-virtual {v3, v2, v4, v5}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v3

    and-int/2addr v3, v8

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v1, v3

    ushr-int/lit8 v1, v1, 0x4

    const-wide/16 v3, 0x3

    goto :goto_0

    .line 855
    :cond_0
    const-string v1, "Invalid raw literals header encoding type"

    invoke-static {v10, v11, v1}, Lio/airlift/compress/zstd/Util;->fail(JLjava/lang/String;)Lio/airlift/compress/MalformedInputException;

    move-result-object v1

    throw v1

    .line 843
    :cond_1
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, v2, v10, v11}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v1

    and-int/2addr v1, v8

    ushr-int/lit8 v1, v1, 0x4

    const-wide/16 v3, 0x2

    :goto_0
    add-long/2addr v3, v10

    goto :goto_1

    .line 839
    :cond_2
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, v2, v10, v11}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    ushr-int/2addr v1, v4

    add-long v3, v10, v5

    :goto_1
    move v12, v1

    int-to-long v8, v12

    add-long v13, v3, v8

    cmp-long v1, v13, p4

    const/4 v15, 0x0

    if-gtz v1, :cond_3

    goto :goto_2

    :cond_3
    move v7, v15

    .line 858
    :goto_2
    const-string v1, "Not enough input bytes"

    invoke-static {v7, v3, v4, v1}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    sub-long v5, p4, v3

    const-wide/16 v16, 0x8

    sub-long v5, v5, v16

    cmp-long v1, v8, v5

    if-lez v1, :cond_4

    .line 863
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literals:[B

    iput-object v1, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsBase:Ljava/lang/Object;

    .line 864
    sget v1, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v5, v1

    iput-wide v5, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsAddress:J

    .line 865
    sget v1, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    add-int/2addr v1, v12

    int-to-long v5, v1

    iput-wide v5, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsLimit:J

    .line 867
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v5, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literals:[B

    iget-wide v6, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsAddress:J

    invoke-virtual/range {v1 .. v9}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    .line 868
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literals:[B

    add-int/lit8 v2, v12, 0x8

    invoke-static {v1, v12, v2, v15}, Ljava/util/Arrays;->fill([BIIB)V

    goto :goto_3

    .line 871
    :cond_4
    iput-object v2, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsBase:Ljava/lang/Object;

    .line 872
    iput-wide v3, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsAddress:J

    add-long/2addr v3, v8

    .line 873
    iput-wide v3, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsLimit:J

    :goto_3
    sub-long/2addr v13, v10

    long-to-int v1, v13

    return v1
.end method

.method static decodeRleBlock(ILjava/lang/Object;JLjava/lang/Object;JJ)I
    .locals 14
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
            "size",
            "inputBase",
            "inputAddress",
            "outputBase",
            "outputAddress",
            "outputLimit"
        }
    .end annotation

    move-wide/from16 v0, p2

    int-to-long v2, p0

    add-long v2, p5, v2

    cmp-long v2, v2, p7

    const/4 v3, 0x0

    if-gtz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v3

    .line 234
    :goto_0
    const-string v4, "Output buffer too small"

    invoke-static {v2, v0, v1, v4}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 237
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v2, p1, v0, v1}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p1

    int-to-long v0, p1

    const-wide/16 v4, 0xff

    and-long/2addr v0, v4

    const/16 p1, 0x8

    if-lt p0, p1, :cond_2

    shl-long v4, v0, p1

    or-long/2addr v4, v0

    const/16 v2, 0x10

    shl-long v6, v0, v2

    or-long/2addr v4, v6

    const/16 v2, 0x18

    shl-long v6, v0, v2

    or-long/2addr v4, v6

    const/16 v2, 0x20

    shl-long v6, v0, v2

    or-long/2addr v4, v6

    const/16 v2, 0x28

    shl-long v6, v0, v2

    or-long/2addr v4, v6

    const/16 v2, 0x30

    shl-long v6, v0, v2

    or-long/2addr v4, v6

    const/16 v2, 0x38

    shl-long v6, v0, v2

    or-long v12, v4, v6

    move v2, p0

    move-wide/from16 v10, p5

    .line 251
    :cond_1
    sget-object v8, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-object/from16 v9, p4

    invoke-virtual/range {v8 .. v13}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    const-wide/16 v4, 0x8

    add-long/2addr v10, v4

    add-int/lit8 v2, v2, -0x8

    if-ge v2, p1, :cond_1

    goto :goto_1

    :cond_2
    move v2, p0

    move-wide/from16 v10, p5

    :goto_1
    if-ge v3, v2, :cond_3

    .line 259
    sget-object p1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    long-to-int v4, v0

    int-to-byte v4, v4

    move-object/from16 v9, p4

    invoke-virtual {p1, v9, v10, v11, v4}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    const-wide/16 v4, 0x1

    add-long/2addr v10, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return p0
.end method

.method private decodeRleLiterals(Ljava/lang/Object;JI)I
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x0
        }
        names = {
            "inputBase",
            "inputAddress",
            "blockSize"
        }
    .end annotation

    .line 797
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, p1, p2, p3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    const/4 v1, 0x2

    shr-int/2addr v0, v1

    const/4 v2, 0x3

    and-int/2addr v0, v2

    const-wide/16 v3, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v0, :cond_3

    const/4 v7, 0x4

    if-eq v0, v6, :cond_2

    if-eq v0, v1, :cond_3

    if-ne v0, v2, :cond_1

    if-lt p4, v7, :cond_0

    move p4, v6

    goto :goto_0

    :cond_0
    move p4, v5

    .line 810
    :goto_0
    const-string v0, "Not enough input bytes"

    invoke-static {p4, p2, p3, v0}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 811
    sget-object p4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p4, p1, p2, p3}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result p4

    const v0, 0xffffff

    and-int/2addr p4, v0

    ushr-int/2addr p4, v7

    const-wide/16 v0, 0x3

    goto :goto_1

    .line 815
    :cond_1
    const-string p1, "Invalid RLE literals header encoding type"

    invoke-static {p2, p3, p1}, Lio/airlift/compress/zstd/Util;->fail(JLjava/lang/String;)Lio/airlift/compress/MalformedInputException;

    move-result-object p1

    throw p1

    .line 805
    :cond_2
    sget-object p4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p4, p1, p2, p3}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result p4

    const v0, 0xffff

    and-int/2addr p4, v0

    ushr-int/2addr p4, v7

    const-wide/16 v0, 0x2

    :goto_1
    add-long/2addr v0, p2

    goto :goto_2

    .line 801
    :cond_3
    sget-object p4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p4, p1, p2, p3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p4

    and-int/lit16 p4, p4, 0xff

    ushr-int/2addr p4, v2

    add-long v0, p2, v3

    :goto_2
    const/high16 v2, 0x20000

    if-gt p4, v2, :cond_4

    goto :goto_3

    :cond_4
    move v6, v5

    .line 818
    :goto_3
    const-string v2, "Output exceeds maximum block size"

    invoke-static {v6, v0, v1, v2}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 820
    sget-object v2, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v3, v0

    invoke-virtual {v2, p1, v0, v1}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result p1

    .line 821
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literals:[B

    add-int/lit8 v1, p4, 0x8

    invoke-static {v0, v5, v1, p1}, Ljava/util/Arrays;->fill([BIIB)V

    .line 823
    iget-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literals:[B

    iput-object p1, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsBase:Ljava/lang/Object;

    .line 824
    sget p1, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v0, p1

    iput-wide v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsAddress:J

    .line 825
    sget p1, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    add-int/2addr p1, p4

    int-to-long v0, p1

    iput-wide v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsLimit:J

    sub-long/2addr v3, p2

    long-to-int p1, v3

    return p1
.end method

.method private decompressSequences(Ljava/lang/Object;JJLjava/lang/Object;JJLjava/lang/Object;JJJ)I
    .locals 55
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x0
        }
        names = {
            "inputBase",
            "inputAddress",
            "inputLimit",
            "outputBase",
            "outputAddress",
            "outputLimit",
            "literalsBase",
            "literalsAddress",
            "literalsLimit",
            "outputAbsoluteBaseAddress"
        }
    .end annotation

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    const-wide/16 v4, 0x8

    sub-long v9, p9, v4

    const-wide/16 v4, 0x10

    sub-long v17, p9, v4

    sub-long v4, p4, v2

    long-to-int v0, v4

    const/16 v19, 0x0

    const/4 v14, 0x1

    if-lt v0, v14, :cond_0

    move v0, v14

    goto :goto_0

    :cond_0
    move/from16 v0, v19

    .line 328
    :goto_0
    const-string v4, "Not enough input bytes"

    invoke-static {v0, v2, v3, v4}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 331
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v5, 0x1

    add-long v7, v2, v5

    invoke-virtual {v0, v1, v2, v3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    const/16 v11, 0xff

    and-int/2addr v0, v11

    if-eqz v0, :cond_17

    if-ne v0, v11, :cond_2

    const-wide/16 v11, 0x3

    add-long/2addr v2, v11

    cmp-long v0, v2, p4

    if-gtz v0, :cond_1

    move v0, v14

    goto :goto_1

    :cond_1
    move/from16 v0, v19

    .line 334
    :goto_1
    invoke-static {v0, v7, v8, v4}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 335
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v1, v7, v8}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v0

    const v7, 0xffff

    and-int/2addr v0, v7

    add-int/lit16 v0, v0, 0x7f00

    goto :goto_3

    :cond_2
    const/16 v12, 0x7f

    if-le v0, v12, :cond_4

    cmp-long v12, v7, p4

    if-gez v12, :cond_3

    move v12, v14

    goto :goto_2

    :cond_3
    move/from16 v12, v19

    .line 339
    :goto_2
    invoke-static {v12, v7, v8, v4}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    add-int/lit8 v0, v0, -0x80

    shl-int/lit8 v0, v0, 0x8

    .line 340
    sget-object v12, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v15, 0x2

    add-long/2addr v2, v15

    invoke-virtual {v12, v1, v7, v8}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v7

    and-int/2addr v7, v11

    add-int/2addr v0, v7

    goto :goto_3

    :cond_4
    move-wide v2, v7

    :goto_3
    move v7, v0

    const-wide/16 v11, 0x4

    add-long/2addr v11, v2

    cmp-long v0, v11, p4

    if-gtz v0, :cond_5

    move v0, v14

    goto :goto_4

    :cond_5
    move/from16 v0, v19

    .line 343
    :goto_4
    invoke-static {v0, v2, v3, v4}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 345
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long/2addr v5, v2

    invoke-virtual {v0, v1, v2, v3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    and-int/lit16 v2, v0, 0xff

    ushr-int/lit8 v2, v2, 0x6

    ushr-int/lit8 v3, v0, 0x4

    const/4 v15, 0x3

    and-int/lit8 v8, v3, 0x3

    const/16 v20, 0x2

    ushr-int/lit8 v0, v0, 0x2

    and-int/lit8 v11, v0, 0x3

    move v0, v2

    move-object v2, v1

    move v1, v0

    move-object/from16 v0, p0

    move-wide v3, v5

    move-wide/from16 v5, p4

    .line 351
    invoke-direct/range {v0 .. v6}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->computeLiteralsTable(ILjava/lang/Object;JJ)J

    move-result-wide v3

    move v1, v8

    .line 352
    invoke-direct/range {v0 .. v6}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->computeOffsetsTable(ILjava/lang/Object;JJ)J

    move-result-wide v3

    move v1, v11

    .line 353
    invoke-direct/range {v0 .. v6}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->computeMatchLengthTable(ILjava/lang/Object;JJ)J

    move-result-wide v3

    move-object v11, v0

    .line 356
    new-instance v0, Lio/airlift/compress/zstd/BitInputStream$Initializer;

    move-object/from16 v1, p1

    move-wide v2, v3

    move-wide/from16 v4, p4

    invoke-direct/range {v0 .. v5}, Lio/airlift/compress/zstd/BitInputStream$Initializer;-><init>(Ljava/lang/Object;JJ)V

    .line 357
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->initialize()V

    .line 358
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBitsConsumed()I

    move-result v1

    .line 359
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getBits()J

    move-result-wide v4

    .line 360
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Initializer;->getCurrentAddress()J

    move-result-wide v12

    .line 362
    iget-object v0, v11, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentLiteralsLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    .line 363
    iget-object v6, v11, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentOffsetCodesTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    .line 364
    iget-object v8, v11, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentMatchLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    .line 366
    iget v15, v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->log2Size:I

    invoke-static {v1, v4, v5, v15}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v14

    long-to-int v14, v14

    .line 367
    iget v15, v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->log2Size:I

    add-int/2addr v1, v15

    .line 369
    iget v15, v6, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->log2Size:I

    move-wide/from16 p3, v2

    invoke-static {v1, v4, v5, v15}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v2

    long-to-int v2, v2

    .line 370
    iget v3, v6, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->log2Size:I

    add-int/2addr v1, v3

    .line 372
    iget v3, v8, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->log2Size:I

    move v15, v2

    invoke-static {v1, v4, v5, v3}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v2

    long-to-int v2, v2

    .line 373
    iget v3, v8, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->log2Size:I

    add-int/2addr v1, v3

    .line 375
    iget-object v3, v11, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->previousOffsets:[I

    move/from16 p5, v14

    .line 377
    iget-object v14, v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->numberOfBits:[B

    move-object/from16 v21, v14

    .line 378
    iget-object v14, v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->newState:[I

    .line 379
    iget-object v0, v0, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->symbol:[B

    move-object/from16 v22, v14

    .line 381
    iget-object v14, v8, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->numberOfBits:[B

    move-object/from16 v23, v14

    .line 382
    iget-object v14, v8, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->newState:[I

    .line 383
    iget-object v8, v8, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->symbol:[B

    move-object/from16 v24, v14

    .line 385
    iget-object v14, v6, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->numberOfBits:[B

    move-object/from16 v25, v14

    .line 386
    iget-object v14, v6, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->newState:[I

    .line 387
    iget-object v6, v6, Lio/airlift/compress/zstd/FiniteStateEntropy$Table;->symbol:[B

    move-wide/from16 v28, p7

    move-wide/from16 v30, p12

    move-wide/from16 v26, v12

    move/from16 v13, p5

    move v12, v2

    :goto_5
    if-lez v7, :cond_16

    add-int/lit8 v34, v7, -0x1

    move-object v2, v0

    .line 392
    new-instance v0, Lio/airlift/compress/zstd/BitInputStream$Loader;

    move-object/from16 v36, v2

    move-object/from16 v35, v3

    move-object/from16 v38, v6

    move-object/from16 v37, v8

    move-wide/from16 v2, p3

    move v8, v1

    move-wide v6, v4

    move-wide/from16 v4, v26

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lio/airlift/compress/zstd/BitInputStream$Loader;-><init>(Ljava/lang/Object;JJJI)V

    .line 393
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->load()Z

    .line 394
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBitsConsumed()I

    move-result v1

    .line 395
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBits()J

    move-result-wide v6

    .line 396
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getCurrentAddress()J

    move-result-wide v4

    .line 397
    invoke-virtual {v0}, Lio/airlift/compress/zstd/BitInputStream$Loader;->isOverflow()Z

    move-result v0

    if-eqz v0, :cond_7

    if-nez v34, :cond_6

    const/4 v0, 0x1

    goto :goto_6

    :cond_6
    move/from16 v0, v19

    .line 398
    :goto_6
    const-string v1, "Not all sequences were consumed"

    invoke-static {v0, v2, v3, v1}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    move-wide/from16 v44, v2

    goto/16 :goto_f

    .line 403
    :cond_7
    aget-byte v0, v36, v13

    .line 404
    aget-byte v8, v37, v12

    move-wide/from16 p3, v2

    .line 405
    aget-byte v2, v38, v15

    .line 407
    sget-object v3, Lio/airlift/compress/zstd/Constants;->LITERALS_LENGTH_BITS:[I

    aget v3, v3, v0

    .line 408
    sget-object v26, Lio/airlift/compress/zstd/Constants;->MATCH_LENGTH_BITS:[I

    move-wide/from16 p12, v4

    aget v4, v26, v8

    .line 411
    sget-object v5, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->OFFSET_CODES_BASE:[I

    aget v5, v5, v2

    move-wide/from16 v26, v9

    if-lez v2, :cond_8

    int-to-long v9, v5

    .line 413
    invoke-static {v1, v6, v7, v2}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v32

    add-long v9, v9, v32

    long-to-int v5, v9

    add-int/2addr v1, v2

    :cond_8
    const/4 v9, 0x1

    if-gt v2, v9, :cond_e

    if-nez v0, :cond_9

    add-int/lit8 v5, v5, 0x1

    :cond_9
    if-eqz v5, :cond_d

    const/4 v10, 0x3

    if-ne v5, v10, :cond_a

    .line 425
    aget v16, v35, v19

    add-int/lit8 v16, v16, -0x1

    goto :goto_7

    .line 428
    :cond_a
    aget v16, v35, v5

    :goto_7
    if-nez v16, :cond_b

    move/from16 v16, v9

    :cond_b
    if-eq v5, v9, :cond_c

    .line 436
    aget v5, v35, v9

    aput v5, v35, v20

    .line 438
    :cond_c
    aget v5, v35, v19

    aput v5, v35, v9

    .line 439
    aput v16, v35, v19

    move/from16 v5, v16

    goto :goto_8

    :cond_d
    const/4 v10, 0x3

    .line 444
    aget v5, v35, v19

    goto :goto_8

    :cond_e
    const/4 v10, 0x3

    .line 448
    aget v16, v35, v9

    aput v16, v35, v20

    .line 449
    aget v16, v35, v19

    aput v16, v35, v9

    .line 450
    aput v5, v35, v19

    .line 453
    :goto_8
    sget-object v16, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->MATCH_LENGTH_BASE:[I

    aget v9, v16, v8

    const/16 v10, 0x1f

    if-le v8, v10, :cond_f

    int-to-long v8, v9

    .line 455
    invoke-static {v1, v6, v7, v4}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v39

    add-long v8, v8, v39

    long-to-int v9, v8

    add-int/2addr v1, v4

    .line 459
    :cond_f
    sget-object v8, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->LITERALS_LENGTH_BASE:[I

    aget v8, v8, v0

    const/16 v10, 0xf

    if-le v0, v10, :cond_10

    move v0, v4

    move v10, v5

    int-to-long v4, v8

    .line 461
    invoke-static {v1, v6, v7, v3}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v39

    add-long v4, v4, v39

    long-to-int v8, v4

    add-int/2addr v1, v3

    goto :goto_9

    :cond_10
    move v0, v4

    move v10, v5

    :goto_9
    move/from16 v53, v8

    move v8, v1

    move/from16 v1, v53

    add-int/2addr v3, v0

    add-int/2addr v3, v2

    const/16 v0, 0x1f

    if-le v3, v0, :cond_11

    .line 467
    new-instance v0, Lio/airlift/compress/zstd/BitInputStream$Loader;

    move-wide/from16 v2, p3

    move-wide/from16 v4, p12

    move-object/from16 v16, v14

    move v14, v10

    move v10, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lio/airlift/compress/zstd/BitInputStream$Loader;-><init>(Ljava/lang/Object;JJJI)V

    move-wide/from16 v53, v2

    move-object v2, v0

    move-wide/from16 v0, v53

    .line 468
    invoke-virtual {v2}, Lio/airlift/compress/zstd/BitInputStream$Loader;->load()Z

    .line 470
    invoke-virtual {v2}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBitsConsumed()I

    move-result v8

    .line 471
    invoke-virtual {v2}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getBits()J

    move-result-wide v3

    .line 472
    invoke-virtual {v2}, Lio/airlift/compress/zstd/BitInputStream$Loader;->getCurrentAddress()J

    move-result-wide v5

    move-wide v2, v3

    move-wide/from16 v39, v5

    goto :goto_a

    :cond_11
    move-wide/from16 v4, p12

    move-object/from16 v16, v14

    move v14, v10

    move v10, v1

    move-wide/from16 v0, p3

    move-wide/from16 v39, v4

    move-wide v2, v6

    .line 477
    :goto_a
    aget-byte v4, v21, v13

    .line 478
    aget v5, v22, v13

    int-to-long v5, v5

    invoke-static {v8, v2, v3, v4}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v41

    add-long v5, v5, v41

    long-to-int v5, v5

    add-int/2addr v8, v4

    .line 481
    aget-byte v4, v23, v12

    .line 482
    aget v6, v24, v12

    int-to-long v6, v6

    invoke-static {v8, v2, v3, v4}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v12

    add-long/2addr v6, v12

    long-to-int v6, v6

    add-int/2addr v8, v4

    .line 485
    aget-byte v4, v25, v15

    .line 486
    aget v7, v16, v15

    int-to-long v12, v7

    invoke-static {v8, v2, v3, v4}, Lio/airlift/compress/zstd/BitInputStream;->peekBits(IJI)J

    move-result-wide v41

    add-long v12, v12, v41

    long-to-int v15, v12

    add-int v41, v8, v4

    int-to-long v7, v10

    move v10, v5

    add-long v4, v28, v7

    int-to-long v12, v9

    add-long/2addr v12, v4

    cmp-long v33, v12, p9

    move-wide/from16 p3, v2

    if-gtz v33, :cond_12

    const/4 v2, 0x1

    goto :goto_b

    :cond_12
    move/from16 v2, v19

    .line 492
    :goto_b
    const-string v3, "Output buffer too small"

    invoke-static {v2, v0, v1, v3}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    add-long v42, v30, v7

    cmp-long v2, v42, p14

    if-gtz v2, :cond_13

    const/4 v2, 0x1

    goto :goto_c

    :cond_13
    move/from16 v2, v19

    .line 494
    :goto_c
    const-string v3, "Input is corrupted"

    invoke-static {v2, v0, v1, v3}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    int-to-long v7, v14

    sub-long v7, v4, v7

    cmp-long v2, v7, p16

    if-ltz v2, :cond_14

    const/4 v2, 0x1

    goto :goto_d

    :cond_14
    move/from16 v2, v19

    .line 497
    :goto_d
    invoke-static {v2, v0, v1, v3}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    cmp-long v2, v4, v26

    if-lez v2, :cond_15

    move-wide/from16 v46, p3

    move-wide/from16 v44, v0

    move/from16 v49, v6

    move/from16 v48, v10

    move-object v0, v11

    move-object/from16 v50, v16

    move-wide/from16 v2, v28

    move-wide/from16 v10, v30

    const/16 v51, 0x3

    const/16 v52, 0x1

    move-object/from16 v1, p6

    move-wide/from16 v53, v12

    move-wide v12, v7

    move-wide/from16 v6, v53

    move-wide/from16 v8, v26

    .line 500
    invoke-direct/range {v0 .. v13}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->executeLastSequence(Ljava/lang/Object;JJJJJJ)V

    move-wide v12, v6

    move-wide v7, v8

    move v0, v15

    move/from16 v32, v52

    goto :goto_e

    :cond_15
    move-wide/from16 v46, p3

    move-wide/from16 v44, v0

    move-wide/from16 v32, v4

    move/from16 v49, v6

    move-wide v4, v7

    move/from16 v48, v10

    move-object/from16 v50, v16

    move-wide/from16 v7, v26

    const/16 v51, 0x3

    const/16 v52, 0x1

    move-object/from16 v26, p6

    move-object/from16 v27, p11

    move/from16 v16, v9

    .line 505
    invoke-static/range {v26 .. v33}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->copyLiterals(Ljava/lang/Object;Ljava/lang/Object;JJJ)J

    move-result-wide v9

    move v11, v14

    move v0, v15

    move-object/from16 v6, v26

    move/from16 v32, v52

    move-wide v14, v4

    .line 506
    invoke-static/range {v6 .. v18}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->copyMatch(Ljava/lang/Object;JJIJJIJ)V

    :goto_e
    move-object/from16 v11, p0

    move v15, v0

    move-wide v9, v7

    move-wide/from16 v28, v12

    move/from16 v7, v34

    move-object/from16 v3, v35

    move-object/from16 v0, v36

    move-object/from16 v8, v37

    move-object/from16 v6, v38

    move-wide/from16 v26, v39

    move/from16 v1, v41

    move-wide/from16 v30, v42

    move-wide/from16 p3, v44

    move-wide/from16 v4, v46

    move/from16 v13, v48

    move/from16 v12, v49

    move-object/from16 v14, v50

    goto/16 :goto_5

    :cond_16
    move-wide/from16 v44, p3

    :goto_f
    move-wide/from16 v2, v28

    move-wide v8, v2

    move-wide/from16 v3, v30

    move-wide/from16 v0, v44

    move-object/from16 v7, p6

    move-wide/from16 v10, p9

    move-wide/from16 v5, p14

    move-object/from16 v2, p11

    goto :goto_10

    :cond_17
    move-wide/from16 v3, p12

    move-wide v0, v7

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    move-object/from16 v2, p11

    move-wide/from16 v5, p14

    move-object/from16 v7, p6

    .line 514
    :goto_10
    invoke-static/range {v0 .. v11}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->copyLastLiteral(JLjava/lang/Object;JJLjava/lang/Object;JJ)J

    move-result-wide v0

    sub-long v0, v0, p7

    long-to-int v0, v0

    return v0
.end method

.method private executeLastSequence(Ljava/lang/Object;JJJJJJ)V
    .locals 8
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
            "literalOutputLimit",
            "matchOutputLimit",
            "fastOutputLimit",
            "literalInput",
            "matchAddress"
        }
    .end annotation

    cmp-long v0, p2, p8

    if-gez v0, :cond_1

    move-wide v3, p2

    move-wide/from16 p2, p10

    .line 700
    :cond_0
    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v2, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsBase:Ljava/lang/Object;

    invoke-virtual {v0, v2, p2, p3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v5

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    const-wide/16 v0, 0x8

    add-long/2addr v3, v0

    add-long/2addr p2, v0

    cmp-long v0, v3, p8

    if-ltz v0, :cond_0

    sub-long v3, v3, p8

    sub-long/2addr p2, v3

    move-wide v0, p2

    move-wide/from16 p2, p8

    goto :goto_0

    :cond_1
    move-wide/from16 v0, p10

    :goto_0
    cmp-long v3, p2, p4

    const-wide/16 v4, 0x1

    if-gez v3, :cond_2

    .line 711
    sget-object v3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v6, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v7, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsBase:Ljava/lang/Object;

    invoke-virtual {v6, v7, v0, v1}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v6

    invoke-virtual {v3, p1, p2, p3, v6}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    add-long/2addr p2, v4

    add-long/2addr v0, v4

    goto :goto_0

    :cond_2
    move-wide/from16 p4, p12

    :goto_1
    cmp-long v0, p2, p6

    if-gez v0, :cond_3

    .line 718
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    sget-object v1, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, p1, p4, p5}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v1

    invoke-virtual {v0, p1, p2, p3, v1}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    add-long/2addr p2, v4

    add-long/2addr p4, v4

    goto :goto_1

    :cond_3
    return-void
.end method

.method public static getDecompressedSize(Ljava/lang/Object;JJ)J
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "inputBase",
            "inputAddress",
            "inputLimit"
        }
    .end annotation

    .line 963
    invoke-static {p0, p1, p2, p3, p4}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->verifyMagic(Ljava/lang/Object;JJ)I

    move-result v0

    int-to-long v0, v0

    add-long/2addr p1, v0

    .line 964
    invoke-static {p0, p1, p2, p3, p4}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->readFrameHeader(Ljava/lang/Object;JJ)Lio/airlift/compress/zstd/FrameHeader;

    move-result-object p0

    iget-wide p0, p0, Lio/airlift/compress/zstd/FrameHeader;->contentSize:J

    return-wide p0
.end method

.method static readFrameHeader(Ljava/lang/Object;JJ)Lio/airlift/compress/zstd/FrameHeader;
    .locals 29
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "inputBase",
            "inputAddress",
            "inputLimit"
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    cmp-long v3, v1, p3

    const/4 v5, 0x1

    if-gez v3, :cond_0

    move v3, v5

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 883
    :goto_0
    const-string v6, "Not enough input bytes"

    invoke-static {v3, v1, v2, v6}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 885
    sget-object v3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    const-wide/16 v7, 0x1

    add-long v9, v1, v7

    invoke-virtual {v3, v0, v1, v2}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v3

    and-int/lit16 v11, v3, 0xff

    and-int/lit8 v12, v3, 0x20

    if-eqz v12, :cond_1

    move v12, v5

    goto :goto_1

    :cond_1
    const/4 v12, 0x0

    :goto_1
    and-int/lit8 v13, v3, 0x3

    ushr-int/lit8 v11, v11, 0x6

    xor-int/lit8 v14, v12, 0x1

    add-int/2addr v14, v5

    if-nez v13, :cond_2

    const/4 v15, 0x0

    goto :goto_2

    :cond_2
    add-int/lit8 v15, v13, -0x1

    shl-int v15, v5, v15

    :goto_2
    add-int/2addr v14, v15

    if-nez v11, :cond_4

    if-eqz v12, :cond_3

    move v15, v5

    goto :goto_3

    :cond_3
    const/4 v15, 0x0

    goto :goto_3

    :cond_4
    shl-int v15, v5, v11

    :goto_3
    add-int/2addr v14, v15

    int-to-long v14, v14

    sub-long v16, p3, v1

    cmp-long v14, v14, v16

    if-gtz v14, :cond_5

    move v14, v5

    goto :goto_4

    :cond_5
    const/4 v14, 0x0

    .line 895
    :goto_4
    invoke-static {v14, v9, v10, v6}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    const-wide/16 v14, 0x2

    const/4 v6, 0x3

    if-nez v12, :cond_6

    .line 900
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    add-long v17, v1, v14

    invoke-virtual {v4, v0, v9, v10}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v4

    and-int/lit16 v9, v4, 0xff

    ushr-int/2addr v9, v6

    and-int/lit8 v4, v4, 0x7

    add-int/lit8 v9, v9, 0xa

    shl-int v9, v5, v9

    .line 905
    div-int/lit8 v10, v9, 0x8

    mul-int/2addr v10, v4

    add-int/2addr v9, v10

    move/from16 v20, v9

    move-wide/from16 v9, v17

    goto :goto_5

    :cond_6
    const/4 v4, -0x1

    move/from16 v20, v4

    :goto_5
    const-wide/16 v17, 0x4

    const-wide v21, 0xffffffffL

    const p3, 0xffff

    const/4 v4, 0x2

    const-wide/16 v23, -0x1

    if-eq v13, v5, :cond_9

    if-eq v13, v4, :cond_8

    if-eq v13, v6, :cond_7

    move-wide/from16 v25, v7

    move-wide/from16 v7, v23

    goto :goto_6

    .line 920
    :cond_7
    sget-object v13, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v13, v0, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v13

    move-wide/from16 v25, v7

    int-to-long v7, v13

    and-long v7, v7, v21

    add-long v9, v9, v17

    goto :goto_6

    :cond_8
    move-wide/from16 v25, v7

    .line 916
    sget-object v7, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v7, v0, v9, v10}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v7

    and-int v7, v7, p3

    int-to-long v7, v7

    add-long/2addr v9, v14

    goto :goto_6

    :cond_9
    move-wide/from16 v25, v7

    .line 912
    sget-object v7, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v7, v0, v9, v10}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v7

    and-int/lit16 v7, v7, 0xff

    int-to-long v7, v7

    add-long v9, v9, v25

    :goto_6
    cmp-long v13, v7, v23

    if-nez v13, :cond_a

    move v13, v5

    goto :goto_7

    :cond_a
    const/4 v13, 0x0

    :goto_7
    move-wide/from16 v27, v14

    .line 924
    const-string v14, "Custom dictionaries not supported"

    invoke-static {v13, v9, v10, v14}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    if-eqz v11, :cond_e

    if-eq v11, v5, :cond_d

    if-eq v11, v4, :cond_c

    if-eq v11, v6, :cond_b

    goto :goto_8

    .line 945
    :cond_b
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v0, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v23

    const-wide/16 v11, 0x8

    add-long/2addr v9, v11

    goto :goto_8

    .line 941
    :cond_c
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v0, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    int-to-long v11, v0

    and-long v23, v11, v21

    add-long v9, v9, v17

    goto :goto_8

    .line 936
    :cond_d
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v0, v9, v10}, Lsun/misc/Unsafe;->getShort(Ljava/lang/Object;J)S

    move-result v0

    and-int v0, v0, p3

    int-to-long v11, v0

    const-wide/16 v13, 0x100

    add-long v23, v11, v13

    add-long v9, v9, v27

    goto :goto_8

    :cond_e
    if-eqz v12, :cond_f

    .line 931
    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, v0, v9, v10}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    int-to-long v11, v0

    add-long v9, v9, v25

    move-wide/from16 v21, v11

    goto :goto_9

    :cond_f
    :goto_8
    move-wide/from16 v21, v23

    :goto_9
    and-int/lit8 v0, v3, 0x4

    if-eqz v0, :cond_10

    move/from16 v25, v5

    goto :goto_a

    :cond_10
    const/16 v25, 0x0

    .line 952
    :goto_a
    new-instance v17, Lio/airlift/compress/zstd/FrameHeader;

    sub-long v18, v9, v1

    move-wide/from16 v23, v7

    invoke-direct/range {v17 .. v25}, Lio/airlift/compress/zstd/FrameHeader;-><init>(JIJJZ)V

    return-object v17
.end method

.method static verifyMagic(Ljava/lang/Object;JJ)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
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

    .line 969
    :goto_0
    const-string p4, "Not enough input bytes"

    invoke-static {p3, p1, p2, p4}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 971
    sget-object p3, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {p3, p0, p1, p2}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result p0

    const p3, -0x2d04ad8

    if-eq p0, p3, :cond_2

    const p3, -0x2d04ad9

    if-ne p0, p3, :cond_1

    .line 974
    new-instance p0, Lio/airlift/compress/MalformedInputException;

    const-string p3, "Data encoded in unsupported ZSTD v0.7 format"

    invoke-direct {p0, p1, p2, p3}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw p0

    .line 976
    :cond_1
    new-instance p3, Lio/airlift/compress/MalformedInputException;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "Invalid magic prefix: "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p3, p1, p2, p0}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw p3

    :cond_2
    const/4 p0, 0x4

    return p0
.end method


# virtual methods
.method decodeCompressedBlock(Ljava/lang/Object;JILjava/lang/Object;JJIJ)I
    .locals 19
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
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
            "blockSize",
            "outputBase",
            "outputAddress",
            "outputLimit",
            "windowSize",
            "outputAbsoluteBaseAddress"
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v2, p2

    move/from16 v4, p4

    int-to-long v5, v4

    add-long v6, v2, v5

    const/high16 v1, 0x20000

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-gt v4, v1, :cond_0

    move v1, v9

    goto :goto_0

    :cond_0
    move v1, v8

    .line 279
    :goto_0
    const-string v5, "Expected match length table to be present"

    invoke-static {v1, v2, v3, v5}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    const/4 v1, 0x3

    if-lt v4, v1, :cond_1

    move v5, v9

    goto :goto_1

    :cond_1
    move v5, v8

    .line 280
    :goto_1
    const-string v10, "Compressed block size too small"

    invoke-static {v5, v2, v3, v10}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 283
    sget-object v5, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    move-object/from16 v10, p1

    invoke-virtual {v5, v10, v2, v3}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v5

    and-int/2addr v5, v1

    if-eqz v5, :cond_5

    if-eq v5, v9, :cond_4

    const/4 v11, 0x2

    if-eq v5, v11, :cond_3

    if-ne v5, v1, :cond_2

    .line 295
    iget-object v1, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->huffman:Lio/airlift/compress/zstd/Huffman;

    invoke-virtual {v1}, Lio/airlift/compress/zstd/Huffman;->isLoaded()Z

    move-result v1

    const-string v11, "Dictionary is corrupted"

    invoke-static {v1, v2, v3, v11}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    goto :goto_2

    .line 301
    :cond_2
    const-string v1, "Invalid literals block encoding type"

    invoke-static {v2, v3, v1}, Lio/airlift/compress/zstd/Util;->fail(JLjava/lang/String;)Lio/airlift/compress/MalformedInputException;

    move-result-object v1

    throw v1

    :cond_3
    :goto_2
    move-object v1, v10

    .line 297
    invoke-direct/range {v0 .. v5}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->decodeCompressedLiterals(Ljava/lang/Object;JII)I

    move-result v4

    int-to-long v0, v4

    :goto_3
    add-long v0, p2, v0

    move-wide v1, v0

    move-wide v4, v6

    move-object/from16 v0, p0

    goto :goto_4

    .line 291
    :cond_4
    invoke-direct/range {p0 .. p4}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->decodeRleLiterals(Ljava/lang/Object;JI)I

    move-result v0

    int-to-long v0, v0

    goto :goto_3

    :cond_5
    move-wide v4, v6

    move-object v1, v10

    .line 287
    invoke-direct/range {v0 .. v5}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->decodeRawLiterals(Ljava/lang/Object;JJ)I

    move-result v6

    int-to-long v1, v6

    add-long v1, p2, v1

    :goto_4
    const/high16 v3, 0x800000

    move/from16 v6, p10

    if-gt v6, v3, :cond_6

    move v8, v9

    .line 304
    :cond_6
    const-string v3, "Window size too large (not yet supported)"

    invoke-static {v8, v1, v2, v3}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 306
    iget-object v12, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsBase:Ljava/lang/Object;

    iget-wide v13, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsAddress:J

    iget-wide v6, v0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->literalsLimit:J

    move-wide/from16 v8, p6

    move-wide/from16 v10, p8

    move-wide/from16 v17, p11

    move-wide v15, v6

    move-object/from16 v7, p5

    move-wide v5, v4

    move-wide v3, v1

    move-object/from16 v2, p1

    move-object v1, v0

    invoke-direct/range {v1 .. v18}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->decompressSequences(Ljava/lang/Object;JJLjava/lang/Object;JJLjava/lang/Object;JJJ)I

    move-result v0

    return v0
.end method

.method public decompress(Ljava/lang/Object;JJLjava/lang/Object;JJ)I
    .locals 24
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

    move-object/from16 v1, p1

    move-wide/from16 v13, p4

    cmp-long v0, p7, p9

    const/4 v15, 0x0

    if-nez v0, :cond_0

    return v15

    :cond_0
    move-wide/from16 v2, p2

    move-wide/from16 v16, p7

    :goto_0
    cmp-long v0, v2, v13

    if-gez v0, :cond_d

    .line 151
    invoke-virtual/range {p0 .. p0}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->reset()V

    .line 153
    invoke-static {v1, v2, v3, v13, v14}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->verifyMagic(Ljava/lang/Object;JJ)I

    move-result v0

    int-to-long v4, v0

    add-long/2addr v2, v4

    .line 155
    invoke-static {v1, v2, v3, v13, v14}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->readFrameHeader(Ljava/lang/Object;JJ)Lio/airlift/compress/zstd/FrameHeader;

    move-result-object v0

    .line 156
    iget-wide v4, v0, Lio/airlift/compress/zstd/FrameHeader;->headerSize:J

    add-long/2addr v2, v4

    move-wide/from16 v5, v16

    :goto_1
    const-wide/16 v7, 0x3

    add-long/2addr v7, v2

    cmp-long v4, v7, v13

    const/4 v9, 0x1

    if-gtz v4, :cond_1

    move v4, v9

    goto :goto_2

    :cond_1
    move v4, v15

    .line 160
    :goto_2
    const-string v10, "Not enough input bytes"

    invoke-static {v4, v2, v3, v10}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 163
    invoke-static {v1, v2, v3}, Lio/airlift/compress/zstd/Util;->get24BitLittleEndian(Ljava/lang/Object;J)I

    move-result v4

    and-int/lit8 v11, v4, 0x1

    if-eqz v11, :cond_2

    move/from16 v18, v9

    goto :goto_3

    :cond_2
    move/from16 v18, v15

    :goto_3
    ushr-int/lit8 v11, v4, 0x1

    and-int/lit8 v11, v11, 0x3

    ushr-int/lit8 v4, v4, 0x3

    const v12, 0x1fffff

    and-int/2addr v4, v12

    const-wide/16 v19, 0x4

    if-eqz v11, :cond_7

    if-eq v11, v9, :cond_5

    const/4 v2, 0x2

    if-ne v11, v2, :cond_4

    int-to-long v2, v4

    add-long v21, v7, v2

    cmp-long v2, v21, v13

    if-gtz v2, :cond_3

    move v2, v9

    goto :goto_4

    :cond_3
    move v2, v15

    .line 183
    :goto_4
    invoke-static {v2, v7, v8, v10}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    move-object v2, v10

    .line 184
    iget v10, v0, Lio/airlift/compress/zstd/FrameHeader;->windowSize:I

    move-wide/from16 v11, p7

    move-object v15, v0

    move-object v13, v2

    move-wide v2, v7

    move/from16 v23, v9

    move-object/from16 v0, p0

    move-wide/from16 v8, p9

    move-wide v6, v5

    move-object/from16 v5, p6

    invoke-virtual/range {v0 .. v12}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->decodeCompressedBlock(Ljava/lang/Object;JILjava/lang/Object;JJIJ)I

    move-result v2

    move-wide v5, v6

    move-object/from16 v1, p1

    move-wide/from16 v10, v21

    goto :goto_8

    .line 188
    :cond_4
    const-string v0, "Invalid block type"

    invoke-static {v7, v8, v0}, Lio/airlift/compress/zstd/Util;->fail(JLjava/lang/String;)Lio/airlift/compress/MalformedInputException;

    move-result-object v0

    throw v0

    :cond_5
    move-object v15, v0

    move v0, v4

    move/from16 v23, v9

    move-object v13, v10

    add-long v9, v2, v19

    cmp-long v1, v9, p4

    if-gtz v1, :cond_6

    move/from16 v1, v23

    goto :goto_5

    :cond_6
    const/4 v1, 0x0

    .line 178
    :goto_5
    invoke-static {v1, v7, v8, v13}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    move-object/from16 v1, p1

    move-object/from16 v4, p6

    move-wide v2, v7

    move-wide/from16 v7, p9

    .line 179
    invoke-static/range {v0 .. v8}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->decodeRleBlock(ILjava/lang/Object;JLjava/lang/Object;JJ)I

    move-result v2

    goto :goto_7

    :cond_7
    move-object v15, v0

    move v0, v4

    move-wide v2, v7

    move/from16 v23, v9

    move-object v13, v10

    int-to-long v7, v0

    add-long v9, v2, v7

    cmp-long v1, v9, p4

    if-gtz v1, :cond_8

    move/from16 v1, v23

    goto :goto_6

    :cond_8
    const/4 v1, 0x0

    .line 173
    :goto_6
    invoke-static {v1, v2, v3, v13}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    move-object/from16 v4, p6

    move-wide/from16 v7, p9

    move-wide v1, v2

    move v3, v0

    move-object/from16 v0, p1

    .line 174
    invoke-static/range {v0 .. v8}, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->decodeRawBlock(Ljava/lang/Object;JILjava/lang/Object;JJ)I

    move-result v2

    move-object v1, v0

    :goto_7
    move-wide v10, v9

    :goto_8
    int-to-long v2, v2

    add-long/2addr v2, v5

    if-eqz v18, :cond_c

    .line 195
    iget-boolean v0, v15, Lio/airlift/compress/zstd/FrameHeader;->hasChecksum:Z

    if-eqz v0, :cond_b

    sub-long v4, v2, v16

    long-to-int v9, v4

    const-wide/16 v4, 0x0

    move-object/from16 v6, p6

    move-wide/from16 v7, v16

    .line 198
    invoke-static/range {v4 .. v9}, Lio/airlift/compress/zstd/XxHash64;->hash(JLjava/lang/Object;JI)J

    move-result-wide v4

    add-long v19, v10, v19

    cmp-long v0, v19, p4

    if-gtz v0, :cond_9

    move/from16 v9, v23

    goto :goto_9

    :cond_9
    const/4 v9, 0x0

    .line 200
    :goto_9
    invoke-static {v9, v10, v11, v13}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 201
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v0, v1, v10, v11}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    long-to-int v4, v4

    if-ne v0, v4, :cond_a

    move-wide/from16 v10, v19

    goto :goto_a

    .line 203
    :cond_a
    new-instance v1, Lio/airlift/compress/MalformedInputException;

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Bad checksum. Expected: %s, actual: %s"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v10, v11, v0}, Lio/airlift/compress/MalformedInputException;-><init>(JLjava/lang/String;)V

    throw v1

    :cond_b
    :goto_a
    move-wide/from16 v13, p4

    move-wide/from16 v16, v2

    move-wide v2, v10

    const/4 v15, 0x0

    goto/16 :goto_0

    :cond_c
    move-wide/from16 v13, p4

    move-wide v5, v2

    move-wide v2, v10

    move-object v0, v15

    const/4 v15, 0x0

    goto/16 :goto_1

    :cond_d
    move-wide/from16 v7, v16

    sub-long v0, v7, p7

    long-to-int v0, v0

    return v0
.end method

.method reset()V
    .locals 3

    .line 215
    iget-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->previousOffsets:[I

    const/4 v1, 0x0

    const/4 v2, 0x1

    aput v2, v0, v1

    const/4 v1, 0x4

    .line 216
    aput v1, v0, v2

    const/4 v1, 0x2

    const/16 v2, 0x8

    .line 217
    aput v2, v0, v1

    const/4 v0, 0x0

    .line 219
    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentLiteralsLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    .line 220
    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentOffsetCodesTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    .line 221
    iput-object v0, p0, Lio/airlift/compress/zstd/ZstdFrameDecompressor;->currentMatchLengthTable:Lio/airlift/compress/zstd/FiniteStateEntropy$Table;

    return-void
.end method
