.class Lbin/io/FragmentRandomAccessData;
.super Ljava/lang/Object;
.source "FragmentRandomAccessData.java"

# interfaces
.implements Lbin/io/RandomAccessData;


# instance fields
.field private final length:J

.field private final offset:J

.field private pos:J

.field private final randomAccessData:Lbin/io/RandomAccessData;


# direct methods
.method public constructor <init>(Lbin/io/RandomAccessData;JJ)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lbin/io/FragmentRandomAccessData;->randomAccessData:Lbin/io/RandomAccessData;

    .line 16
    iput-wide p2, p0, Lbin/io/FragmentRandomAccessData;->offset:J

    .line 17
    iput-wide p4, p0, Lbin/io/FragmentRandomAccessData;->length:J

    .line 18
    invoke-interface {p1}, Lbin/io/RandomAccessData;->length()J

    move-result-wide v0

    add-long v2, p2, p4

    cmp-long p1, v2, v0

    if-gtz p1, :cond_0

    const-wide/16 p1, 0x0

    .line 22
    invoke-virtual {p0, p1, p2}, Lbin/io/FragmentRandomAccessData;->seek(J)V

    return-void

    .line 20
    :cond_0
    new-instance p1, Ljava/io/IOException;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    filled-new-array {p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "fragment.offset=%d, fragment.length=%d, data.length=%d"

    invoke-static {p3, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lbin/io/FragmentRandomAccessData;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v0}, Lbin/io/RandomAccessData;->close()V

    return-void
.end method

.method public getAnotherInSameParent(Ljava/lang/String;)Lbin/io/RandomAccessData;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unsupported"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getName()Ljava/lang/String;
    .locals 3

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lbin/io/FragmentRandomAccessData;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v1}, Lbin/io/RandomAccessData;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-Fragment("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lbin/io/FragmentRandomAccessData;->offset:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lbin/io/FragmentRandomAccessData;->length:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public length()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    iget-wide v0, p0, Lbin/io/FragmentRandomAccessData;->length:J

    return-wide v0
.end method

.method public newSameInstance()Lbin/io/RandomAccessData;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    new-instance v0, Lbin/io/FragmentRandomAccessData;

    iget-object v1, p0, Lbin/io/FragmentRandomAccessData;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v1}, Lbin/io/RandomAccessData;->newSameInstance()Lbin/io/RandomAccessData;

    move-result-object v1

    iget-wide v2, p0, Lbin/io/FragmentRandomAccessData;->offset:J

    iget-wide v4, p0, Lbin/io/FragmentRandomAccessData;->length:J

    invoke-direct/range {v0 .. v5}, Lbin/io/FragmentRandomAccessData;-><init>(Lbin/io/RandomAccessData;JJ)V

    return-object v0
.end method

.method public position()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    iget-wide v0, p0, Lbin/io/FragmentRandomAccessData;->pos:J

    return-wide v0
.end method

.method public read([BII)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    iget-wide v0, p0, Lbin/io/FragmentRandomAccessData;->length:J

    iget-wide v2, p0, Lbin/io/FragmentRandomAccessData;->pos:J

    sub-long/2addr v0, v2

    int-to-long v2, p3

    cmp-long v2, v2, v0

    if-lez v2, :cond_1

    const-wide/16 v2, 0x0

    cmp-long p3, v0, v2

    if-gtz p3, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    long-to-int p3, v0

    .line 40
    :cond_1
    iget-object v0, p0, Lbin/io/FragmentRandomAccessData;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v0, p1, p2, p3}, Lbin/io/RandomAccessData;->read([BII)I

    move-result p1

    if-lez p1, :cond_2

    .line 42
    iget-wide p2, p0, Lbin/io/FragmentRandomAccessData;->pos:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lbin/io/FragmentRandomAccessData;->pos:J

    :cond_2
    return p1
.end method

.method public seek(J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    iget-object v0, p0, Lbin/io/FragmentRandomAccessData;->randomAccessData:Lbin/io/RandomAccessData;

    iget-wide v1, p0, Lbin/io/FragmentRandomAccessData;->offset:J

    add-long/2addr p1, v1

    invoke-interface {v0, p1, p2}, Lbin/io/RandomAccessData;->seek(J)V

    .line 28
    iget-object p1, p0, Lbin/io/FragmentRandomAccessData;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {p1}, Lbin/io/RandomAccessData;->position()J

    move-result-wide p1

    iget-wide v0, p0, Lbin/io/FragmentRandomAccessData;->offset:J

    sub-long/2addr p1, v0

    iput-wide p1, p0, Lbin/io/FragmentRandomAccessData;->pos:J

    return-void
.end method

.method public setLength(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    new-instance p1, Ljava/io/IOException;

    const-string p2, "FragmentRandomAccessData is readonly"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public sync()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lbin/io/FragmentRandomAccessData;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v0}, Lbin/io/RandomAccessData;->sync()V

    return-void
.end method

.method public write([BII)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    new-instance p1, Ljava/io/IOException;

    const-string p2, "FragmentRandomAccessData is readonly"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
