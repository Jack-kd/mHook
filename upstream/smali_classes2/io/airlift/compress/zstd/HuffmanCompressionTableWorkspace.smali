.class Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;
.super Ljava/lang/Object;
.source "HuffmanCompressionTableWorkspace.java"


# instance fields
.field public final entriesPerRank:[S

.field public final nodeTable:Lio/airlift/compress/zstd/NodeTable;

.field public final rankLast:[I

.field public final valuesPerRank:[S


# direct methods
.method constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Lio/airlift/compress/zstd/NodeTable;

    const/16 v1, 0x1ff

    invoke-direct {v0, v1}, Lio/airlift/compress/zstd/NodeTable;-><init>(I)V

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;->nodeTable:Lio/airlift/compress/zstd/NodeTable;

    const/16 v0, 0xd

    .line 22
    new-array v1, v0, [S

    iput-object v1, p0, Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;->entriesPerRank:[S

    .line 23
    new-array v0, v0, [S

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;->valuesPerRank:[S

    const/16 v0, 0xe

    .line 26
    new-array v0, v0, [I

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;->rankLast:[I

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 2

    .line 30
    iget-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;->entriesPerRank:[S

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([SS)V

    .line 31
    iget-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;->valuesPerRank:[S

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([SS)V

    return-void
.end method
