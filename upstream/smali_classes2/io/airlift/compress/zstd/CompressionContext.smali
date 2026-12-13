.class Lio/airlift/compress/zstd/CompressionContext;
.super Ljava/lang/Object;
.source "CompressionContext.java"


# instance fields
.field public final blockCompressionState:Lio/airlift/compress/zstd/BlockCompressionState;

.field public final huffmanContext:Lio/airlift/compress/zstd/HuffmanCompressionContext;

.field public final offsets:Lio/airlift/compress/zstd/RepeatedOffsets;

.field public final parameters:Lio/airlift/compress/zstd/CompressionParameters;

.field public final sequenceEncodingContext:Lio/airlift/compress/zstd/SequenceEncodingContext;

.field public final sequenceStore:Lio/airlift/compress/zstd/SequenceStore;


# direct methods
.method public constructor <init>(Lio/airlift/compress/zstd/CompressionParameters;JI)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "parameters",
            "baseAddress",
            "inputSize"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Lio/airlift/compress/zstd/RepeatedOffsets;

    invoke-direct {v0}, Lio/airlift/compress/zstd/RepeatedOffsets;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/zstd/CompressionContext;->offsets:Lio/airlift/compress/zstd/RepeatedOffsets;

    .line 26
    new-instance v0, Lio/airlift/compress/zstd/SequenceEncodingContext;

    invoke-direct {v0}, Lio/airlift/compress/zstd/SequenceEncodingContext;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/zstd/CompressionContext;->sequenceEncodingContext:Lio/airlift/compress/zstd/SequenceEncodingContext;

    .line 28
    new-instance v0, Lio/airlift/compress/zstd/HuffmanCompressionContext;

    invoke-direct {v0}, Lio/airlift/compress/zstd/HuffmanCompressionContext;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/zstd/CompressionContext;->huffmanContext:Lio/airlift/compress/zstd/HuffmanCompressionContext;

    .line 32
    iput-object p1, p0, Lio/airlift/compress/zstd/CompressionContext;->parameters:Lio/airlift/compress/zstd/CompressionParameters;

    .line 34
    invoke-virtual {p1}, Lio/airlift/compress/zstd/CompressionParameters;->getWindowSize()I

    move-result v0

    invoke-static {v0, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    const/4 v0, 0x1

    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    const/high16 v0, 0x20000

    .line 35
    invoke-static {v0, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 36
    invoke-virtual {p1}, Lio/airlift/compress/zstd/CompressionParameters;->getSearchLength()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    .line 38
    :goto_0
    div-int v0, p4, v1

    .line 40
    new-instance v1, Lio/airlift/compress/zstd/SequenceStore;

    invoke-direct {v1, p4, v0}, Lio/airlift/compress/zstd/SequenceStore;-><init>(II)V

    iput-object v1, p0, Lio/airlift/compress/zstd/CompressionContext;->sequenceStore:Lio/airlift/compress/zstd/SequenceStore;

    .line 42
    new-instance p4, Lio/airlift/compress/zstd/BlockCompressionState;

    invoke-direct {p4, p1, p2, p3}, Lio/airlift/compress/zstd/BlockCompressionState;-><init>(Lio/airlift/compress/zstd/CompressionParameters;J)V

    iput-object p4, p0, Lio/airlift/compress/zstd/CompressionContext;->blockCompressionState:Lio/airlift/compress/zstd/BlockCompressionState;

    return-void
.end method


# virtual methods
.method public commit()V
    .locals 1

    .line 53
    iget-object v0, p0, Lio/airlift/compress/zstd/CompressionContext;->offsets:Lio/airlift/compress/zstd/RepeatedOffsets;

    invoke-virtual {v0}, Lio/airlift/compress/zstd/RepeatedOffsets;->commit()V

    .line 54
    iget-object v0, p0, Lio/airlift/compress/zstd/CompressionContext;->huffmanContext:Lio/airlift/compress/zstd/HuffmanCompressionContext;

    invoke-virtual {v0}, Lio/airlift/compress/zstd/HuffmanCompressionContext;->saveChanges()V

    return-void
.end method

.method public slideWindow(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "slideWindowSize"
        }
    .end annotation

    if-lez p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 47
    :goto_0
    const-string v1, "slideWindowSize must be positive"

    invoke-static {v0, v1}, Lio/airlift/compress/zstd/Util;->checkArgument(ZLjava/lang/String;)V

    .line 48
    iget-object v0, p0, Lio/airlift/compress/zstd/CompressionContext;->blockCompressionState:Lio/airlift/compress/zstd/BlockCompressionState;

    invoke-virtual {v0, p1}, Lio/airlift/compress/zstd/BlockCompressionState;->slideWindow(I)V

    return-void
.end method
