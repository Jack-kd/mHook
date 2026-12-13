.class public Lcn/mhook/analyze/SelfExtractScriptPacker;
.super Ljava/lang/Object;
.source "SelfExtractScriptPacker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/analyze/SelfExtractScriptPacker$Info;,
        Lcn/mhook/analyze/SelfExtractScriptPacker$Result;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static concat([B[B)[B
    .locals 3

    .line 319
    array-length v0, p0

    array-length v1, p1

    add-int/2addr v0, v1

    new-array v0, v0, [B

    .line 320
    array-length v1, p0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 321
    array-length p0, p0

    array-length v1, p1

    invoke-static {p1, v2, v0, p0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method static fixTailLine([B)[B
    .locals 4

    .line 188
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 p0, 0x0

    move v1, p0

    .line 190
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge p0, v2, :cond_1

    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 192
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "$1+"

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "(tail\\s+-n\\s+)\\+\\d+"

    invoke-virtual {v0, v1, p0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 193
    sget-object v0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method

.method public static gzip([BI)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 207
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length v1, p0

    div-int/lit8 v1, v1, 0x3

    add-int/lit8 v1, v1, 0x40

    const/16 v2, 0x400

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 v1, 0x1f

    .line 209
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/16 v1, 0x8b

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 v1, 0x0

    .line 210
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 211
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/16 v2, 0x9

    const/4 v3, 0x1

    if-ne p1, v2, :cond_0

    const/4 v2, 0x2

    goto :goto_0

    :cond_0
    if-ne p1, v3, :cond_1

    const/4 v2, 0x4

    goto :goto_0

    :cond_1
    move v2, v1

    .line 212
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/16 v2, 0xff

    .line 213
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 215
    new-instance v2, Ljava/util/zip/Deflater;

    invoke-direct {v2, p1, v3}, Ljava/util/zip/Deflater;-><init>(IZ)V

    .line 217
    :try_start_0
    invoke-virtual {v2, p0}, Ljava/util/zip/Deflater;->setInput([B)V

    .line 218
    invoke-virtual {v2}, Ljava/util/zip/Deflater;->finish()V

    const/high16 p1, 0x10000

    .line 219
    new-array p1, p1, [B

    .line 220
    :cond_2
    :goto_1
    invoke-virtual {v2}, Ljava/util/zip/Deflater;->finished()Z

    move-result v3

    if-nez v3, :cond_3

    .line 221
    invoke-virtual {v2, p1}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result v3

    if-lez v3, :cond_2

    .line 222
    invoke-virtual {v0, p1, v1, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 225
    :cond_3
    invoke-virtual {v2}, Ljava/util/zip/Deflater;->end()V

    .line 228
    new-instance p1, Ljava/util/zip/CRC32;

    invoke-direct {p1}, Ljava/util/zip/CRC32;-><init>()V

    .line 229
    invoke-virtual {p1, p0}, Ljava/util/zip/CRC32;->update([B)V

    .line 230
    invoke-virtual {p1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcn/mhook/analyze/SelfExtractScriptPacker;->writeLE32(Ljava/io/OutputStream;J)V

    .line 231
    array-length p0, p0

    int-to-long p0, p0

    const-wide v1, 0xffffffffL

    and-long/2addr p0, v1

    invoke-static {v0, p0, p1}, Lcn/mhook/analyze/SelfExtractScriptPacker;->writeLE32(Ljava/io/OutputStream;J)V

    .line 232
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    .line 225
    invoke-virtual {v2}, Ljava/util/zip/Deflater;->end()V

    .line 226
    throw p0
.end method

.method static hexLower([B)Ljava/lang/String;
    .locals 5

    .line 338
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 339
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 340
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static indexOfPayloadMagic([B)I
    .locals 6

    const/4 v0, 0x0

    .line 327
    :goto_0
    array-length v1, p0

    const/4 v2, 0x4

    sub-int/2addr v1, v2

    if-ge v0, v1, :cond_5

    .line 328
    aget-byte v1, p0, v0

    and-int/lit16 v3, v1, 0xff

    const/16 v4, 0x1f

    if-ne v3, v4, :cond_0

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x8b

    if-ne v3, v4, :cond_0

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x8

    if-ne v3, v4, :cond_0

    goto/16 :goto_1

    :cond_0
    and-int/lit16 v3, v1, 0xff

    const/16 v4, 0xfd

    if-ne v3, v4, :cond_1

    add-int/lit8 v3, v0, 0x1

    .line 329
    aget-byte v3, p0, v3

    const/16 v5, 0x37

    if-ne v3, v5, :cond_1

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, p0, v3

    const/16 v5, 0x7a

    if-ne v3, v5, :cond_1

    add-int/lit8 v3, v0, 0x3

    aget-byte v3, p0, v3

    const/16 v5, 0x58

    if-ne v3, v5, :cond_1

    goto :goto_1

    :cond_1
    const/16 v3, 0x42

    if-ne v1, v3, :cond_2

    add-int/lit8 v3, v0, 0x1

    .line 330
    aget-byte v3, p0, v3

    const/16 v5, 0x5a

    if-ne v3, v5, :cond_2

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, p0, v3

    const/16 v5, 0x68

    if-ne v3, v5, :cond_2

    goto :goto_1

    :cond_2
    and-int/lit16 v3, v1, 0xff

    const/16 v5, 0x28

    if-ne v3, v5, :cond_3

    add-int/lit8 v3, v0, 0x1

    .line 331
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    const/16 v5, 0xb5

    if-ne v3, v5, :cond_3

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    const/16 v5, 0x2f

    if-ne v3, v5, :cond_3

    add-int/lit8 v3, v0, 0x3

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    if-ne v3, v4, :cond_3

    goto :goto_1

    :cond_3
    const/16 v3, 0x50

    if-ne v1, v3, :cond_4

    add-int/lit8 v1, v0, 0x1

    .line 332
    aget-byte v1, p0, v1

    const/16 v3, 0x4b

    if-ne v1, v3, :cond_4

    add-int/lit8 v1, v0, 0x2

    aget-byte v1, p0, v1

    const/4 v3, 0x3

    if-ne v1, v3, :cond_4

    add-int/lit8 v1, v0, 0x3

    aget-byte v1, p0, v1

    if-ne v1, v2, :cond_4

    :goto_1
    return v0

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_5
    const/4 p0, -0x1

    return p0
.end method

.method public static inspect(Ljava/io/File;)Lcn/mhook/analyze/SelfExtractScriptPacker$Info;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    new-instance v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;

    invoke-direct {v0}, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;-><init>()V

    const/high16 v1, 0x10000

    .line 58
    invoke-static {p0, v1}, Lcn/mhook/analyze/SelfExtractScriptPacker;->readHead(Ljava/io/File;I)[B

    move-result-object v1

    .line 59
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 60
    const-string v3, "\n"

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 61
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_4

    aget-object v5, v2, v4

    .line 62
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 63
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x190

    if-le v6, v7, :cond_0

    goto :goto_1

    .line 64
    :cond_0
    iget v6, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->tailLine:I

    if-gtz v6, :cond_1

    .line 65
    invoke-static {v5}, Lcn/mhook/analyze/SelfExtractScriptPacker;->parseTailLine(Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_1

    .line 66
    iput v6, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->tailLine:I

    iput-object v5, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->tailLineText:Ljava/lang/String;

    .line 68
    :cond_1
    iget-object v6, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->decompressor:Ljava/lang/String;

    if-nez v6, :cond_2

    .line 69
    invoke-static {v5}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->detectDecompressor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 70
    iput-object v5, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->decompressor:Ljava/lang/String;

    .line 72
    :cond_2
    iget v5, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->tailLine:I

    if-lez v5, :cond_3

    iget-object v5, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->decompressor:Ljava/lang/String;

    if-eqz v5, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 76
    :cond_4
    :goto_2
    iget v2, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->tailLine:I

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    if-le v2, v5, :cond_5

    .line 77
    iget v2, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->tailLine:I

    invoke-static {p0, v2}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->offsetOfLine(Ljava/io/File;I)J

    move-result-wide v5

    cmp-long v2, v5, v3

    if-lez v2, :cond_5

    .line 78
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v7

    cmp-long v2, v5, v7

    if-gez v2, :cond_5

    long-to-int v2, v5

    iput v2, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    .line 80
    :cond_5
    iget v2, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    if-gez v2, :cond_6

    .line 81
    invoke-static {v1}, Lcn/mhook/analyze/SelfExtractScriptPacker;->indexOfPayloadMagic([B)I

    move-result v1

    if-lez v1, :cond_6

    .line 82
    iput v1, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    .line 84
    :cond_6
    iget v1, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    if-lez v1, :cond_7

    .line 85
    iget v1, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    invoke-static {p0, v3, v4, v1}, Lcn/mhook/analyze/SelfExtractScriptPacker;->readRange(Ljava/io/File;JI)[B

    move-result-object v1

    .line 86
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v2, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->headerText:Ljava/lang/String;

    .line 87
    iget v1, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    int-to-long v1, v1

    const/16 v3, 0x8

    invoke-static {p0, v1, v2, v3}, Lcn/mhook/analyze/SelfExtractScriptPacker;->readRange(Ljava/io/File;JI)[B

    move-result-object p0

    .line 88
    invoke-static {p0}, Lcn/mhook/analyze/SelfExtractScriptPacker;->hexLower([B)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadMagic:Ljava/lang/String;

    .line 90
    :cond_7
    iget-object p0, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->decompressor:Ljava/lang/String;

    if-nez p0, :cond_8

    const-string p0, "raw"

    iput-object p0, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->decompressor:Ljava/lang/String;

    :cond_8
    return-object v0
.end method

.method public static looksLikeSelfExtract(Ljava/io/File;)Z
    .locals 4

    const/16 v0, 0x1000

    const/4 v1, 0x0

    .line 346
    :try_start_0
    invoke-static {p0, v0}, Lcn/mhook/analyze/SelfExtractScriptPacker;->readHead(Ljava/io/File;I)[B

    move-result-object p0

    .line 347
    array-length v0, p0

    const/4 v2, 0x4

    if-lt v0, v2, :cond_3

    aget-byte v0, p0, v1

    const/16 v2, 0x23

    if-ne v0, v2, :cond_3

    const/4 v0, 0x1

    aget-byte v2, p0, v0

    const/16 v3, 0x21

    if-eq v2, v3, :cond_0

    goto :goto_1

    .line 348
    :cond_0
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 349
    const-string/jumbo v3, "tail"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "gzip"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {p0}, Lcn/mhook/analyze/SelfExtractScriptPacker;->indexOfPayloadMagic([B)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    return v0

    :catchall_0
    :cond_3
    :goto_1
    return v1
.end method

.method public static packToFile(Ljava/io/File;Ljava/lang/String;[BLjava/io/File;I)Lcn/mhook/analyze/SelfExtractScriptPacker$Result;
    .locals 4

    .line 251
    new-instance v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Result;

    invoke-direct {v0}, Lcn/mhook/analyze/SelfExtractScriptPacker$Result;-><init>()V

    .line 252
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const/16 v3, 0xa

    .line 254
    :try_start_0
    invoke-static {p0, p1, p2, p4, v1}, Lcn/mhook/analyze/SelfExtractScriptPacker;->rebuild(Ljava/io/File;Ljava/lang/String;[BILjava/lang/StringBuilder;)[B

    move-result-object p0

    .line 255
    invoke-virtual {p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 256
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 257
    :cond_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 258
    :try_start_1
    invoke-virtual {p1, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 259
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 260
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const/4 p0, 0x1

    .line 263
    :try_start_3
    invoke-virtual {p3, p0, v2}, Ljava/io/File;->setExecutable(ZZ)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 266
    :catchall_0
    :try_start_4
    const-string/jumbo p1, "\u2705 \u5df2\u8f93\u51fa: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 267
    iput-object p3, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Result;->outputFile:Ljava/io/File;

    .line 268
    iput-boolean p0, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Result;->ok:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 257
    :try_start_5
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception p0

    .line 270
    const-string/jumbo p1, "\u274c \u6253\u5305\u5931\u8d25: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 271
    iput-boolean v2, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Result;->ok:Z

    .line 273
    :goto_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Result;->log:Ljava/lang/String;

    return-object v0
.end method

.method public static parseTailLine(Ljava/lang/String;)I
    .locals 4

    .line 97
    const-string/jumbo v0, "tail"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-gez v0, :cond_0

    return v1

    .line 99
    :cond_0
    const-string v2, "-n"

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    if-gez v0, :cond_1

    return v1

    :cond_1
    const/16 v2, 0x2b

    .line 101
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-gez v0, :cond_2

    return v1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    move v2, v0

    .line 105
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v3

    if-eqz v3, :cond_3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    if-gt v2, v0, :cond_4

    return v1

    .line 108
    :cond_4
    :try_start_0
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p0, :cond_5

    return p0

    :catchall_0
    :cond_5
    return v1
.end method

.method static payloadStartsGzip(Ljava/io/File;I)Z
    .locals 3

    int-to-long v0, p1

    const/4 p1, 0x3

    const/4 v2, 0x0

    .line 198
    :try_start_0
    invoke-static {p0, v0, v1, p1}, Lcn/mhook/analyze/SelfExtractScriptPacker;->readRange(Ljava/io/File;JI)[B

    move-result-object p0

    .line 199
    array-length v0, p0

    if-lt v0, p1, :cond_0

    aget-byte p1, p0, v2

    and-int/lit16 p1, p1, 0xff

    const/16 v0, 0x1f

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x8b

    if-ne v0, v1, :cond_0

    const/4 v0, 0x2

    aget-byte p0, p0, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit16 p0, p0, 0xff

    const/16 v0, 0x8

    if-ne p0, v0, :cond_0

    return p1

    :catchall_0
    :cond_0
    return v2
.end method

.method static readHead(Ljava/io/File;I)[B
    .locals 7

    const/4 v0, 0x0

    .line 280
    :try_start_0
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p0, 0x10000

    invoke-direct {v1, v2, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 281
    :try_start_1
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-direct {v2, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 p0, 0x2000

    .line 282
    new-array v3, p0, [B

    move v4, v0

    :goto_0
    if-ge v4, p1, :cond_0

    sub-int v5, p1, v4

    .line 284
    invoke-static {p0, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {v1, v3, v0, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    .line 285
    invoke-virtual {v2, v3, v0, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v4, v5

    goto :goto_0

    .line 288
    :cond_0
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 289
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_0
    move-exception p0

    .line 280
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 290
    :catchall_2
    new-array p0, v0, [B

    return-object p0
.end method

.method public static readRange(Ljava/io/File;JI)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-gtz p3, :cond_0

    .line 295
    new-array p0, v0, [B

    return-object p0

    .line 296
    :cond_0
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p0, 0x10000

    invoke-direct {v1, v2, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 297
    :try_start_0
    invoke-static {v1, p1, p2}, Lcn/mhook/analyze/SelfExtractScriptPacker;->skipFully(Ljava/io/InputStream;J)V

    .line 298
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1, p3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 299
    new-array p2, p0, [B

    :goto_0
    if-lez p3, :cond_1

    .line 301
    invoke-static {p0, p3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v1, p2, v0, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    .line 302
    invoke-virtual {p1, p2, v0, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    sub-int/2addr p3, v2

    goto :goto_0

    .line 305
    :cond_1
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 306
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 296
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method public static rebuild(Ljava/io/File;Ljava/lang/String;[BILjava/lang/StringBuilder;)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    invoke-static {p0}, Lcn/mhook/analyze/SelfExtractScriptPacker;->inspect(Ljava/io/File;)Lcn/mhook/analyze/SelfExtractScriptPacker$Info;

    move-result-object v0

    .line 130
    iget v1, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    if-lez v1, :cond_c

    const/16 v1, 0xa

    if-eqz p4, :cond_0

    .line 134
    const-string/jumbo v2, "\u8f7d\u8377\u504f\u79fb: 0x"

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  tail\u884c: "

    .line 135
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->tailLine:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  \u89e3\u538b: "

    .line 136
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->decompressor:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    if-eqz p1, :cond_2

    .line 141
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 142
    array-length v2, p1

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    array-length v2, p1

    sub-int/2addr v2, v3

    aget-byte v2, p1, v2

    if-eq v2, v1, :cond_3

    .line 143
    :cond_1
    new-array v2, v3, [B

    const/4 v3, 0x0

    aput-byte v1, v2, v3

    invoke-static {p1, v2}, Lcn/mhook/analyze/SelfExtractScriptPacker;->concat([B[B)[B

    move-result-object p1

    goto :goto_0

    :cond_2
    const-wide/16 v1, 0x0

    .line 146
    iget p1, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    invoke-static {p0, v1, v2, p1}, Lcn/mhook/analyze/SelfExtractScriptPacker;->readRange(Ljava/io/File;JI)[B

    move-result-object p1

    .line 149
    :cond_3
    :goto_0
    invoke-static {p1}, Lcn/mhook/analyze/SelfExtractScriptPacker;->fixTailLine([B)[B

    move-result-object p1

    .line 152
    const-string v1, " B\n"

    if-eqz p2, :cond_9

    .line 153
    iget-object v2, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->decompressor:Ljava/lang/String;

    .line 154
    const-string v3, "gzip"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "raw"

    if-nez v4, :cond_5

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_1

    :cond_4
    if-eqz p4, :cond_7

    .line 167
    const-string/jumbo p0, "\u26a0 \u89e3\u538b\u65b9\u5f0f "

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, " \u65e0\u5185\u7f6e\u7f16\u7801\u5668\uff0c\u5df2\u6309\u539f\u59cb\u5b57\u8282\u5199\u5165\uff08\u8bf7\u81ea\u884c\u786e\u4fdd\u683c\u5f0f\u5339\u914d\uff09\n"

    .line 168
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 156
    :cond_5
    :goto_1
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    iget v0, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    invoke-static {p0, v0}, Lcn/mhook/analyze/SelfExtractScriptPacker;->payloadStartsGzip(Ljava/io/File;I)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 157
    invoke-static {p2, p3}, Lcn/mhook/analyze/SelfExtractScriptPacker;->gzip([BI)[B

    move-result-object p0

    if-eqz p4, :cond_8

    .line 158
    const-string/jumbo p3, "\u68c0\u6d4b\u5230\u539f\u8f7d\u8377\u4e3a gzip\uff0c\u6309 gzip \u91cd\u65b0\u538b\u7f29\n"

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 159
    :cond_6
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 160
    invoke-static {p2, p3}, Lcn/mhook/analyze/SelfExtractScriptPacker;->gzip([BI)[B

    move-result-object p0

    goto :goto_3

    :cond_7
    :goto_2
    move-object p0, p2

    :cond_8
    :goto_3
    if-eqz p4, :cond_a

    .line 170
    const-string/jumbo p3, "\u5185\u5c42: "

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    array-length p2, p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " B \u2192 \u5199\u5165 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    array-length p3, p0

    .line 171
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 173
    :cond_9
    iget p2, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    int-to-long p2, p2

    .line 174
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    iget v0, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    int-to-long v4, v0

    sub-long/2addr v2, v4

    long-to-int v0, v2

    .line 173
    invoke-static {p0, p2, p3, v0}, Lcn/mhook/analyze/SelfExtractScriptPacker;->readRange(Ljava/io/File;JI)[B

    move-result-object p0

    if-eqz p4, :cond_a

    .line 175
    const-string/jumbo p2, "\u6cbf\u7528\u539f\u5185\u5c42\u8f7d\u8377 "

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    array-length p3, p0

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 178
    :cond_a
    :goto_4
    invoke-static {p1, p0}, Lcn/mhook/analyze/SelfExtractScriptPacker;->concat([B[B)[B

    move-result-object p2

    if-eqz p4, :cond_b

    .line 180
    const-string/jumbo p3, "\u91cd\u5efa\u5b8c\u6210: "

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    array-length p4, p2

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " B\uff08\u5934\u90e8 "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    array-length p1, p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " + \u8f7d\u8377 "

    .line 181
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length p0, p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo p1, "\uff09\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b
    return-object p2

    .line 131
    :cond_c
    new-instance p0, Ljava/io/IOException;

    const-string/jumbo p1, "\u672a\u80fd\u5b9a\u4f4d\u5185\u5c42\u8f7d\u8377\uff08\u672a\u8bc6\u522b tail -n +N\uff0c\u4e5f\u627e\u4e0d\u5230\u5e38\u89c1\u538b\u7f29\u9b54\u6570\uff09"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static skipFully(Ljava/io/InputStream;J)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_2

    .line 312
    invoke-virtual {p0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v2

    cmp-long v0, v2, v0

    if-gtz v0, :cond_1

    .line 313
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_1

    :cond_0
    const-wide/16 v2, 0x1

    :cond_1
    sub-long/2addr p1, v2

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private static writeLE32(Ljava/io/OutputStream;J)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0xff

    and-long v2, p1, v0

    long-to-int v2, v2

    .line 236
    invoke-virtual {p0, v2}, Ljava/io/OutputStream;->write(I)V

    const/16 v2, 0x8

    shr-long v2, p1, v2

    and-long/2addr v2, v0

    long-to-int v2, v2

    .line 237
    invoke-virtual {p0, v2}, Ljava/io/OutputStream;->write(I)V

    const/16 v2, 0x10

    shr-long v2, p1, v2

    and-long/2addr v2, v0

    long-to-int v2, v2

    .line 238
    invoke-virtual {p0, v2}, Ljava/io/OutputStream;->write(I)V

    const/16 v2, 0x18

    shr-long/2addr p1, v2

    and-long/2addr p1, v0

    long-to-int p1, p1

    .line 239
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method
