.class public final synthetic Lio/airlift/compress/zstd/BlockCompressor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/airlift/compress/zstd/BlockCompressor;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compressBlock(Ljava/lang/Object;JILio/airlift/compress/zstd/SequenceStore;Lio/airlift/compress/zstd/BlockCompressionState;Lio/airlift/compress/zstd/RepeatedOffsets;Lio/airlift/compress/zstd/CompressionParameters;)I
    .locals 0

    .line 0
    invoke-static/range {p1 .. p8}, Lio/airlift/compress/zstd/BlockCompressor;->lambda$static$0(Ljava/lang/Object;JILio/airlift/compress/zstd/SequenceStore;Lio/airlift/compress/zstd/BlockCompressionState;Lio/airlift/compress/zstd/RepeatedOffsets;Lio/airlift/compress/zstd/CompressionParameters;)I

    move-result p1

    return p1
.end method
