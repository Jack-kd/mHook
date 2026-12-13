.class Lio/airlift/compress/zstd/RepeatedOffsets;
.super Ljava/lang/Object;
.source "RepeatedOffsets.java"


# instance fields
.field private offset0:I

.field private offset1:I

.field private tempOffset0:I

.field private tempOffset1:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 18
    iput v0, p0, Lio/airlift/compress/zstd/RepeatedOffsets;->offset0:I

    const/4 v0, 0x4

    .line 19
    iput v0, p0, Lio/airlift/compress/zstd/RepeatedOffsets;->offset1:I

    return-void
.end method


# virtual methods
.method public commit()V
    .locals 1

    .line 46
    iget v0, p0, Lio/airlift/compress/zstd/RepeatedOffsets;->tempOffset0:I

    iput v0, p0, Lio/airlift/compress/zstd/RepeatedOffsets;->offset0:I

    .line 47
    iget v0, p0, Lio/airlift/compress/zstd/RepeatedOffsets;->tempOffset1:I

    iput v0, p0, Lio/airlift/compress/zstd/RepeatedOffsets;->offset1:I

    return-void
.end method

.method public getOffset0()I
    .locals 1

    .line 26
    iget v0, p0, Lio/airlift/compress/zstd/RepeatedOffsets;->offset0:I

    return v0
.end method

.method public getOffset1()I
    .locals 1

    .line 31
    iget v0, p0, Lio/airlift/compress/zstd/RepeatedOffsets;->offset1:I

    return v0
.end method

.method public saveOffset0(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "offset"
        }
    .end annotation

    .line 36
    iput p1, p0, Lio/airlift/compress/zstd/RepeatedOffsets;->tempOffset0:I

    return-void
.end method

.method public saveOffset1(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "offset"
        }
    .end annotation

    .line 41
    iput p1, p0, Lio/airlift/compress/zstd/RepeatedOffsets;->tempOffset1:I

    return-void
.end method
