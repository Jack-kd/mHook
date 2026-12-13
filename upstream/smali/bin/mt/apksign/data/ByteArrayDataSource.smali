.class public Lbin/mt/apksign/data/ByteArrayDataSource;
.super Ljava/lang/Object;
.source "ByteArrayDataSource.java"

# interfaces
.implements Lbin/mt/apksign/data/DataSource;


# instance fields
.field private data:[B

.field private pos:I

.field private size:I

.field private start:I


# direct methods
.method constructor <init>([BII)V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    add-int v0, p2, p3

    .line 14
    array-length v1, p1

    if-gt v0, v1, :cond_0

    .line 16
    iput-object p1, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->data:[B

    .line 17
    iput p2, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->start:I

    .line 18
    iput p3, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->size:I

    const/4 p1, 0x0

    .line 19
    iput p1, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->pos:I

    return-void

    .line 15
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method


# virtual methods
.method public copyTo(Ljava/io/OutputStream;J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-virtual {p0}, Lbin/mt/apksign/data/ByteArrayDataSource;->remaining()J

    move-result-wide v0

    cmp-long v0, p2, v0

    if-gtz v0, :cond_0

    .line 41
    iget-object v0, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->data:[B

    iget v1, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->start:I

    iget v2, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->pos:I

    add-int/2addr v1, v2

    long-to-int v2, p2

    invoke-virtual {p1, v0, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 42
    iget p1, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->pos:I

    int-to-long v0, p1

    add-long/2addr v0, p2

    long-to-int p1, v0

    iput p1, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->pos:I

    return-void

    .line 40
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method public getBuffer()[B
    .locals 1

    .line 46
    iget-object v0, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->data:[B

    return-object v0
.end method

.method public getStart()I
    .locals 1

    .line 50
    iget v0, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->start:I

    return v0
.end method

.method public pos()J
    .locals 2

    .line 29
    iget v0, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->pos:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->pos:I

    return-void
.end method

.method public size()J
    .locals 2

    .line 24
    iget v0, p0, Lbin/mt/apksign/data/ByteArrayDataSource;->size:I

    int-to-long v0, v0

    return-wide v0
.end method
