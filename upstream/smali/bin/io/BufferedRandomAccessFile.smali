.class public final Lbin/io/BufferedRandomAccessFile;
.super Ljava/lang/Object;
.source "BufferedRandomAccessFile.java"

# interfaces
.implements Lbin/io/RandomAccessFile;


# static fields
.field private static final BuffMask_:J = -0x20000L

.field private static final BuffSz_:I = 0x20000

.field private static final LogBuffSz_:I = 0x11


# instance fields
.field private buff_:[B

.field private closed_:Z

.field private curr_:J

.field private dirty_:Z

.field private diskPos_:J

.field private hi_:J

.field private hitEOF_:Z

.field private lo_:J

.field private maxHi_:J

.field private randomAccessData:Lbin/io/RandomAccessData;

.field private randomAccessDataLength:J


# direct methods
.method constructor <init>(Lbin/io/RandomAccessData;)V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 34
    iput-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessDataLength:J

    .line 42
    iput-object p1, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessData:Lbin/io/RandomAccessData;

    .line 43
    invoke-direct {p0}, Lbin/io/BufferedRandomAccessFile;->init()V

    return-void
.end method

.method private fillBuffer()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 296
    iget-object v0, p0, Lbin/io/BufferedRandomAccessFile;->buff_:[B

    array-length v0, v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-lez v0, :cond_1

    .line 298
    iget-object v3, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessData:Lbin/io/RandomAccessData;

    iget-object v4, p0, Lbin/io/BufferedRandomAccessFile;->buff_:[B

    invoke-interface {v3, v4, v2, v0}, Lbin/io/RandomAccessData;->read([BII)I

    move-result v3

    if-gez v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr v2, v3

    sub-int/2addr v0, v3

    goto :goto_0

    .line 304
    :cond_1
    :goto_1
    iget-object v0, p0, Lbin/io/BufferedRandomAccessFile;->buff_:[B

    array-length v3, v0

    if-ge v2, v3, :cond_2

    const/4 v1, 0x1

    :cond_2
    iput-boolean v1, p0, Lbin/io/BufferedRandomAccessFile;->hitEOF_:Z

    if-eqz v1, :cond_3

    .line 306
    array-length v1, v0

    const/4 v3, -0x1

    invoke-static {v0, v2, v1, v3}, Ljava/util/Arrays;->fill([BIIB)V

    .line 308
    :cond_3
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->diskPos_:J

    int-to-long v3, v2

    add-long/2addr v0, v3

    iput-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->diskPos_:J

    return v2
.end method

.method private flushBuffer()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 276
    iget-boolean v0, p0, Lbin/io/BufferedRandomAccessFile;->dirty_:Z

    if-eqz v0, :cond_1

    .line 277
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->diskPos_:J

    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->lo_:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 278
    iget-object v0, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v0, v2, v3}, Lbin/io/RandomAccessData;->seek(J)V

    .line 279
    :cond_0
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->lo_:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    .line 280
    iget-object v1, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessData:Lbin/io/RandomAccessData;

    iget-object v2, p0, Lbin/io/BufferedRandomAccessFile;->buff_:[B

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3, v0}, Lbin/io/RandomAccessData;->write([BII)V

    .line 281
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iput-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->diskPos_:J

    .line 282
    iput-boolean v3, p0, Lbin/io/BufferedRandomAccessFile;->dirty_:Z

    .line 283
    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessDataLength:J

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 284
    iput-wide v4, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessDataLength:J

    :cond_1
    return-void
.end method

.method private getRandomAccessDataLength()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessDataLength:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 156
    iget-object v0, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v0}, Lbin/io/RandomAccessData;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessDataLength:J

    .line 158
    :cond_0
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessDataLength:J

    return-wide v0
.end method

.method private init()V
    .locals 5

    const/4 v0, 0x0

    .line 47
    iput-boolean v0, p0, Lbin/io/BufferedRandomAccessFile;->closed_:Z

    iput-boolean v0, p0, Lbin/io/BufferedRandomAccessFile;->dirty_:Z

    const-wide/16 v1, 0x0

    .line 48
    iput-wide v1, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    iput-wide v1, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iput-wide v1, p0, Lbin/io/BufferedRandomAccessFile;->lo_:J

    const/high16 v3, 0x20000

    .line 49
    new-array v3, v3, [B

    iput-object v3, p0, Lbin/io/BufferedRandomAccessFile;->buff_:[B

    const-wide/32 v3, 0x20000

    .line 50
    iput-wide v3, p0, Lbin/io/BufferedRandomAccessFile;->maxHi_:J

    .line 51
    iput-boolean v0, p0, Lbin/io/BufferedRandomAccessFile;->hitEOF_:Z

    .line 52
    iput-wide v1, p0, Lbin/io/BufferedRandomAccessFile;->diskPos_:J

    return-void
.end method

.method private writeAtMost([BII)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 317
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    .line 318
    iget-boolean v4, p0, Lbin/io/BufferedRandomAccessFile;->hitEOF_:Z

    if-eqz v4, :cond_0

    iget-wide v4, p0, Lbin/io/BufferedRandomAccessFile;->maxHi_:J

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    .line 320
    iput-wide v4, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    goto :goto_0

    .line 323
    :cond_0
    invoke-virtual {p0, v0, v1}, Lbin/io/BufferedRandomAccessFile;->seek(J)V

    .line 324
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    .line 326
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->maxHi_:J

    iput-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    .line 330
    :cond_1
    :goto_0
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 331
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->lo_:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    .line 332
    iget-object v1, p0, Lbin/io/BufferedRandomAccessFile;->buff_:[B

    invoke-static {p1, p2, v1, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 333
    iget-wide p1, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    return p3
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 264
    invoke-virtual {p0}, Lbin/io/BufferedRandomAccessFile;->flush()V

    const/4 v0, 0x1

    .line 265
    iput-boolean v0, p0, Lbin/io/BufferedRandomAccessFile;->closed_:Z

    .line 266
    iget-object v0, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v0}, Lbin/io/RandomAccessData;->close()V

    return-void
.end method

.method public flush()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 259
    invoke-direct {p0}, Lbin/io/BufferedRandomAccessFile;->flushBuffer()V

    return-void
.end method

.method public getAnotherInSameParent(Ljava/lang/String;)Lbin/io/RandomAccessFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 244
    new-instance v0, Lbin/io/BufferedRandomAccessFile;

    iget-object v1, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v1, p1}, Lbin/io/RandomAccessData;->getAnotherInSameParent(Ljava/lang/String;)Lbin/io/RandomAccessData;

    move-result-object p1

    invoke-direct {v0, p1}, Lbin/io/BufferedRandomAccessFile;-><init>(Lbin/io/RandomAccessData;)V

    return-object v0
.end method

.method public getFilePointer()J
    .locals 2

    .line 234
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 239
    iget-object v0, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v0}, Lbin/io/RandomAccessData;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isClosed()Z
    .locals 1

    .line 271
    iget-boolean v0, p0, Lbin/io/BufferedRandomAccessFile;->closed_:Z

    return v0
.end method

.method public length()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    invoke-direct {p0}, Lbin/io/BufferedRandomAccessFile;->getRandomAccessDataLength()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public newFragment(JJ)Lbin/io/RandomAccessFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 254
    new-instance v0, Lbin/io/BufferedRandomAccessFile;

    iget-object v1, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v1, p1, p2, p3, p4}, Lbin/io/RandomAccessData;->newFragment(JJ)Lbin/io/RandomAccessData;

    move-result-object p1

    invoke-direct {v0, p1}, Lbin/io/BufferedRandomAccessFile;-><init>(Lbin/io/RandomAccessData;)V

    return-object v0
.end method

.method public newSameInstance()Lbin/io/RandomAccessFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 249
    new-instance v0, Lbin/io/BufferedRandomAccessFile;

    iget-object v1, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v1}, Lbin/io/RandomAccessData;->newSameInstance()Lbin/io/RandomAccessData;

    move-result-object v1

    invoke-direct {v0, v1}, Lbin/io/BufferedRandomAccessFile;-><init>(Lbin/io/RandomAccessData;)V

    return-object v0
.end method

.method public read()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    cmp-long v2, v0, v2

    if-ltz v2, :cond_1

    .line 95
    iget-boolean v2, p0, Lbin/io/BufferedRandomAccessFile;->hitEOF_:Z

    const/4 v3, -0x1

    if-eqz v2, :cond_0

    return v3

    .line 99
    :cond_0
    invoke-virtual {p0, v0, v1}, Lbin/io/BufferedRandomAccessFile;->seek(J)V

    .line 100
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iget-wide v4, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    cmp-long v0, v0, v4

    if-nez v0, :cond_1

    return v3

    .line 103
    :cond_1
    iget-object v0, p0, Lbin/io/BufferedRandomAccessFile;->buff_:[B

    iget-wide v1, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iget-wide v3, p0, Lbin/io/BufferedRandomAccessFile;->lo_:J

    sub-long v3, v1, v3

    long-to-int v3, v3

    aget-byte v0, v0, v3

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    .line 104
    iput-wide v1, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 110
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lbin/io/BufferedRandomAccessFile;->read([BII)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    cmp-long v2, v0, v2

    if-ltz v2, :cond_1

    .line 118
    iget-boolean v2, p0, Lbin/io/BufferedRandomAccessFile;->hitEOF_:Z

    const/4 v3, -0x1

    if-eqz v2, :cond_0

    return v3

    .line 122
    :cond_0
    invoke-virtual {p0, v0, v1}, Lbin/io/BufferedRandomAccessFile;->seek(J)V

    .line 123
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iget-wide v4, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    cmp-long v0, v0, v4

    if-nez v0, :cond_1

    return v3

    .line 126
    :cond_1
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 127
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->lo_:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    .line 128
    iget-object v1, p0, Lbin/io/BufferedRandomAccessFile;->buff_:[B

    invoke-static {v1, v0, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 129
    iget-wide p1, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    return p3
.end method

.method public readFully([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 135
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lbin/io/BufferedRandomAccessFile;->readFully([BII)V

    return-void
.end method

.method public readFully([BII)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :cond_0
    add-int v1, p2, v0

    sub-int v2, p3, v0

    .line 142
    invoke-virtual {p0, p1, v1, v2}, Lbin/io/BufferedRandomAccessFile;->read([BII)I

    move-result v1

    if-ltz v1, :cond_1

    add-int/2addr v0, v1

    if-lt v0, p3, :cond_0

    return-void

    .line 144
    :cond_1
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method public seek(J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 190
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    cmp-long v0, p1, v0

    if-gez v0, :cond_1

    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->lo_:J

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    goto :goto_0

    .line 203
    :cond_0
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    cmp-long v0, p1, v0

    if-gez v0, :cond_3

    .line 205
    invoke-direct {p0}, Lbin/io/BufferedRandomAccessFile;->flushBuffer()V

    goto :goto_1

    .line 192
    :cond_1
    :goto_0
    invoke-direct {p0}, Lbin/io/BufferedRandomAccessFile;->flushBuffer()V

    const-wide/32 v0, -0x20000

    and-long/2addr v0, p1

    .line 193
    iput-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->lo_:J

    .line 194
    iget-object v2, p0, Lbin/io/BufferedRandomAccessFile;->buff_:[B

    array-length v2, v2

    int-to-long v2, v2

    add-long/2addr v2, v0

    iput-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->maxHi_:J

    .line 195
    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->diskPos_:J

    cmp-long v2, v2, v0

    if-eqz v2, :cond_2

    .line 196
    iget-object v2, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v2, v0, v1}, Lbin/io/RandomAccessData;->seek(J)V

    .line 197
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->lo_:J

    iput-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->diskPos_:J

    .line 199
    :cond_2
    invoke-direct {p0}, Lbin/io/BufferedRandomAccessFile;->fillBuffer()I

    move-result v0

    .line 200
    iget-wide v1, p0, Lbin/io/BufferedRandomAccessFile;->lo_:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    .line 208
    :cond_3
    :goto_1
    iput-wide p1, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    return-void
.end method

.method public setLength(J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    invoke-direct {p0}, Lbin/io/BufferedRandomAccessFile;->flushBuffer()V

    .line 164
    iget-object v0, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v0, p1, p2}, Lbin/io/RandomAccessData;->setLength(J)V

    .line 165
    iput-wide p1, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessDataLength:J

    .line 166
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    cmp-long v0, v0, p1

    if-lez v0, :cond_0

    .line 167
    iput-wide p1, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    .line 169
    :cond_0
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->diskPos_:J

    cmp-long v0, v0, p1

    if-lez v0, :cond_1

    .line 170
    iget-object v0, p0, Lbin/io/BufferedRandomAccessFile;->randomAccessData:Lbin/io/RandomAccessData;

    invoke-interface {v0, p1, p2}, Lbin/io/RandomAccessData;->seek(J)V

    .line 171
    iput-wide p1, p0, Lbin/io/BufferedRandomAccessFile;->diskPos_:J

    :cond_1
    const-wide/16 p1, 0x0

    .line 175
    iput-wide p1, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    iput-wide p1, p0, Lbin/io/BufferedRandomAccessFile;->lo_:J

    .line 176
    iget-wide p1, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    invoke-virtual {p0, p1, p2}, Lbin/io/BufferedRandomAccessFile;->seek(J)V

    return-void
.end method

.method public skipBytes(I)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-gtz p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 220
    :cond_0
    invoke-virtual {p0}, Lbin/io/BufferedRandomAccessFile;->getFilePointer()J

    move-result-wide v0

    .line 221
    invoke-virtual {p0}, Lbin/io/BufferedRandomAccessFile;->length()J

    move-result-wide v2

    int-to-long v4, p1

    add-long/2addr v4, v0

    cmp-long p1, v4, v2

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    move-wide v2, v4

    .line 226
    :goto_0
    invoke-virtual {p0, v2, v3}, Lbin/io/BufferedRandomAccessFile;->seek(J)V

    sub-long/2addr v2, v0

    long-to-int p1, v2

    return p1
.end method

.method public write(I)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    cmp-long v4, v0, v2

    const-wide/16 v5, 0x1

    if-ltz v4, :cond_1

    .line 58
    iget-boolean v4, p0, Lbin/io/BufferedRandomAccessFile;->hitEOF_:Z

    if-eqz v4, :cond_0

    iget-wide v7, p0, Lbin/io/BufferedRandomAccessFile;->maxHi_:J

    cmp-long v4, v2, v7

    if-gez v4, :cond_0

    add-long/2addr v2, v5

    .line 60
    iput-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    goto :goto_0

    .line 63
    :cond_0
    invoke-virtual {p0, v0, v1}, Lbin/io/BufferedRandomAccessFile;->seek(J)V

    .line 64
    iget-wide v0, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iget-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    add-long/2addr v2, v5

    .line 66
    iput-wide v2, p0, Lbin/io/BufferedRandomAccessFile;->hi_:J

    .line 70
    :cond_1
    :goto_0
    iget-object v0, p0, Lbin/io/BufferedRandomAccessFile;->buff_:[B

    iget-wide v1, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    iget-wide v3, p0, Lbin/io/BufferedRandomAccessFile;->lo_:J

    sub-long v3, v1, v3

    long-to-int v3, v3

    int-to-byte p1, p1

    aput-byte p1, v0, v3

    add-long/2addr v1, v5

    .line 71
    iput-wide v1, p0, Lbin/io/BufferedRandomAccessFile;->curr_:J

    const/4 p1, 0x1

    .line 72
    iput-boolean p1, p0, Lbin/io/BufferedRandomAccessFile;->dirty_:Z

    return-void
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 77
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lbin/io/BufferedRandomAccessFile;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-lez p3, :cond_0

    .line 83
    invoke-direct {p0, p1, p2, p3}, Lbin/io/BufferedRandomAccessFile;->writeAtMost([BII)I

    move-result v0

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    const/4 v0, 0x1

    .line 86
    iput-boolean v0, p0, Lbin/io/BufferedRandomAccessFile;->dirty_:Z

    goto :goto_0

    :cond_0
    return-void
.end method
