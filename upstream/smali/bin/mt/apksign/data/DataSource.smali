.class public interface abstract Lbin/mt/apksign/data/DataSource;
.super Ljava/lang/Object;
.source "DataSource.java"


# virtual methods
.method public align(I)Lbin/mt/apksign/data/DataSource;
    .locals 0

    .line 55
    invoke-static {p0, p1}, Lbin/mt/apksign/data/DataSources;->align(Lbin/mt/apksign/data/DataSource;I)Lbin/mt/apksign/data/DataSource;

    move-result-object p1

    return-object p1
.end method

.method public copyTo(Lbin/io/RandomAccessFile;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    new-instance v0, Lbin/mt/apksign/data/DataSource$2;

    invoke-direct {v0, p0, p1}, Lbin/mt/apksign/data/DataSource$2;-><init>(Lbin/mt/apksign/data/DataSource;Lbin/io/RandomAccessFile;)V

    .line 51
    invoke-interface {p0, v0, p2, p3}, Lbin/mt/apksign/data/DataSource;->copyTo(Ljava/io/OutputStream;J)V

    return-void
.end method

.method public abstract copyTo(Ljava/io/OutputStream;J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public copyTo(Ljava/security/MessageDigest;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    new-instance v0, Lbin/mt/apksign/data/DataSource$1;

    invoke-direct {v0, p0, p1}, Lbin/mt/apksign/data/DataSource$1;-><init>(Lbin/mt/apksign/data/DataSource;Ljava/security/MessageDigest;)V

    .line 36
    invoke-interface {p0, v0, p2, p3}, Lbin/mt/apksign/data/DataSource;->copyTo(Ljava/io/OutputStream;J)V

    return-void
.end method

.method public abstract pos()J
.end method

.method public remaining()J
    .locals 4

    .line 17
    invoke-interface {p0}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v0

    invoke-interface {p0}, Lbin/mt/apksign/data/DataSource;->pos()J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public abstract reset()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract size()J
.end method

.method public toMemory()Lbin/mt/apksign/data/ByteArrayDataSource;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-interface {p0}, Lbin/mt/apksign/data/DataSource;->remaining()J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    .line 63
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    long-to-int v3, v0

    invoke-direct {v2, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 64
    invoke-interface {p0, v2, v0, v1}, Lbin/mt/apksign/data/DataSource;->copyTo(Ljava/io/OutputStream;J)V

    .line 65
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Lbin/mt/apksign/data/DataSources;->fromData([B)Lbin/mt/apksign/data/DataSource;

    move-result-object v0

    check-cast v0, Lbin/mt/apksign/data/ByteArrayDataSource;

    return-object v0

    .line 61
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Data too large"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
