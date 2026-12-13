.class Lio/airlift/compress/lzo/LzopHadoopInputStream;
.super Lio/airlift/compress/hadoop/HadoopInputStream;
.source "LzopHadoopInputStream.java"


# static fields
.field private static final LZOP_FILE_VERSION_MIN:I = 0x940

.field private static final LZOP_FLAG_ADLER32_COMPRESSED:I = 0x2

.field private static final LZOP_FLAG_ADLER32_DECOMPRESSED:I = 0x1

.field private static final LZOP_FLAG_CHARACTER_SET_MASK:I = 0xf00000

.field private static final LZOP_FLAG_CRC32_COMPRESSED:I = 0x200

.field private static final LZOP_FLAG_CRC32_DECOMPRESSED:I = 0x100

.field private static final LZOP_FLAG_CRC32_HEADER:I = 0x1000

.field private static final LZOP_FLAG_IO_MASK:I = 0xc

.field private static final LZOP_FLAG_OPERATING_SYSTEM_MASK:I = -0x1000000

.field private static final LZOP_FORMAT_VERSION_MAX:I = 0x1010

.field private static final LZO_VERSION_MAX:I = 0x20a0


# instance fields
.field private final adler32Compressed:Z

.field private final adler32Decompressed:Z

.field private compressed:[B

.field private final crc32Compressed:Z

.field private final crc32Decompressed:Z

.field private final decompressor:Lio/airlift/compress/lzo/LzoDecompressor;

.field private finished:Z

.field private final in:Ljava/io/InputStream;

.field private final uncompressedChunk:[B

.field private uncompressedLength:I

.field private uncompressedOffset:I


# direct methods
.method public constructor <init>(Ljava/io/InputStream;I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "in",
            "maxUncompressedLength"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Lio/airlift/compress/hadoop/HadoopInputStream;-><init>()V

    .line 49
    new-instance v0, Lio/airlift/compress/lzo/LzoDecompressor;

    invoke-direct {v0}, Lio/airlift/compress/lzo/LzoDecompressor;-><init>()V

    iput-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->decompressor:Lio/airlift/compress/lzo/LzoDecompressor;

    const/4 v0, 0x0

    .line 58
    new-array v1, v0, [B

    iput-object v1, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->compressed:[B

    .line 67
    const-string v1, "in is null"

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/InputStream;

    iput-object v1, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->in:Ljava/io/InputStream;

    add-int/lit8 p2, p2, 0x8

    .line 69
    new-array p2, p2, [B

    iput-object p2, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedChunk:[B

    .line 71
    sget-object p2, Lio/airlift/compress/lzo/LzoConstants;->LZOP_MAGIC:[B

    array-length p2, p2

    new-array v1, p2, [B

    .line 72
    invoke-direct {p0, v1, v0, p2}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readInput([BII)V

    .line 73
    sget-object p2, Lio/airlift/compress/lzo/LzoConstants;->LZOP_MAGIC:[B

    invoke-static {v1, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p2

    if-eqz p2, :cond_c

    const/16 p2, 0x19

    .line 77
    new-array v1, p2, [B

    .line 78
    invoke-direct {p0, v1, v0, p2}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readInput([BII)V

    .line 79
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 82
    invoke-static {v2}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianShort(Ljava/io/InputStream;)I

    move-result v3

    const/16 v4, 0x940

    if-lt v3, v4, :cond_b

    .line 88
    invoke-static {v2}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianShort(Ljava/io/InputStream;)I

    move-result v3

    const/16 v4, 0x20a0

    if-gt v3, v4, :cond_a

    .line 94
    invoke-static {v2}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianShort(Ljava/io/InputStream;)I

    move-result v3

    const/16 v4, 0x1010

    if-gt v3, v4, :cond_9

    .line 100
    invoke-virtual {v2}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_8

    .line 106
    invoke-virtual {v2}, Ljava/io/ByteArrayInputStream;->read()I

    .line 109
    invoke-static {v2}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianInt(Ljava/io/InputStream;)I

    move-result v3

    and-int/lit8 v5, v3, 0x1

    if-eqz v5, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v0

    .line 117
    :goto_0
    iput-boolean v5, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->adler32Decompressed:Z

    and-int/lit8 v5, v3, 0x2

    if-eqz v5, :cond_1

    move v5, v4

    goto :goto_1

    :cond_1
    move v5, v0

    .line 118
    :goto_1
    iput-boolean v5, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->adler32Compressed:Z

    and-int/lit16 v5, v3, 0x100

    if-eqz v5, :cond_2

    move v5, v4

    goto :goto_2

    :cond_2
    move v5, v0

    .line 119
    :goto_2
    iput-boolean v5, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->crc32Decompressed:Z

    and-int/lit16 v5, v3, 0x200

    if-eqz v5, :cond_3

    move v5, v4

    goto :goto_3

    :cond_3
    move v5, v0

    .line 120
    :goto_3
    iput-boolean v5, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->crc32Compressed:Z

    and-int/lit16 v5, v3, 0x1000

    if-eqz v5, :cond_4

    goto :goto_4

    :cond_4
    move v4, v0

    :goto_4
    const v5, 0xfecf0

    and-int/2addr v3, v5

    if-nez v3, :cond_7

    .line 135
    invoke-static {v2}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianInt(Ljava/io/InputStream;)I

    .line 138
    invoke-static {v2}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianInt(Ljava/io/InputStream;)I

    .line 141
    invoke-static {v2}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianInt(Ljava/io/InputStream;)I

    .line 144
    invoke-virtual {v2}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v2

    .line 145
    new-array v3, v2, [B

    .line 146
    invoke-direct {p0, v3, v0, v2}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readInput([BII)V

    .line 149
    invoke-static {p1}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianInt(Ljava/io/InputStream;)I

    move-result p1

    if-eqz v4, :cond_5

    .line 151
    new-instance v4, Ljava/util/zip/CRC32;

    invoke-direct {v4}, Ljava/util/zip/CRC32;-><init>()V

    goto :goto_5

    :cond_5
    new-instance v4, Ljava/util/zip/Adler32;

    invoke-direct {v4}, Ljava/util/zip/Adler32;-><init>()V

    .line 152
    :goto_5
    invoke-interface {v4, v1, v0, p2}, Ljava/util/zip/Checksum;->update([BII)V

    .line 153
    invoke-interface {v4, v3, v0, v2}, Ljava/util/zip/Checksum;->update([BII)V

    .line 154
    invoke-interface {v4}, Ljava/util/zip/Checksum;->getValue()J

    move-result-wide v0

    long-to-int p2, v0

    if-ne p1, p2, :cond_6

    return-void

    .line 155
    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Invalid header checksum"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 131
    :cond_7
    new-instance p1, Ljava/io/IOException;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "Unsupported LZO flags 0x%08X"

    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 102
    :cond_8
    new-instance p1, Ljava/io/IOException;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "Unsupported LZO variant %s"

    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 96
    :cond_9
    new-instance p1, Ljava/io/IOException;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "Unsupported LZOP format version 0x%08X"

    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 90
    :cond_a
    new-instance p1, Ljava/io/IOException;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "Unsupported LZO version 0x%08X"

    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 84
    :cond_b
    new-instance p1, Ljava/io/IOException;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "Unsupported LZOP file version 0x%08X"

    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 74
    :cond_c
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Not an LZOP file"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private bufferCompressedData()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 225
    iput v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedOffset:I

    .line 226
    iget-object v1, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->in:Ljava/io/InputStream;

    invoke-static {v1}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianInt(Ljava/io/InputStream;)I

    move-result v1

    iput v1, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedLength:I

    .line 227
    const-string v2, "encountered EOF while reading block data"

    const/4 v3, -0x1

    if-eq v1, v3, :cond_3

    const/4 v4, 0x1

    if-nez v1, :cond_0

    .line 232
    iput-boolean v4, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->finished:Z

    return v3

    .line 236
    :cond_0
    iget-object v1, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->in:Ljava/io/InputStream;

    invoke-static {v1}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianInt(Ljava/io/InputStream;)I

    move-result v1

    if-eq v1, v3, :cond_2

    .line 241
    iget v2, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedLength:I

    if-ge v1, v2, :cond_1

    move v0, v4

    :cond_1
    invoke-direct {p0, v0}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->skipChecksums(Z)V

    return v1

    .line 238
    :cond_2
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0, v2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 229
    :cond_3
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0, v2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private decompress(I[BII)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "compressedLength",
            "output",
            "outputOffset",
            "outputLength"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 266
    iget v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedLength:I

    if-ne v0, p1, :cond_0

    .line 267
    invoke-direct {p0, p2, p3, p1}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readInput([BII)V

    return-void

    .line 270
    :cond_0
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->compressed:[B

    array-length v0, v0

    if-ge v0, p1, :cond_1

    add-int/lit8 v0, p1, 0x8

    .line 272
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->compressed:[B

    .line 274
    :cond_1
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->compressed:[B

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readInput([BII)V

    .line 275
    iget-object v2, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->decompressor:Lio/airlift/compress/lzo/LzoDecompressor;

    iget-object v3, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->compressed:[B

    const/4 v4, 0x0

    move v5, p1

    move-object v6, p2

    move v7, p3

    move v8, p4

    invoke-virtual/range {v2 .. v8}, Lio/airlift/compress/lzo/LzoDecompressor;->decompress([BII[BII)I

    move-result p1

    .line 276
    iget p2, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedLength:I

    if-ne p1, p2, :cond_2

    return-void

    .line 277
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Decompressor did not decompress the entire block"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static readBigEndianInt(Ljava/io/InputStream;)I
    .locals 4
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

    .line 314
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-gez v0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 318
    :cond_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    .line 319
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    .line 320
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p0

    or-int v3, v1, v2

    or-int/2addr v3, p0

    if-ltz v3, :cond_1

    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    shl-int/lit8 v1, v2, 0x8

    add-int/2addr v0, v1

    add-int/2addr v0, p0

    return v0

    .line 324
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Stream is truncated"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readBigEndianShort(Ljava/io/InputStream;)I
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

    .line 298
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-gez v0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 303
    :cond_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p0

    if-ltz p0, :cond_1

    shl-int/lit8 v0, v0, 0x8

    add-int/2addr v0, p0

    return v0

    .line 306
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Stream is truncated"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private readInput([BII)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "buffer",
            "offset",
            "length"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-lez p3, :cond_1

    .line 286
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    goto :goto_0

    .line 288
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    const-string p2, "encountered EOF while reading block data"

    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    return-void
.end method

.method private skipChecksums(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "compressed"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 249
    iget-boolean v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->adler32Decompressed:Z

    if-eqz v0, :cond_0

    .line 250
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->in:Ljava/io/InputStream;

    invoke-static {v0}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianInt(Ljava/io/InputStream;)I

    .line 252
    :cond_0
    iget-boolean v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->crc32Decompressed:Z

    if-eqz v0, :cond_1

    .line 253
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->in:Ljava/io/InputStream;

    invoke-static {v0}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianInt(Ljava/io/InputStream;)I

    :cond_1
    if-eqz p1, :cond_2

    .line 255
    iget-boolean v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->adler32Compressed:Z

    if-eqz v0, :cond_2

    .line 256
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->in:Ljava/io/InputStream;

    invoke-static {v0}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianInt(Ljava/io/InputStream;)I

    :cond_2
    if-eqz p1, :cond_3

    .line 258
    iget-boolean p1, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->crc32Compressed:Z

    if-eqz p1, :cond_3

    .line 259
    iget-object p1, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->in:Ljava/io/InputStream;

    invoke-static {p1}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->readBigEndianInt(Ljava/io/InputStream;)I

    :cond_3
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

    .line 219
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public read()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    iget-boolean v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->finished:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    .line 167
    :cond_0
    :goto_0
    iget v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedOffset:I

    iget v2, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedLength:I

    if-lt v0, v2, :cond_2

    .line 168
    invoke-direct {p0}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->bufferCompressedData()I

    move-result v0

    .line 169
    iget-boolean v2, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->finished:Z

    if-eqz v2, :cond_1

    return v1

    .line 173
    :cond_1
    iget-object v2, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedChunk:[B

    const/4 v3, 0x0

    array-length v4, v2

    invoke-direct {p0, v0, v2, v3, v4}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->decompress(I[BII)V

    goto :goto_0

    .line 175
    :cond_2
    iget-object v1, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedChunk:[B

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedOffset:I

    aget-byte v0, v1, v0

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .locals 5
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

    .line 182
    iget-boolean v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->finished:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    .line 186
    :cond_0
    :goto_0
    iget v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedOffset:I

    iget v2, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedLength:I

    if-lt v0, v2, :cond_3

    .line 187
    invoke-direct {p0}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->bufferCompressedData()I

    move-result v0

    .line 188
    iget-boolean v2, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->finished:Z

    if-eqz v2, :cond_1

    return v1

    .line 193
    :cond_1
    iget v2, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedLength:I

    if-lt p3, v2, :cond_2

    .line 194
    invoke-direct {p0, v0, p1, p2, p3}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->decompress(I[BII)V

    .line 195
    iget p1, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedLength:I

    iput p1, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedOffset:I

    return p1

    .line 199
    :cond_2
    iget-object v2, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedChunk:[B

    const/4 v3, 0x0

    array-length v4, v2

    invoke-direct {p0, v0, v2, v3, v4}, Lio/airlift/compress/lzo/LzopHadoopInputStream;->decompress(I[BII)V

    goto :goto_0

    :cond_3
    sub-int/2addr v2, v0

    .line 201
    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 202
    iget-object v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedChunk:[B

    iget v1, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedOffset:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 203
    iget p1, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedOffset:I

    add-int/2addr p1, p3

    iput p1, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedOffset:I

    return p3
.end method

.method public resetState()V
    .locals 1

    const/4 v0, 0x0

    .line 210
    iput v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedLength:I

    .line 211
    iput v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->uncompressedOffset:I

    .line 212
    iput-boolean v0, p0, Lio/airlift/compress/lzo/LzopHadoopInputStream;->finished:Z

    return-void
.end method
