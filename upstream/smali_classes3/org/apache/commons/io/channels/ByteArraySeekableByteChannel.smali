.class public Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;
.super Ljava/lang/Object;
.source "ByteArraySeekableByteChannel.java"

# interfaces
.implements Ljava/nio/channels/SeekableByteChannel;


# static fields
.field private static final RESIZE_LIMIT:I = 0x3fffffff


# instance fields
.field private volatile closed:Z

.field private data:[B

.field private final lock:Ljava/util/concurrent/locks/ReentrantLock;

.field private position:I

.field private size:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x2000

    .line 84
    invoke-direct {p0, v0}, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    if-ltz p1, :cond_0

    .line 106
    new-array p1, p1, [B

    iput-object p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->data:[B

    const/4 p1, 0x0

    .line 107
    iput p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I

    .line 108
    iput p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->size:I

    return-void

    .line 104
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Size must be non-negative"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private constructor <init>([B)V
    .locals 1

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 88
    iput-object p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->data:[B

    const/4 v0, 0x0

    .line 89
    iput v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I

    .line 90
    array-length p1, p1

    iput p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->size:I

    return-void
.end method

.method private checkOpen()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/channels/ClosedChannelException;
        }
    .end annotation

    .line 124
    invoke-virtual {p0}, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 125
    :cond_0
    new-instance v0, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v0}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    throw v0
.end method

.method private checkRange(JLjava/lang/String;)I
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    const-wide/32 v0, 0x7ffffff7

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    long-to-int p1, p1

    return p1

    .line 131
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const v1, 0x7ffffff7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p3, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%s must be in range [0..%,d]: %,d"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private resize(I)V
    .locals 2

    .line 201
    iget-object v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->data:[B

    array-length v0, v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :cond_0
    const v1, 0x3fffffff    # 1.9999999f

    if-ge p1, v1, :cond_2

    :goto_0
    if-ge v0, p1, :cond_1

    shl-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move p1, v0

    .line 212
    :cond_2
    iget-object v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->data:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    iput-object p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->data:[B

    return-void
.end method

.method public static wrap([B)Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;
    .locals 1

    .line 65
    const-string v0, "bytes"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 66
    new-instance v0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;

    invoke-direct {v0, p0}, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;-><init>([B)V

    return-object v0
.end method


# virtual methods
.method public array()[B
    .locals 1

    .line 120
    iget-object v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->data:[B

    return-object v0
.end method

.method public close()V
    .locals 1

    const/4 v0, 0x1

    .line 138
    iput-boolean v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->closed:Z

    return-void
.end method

.method public getSize()J
    .locals 2

    .line 147
    iget v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->size:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public isOpen()Z
    .locals 1

    .line 152
    iget-boolean v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->closed:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public position()J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/channels/ClosedChannelException;
        }
    .end annotation

    .line 157
    invoke-direct {p0}, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->checkOpen()V

    .line 158
    iget-object v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 160
    :try_start_0
    iget v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v0, v0

    .line 162
    iget-object v2, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-wide v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 163
    throw v0
.end method

.method public position(J)Ljava/nio/channels/SeekableByteChannel;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 168
    invoke-direct {p0}, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->checkOpen()V

    .line 169
    const-string v0, "position()"

    invoke-direct {p0, p1, p2, v0}, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->checkRange(JLjava/lang/String;)I

    move-result p1

    .line 170
    iget-object p2, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 172
    :try_start_0
    iput p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 174
    iget-object p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p0

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 175
    throw p1
.end method

.method public read(Ljava/nio/ByteBuffer;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    invoke-direct {p0}, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->checkOpen()V

    .line 182
    iget-object v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 184
    :try_start_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 185
    iget v1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->size:I

    iget v2, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-int/2addr v1, v2

    if-gtz v1, :cond_0

    .line 196
    iget-object p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    const/4 p1, -0x1

    return p1

    :cond_0
    if-le v0, v1, :cond_1

    move v0, v1

    .line 192
    :cond_1
    :try_start_1
    iget-object v1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->data:[B

    invoke-virtual {p1, v1, v2, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 193
    iget p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 196
    iget-object p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v0

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 197
    throw p1
.end method

.method public size()J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/channels/ClosedChannelException;
        }
    .end annotation

    .line 217
    invoke-direct {p0}, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->checkOpen()V

    .line 218
    iget-object v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 220
    :try_start_0
    iget v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->size:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v0, v0

    .line 222
    iget-object v2, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-wide v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 223
    throw v0
.end method

.method public toByteArray()[B
    .locals 2

    .line 235
    iget-object v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->data:[B

    iget v1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->size:I

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    return-object v0
.end method

.method public truncate(J)Ljava/nio/channels/SeekableByteChannel;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/channels/ClosedChannelException;
        }
    .end annotation

    .line 240
    invoke-direct {p0}, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->checkOpen()V

    .line 241
    const-string v0, "truncate()"

    invoke-direct {p0, p1, p2, v0}, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->checkRange(JLjava/lang/String;)I

    move-result p1

    .line 242
    iget-object p2, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 244
    :try_start_0
    iget p2, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->size:I

    if-le p2, p1, :cond_0

    .line 245
    iput p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->size:I

    .line 247
    :cond_0
    iget p2, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I

    if-le p2, p1, :cond_1

    .line 248
    iput p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 251
    :cond_1
    iget-object p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p0

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 252
    throw p1
.end method

.method public write(Ljava/nio/ByteBuffer;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "required array size "

    .line 258
    invoke-direct {p0}, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->checkOpen()V

    .line 259
    iget-object v1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 261
    :try_start_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    .line 262
    iget v2, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->size:I

    iget v3, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-le v1, v2, :cond_1

    .line 264
    iget v2, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I

    add-int/2addr v2, v1

    if-ltz v2, :cond_0

    const v3, 0x7ffffff7

    if-gt v2, v3, :cond_0

    .line 268
    invoke-direct {p0, v2}, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->resize(I)V

    goto :goto_0

    .line 266
    :cond_0
    new-instance p1, Ljava/lang/OutOfMemoryError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " too large"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/OutOfMemoryError;-><init>(Ljava/lang/String;)V

    throw p1

    .line 270
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->data:[B

    iget v2, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I

    invoke-virtual {p1, v0, v2, v1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 271
    iget p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I

    add-int/2addr p1, v1

    iput p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->position:I

    .line 272
    iget v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->size:I

    if-ge v0, p1, :cond_2

    .line 273
    iput p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->size:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 277
    :cond_2
    iget-object p1, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v1

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lorg/apache/commons/io/channels/ByteArraySeekableByteChannel;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 278
    throw p1
.end method
