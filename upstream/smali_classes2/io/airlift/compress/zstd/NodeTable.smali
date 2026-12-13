.class Lio/airlift/compress/zstd/NodeTable;
.super Ljava/lang/Object;
.source "NodeTable.java"


# instance fields
.field count:[I

.field numberOfBits:[B

.field parents:[S

.field symbols:[I


# direct methods
.method public constructor <init>(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-array v0, p1, [I

    iput-object v0, p0, Lio/airlift/compress/zstd/NodeTable;->count:[I

    .line 28
    new-array v0, p1, [S

    iput-object v0, p0, Lio/airlift/compress/zstd/NodeTable;->parents:[S

    .line 29
    new-array v0, p1, [I

    iput-object v0, p0, Lio/airlift/compress/zstd/NodeTable;->symbols:[I

    .line 30
    new-array p1, p1, [B

    iput-object p1, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    return-void
.end method


# virtual methods
.method public copyNode(II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "from",
            "to"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lio/airlift/compress/zstd/NodeTable;->count:[I

    aget v1, v0, p1

    aput v1, v0, p2

    .line 44
    iget-object v0, p0, Lio/airlift/compress/zstd/NodeTable;->parents:[S

    aget-short v1, v0, p1

    aput-short v1, v0, p2

    .line 45
    iget-object v0, p0, Lio/airlift/compress/zstd/NodeTable;->symbols:[I

    aget v1, v0, p1

    aput v1, v0, p2

    .line 46
    iget-object v0, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    aget-byte p1, v0, p1

    aput-byte p1, v0, p2

    return-void
.end method

.method public reset()V
    .locals 2

    .line 35
    iget-object v0, p0, Lio/airlift/compress/zstd/NodeTable;->count:[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 36
    iget-object v0, p0, Lio/airlift/compress/zstd/NodeTable;->parents:[S

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([SS)V

    .line 37
    iget-object v0, p0, Lio/airlift/compress/zstd/NodeTable;->symbols:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 38
    iget-object v0, p0, Lio/airlift/compress/zstd/NodeTable;->numberOfBits:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    return-void
.end method
