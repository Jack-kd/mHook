.class public Lbin/zip/CrcOutputStream;
.super Ljava/io/OutputStream;
.source "CrcOutputStream.java"


# instance fields
.field private count:J

.field private crc32:Ljava/util/zip/CRC32;

.field private os:Ljava/io/OutputStream;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 12
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    iput-object v0, p0, Lbin/zip/CrcOutputStream;->crc32:Ljava/util/zip/CRC32;

    const-wide/16 v0, 0x0

    .line 13
    iput-wide v0, p0, Lbin/zip/CrcOutputStream;->count:J

    .line 16
    iput-object p1, p0, Lbin/zip/CrcOutputStream;->os:Ljava/io/OutputStream;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lbin/zip/CrcOutputStream;->os:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method public getCount()J
    .locals 2

    .line 34
    iget-wide v0, p0, Lbin/zip/CrcOutputStream;->count:J

    return-wide v0
.end method

.method public getCrc()I
    .locals 2

    .line 38
    iget-object v0, p0, Lbin/zip/CrcOutputStream;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public write(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lbin/zip/CrcOutputStream;->os:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 29
    iget-object v0, p0, Lbin/zip/CrcOutputStream;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {v0, p1}, Ljava/util/zip/CRC32;->update(I)V

    .line 30
    iget-wide v0, p0, Lbin/zip/CrcOutputStream;->count:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lbin/zip/CrcOutputStream;->count:J

    return-void
.end method

.method public write([BII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lbin/zip/CrcOutputStream;->os:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 22
    iget-object v0, p0, Lbin/zip/CrcOutputStream;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/CRC32;->update([BII)V

    .line 23
    iget-wide p1, p0, Lbin/zip/CrcOutputStream;->count:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lbin/zip/CrcOutputStream;->count:J

    return-void
.end method
