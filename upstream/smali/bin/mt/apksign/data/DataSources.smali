.class public Lbin/mt/apksign/data/DataSources;
.super Ljava/lang/Object;
.source "DataSources.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static align(Lbin/mt/apksign/data/DataSource;I)Lbin/mt/apksign/data/DataSource;
    .locals 4

    .line 22
    invoke-interface {p0}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v0

    int-to-long v2, p1

    .line 23
    rem-long/2addr v0, v2

    long-to-int v0, v0

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    sub-int/2addr p1, v0

    const/4 v0, 0x2

    .line 27
    new-array v0, v0, [Lbin/mt/apksign/data/DataSource;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    new-array p0, p1, [B

    invoke-static {p0}, Lbin/mt/apksign/data/DataSources;->fromData([B)Lbin/mt/apksign/data/DataSource;

    move-result-object p0

    const/4 p1, 0x1

    aput-object p0, v0, p1

    invoke-static {v0}, Lbin/mt/apksign/data/DataSources;->link([Lbin/mt/apksign/data/DataSource;)Lbin/mt/apksign/data/DataSource;

    move-result-object p0

    return-object p0
.end method

.method public static fromData([B)Lbin/mt/apksign/data/DataSource;
    .locals 2

    const/4 v0, 0x0

    .line 14
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lbin/mt/apksign/data/DataSources;->fromData([BII)Lbin/mt/apksign/data/DataSource;

    move-result-object p0

    return-object p0
.end method

.method public static fromData([BII)Lbin/mt/apksign/data/DataSource;
    .locals 1

    .line 18
    new-instance v0, Lbin/mt/apksign/data/ByteArrayDataSource;

    invoke-direct {v0, p0, p1, p2}, Lbin/mt/apksign/data/ByteArrayDataSource;-><init>([BII)V

    return-object v0
.end method

.method public static fromFile(Lbin/io/RandomAccessFile;JJ)Lbin/mt/apksign/data/DataSource;
    .locals 6

    .line 10
    new-instance v0, Lbin/mt/apksign/data/FileDataSource;

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    invoke-direct/range {v0 .. v5}, Lbin/mt/apksign/data/FileDataSource;-><init>(Lbin/io/RandomAccessFile;JJ)V

    return-object v0
.end method

.method public static varargs link([Lbin/mt/apksign/data/DataSource;)Lbin/mt/apksign/data/DataSource;
    .locals 1

    .line 31
    new-instance v0, Lbin/mt/apksign/data/ChainedDataSource;

    invoke-direct {v0, p0}, Lbin/mt/apksign/data/ChainedDataSource;-><init>([Lbin/mt/apksign/data/DataSource;)V

    return-object v0
.end method

.method public static varargs reset([Lbin/mt/apksign/data/DataSource;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p0, v1

    .line 36
    invoke-interface {v2}, Lbin/mt/apksign/data/DataSource;->reset()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
