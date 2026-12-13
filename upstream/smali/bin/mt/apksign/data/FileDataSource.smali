.class public Lbin/mt/apksign/data/FileDataSource;
.super Ljava/lang/Object;
.source "FileDataSource.java"

# interfaces
.implements Lbin/mt/apksign/data/DataSource;


# instance fields
.field private pos:J

.field private randomAccessFile:Lbin/io/RandomAccessFile;

.field private size:J

.field private start:J


# direct methods
.method constructor <init>(Lbin/io/RandomAccessFile;JJ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lbin/mt/apksign/data/FileDataSource;->randomAccessFile:Lbin/io/RandomAccessFile;

    .line 17
    iput-wide p2, p0, Lbin/mt/apksign/data/FileDataSource;->start:J

    .line 18
    iput-wide p4, p0, Lbin/mt/apksign/data/FileDataSource;->size:J

    return-void
.end method


# virtual methods
.method public copyTo(Ljava/io/OutputStream;J)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-virtual {p0}, Lbin/mt/apksign/data/FileDataSource;->remaining()J

    move-result-wide v0

    cmp-long v0, p2, v0

    if-gtz v0, :cond_2

    const/16 v0, 0x1000

    .line 41
    new-array v1, v0, [B

    .line 43
    iget-object v2, p0, Lbin/mt/apksign/data/FileDataSource;->randomAccessFile:Lbin/io/RandomAccessFile;

    iget-wide v3, p0, Lbin/mt/apksign/data/FileDataSource;->start:J

    iget-wide v5, p0, Lbin/mt/apksign/data/FileDataSource;->pos:J

    add-long/2addr v3, v5

    invoke-interface {v2, v3, v4}, Lbin/io/RandomAccessFile;->seek(J)V

    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

    if-lez v2, :cond_0

    .line 44
    iget-object v3, p0, Lbin/mt/apksign/data/FileDataSource;->randomAccessFile:Lbin/io/RandomAccessFile;

    int-to-long v4, v0

    invoke-static {p2, p3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    const/4 v5, 0x0

    invoke-interface {v3, v1, v5, v4}, Lbin/io/RandomAccessFile;->read([BII)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 45
    invoke-virtual {p1, v1, v5, v3}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v2, v3

    sub-long/2addr p2, v2

    .line 47
    iget-wide v4, p0, Lbin/mt/apksign/data/FileDataSource;->pos:J

    add-long/2addr v4, v2

    iput-wide v4, p0, Lbin/mt/apksign/data/FileDataSource;->pos:J

    goto :goto_0

    :cond_0
    if-nez v2, :cond_1

    return-void

    .line 50
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Remaining length: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 40
    :cond_2
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method public pos()J
    .locals 2

    .line 29
    iget-wide v0, p0, Lbin/mt/apksign/data/FileDataSource;->pos:J

    return-wide v0
.end method

.method public reset()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 34
    iput-wide v0, p0, Lbin/mt/apksign/data/FileDataSource;->pos:J

    return-void
.end method

.method public size()J
    .locals 2

    .line 24
    iget-wide v0, p0, Lbin/mt/apksign/data/FileDataSource;->size:J

    return-wide v0
.end method
