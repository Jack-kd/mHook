.class public Lcn/mhook/mhook/xposed/FilterXpInputStream;
.super Ljava/io/InputStream;
.source "FilterXpInputStream.java"


# instance fields
.field private final mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

.field private final mReadBuffer:[B

.field private final mStream:Ljava/io/InputStream;

.field private final mXposedBytes:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 10
    const-string/jumbo v0, "xposed"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mXposedBytes:[B

    const/4 v0, 0x6

    .line 11
    new-array v0, v0, [B

    iput-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mReadBuffer:[B

    .line 12
    new-instance v0, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    invoke-direct {v0}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;-><init>()V

    iput-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    .line 16
    iput-object p1, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mStream:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public available()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    return v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public declared-synchronized mark(I)V
    .locals 1

    monitor-enter p0

    .line 126
    :try_start_0
    iget-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mStream:Ljava/io/InputStream;

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->mark(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public markSupported()Z
    .locals 1

    .line 136
    iget-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    return v0
.end method

.method public read()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    int-to-byte v1, v0

    .line 24
    iget-object v2, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mReadBuffer:[B

    const/4 v3, 0x0

    const/4 v4, 0x1

    aget-byte v5, v2, v4

    aput-byte v5, v2, v3

    const/4 v3, 0x2

    .line 25
    aget-byte v5, v2, v3

    aput-byte v5, v2, v4

    const/4 v4, 0x3

    .line 26
    aget-byte v5, v2, v4

    aput-byte v5, v2, v3

    const/4 v3, 0x4

    .line 27
    aget-byte v5, v2, v3

    aput-byte v5, v2, v4

    const/4 v4, 0x5

    .line 28
    aget-byte v5, v2, v4

    aput-byte v5, v2, v3

    .line 29
    aput-byte v1, v2, v4

    .line 30
    iget-object v1, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mXposedBytes:[B

    invoke-static {v2, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v0, 0x61

    :cond_0
    return v0
.end method

.method public read([BII)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mStream:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p2

    const/4 p3, -0x1

    if-eq p2, p3, :cond_8

    .line 42
    iget-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    iget-object v1, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mReadBuffer:[B

    invoke-virtual {v0, v1}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;->write([B)V

    .line 43
    iget-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p2}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;->write([BII)V

    move v0, v1

    .line 45
    :goto_0
    iget-object v2, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    iget-object v3, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mXposedBytes:[B

    invoke-virtual {v2}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;->size()I

    move-result v4

    invoke-virtual {v2, v3, v0, v4}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;->indexOfBuff([BII)I

    move-result v0

    if-le v0, p3, :cond_0

    .line 46
    iget-object v2, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mXposedBytes:[B

    array-length v2, v2

    add-int/2addr v2, v0

    .line 48
    iget-object v3, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    invoke-virtual {v3}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;->getBuff()[B

    move-result-object v3

    const/16 v4, 0x78

    aput-byte v4, v3, v0

    .line 49
    iget-object v3, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    invoke-virtual {v3}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;->getBuff()[B

    move-result-object v3

    add-int/lit8 v5, v0, 0x1

    aput-byte v4, v3, v5

    .line 50
    iget-object v3, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    invoke-virtual {v3}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;->getBuff()[B

    move-result-object v3

    add-int/lit8 v5, v0, 0x2

    aput-byte v4, v3, v5

    .line 51
    iget-object v3, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    invoke-virtual {v3}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;->getBuff()[B

    move-result-object v3

    add-int/lit8 v5, v0, 0x3

    aput-byte v4, v3, v5

    .line 52
    iget-object v3, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    invoke-virtual {v3}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;->getBuff()[B

    move-result-object v3

    add-int/lit8 v5, v0, 0x4

    aput-byte v4, v3, v5

    .line 53
    iget-object v3, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    invoke-virtual {v3}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;->getBuff()[B

    move-result-object v3

    add-int/lit8 v0, v0, 0x5

    aput-byte v4, v3, v0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 p3, 0x6

    const/4 v0, 0x5

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ne p2, v5, :cond_1

    .line 56
    iget-object v6, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mReadBuffer:[B

    aget-byte v7, v6, v5

    aput-byte v7, v6, v1

    .line 57
    aget-byte v7, v6, v4

    aput-byte v7, v6, v5

    .line 58
    aget-byte v5, v6, v3

    aput-byte v5, v6, v4

    .line 59
    aget-byte v4, v6, v2

    aput-byte v4, v6, v3

    .line 60
    aget-byte v3, v6, v0

    aput-byte v3, v6, v2

    add-int/lit8 p2, p2, -0x1

    .line 61
    aget-byte p2, p1, p2

    aput-byte p2, v6, v0

    goto/16 :goto_1

    :cond_1
    if-ne p2, v4, :cond_2

    .line 63
    iget-object v6, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mReadBuffer:[B

    aget-byte v7, v6, v4

    aput-byte v7, v6, v1

    .line 64
    aget-byte v7, v6, v3

    aput-byte v7, v6, v5

    .line 65
    aget-byte v5, v6, v2

    aput-byte v5, v6, v4

    .line 66
    aget-byte v4, v6, v0

    aput-byte v4, v6, v3

    add-int/lit8 v3, p2, -0x2

    .line 67
    aget-byte v3, p1, v3

    aput-byte v3, v6, v2

    add-int/lit8 p2, p2, -0x1

    .line 68
    aget-byte p2, p1, p2

    aput-byte p2, v6, v0

    goto/16 :goto_1

    :cond_2
    if-ne p2, v3, :cond_3

    .line 70
    iget-object v6, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mReadBuffer:[B

    aget-byte v7, v6, v3

    aput-byte v7, v6, v1

    .line 71
    aget-byte v7, v6, v2

    aput-byte v7, v6, v5

    .line 72
    aget-byte v5, v6, v0

    aput-byte v5, v6, v4

    add-int/lit8 v4, p2, -0x3

    .line 73
    aget-byte v4, p1, v4

    aput-byte v4, v6, v3

    add-int/lit8 v3, p2, -0x2

    .line 74
    aget-byte v3, p1, v3

    aput-byte v3, v6, v2

    add-int/lit8 p2, p2, -0x1

    .line 75
    aget-byte p2, p1, p2

    aput-byte p2, v6, v0

    goto/16 :goto_1

    :cond_3
    if-ne p2, v2, :cond_4

    .line 77
    iget-object v6, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mReadBuffer:[B

    aget-byte v7, v6, v2

    aput-byte v7, v6, v1

    .line 78
    aget-byte v7, v6, v0

    aput-byte v7, v6, v5

    add-int/lit8 v5, p2, -0x4

    .line 79
    aget-byte v5, p1, v5

    aput-byte v5, v6, v4

    add-int/lit8 v4, p2, -0x3

    .line 80
    aget-byte v4, p1, v4

    aput-byte v4, v6, v3

    add-int/lit8 v3, p2, -0x2

    .line 81
    aget-byte v3, p1, v3

    aput-byte v3, v6, v2

    add-int/lit8 p2, p2, -0x1

    .line 82
    aget-byte p2, p1, p2

    aput-byte p2, v6, v0

    goto :goto_1

    :cond_4
    if-ne p2, v0, :cond_5

    .line 84
    iget-object v6, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mReadBuffer:[B

    aget-byte v7, v6, v0

    aput-byte v7, v6, v1

    add-int/lit8 v7, p2, -0x5

    .line 85
    aget-byte v7, p1, v7

    aput-byte v7, v6, v5

    add-int/lit8 v5, p2, -0x4

    .line 86
    aget-byte v5, p1, v5

    aput-byte v5, v6, v4

    add-int/lit8 v4, p2, -0x3

    .line 87
    aget-byte v4, p1, v4

    aput-byte v4, v6, v3

    add-int/lit8 v3, p2, -0x2

    .line 88
    aget-byte v3, p1, v3

    aput-byte v3, v6, v2

    add-int/lit8 p2, p2, -0x1

    .line 89
    aget-byte p2, p1, p2

    aput-byte p2, v6, v0

    goto :goto_1

    :cond_5
    if-eq p2, p3, :cond_6

    if-le p2, p3, :cond_7

    .line 91
    :cond_6
    iget-object v6, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mReadBuffer:[B

    add-int/lit8 v7, p2, -0x6

    aget-byte v7, p1, v7

    aput-byte v7, v6, v1

    add-int/lit8 v7, p2, -0x5

    .line 92
    aget-byte v7, p1, v7

    aput-byte v7, v6, v5

    add-int/lit8 v5, p2, -0x4

    .line 93
    aget-byte v5, p1, v5

    aput-byte v5, v6, v4

    add-int/lit8 v4, p2, -0x3

    .line 94
    aget-byte v4, p1, v4

    aput-byte v4, v6, v3

    add-int/lit8 v3, p2, -0x2

    .line 95
    aget-byte v3, p1, v3

    aput-byte v3, v6, v2

    add-int/lit8 p2, p2, -0x1

    .line 96
    aget-byte p2, p1, p2

    aput-byte p2, v6, v0

    .line 99
    :cond_7
    :goto_1
    iget-object p2, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    invoke-virtual {p2}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;->size()I

    move-result p2

    sub-int/2addr p2, p3

    .line 100
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p2}, Ljava/io/PrintStream;->println(I)V

    if-lez p2, :cond_8

    .line 102
    iget-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    invoke-virtual {v0}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;->getBuff()[B

    move-result-object v0

    invoke-static {v0, p3, p1, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 105
    :cond_8
    iget-object p1, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mBuffer:Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;

    invoke-virtual {p1}, Lcn/mhook/mhook/xposed/ByteArrayOutputStreamUtils;->releaseCache()V

    return p2
.end method

.method public declared-synchronized reset()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 131
    :try_start_0
    iget-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 132
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public skip(J)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    iget-object v0, p0, Lcn/mhook/mhook/xposed/FilterXpInputStream;->mStream:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide p1

    return-wide p1
.end method
