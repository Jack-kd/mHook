.class Lio/airlift/compress/zstd/HuffmanCompressionContext;
.super Ljava/lang/Object;
.source "HuffmanCompressionContext.java"


# instance fields
.field private final compressionTableWorkspace:Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;

.field private previousCandidate:Lio/airlift/compress/zstd/HuffmanCompressionTable;

.field private previousTable:Lio/airlift/compress/zstd/HuffmanCompressionTable;

.field private final tableWriterWorkspace:Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;

.field private temporaryCandidate:Lio/airlift/compress/zstd/HuffmanCompressionTable;

.field private temporaryTable:Lio/airlift/compress/zstd/HuffmanCompressionTable;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;

    invoke-direct {v0}, Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->tableWriterWorkspace:Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;

    .line 19
    new-instance v0, Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;

    invoke-direct {v0}, Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->compressionTableWorkspace:Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;

    .line 21
    new-instance v0, Lio/airlift/compress/zstd/HuffmanCompressionTable;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Lio/airlift/compress/zstd/HuffmanCompressionTable;-><init>(I)V

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->previousTable:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    .line 22
    new-instance v0, Lio/airlift/compress/zstd/HuffmanCompressionTable;

    invoke-direct {v0, v1}, Lio/airlift/compress/zstd/HuffmanCompressionTable;-><init>(I)V

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->temporaryTable:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    .line 24
    iget-object v1, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->previousTable:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    iput-object v1, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->previousCandidate:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    .line 25
    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->temporaryCandidate:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    return-void
.end method


# virtual methods
.method public borrowTemporaryTable()Lio/airlift/compress/zstd/HuffmanCompressionTable;
    .locals 2

    .line 34
    iget-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->temporaryTable:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->previousCandidate:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    .line 35
    iget-object v1, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->previousTable:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    iput-object v1, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->temporaryCandidate:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    return-object v0
.end method

.method public discardTemporaryTable()V
    .locals 1

    .line 42
    iget-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->previousTable:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->previousCandidate:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    .line 43
    iget-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->temporaryTable:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->temporaryCandidate:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    return-void
.end method

.method public getCompressionTableWorkspace()Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;
    .locals 1

    .line 54
    iget-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->compressionTableWorkspace:Lio/airlift/compress/zstd/HuffmanCompressionTableWorkspace;

    return-object v0
.end method

.method public getPreviousTable()Lio/airlift/compress/zstd/HuffmanCompressionTable;
    .locals 1

    .line 29
    iget-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->previousTable:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    return-object v0
.end method

.method public getTableWriterWorkspace()Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;
    .locals 1

    .line 59
    iget-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->tableWriterWorkspace:Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;

    return-object v0
.end method

.method public saveChanges()V
    .locals 1

    .line 48
    iget-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->temporaryCandidate:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->temporaryTable:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    .line 49
    iget-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->previousCandidate:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanCompressionContext;->previousTable:Lio/airlift/compress/zstd/HuffmanCompressionTable;

    return-void
.end method
