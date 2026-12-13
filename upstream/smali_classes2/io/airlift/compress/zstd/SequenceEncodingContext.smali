.class Lio/airlift/compress/zstd/SequenceEncodingContext;
.super Ljava/lang/Object;
.source "SequenceEncodingContext.java"


# static fields
.field private static final MAX_SEQUENCES:I


# instance fields
.field public final counts:[I

.field public final literalLengthTable:Lio/airlift/compress/zstd/FseCompressionTable;

.field public final matchLengthTable:Lio/airlift/compress/zstd/FseCompressionTable;

.field public final normalizedCounts:[S

.field public final offsetCodeTable:Lio/airlift/compress/zstd/FseCompressionTable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x23

    const/16 v1, 0x34

    .line 22
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lio/airlift/compress/zstd/SequenceEncodingContext;->MAX_SEQUENCES:I

    return-void
.end method

.method constructor <init>()V
    .locals 4

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Lio/airlift/compress/zstd/FseCompressionTable;

    const/16 v1, 0x23

    const/16 v2, 0x9

    invoke-direct {v0, v2, v1}, Lio/airlift/compress/zstd/FseCompressionTable;-><init>(II)V

    iput-object v0, p0, Lio/airlift/compress/zstd/SequenceEncodingContext;->literalLengthTable:Lio/airlift/compress/zstd/FseCompressionTable;

    .line 25
    new-instance v0, Lio/airlift/compress/zstd/FseCompressionTable;

    const/16 v1, 0x8

    const/16 v3, 0x1f

    invoke-direct {v0, v1, v3}, Lio/airlift/compress/zstd/FseCompressionTable;-><init>(II)V

    iput-object v0, p0, Lio/airlift/compress/zstd/SequenceEncodingContext;->offsetCodeTable:Lio/airlift/compress/zstd/FseCompressionTable;

    .line 26
    new-instance v0, Lio/airlift/compress/zstd/FseCompressionTable;

    const/16 v1, 0x34

    invoke-direct {v0, v2, v1}, Lio/airlift/compress/zstd/FseCompressionTable;-><init>(II)V

    iput-object v0, p0, Lio/airlift/compress/zstd/SequenceEncodingContext;->matchLengthTable:Lio/airlift/compress/zstd/FseCompressionTable;

    .line 28
    sget v0, Lio/airlift/compress/zstd/SequenceEncodingContext;->MAX_SEQUENCES:I

    add-int/lit8 v1, v0, 0x1

    new-array v1, v1, [I

    iput-object v1, p0, Lio/airlift/compress/zstd/SequenceEncodingContext;->counts:[I

    add-int/lit8 v0, v0, 0x1

    .line 29
    new-array v0, v0, [S

    iput-object v0, p0, Lio/airlift/compress/zstd/SequenceEncodingContext;->normalizedCounts:[S

    return-void
.end method
