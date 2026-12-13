.class public Lbin/zip/BridgeOutputStream;
.super Ljava/io/OutputStream;
.source "BridgeOutputStream.java"


# instance fields
.field private final archive:Lbin/io/RandomAccessFile;

.field private count:J


# direct methods
.method public constructor <init>(Lbin/io/RandomAccessFile;)V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const-wide/16 v0, 0x0

    .line 13
    iput-wide v0, p0, Lbin/zip/BridgeOutputStream;->count:J

    .line 16
    iput-object p1, p0, Lbin/zip/BridgeOutputStream;->archive:Lbin/io/RandomAccessFile;

    return-void
.end method


# virtual methods
.method public getCount()J
    .locals 2

    .line 34
    iget-wide v0, p0, Lbin/zip/BridgeOutputStream;->count:J

    return-wide v0
.end method

.method public write(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lbin/zip/BridgeOutputStream;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0, p1}, Lbin/io/RandomAccessFile;->write(I)V

    .line 30
    iget-wide v0, p0, Lbin/zip/BridgeOutputStream;->count:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lbin/zip/BridgeOutputStream;->count:J

    return-void
.end method

.method public write([BII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-lez p3, :cond_0

    .line 22
    iget-object v0, p0, Lbin/zip/BridgeOutputStream;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0, p1, p2, p3}, Lbin/io/RandomAccessFile;->write([BII)V

    .line 23
    iget-wide p1, p0, Lbin/zip/BridgeOutputStream;->count:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lbin/zip/BridgeOutputStream;->count:J

    :cond_0
    return-void
.end method
