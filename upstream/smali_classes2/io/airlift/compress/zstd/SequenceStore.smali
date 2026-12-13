.class Lio/airlift/compress/zstd/SequenceStore;
.super Ljava/lang/Object;
.source "SequenceStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/airlift/compress/zstd/SequenceStore$LongField;
    }
.end annotation


# static fields
.field private static final LITERAL_LENGTH_CODE:[B

.field private static final MATCH_LENGTH_CODE:[B


# instance fields
.field public final literalLengthCodes:[B

.field public final literalLengths:[I

.field public final literalsBuffer:[B

.field public literalsLength:I

.field public longLengthField:Lio/airlift/compress/zstd/SequenceStore$LongField;

.field public longLengthPosition:I

.field public final matchLengthCodes:[B

.field public final matchLengths:[I

.field public final offsetCodes:[B

.field public final offsets:[I

.field public sequenceCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x40

    .line 42
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lio/airlift/compress/zstd/SequenceStore;->LITERAL_LENGTH_CODE:[B

    const/16 v0, 0x80

    .line 51
    new-array v0, v0, [B

    fill-array-data v0, :array_1

    sput-object v0, Lio/airlift/compress/zstd/SequenceStore;->MATCH_LENGTH_CODE:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
        0x7t
        0x8t
        0x9t
        0xat
        0xbt
        0xct
        0xdt
        0xet
        0xft
        0x10t
        0x10t
        0x11t
        0x11t
        0x12t
        0x12t
        0x13t
        0x13t
        0x14t
        0x14t
        0x14t
        0x14t
        0x15t
        0x15t
        0x15t
        0x15t
        0x16t
        0x16t
        0x16t
        0x16t
        0x16t
        0x16t
        0x16t
        0x16t
        0x17t
        0x17t
        0x17t
        0x17t
        0x17t
        0x17t
        0x17t
        0x17t
        0x18t
        0x18t
        0x18t
        0x18t
        0x18t
        0x18t
        0x18t
        0x18t
        0x18t
        0x18t
        0x18t
        0x18t
        0x18t
        0x18t
        0x18t
        0x18t
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
        0x7t
        0x8t
        0x9t
        0xat
        0xbt
        0xct
        0xdt
        0xet
        0xft
        0x10t
        0x11t
        0x12t
        0x13t
        0x14t
        0x15t
        0x16t
        0x17t
        0x18t
        0x19t
        0x1at
        0x1bt
        0x1ct
        0x1dt
        0x1et
        0x1ft
        0x20t
        0x20t
        0x21t
        0x21t
        0x22t
        0x22t
        0x23t
        0x23t
        0x24t
        0x24t
        0x24t
        0x24t
        0x25t
        0x25t
        0x25t
        0x25t
        0x26t
        0x26t
        0x26t
        0x26t
        0x26t
        0x26t
        0x26t
        0x26t
        0x27t
        0x27t
        0x27t
        0x27t
        0x27t
        0x27t
        0x27t
        0x27t
        0x28t
        0x28t
        0x28t
        0x28t
        0x28t
        0x28t
        0x28t
        0x28t
        0x28t
        0x28t
        0x28t
        0x28t
        0x28t
        0x28t
        0x28t
        0x28t
        0x29t
        0x29t
        0x29t
        0x29t
        0x29t
        0x29t
        0x29t
        0x29t
        0x29t
        0x29t
        0x29t
        0x29t
        0x29t
        0x29t
        0x29t
        0x29t
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
        0x2at
    .end array-data
.end method

.method public constructor <init>(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "blockSize",
            "maxSequences"
        }
    .end annotation

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-array v0, p2, [I

    iput-object v0, p0, Lio/airlift/compress/zstd/SequenceStore;->offsets:[I

    .line 63
    new-array v0, p2, [I

    iput-object v0, p0, Lio/airlift/compress/zstd/SequenceStore;->literalLengths:[I

    .line 64
    new-array v0, p2, [I

    iput-object v0, p0, Lio/airlift/compress/zstd/SequenceStore;->matchLengths:[I

    .line 66
    new-array v0, p2, [B

    iput-object v0, p0, Lio/airlift/compress/zstd/SequenceStore;->literalLengthCodes:[B

    .line 67
    new-array v0, p2, [B

    iput-object v0, p0, Lio/airlift/compress/zstd/SequenceStore;->matchLengthCodes:[B

    .line 68
    new-array p2, p2, [B

    iput-object p2, p0, Lio/airlift/compress/zstd/SequenceStore;->offsetCodes:[B

    .line 70
    new-array p1, p1, [B

    iput-object p1, p0, Lio/airlift/compress/zstd/SequenceStore;->literalsBuffer:[B

    .line 72
    invoke-virtual {p0}, Lio/airlift/compress/zstd/SequenceStore;->reset()V

    return-void
.end method

.method private static literalLengthToCode(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "literalLength"
        }
    .end annotation

    const/16 v0, 0x40

    if-lt p0, v0, :cond_0

    .line 140
    invoke-static {p0}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x13

    return p0

    .line 143
    :cond_0
    sget-object v0, Lio/airlift/compress/zstd/SequenceStore;->LITERAL_LENGTH_CODE:[B

    aget-byte p0, v0, p0

    return p0
.end method

.method private static matchLengthToCode(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "matchLengthBase"
        }
    .end annotation

    const/16 v0, 0x80

    if-lt p0, v0, :cond_0

    .line 154
    invoke-static {p0}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x24

    return p0

    .line 157
    :cond_0
    sget-object v0, Lio/airlift/compress/zstd/SequenceStore;->MATCH_LENGTH_CODE:[B

    aget-byte p0, v0, p0

    return p0
.end method


# virtual methods
.method public appendLiterals(Ljava/lang/Object;JI)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "inputBase",
            "inputAddress",
            "inputSize"
        }
    .end annotation

    .line 77
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v4, p0, Lio/airlift/compress/zstd/SequenceStore;->literalsBuffer:[B

    sget v1, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    iget v2, p0, Lio/airlift/compress/zstd/SequenceStore;->literalsLength:I

    add-int/2addr v1, v2

    int-to-long v5, v1

    int-to-long v7, p4

    move-object v1, p1

    move-wide v2, p2

    invoke-virtual/range {v0 .. v8}, Lsun/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    .line 78
    iget p1, p0, Lio/airlift/compress/zstd/SequenceStore;->literalsLength:I

    add-int/2addr p1, p4

    iput p1, p0, Lio/airlift/compress/zstd/SequenceStore;->literalsLength:I

    return-void
.end method

.method public generateCodes()V
    .locals 3

    const/4 v0, 0x0

    .line 123
    :goto_0
    iget v1, p0, Lio/airlift/compress/zstd/SequenceStore;->sequenceCount:I

    if-ge v0, v1, :cond_0

    .line 124
    iget-object v1, p0, Lio/airlift/compress/zstd/SequenceStore;->literalLengthCodes:[B

    iget-object v2, p0, Lio/airlift/compress/zstd/SequenceStore;->literalLengths:[I

    aget v2, v2, v0

    invoke-static {v2}, Lio/airlift/compress/zstd/SequenceStore;->literalLengthToCode(I)I

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    .line 125
    iget-object v1, p0, Lio/airlift/compress/zstd/SequenceStore;->offsetCodes:[B

    iget-object v2, p0, Lio/airlift/compress/zstd/SequenceStore;->offsets:[I

    aget v2, v2, v0

    invoke-static {v2}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    .line 126
    iget-object v1, p0, Lio/airlift/compress/zstd/SequenceStore;->matchLengthCodes:[B

    iget-object v2, p0, Lio/airlift/compress/zstd/SequenceStore;->matchLengths:[I

    aget v2, v2, v0

    invoke-static {v2}, Lio/airlift/compress/zstd/SequenceStore;->matchLengthToCode(I)I

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 129
    :cond_0
    iget-object v0, p0, Lio/airlift/compress/zstd/SequenceStore;->longLengthField:Lio/airlift/compress/zstd/SequenceStore$LongField;

    sget-object v1, Lio/airlift/compress/zstd/SequenceStore$LongField;->LITERAL:Lio/airlift/compress/zstd/SequenceStore$LongField;

    if-ne v0, v1, :cond_1

    .line 130
    iget-object v0, p0, Lio/airlift/compress/zstd/SequenceStore;->literalLengthCodes:[B

    iget v1, p0, Lio/airlift/compress/zstd/SequenceStore;->longLengthPosition:I

    const/16 v2, 0x23

    aput-byte v2, v0, v1

    .line 132
    :cond_1
    iget-object v0, p0, Lio/airlift/compress/zstd/SequenceStore;->longLengthField:Lio/airlift/compress/zstd/SequenceStore$LongField;

    sget-object v1, Lio/airlift/compress/zstd/SequenceStore$LongField;->MATCH:Lio/airlift/compress/zstd/SequenceStore$LongField;

    if-ne v0, v1, :cond_2

    .line 133
    iget-object v0, p0, Lio/airlift/compress/zstd/SequenceStore;->matchLengthCodes:[B

    iget v1, p0, Lio/airlift/compress/zstd/SequenceStore;->longLengthPosition:I

    const/16 v2, 0x34

    aput-byte v2, v0, v1

    :cond_2
    return-void
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 116
    iput v0, p0, Lio/airlift/compress/zstd/SequenceStore;->literalsLength:I

    .line 117
    iput v0, p0, Lio/airlift/compress/zstd/SequenceStore;->sequenceCount:I

    const/4 v0, 0x0

    .line 118
    iput-object v0, p0, Lio/airlift/compress/zstd/SequenceStore;->longLengthField:Lio/airlift/compress/zstd/SequenceStore$LongField;

    return-void
.end method

.method public storeSequence(Ljava/lang/Object;JIII)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "literalBase",
            "literalAddress",
            "literalLength",
            "offsetCode",
            "matchLengthBase"
        }
    .end annotation

    .line 84
    sget v0, Lsun/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    iget v1, p0, Lio/airlift/compress/zstd/SequenceStore;->literalsLength:I

    add-int/2addr v0, v1

    int-to-long v0, v0

    const/4 v2, 0x0

    move v6, v2

    move-wide v2, v0

    .line 87
    :cond_0
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v1, p0, Lio/airlift/compress/zstd/SequenceStore;->literalsBuffer:[B

    sget-object v4, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v4, p1, p2, p3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    const-wide/16 v0, 0x8

    add-long/2addr p2, v0

    add-long/2addr v2, v0

    add-int/lit8 v6, v6, 0x8

    if-lt v6, p4, :cond_0

    .line 94
    iget p1, p0, Lio/airlift/compress/zstd/SequenceStore;->literalsLength:I

    add-int/2addr p1, p4

    iput p1, p0, Lio/airlift/compress/zstd/SequenceStore;->literalsLength:I

    const p1, 0xffff

    if-le p4, p1, :cond_1

    .line 97
    sget-object p2, Lio/airlift/compress/zstd/SequenceStore$LongField;->LITERAL:Lio/airlift/compress/zstd/SequenceStore$LongField;

    iput-object p2, p0, Lio/airlift/compress/zstd/SequenceStore;->longLengthField:Lio/airlift/compress/zstd/SequenceStore$LongField;

    .line 98
    iget p2, p0, Lio/airlift/compress/zstd/SequenceStore;->sequenceCount:I

    iput p2, p0, Lio/airlift/compress/zstd/SequenceStore;->longLengthPosition:I

    .line 100
    :cond_1
    iget-object p2, p0, Lio/airlift/compress/zstd/SequenceStore;->literalLengths:[I

    iget p3, p0, Lio/airlift/compress/zstd/SequenceStore;->sequenceCount:I

    aput p4, p2, p3

    .line 102
    iget-object p2, p0, Lio/airlift/compress/zstd/SequenceStore;->offsets:[I

    add-int/lit8 p5, p5, 0x1

    aput p5, p2, p3

    if-le p6, p1, :cond_2

    .line 105
    sget-object p1, Lio/airlift/compress/zstd/SequenceStore$LongField;->MATCH:Lio/airlift/compress/zstd/SequenceStore$LongField;

    iput-object p1, p0, Lio/airlift/compress/zstd/SequenceStore;->longLengthField:Lio/airlift/compress/zstd/SequenceStore$LongField;

    .line 106
    iget p1, p0, Lio/airlift/compress/zstd/SequenceStore;->sequenceCount:I

    iput p1, p0, Lio/airlift/compress/zstd/SequenceStore;->longLengthPosition:I

    .line 109
    :cond_2
    iget-object p1, p0, Lio/airlift/compress/zstd/SequenceStore;->matchLengths:[I

    iget p2, p0, Lio/airlift/compress/zstd/SequenceStore;->sequenceCount:I

    aput p6, p1, p2

    add-int/lit8 p2, p2, 0x1

    .line 111
    iput p2, p0, Lio/airlift/compress/zstd/SequenceStore;->sequenceCount:I

    return-void
.end method
