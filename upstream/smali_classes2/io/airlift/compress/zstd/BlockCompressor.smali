.class interface abstract Lio/airlift/compress/zstd/BlockCompressor;
.super Ljava/lang/Object;
.source "BlockCompressor.java"


# static fields
.field public static final UNSUPPORTED:Lio/airlift/compress/zstd/BlockCompressor;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    new-instance v0, Lio/airlift/compress/zstd/BlockCompressor$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lio/airlift/compress/zstd/BlockCompressor$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lio/airlift/compress/zstd/BlockCompressor;->UNSUPPORTED:Lio/airlift/compress/zstd/BlockCompressor;

    return-void
.end method

.method public static synthetic lambda$static$0(Ljava/lang/Object;JILio/airlift/compress/zstd/SequenceStore;Lio/airlift/compress/zstd/BlockCompressionState;Lio/airlift/compress/zstd/RepeatedOffsets;Lio/airlift/compress/zstd/CompressionParameters;)I
    .locals 0

    .line 18
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method


# virtual methods
.method public abstract compressBlock(Ljava/lang/Object;JILio/airlift/compress/zstd/SequenceStore;Lio/airlift/compress/zstd/BlockCompressionState;Lio/airlift/compress/zstd/RepeatedOffsets;Lio/airlift/compress/zstd/CompressionParameters;)I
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
            "output",
            "state",
            "offsets",
            "parameters"
        }
    .end annotation
.end method
