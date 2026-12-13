.class Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;
.super Ljava/lang/Object;
.source "HuffmanTableWriterWorkspace.java"


# instance fields
.field public final counts:[I

.field public final fseTable:Lio/airlift/compress/zstd/FseCompressionTable;

.field public final normalizedCounts:[S

.field public final weights:[B


# direct methods
.method constructor <init>()V
    .locals 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xff

    .line 23
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;->weights:[B

    const/16 v0, 0xd

    .line 26
    new-array v1, v0, [I

    iput-object v1, p0, Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;->counts:[I

    .line 27
    new-array v0, v0, [S

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;->normalizedCounts:[S

    .line 28
    new-instance v0, Lio/airlift/compress/zstd/FseCompressionTable;

    const/4 v1, 0x6

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lio/airlift/compress/zstd/FseCompressionTable;-><init>(II)V

    iput-object v0, p0, Lio/airlift/compress/zstd/HuffmanTableWriterWorkspace;->fseTable:Lio/airlift/compress/zstd/FseCompressionTable;

    return-void
.end method
