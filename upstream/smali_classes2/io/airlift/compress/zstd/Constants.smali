.class Lio/airlift/compress/zstd/Constants;
.super Ljava/lang/Object;
.source "Constants.java"


# static fields
.field public static final COMPRESSED_BLOCK:I = 0x2

.field public static final COMPRESSED_LITERALS_BLOCK:I = 0x2

.field public static final DEFAULT_MAX_OFFSET_CODE_SYMBOL:I = 0x1c

.field public static final LITERALS_LENGTH_BITS:[I

.field public static final LITERAL_LENGTH_TABLE_LOG:I = 0x9

.field public static final LONG_NUMBER_OF_SEQUENCES:I = 0x7f00

.field public static final MAGIC_NUMBER:I = -0x2d04ad8

.field public static final MATCH_LENGTH_BITS:[I

.field public static final MATCH_LENGTH_TABLE_LOG:I = 0x9

.field public static final MAX_BLOCK_SIZE:I = 0x20000

.field public static final MAX_LITERALS_LENGTH_SYMBOL:I = 0x23

.field public static final MAX_MATCH_LENGTH_SYMBOL:I = 0x34

.field public static final MAX_OFFSET_CODE_SYMBOL:I = 0x1f

.field public static final MAX_WINDOW_LOG:I = 0x1f

.field public static final MIN_BLOCK_SIZE:I = 0x3

.field public static final MIN_SEQUENCES_SIZE:I = 0x1

.field public static final MIN_WINDOW_LOG:I = 0xa

.field public static final OFFSET_TABLE_LOG:I = 0x8

.field public static final RAW_BLOCK:I = 0x0

.field public static final RAW_LITERALS_BLOCK:I = 0x0

.field public static final REPEATED_OFFSET_COUNT:I = 0x3

.field public static final RLE_BLOCK:I = 0x1

.field public static final RLE_LITERALS_BLOCK:I = 0x1

.field public static final SEQUENCE_ENCODING_BASIC:I = 0x0

.field public static final SEQUENCE_ENCODING_COMPRESSED:I = 0x2

.field public static final SEQUENCE_ENCODING_REPEAT:I = 0x3

.field public static final SEQUENCE_ENCODING_RLE:I = 0x1

.field public static final SIZE_OF_BLOCK_HEADER:I = 0x3

.field public static final SIZE_OF_BYTE:I = 0x1

.field public static final SIZE_OF_INT:I = 0x4

.field public static final SIZE_OF_LONG:I = 0x8

.field public static final SIZE_OF_SHORT:I = 0x2

.field public static final TREELESS_LITERALS_BLOCK:I = 0x3


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x24

    .line 66
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lio/airlift/compress/zstd/Constants;->LITERALS_LENGTH_BITS:[I

    const/16 v0, 0x35

    .line 72
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lio/airlift/compress/zstd/Constants;->MATCH_LENGTH_BITS:[I

    return-void

    nop

    :array_0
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
        0x0
        0x1
        0x1
        0x1
        0x1
        0x2
        0x2
        0x3
        0x3
        0x4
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
    .end array-data

    :array_1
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
        0x1
        0x1
        0x1
        0x1
        0x2
        0x2
        0x3
        0x3
        0x4
        0x4
        0x5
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
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
