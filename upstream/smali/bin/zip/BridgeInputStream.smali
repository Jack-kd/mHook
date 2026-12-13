.class public Lbin/zip/BridgeInputStream;
.super Ljava/io/InputStream;
.source "BridgeInputStream.java"


# instance fields
.field private final archive:Lbin/io/RandomAccessFile;

.field private loc:J

.field private remaining:J


# direct methods
.method public constructor <init>(Lbin/io/RandomAccessFile;JJ)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 17
    iput-object p1, p0, Lbin/zip/BridgeInputStream;->archive:Lbin/io/RandomAccessFile;

    .line 18
    iput-wide p4, p0, Lbin/zip/BridgeInputStream;->remaining:J

    .line 19
    iput-wide p2, p0, Lbin/zip/BridgeInputStream;->loc:J

    return-void
.end method


# virtual methods
.method public available()I
    .locals 4

    .line 34
    iget-wide v0, p0, Lbin/zip/BridgeInputStream;->remaining:J

    const-wide/32 v2, 0x7fffffff

    and-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public read()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    iget-wide v0, p0, Lbin/zip/BridgeInputStream;->remaining:J

    const-wide/16 v2, 0x1

    sub-long v4, v0, v2

    iput-wide v4, p0, Lbin/zip/BridgeInputStream;->remaining:J

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-gtz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 26
    :cond_0
    iget-object v0, p0, Lbin/zip/BridgeInputStream;->archive:Lbin/io/RandomAccessFile;

    monitor-enter v0

    .line 27
    :try_start_0
    iget-object v1, p0, Lbin/zip/BridgeInputStream;->archive:Lbin/io/RandomAccessFile;

    iget-wide v4, p0, Lbin/zip/BridgeInputStream;->loc:J

    add-long/2addr v2, v4

    iput-wide v2, p0, Lbin/zip/BridgeInputStream;->loc:J

    invoke-interface {v1, v4, v5}, Lbin/io/RandomAccessFile;->seek(J)V

    .line 28
    iget-object v1, p0, Lbin/zip/BridgeInputStream;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v1}, Lbin/io/RandomAccessFile;->read()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 29
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public read([BII)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    iget-wide v0, p0, Lbin/zip/BridgeInputStream;->remaining:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    if-gtz p3, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    int-to-long v2, p3

    cmp-long v2, v2, v0

    if-lez v2, :cond_2

    long-to-int p3, v0

    .line 50
    :cond_2
    iget-object v0, p0, Lbin/zip/BridgeInputStream;->archive:Lbin/io/RandomAccessFile;

    monitor-enter v0

    .line 51
    :try_start_0
    iget-object v1, p0, Lbin/zip/BridgeInputStream;->archive:Lbin/io/RandomAccessFile;

    iget-wide v2, p0, Lbin/zip/BridgeInputStream;->loc:J

    invoke-interface {v1, v2, v3}, Lbin/io/RandomAccessFile;->seek(J)V

    .line 52
    iget-object v1, p0, Lbin/zip/BridgeInputStream;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v1, p1, p2, p3}, Lbin/io/RandomAccessFile;->read([BII)I

    move-result p1

    .line 53
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p1, :cond_3

    .line 55
    iget-wide p2, p0, Lbin/zip/BridgeInputStream;->loc:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lbin/zip/BridgeInputStream;->loc:J

    .line 56
    iget-wide p2, p0, Lbin/zip/BridgeInputStream;->remaining:J

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lbin/zip/BridgeInputStream;->remaining:J

    :cond_3
    return p1

    :catchall_0
    move-exception p1

    .line 53
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
