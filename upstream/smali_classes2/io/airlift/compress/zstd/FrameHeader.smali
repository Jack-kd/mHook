.class Lio/airlift/compress/zstd/FrameHeader;
.super Ljava/lang/Object;
.source "FrameHeader.java"


# instance fields
.field final contentSize:J

.field final dictionaryId:J

.field final hasChecksum:Z

.field final headerSize:J

.field final windowSize:I


# direct methods
.method public constructor <init>(JIJJZ)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "headerSize",
            "windowSize",
            "contentSize",
            "dictionaryId",
            "hasChecksum"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-gez p3, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v0, p4, v0

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 33
    :goto_1
    const-string v1, "Invalid frame header: contentSize or windowSize must be set"

    invoke-static {v0, v1}, Lio/airlift/compress/zstd/Util;->checkState(ZLjava/lang/String;)V

    .line 34
    iput-wide p1, p0, Lio/airlift/compress/zstd/FrameHeader;->headerSize:J

    .line 35
    iput p3, p0, Lio/airlift/compress/zstd/FrameHeader;->windowSize:I

    .line 36
    iput-wide p4, p0, Lio/airlift/compress/zstd/FrameHeader;->contentSize:J

    .line 37
    iput-wide p6, p0, Lio/airlift/compress/zstd/FrameHeader;->dictionaryId:J

    .line 38
    iput-boolean p8, p0, Lio/airlift/compress/zstd/FrameHeader;->hasChecksum:Z

    return-void
.end method


# virtual methods
.method public computeRequiredOutputBufferLookBackSize()I
    .locals 4

    .line 43
    iget-wide v0, p0, Lio/airlift/compress/zstd/FrameHeader;->contentSize:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    .line 44
    iget v0, p0, Lio/airlift/compress/zstd/FrameHeader;->windowSize:I

    return v0

    .line 46
    :cond_0
    iget v2, p0, Lio/airlift/compress/zstd/FrameHeader;->windowSize:I

    if-gez v2, :cond_1

    .line 47
    invoke-static {v0, v1}, Ljava/lang/Math;->toIntExact(J)I

    move-result v0

    return v0

    :cond_1
    int-to-long v2, v2

    .line 49
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toIntExact(J)I

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "o"
        }
    .end annotation

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 58
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 61
    :cond_1
    check-cast p1, Lio/airlift/compress/zstd/FrameHeader;

    .line 62
    iget-wide v2, p0, Lio/airlift/compress/zstd/FrameHeader;->headerSize:J

    iget-wide v4, p1, Lio/airlift/compress/zstd/FrameHeader;->headerSize:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    iget v2, p0, Lio/airlift/compress/zstd/FrameHeader;->windowSize:I

    iget v3, p1, Lio/airlift/compress/zstd/FrameHeader;->windowSize:I

    if-ne v2, v3, :cond_2

    iget-wide v2, p0, Lio/airlift/compress/zstd/FrameHeader;->contentSize:J

    iget-wide v4, p1, Lio/airlift/compress/zstd/FrameHeader;->contentSize:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    iget-wide v2, p0, Lio/airlift/compress/zstd/FrameHeader;->dictionaryId:J

    iget-wide v4, p1, Lio/airlift/compress/zstd/FrameHeader;->dictionaryId:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    iget-boolean v2, p0, Lio/airlift/compress/zstd/FrameHeader;->hasChecksum:Z

    iget-boolean p1, p1, Lio/airlift/compress/zstd/FrameHeader;->hasChecksum:Z

    if-ne v2, p1, :cond_2

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public hashCode()I
    .locals 5

    .line 72
    iget-wide v0, p0, Lio/airlift/compress/zstd/FrameHeader;->headerSize:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget v1, p0, Lio/airlift/compress/zstd/FrameHeader;->windowSize:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-wide v2, p0, Lio/airlift/compress/zstd/FrameHeader;->contentSize:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-wide v3, p0, Lio/airlift/compress/zstd/FrameHeader;->dictionaryId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-boolean v4, p0, Lio/airlift/compress/zstd/FrameHeader;->hasChecksum:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 78
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "FrameHeader["

    const-string v2, "]"

    const-string v3, ", "

    invoke-direct {v0, v3, v1, v2}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "headerSize="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lio/airlift/compress/zstd/FrameHeader;->headerSize:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 79
    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "windowSize="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lio/airlift/compress/zstd/FrameHeader;->windowSize:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 80
    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "contentSize="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lio/airlift/compress/zstd/FrameHeader;->contentSize:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 81
    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "dictionaryId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lio/airlift/compress/zstd/FrameHeader;->dictionaryId:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 82
    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "hasChecksum="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lio/airlift/compress/zstd/FrameHeader;->hasChecksum:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 83
    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Ljava/util/StringJoiner;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
