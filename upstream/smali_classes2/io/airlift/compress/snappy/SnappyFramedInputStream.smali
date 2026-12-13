.class public final Lio/airlift/compress/snappy/SnappyFramedInputStream;
.super Ljava/io/InputStream;
.source "SnappyFramedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;,
        Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;,
        Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameData;
    }
.end annotation


# instance fields
.field private buffer:[B

.field private closed:Z

.field private final decompressor:Lio/airlift/compress/snappy/SnappyDecompressor;

.field private eof:Z

.field private final frameHeader:[B

.field private final in:Ljava/io/InputStream;

.field private input:[B

.field private position:I

.field private uncompressed:[B

.field private valid:I

.field private final verifyChecksums:Z


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 70
    invoke-direct {p0, p1, v0}, Lio/airlift/compress/snappy/SnappyFramedInputStream;-><init>(Ljava/io/InputStream;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "in",
            "verifyChecksums"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 30
    new-instance v0, Lio/airlift/compress/snappy/SnappyDecompressor;

    invoke-direct {v0}, Lio/airlift/compress/snappy/SnappyDecompressor;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->decompressor:Lio/airlift/compress/snappy/SnappyDecompressor;

    const/4 v0, 0x0

    .line 39
    new-array v1, v0, [B

    iput-object v1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->input:[B

    .line 43
    new-array v1, v0, [B

    iput-object v1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->uncompressed:[B

    .line 76
    iput-object p1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->in:Ljava/io/InputStream;

    .line 77
    iput-boolean p2, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->verifyChecksums:Z

    const p2, 0x10005

    .line 78
    invoke-direct {p0, p2}, Lio/airlift/compress/snappy/SnappyFramedInputStream;->allocateBuffersBasedOnSize(I)V

    const/4 p2, 0x4

    .line 79
    new-array p2, p2, [B

    iput-object p2, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->frameHeader:[B

    .line 82
    sget-object p2, Lio/airlift/compress/snappy/SnappyFramed;->HEADER_BYTES:[B

    array-length p2, p2

    new-array v1, p2, [B

    .line 84
    invoke-static {p1, v1, v0, p2}, Lio/airlift/compress/snappy/SnappyInternalUtils;->readBytes(Ljava/io/InputStream;[BII)I

    move-result p1

    .line 85
    sget-object p2, Lio/airlift/compress/snappy/SnappyFramed;->HEADER_BYTES:[B

    array-length p2, p2

    if-lt p1, p2, :cond_1

    .line 88
    sget-object p1, Lio/airlift/compress/snappy/SnappyFramed;->HEADER_BYTES:[B

    invoke-static {p1, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 89
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "invalid stream header"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 86
    :cond_1
    new-instance p1, Ljava/io/EOFException;

    const-string p2, "encountered EOF while reading stream header"

    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private allocateBuffersBasedOnSize(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 219
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->input:[B

    array-length v0, v0

    if-ge v0, p1, :cond_0

    .line 220
    new-array v0, p1, [B

    iput-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->input:[B

    .line 222
    :cond_0
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->uncompressed:[B

    array-length v0, v0

    if-ge v0, p1, :cond_1

    .line 223
    new-array p1, p1, [B

    iput-object p1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->uncompressed:[B

    :cond_1
    return-void
.end method

.method private ensureBuffer()Z
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    invoke-virtual {p0}, Lio/airlift/compress/snappy/SnappyFramedInputStream;->available()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_0

    return v1

    .line 159
    :cond_0
    iget-boolean v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->eof:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    return v2

    .line 163
    :cond_1
    invoke-direct {p0}, Lio/airlift/compress/snappy/SnappyFramedInputStream;->readBlockHeader()Z

    move-result v0

    if-nez v0, :cond_2

    .line 164
    iput-boolean v1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->eof:Z

    return v2

    .line 169
    :cond_2
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->frameHeader:[B

    invoke-static {v0}, Lio/airlift/compress/snappy/SnappyFramedInputStream;->getFrameMetaData([B)Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;

    move-result-object v0

    .line 171
    sget-object v3, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->SKIP:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    iget-object v4, v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;->frameAction:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    if-ne v3, v4, :cond_3

    .line 172
    iget-object v1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->in:Ljava/io/InputStream;

    iget v0, v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;->length:I

    invoke-static {v1, v0}, Lio/airlift/compress/snappy/SnappyInternalUtils;->skip(Ljava/io/InputStream;I)I

    .line 173
    invoke-direct {p0}, Lio/airlift/compress/snappy/SnappyFramedInputStream;->ensureBuffer()Z

    move-result v0

    return v0

    .line 176
    :cond_3
    iget v3, v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;->length:I

    iget-object v4, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->input:[B

    array-length v4, v4

    if-le v3, v4, :cond_4

    .line 177
    iget v3, v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;->length:I

    invoke-direct {p0, v3}, Lio/airlift/compress/snappy/SnappyFramedInputStream;->allocateBuffersBasedOnSize(I)V

    .line 180
    :cond_4
    iget-object v3, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->in:Ljava/io/InputStream;

    iget-object v4, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->input:[B

    iget v5, v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;->length:I

    invoke-static {v3, v4, v2, v5}, Lio/airlift/compress/snappy/SnappyInternalUtils;->readBytes(Ljava/io/InputStream;[BII)I

    move-result v3

    .line 181
    iget v4, v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;->length:I

    if-ne v3, v4, :cond_9

    .line 185
    iget-object v4, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->input:[B

    invoke-static {v4}, Lio/airlift/compress/snappy/SnappyFramedInputStream;->getFrameData([B)Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameData;

    move-result-object v4

    .line 187
    sget-object v5, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->UNCOMPRESS:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    iget-object v0, v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;->frameAction:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    if-ne v5, v0, :cond_6

    .line 188
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->input:[B

    iget v5, v4, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameData;->offset:I

    invoke-static {v0, v5}, Lio/airlift/compress/snappy/SnappyDecompressor;->getUncompressedLength([BI)I

    move-result v0

    .line 190
    iget-object v5, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->uncompressed:[B

    array-length v5, v5

    if-le v0, v5, :cond_5

    .line 191
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->uncompressed:[B

    .line 194
    :cond_5
    iget-object v5, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->decompressor:Lio/airlift/compress/snappy/SnappyDecompressor;

    iget-object v6, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->input:[B

    iget v7, v4, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameData;->offset:I

    iget v0, v4, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameData;->offset:I

    sub-int v8, v3, v0

    iget-object v9, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->uncompressed:[B

    const/4 v10, 0x0

    array-length v11, v9

    invoke-virtual/range {v5 .. v11}, Lio/airlift/compress/snappy/SnappyDecompressor;->decompress([BII[BII)I

    move-result v0

    iput v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->valid:I

    .line 195
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->uncompressed:[B

    iput-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->buffer:[B

    .line 196
    iput v2, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->position:I

    goto :goto_0

    .line 200
    :cond_6
    iget v0, v4, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameData;->offset:I

    iput v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->position:I

    .line 201
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->input:[B

    iput-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->buffer:[B

    .line 204
    iput v3, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->valid:I

    .line 207
    :goto_0
    iget-boolean v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->verifyChecksums:Z

    if-eqz v0, :cond_8

    .line 208
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->buffer:[B

    iget v2, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->position:I

    iget v3, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->valid:I

    sub-int/2addr v3, v2

    invoke-static {v0, v2, v3}, Lio/airlift/compress/snappy/Crc32C;->maskedCrc32c([BII)I

    move-result v0

    .line 209
    iget v2, v4, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameData;->checkSum:I

    if-ne v2, v0, :cond_7

    goto :goto_1

    .line 210
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Corrupt input: invalid checksum"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    :goto_1
    return v1

    .line 182
    :cond_9
    new-instance v0, Ljava/io/EOFException;

    const-string v1, "unexpectd EOF when reading frame"

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static getFrameData([B)Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameData;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "content"
        }
    .end annotation

    const/4 v0, 0x3

    .line 284
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/4 v1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/4 v1, 0x0

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    .line 289
    new-instance v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameData;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameData;-><init>(II)V

    return-object v0
.end method

.method private static getFrameMetaData([B)Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "frameHeader"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 234
    aget-byte v1, p0, v0

    const/16 v2, 0xff

    and-int/2addr v1, v2

    const/4 v3, 0x2

    .line 235
    aget-byte v3, p0, v3

    and-int/2addr v3, v2

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v1, v3

    const/4 v3, 0x3

    .line 236
    aget-byte v3, p0, v3

    and-int/2addr v3, v2

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v1, v3

    const/4 v3, 0x0

    .line 240
    aget-byte p0, p0, v3

    and-int/2addr p0, v2

    const/4 v4, 0x5

    if-eqz p0, :cond_4

    if-eq p0, v0, :cond_3

    if-eq p0, v2, :cond_1

    const/16 v0, 0x7f

    if-le p0, v0, :cond_0

    .line 264
    sget-object v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->SKIP:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    goto :goto_1

    .line 260
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unsupported unskippable chunk: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const/4 v3, 0x6

    if-ne v1, v3, :cond_2

    .line 254
    sget-object v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->SKIP:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    goto :goto_1

    .line 252
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "stream identifier chunk with invalid length: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 247
    :cond_3
    sget-object v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->RAW:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    goto :goto_0

    .line 243
    :cond_4
    sget-object v0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;->UNCOMPRESS:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    :goto_0
    move v3, v4

    :goto_1
    if-lt v1, v3, :cond_5

    .line 272
    new-instance p0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;

    invoke-direct {p0, v0, v1}, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;-><init>(Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;I)V

    return-object p0

    .line 269
    :cond_5
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "invalid length: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " for chunk flag: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readBlockHeader()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 295
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->frameHeader:[B

    array-length v2, v1

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2}, Lio/airlift/compress/snappy/SnappyInternalUtils;->readBytes(Ljava/io/InputStream;[BII)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return v3

    .line 301
    :cond_0
    iget-object v1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->frameHeader:[B

    array-length v1, v1

    if-lt v0, v1, :cond_1

    const/4 v0, 0x1

    return v0

    .line 302
    :cond_1
    new-instance v0, Ljava/io/EOFException;

    const-string v1, "encountered EOF while reading block header"

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public available()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    iget-boolean v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->closed:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 136
    :cond_0
    iget v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->valid:I

    iget v1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->position:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 144
    :try_start_0
    iget-object v1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 147
    iget-boolean v1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->closed:Z

    if-nez v1, :cond_0

    .line 148
    iput-boolean v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->closed:Z

    :cond_0
    return-void

    :catchall_0
    move-exception v1

    .line 147
    iget-boolean v2, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->closed:Z

    if-nez v2, :cond_1

    .line 148
    iput-boolean v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->closed:Z

    .line 150
    :cond_1
    throw v1
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    iget-boolean v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->closed:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    .line 100
    :cond_0
    invoke-direct {p0}, Lio/airlift/compress/snappy/SnappyFramedInputStream;->ensureBuffer()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 103
    :cond_1
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->buffer:[B

    iget v1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->position:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->position:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "output",
            "offset",
            "length"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 110
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "output is null"

    invoke-static {p1, v2, v1}, Lio/airlift/compress/snappy/SnappyInternalUtils;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    add-int v1, p2, p3

    .line 111
    array-length v2, p1

    invoke-static {p2, v1, v2}, Lio/airlift/compress/snappy/SnappyInternalUtils;->checkPositionIndexes(III)V

    .line 112
    iget-boolean v1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->closed:Z

    if-nez v1, :cond_2

    if-nez p3, :cond_0

    return v0

    .line 119
    :cond_0
    invoke-direct {p0}, Lio/airlift/compress/snappy/SnappyFramedInputStream;->ensureBuffer()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p1, -0x1

    return p1

    .line 123
    :cond_1
    invoke-virtual {p0}, Lio/airlift/compress/snappy/SnappyFramedInputStream;->available()I

    move-result v0

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 124
    iget-object v0, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->buffer:[B

    iget v1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->position:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 125
    iget p1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->position:I

    add-int/2addr p1, p3

    iput p1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream;->position:I

    return p3

    .line 113
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Stream is closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
