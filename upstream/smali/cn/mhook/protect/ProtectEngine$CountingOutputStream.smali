.class Lcn/mhook/protect/ProtectEngine$CountingOutputStream;
.super Ljava/io/FilterOutputStream;
.source "ProtectEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/protect/ProtectEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CountingOutputStream"
.end annotation


# instance fields
.field private count:J


# direct methods
.method constructor <init>(Ljava/io/OutputStream;)V
    .locals 0

    .line 1554
    invoke-direct {p0, p1}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-void
.end method


# virtual methods
.method count()J
    .locals 2

    .line 1570
    iget-wide v0, p0, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count:J

    return-wide v0
.end method

.method public write(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1559
    iget-object v0, p0, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 1560
    iget-wide v0, p0, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count:J

    return-void
.end method

.method public write([BII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1565
    iget-object v0, p0, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 1566
    iget-wide p1, p0, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count:J

    return-void
.end method
