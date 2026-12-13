.class public Lcn/mhook/npatch/ZipEntryPatcher;
.super Ljava/lang/Object;
.source "ZipEntryPatcher.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static deflate([B)[B
    .locals 4

    .line 96
    new-instance v0, Ljava/util/zip/Deflater;

    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/util/zip/Deflater;-><init>(IZ)V

    .line 98
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/util/zip/Deflater;->setInput([B)V

    .line 99
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finish()V

    .line 100
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 101
    new-array v1, v1, [B

    .line 102
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finished()Z

    move-result v2

    if-nez v2, :cond_1

    .line 103
    invoke-virtual {v0, v1}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result v2

    if-gtz v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 105
    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 107
    :cond_1
    :goto_1
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 109
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    .line 110
    throw p0
.end method

.method private static findEocd(Ljava/io/RandomAccessFile;J)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/32 v0, 0x10015

    sub-long v0, p1, v0

    const-wide/16 v2, 0x0

    .line 114
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sub-long/2addr p1, v0

    long-to-int p1, p1

    .line 116
    new-array p2, p1, [B

    .line 117
    invoke-virtual {p0, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 118
    invoke-virtual {p0, p2}, Ljava/io/RandomAccessFile;->readFully([B)V

    add-int/lit8 p1, p1, -0x16

    :goto_0
    if-ltz p1, :cond_1

    .line 120
    invoke-static {p2, p1}, Lcn/mhook/npatch/ZipEntryPatcher;->i32([BI)I

    move-result p0

    const v2, 0x6054b50

    if-ne p0, v2, :cond_0

    int-to-long p0, p1

    add-long/2addr v0, p0

    return-wide v0

    :cond_0
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_1
    const-wide/16 p0, -0x1

    return-wide p0
.end method

.method private static i32([BI)I
    .locals 2

    .line 126
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static patchEntry(Ljava/io/RandomAccessFile;JJIJ[B)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-nez p5, :cond_0

    move-object p5, p8

    goto :goto_0

    :cond_0
    if-ne p5, v0, :cond_4

    .line 64
    invoke-static {p8}, Lcn/mhook/npatch/ZipEntryPatcher;->deflate([B)[B

    move-result-object p5

    .line 69
    :goto_0
    array-length v2, p5

    int-to-long v2, v2

    cmp-long p6, v2, p6

    if-lez p6, :cond_1

    return v1

    .line 70
    :cond_1
    new-instance p6, Ljava/util/zip/CRC32;

    invoke-direct {p6}, Ljava/util/zip/CRC32;-><init>()V

    .line 71
    invoke-virtual {p6, p8}, Ljava/util/zip/CRC32;->update([B)V

    .line 72
    invoke-virtual {p6}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p6

    .line 73
    invoke-virtual {p0, p3, p4}, Ljava/io/RandomAccessFile;->seek(J)V

    const/16 v2, 0x1e

    .line 74
    new-array v2, v2, [B

    .line 75
    invoke-virtual {p0, v2}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 76
    invoke-static {v2, v1}, Lcn/mhook/npatch/ZipEntryPatcher;->i32([BI)I

    move-result v3

    const v4, 0x4034b50

    if-eq v3, v4, :cond_2

    return v1

    :cond_2
    const/4 v3, 0x6

    .line 77
    invoke-static {v2, v3}, Lcn/mhook/npatch/ZipEntryPatcher;->u16([BI)I

    move-result v3

    and-int/2addr v0, v3

    if-eqz v0, :cond_3

    return v1

    :cond_3
    const/16 v0, 0x1a

    .line 79
    invoke-static {v2, v0}, Lcn/mhook/npatch/ZipEntryPatcher;->u16([BI)I

    move-result v0

    const/16 v1, 0x1c

    .line 80
    invoke-static {v2, v1}, Lcn/mhook/npatch/ZipEntryPatcher;->u16([BI)I

    move-result v1

    const-wide/16 v2, 0x1e

    add-long/2addr v2, p3

    int-to-long v4, v0

    add-long/2addr v2, v4

    int-to-long v0, v1

    add-long/2addr v2, v0

    .line 82
    invoke-virtual {p0, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 83
    invoke-virtual {p0, p5}, Ljava/io/RandomAccessFile;->write([B)V

    const-wide/16 v0, 0xe

    add-long/2addr p3, v0

    .line 84
    invoke-virtual {p0, p3, p4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 85
    invoke-static {p0, p6, p7}, Lcn/mhook/npatch/ZipEntryPatcher;->writeU32LE(Ljava/io/RandomAccessFile;J)V

    .line 86
    array-length p3, p5

    int-to-long p3, p3

    invoke-static {p0, p3, p4}, Lcn/mhook/npatch/ZipEntryPatcher;->writeU32LE(Ljava/io/RandomAccessFile;J)V

    .line 87
    array-length p3, p8

    int-to-long p3, p3

    invoke-static {p0, p3, p4}, Lcn/mhook/npatch/ZipEntryPatcher;->writeU32LE(Ljava/io/RandomAccessFile;J)V

    const-wide/16 p3, 0x10

    add-long/2addr p1, p3

    .line 88
    invoke-virtual {p0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 89
    invoke-static {p0, p6, p7}, Lcn/mhook/npatch/ZipEntryPatcher;->writeU32LE(Ljava/io/RandomAccessFile;J)V

    .line 90
    array-length p1, p5

    int-to-long p1, p1

    invoke-static {p0, p1, p2}, Lcn/mhook/npatch/ZipEntryPatcher;->writeU32LE(Ljava/io/RandomAccessFile;J)V

    .line 91
    array-length p1, p8

    int-to-long p1, p1

    invoke-static {p0, p1, p2}, Lcn/mhook/npatch/ZipEntryPatcher;->writeU32LE(Ljava/io/RandomAccessFile;J)V

    const/4 p0, 0x1

    return p0

    :cond_4
    return v1
.end method

.method private static readU16LE(Ljava/io/RandomAccessFile;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    .line 139
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result p0

    and-int/lit16 v0, v0, 0xff

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static readU32LE(Ljava/io/RandomAccessFile;)J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v1

    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v2

    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result p0

    int-to-long v3, v0

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    int-to-long v0, v1

    and-long/2addr v0, v5

    const/16 v7, 0x8

    shl-long/2addr v0, v7

    or-long/2addr v0, v3

    int-to-long v2, v2

    and-long/2addr v2, v5

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    int-to-long v2, p0

    and-long/2addr v2, v5

    const/16 p0, 0x18

    shl-long/2addr v2, p0

    or-long/2addr v0, v2

    return-wide v0
.end method

.method public static replace(Ljava/io/File;Ljava/lang/String;[B)Z
    .locals 19

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 20
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    move-object/from16 v4, p0

    invoke-direct {v2, v4, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    .line 21
    :try_start_1
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v3

    .line 22
    invoke-static {v2, v3, v4}, Lcn/mhook/npatch/ZipEntryPatcher;->findEocd(Ljava/io/RandomAccessFile;J)J

    move-result-wide v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    const-wide/16 v7, 0x0

    cmp-long v1, v5, v7

    if-gez v1, :cond_0

    .line 53
    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    return v0

    :cond_0
    const-wide/16 v7, 0xa

    add-long/2addr v5, v7

    .line 24
    :try_start_3
    invoke-virtual {v2, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 25
    invoke-static {v2}, Lcn/mhook/npatch/ZipEntryPatcher;->readU16LE(Ljava/io/RandomAccessFile;)I

    move-result v1

    .line 26
    invoke-static {v2}, Lcn/mhook/npatch/ZipEntryPatcher;->readU32LE(Ljava/io/RandomAccessFile;)J

    move-result-wide v5

    .line 27
    invoke-static {v2}, Lcn/mhook/npatch/ZipEntryPatcher;->readU32LE(Ljava/io/RandomAccessFile;)J

    move-result-wide v7

    add-long v9, v7, v5

    cmp-long v3, v9, v3

    if-gtz v3, :cond_6

    const-wide/32 v3, 0x4000000

    cmp-long v3, v5, v3

    if-lez v3, :cond_1

    goto/16 :goto_1

    :cond_1
    long-to-int v3, v5

    .line 29
    new-array v4, v3, [B

    .line 30
    invoke-virtual {v2, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 31
    invoke-virtual {v2, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    move v5, v0

    move v6, v5

    :goto_0
    if-ge v5, v1, :cond_5

    add-int/lit8 v9, v6, 0x2e

    if-gt v9, v3, :cond_5

    .line 34
    invoke-static {v4, v6}, Lcn/mhook/npatch/ZipEntryPatcher;->i32([BI)I

    move-result v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    const v11, 0x2014b50

    if-eq v10, v11, :cond_2

    .line 53
    :try_start_4
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    return v0

    :cond_2
    add-int/lit8 v10, v6, 0xa

    .line 35
    :try_start_5
    invoke-static {v4, v10}, Lcn/mhook/npatch/ZipEntryPatcher;->u16([BI)I

    move-result v10

    add-int/lit8 v11, v6, 0x14

    .line 36
    invoke-static {v4, v11}, Lcn/mhook/npatch/ZipEntryPatcher;->u32([BI)J

    move-result-wide v11

    add-int/lit8 v13, v6, 0x1c

    .line 37
    invoke-static {v4, v13}, Lcn/mhook/npatch/ZipEntryPatcher;->u16([BI)I

    move-result v13

    add-int/lit8 v14, v6, 0x1e

    .line 38
    invoke-static {v4, v14}, Lcn/mhook/npatch/ZipEntryPatcher;->u16([BI)I

    move-result v14

    add-int/lit8 v15, v6, 0x20

    .line 39
    invoke-static {v4, v15}, Lcn/mhook/npatch/ZipEntryPatcher;->u16([BI)I

    move-result v15
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    move/from16 v16, v0

    add-int/lit8 v0, v6, 0x2a

    .line 40
    :try_start_6
    invoke-static {v4, v0}, Lcn/mhook/npatch/ZipEntryPatcher;->u32([BI)J

    move-result-wide v17
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    add-int v0, v9, v13

    if-le v0, v3, :cond_3

    .line 53
    :try_start_7
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    return v16

    .line 42
    :cond_3
    :try_start_8
    new-instance v0, Ljava/lang/String;

    move/from16 p0, v1

    const-string v1, "UTF-8"

    invoke-direct {v0, v4, v9, v13, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    move-object/from16 v1, p1

    .line 43
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    int-to-long v0, v6

    add-long v3, v7, v0

    move v7, v10

    move-wide v8, v11

    move-wide/from16 v5, v17

    move-object/from16 v10, p2

    .line 44
    invoke-static/range {v2 .. v10}, Lcn/mhook/npatch/ZipEntryPatcher;->patchEntry(Ljava/io/RandomAccessFile;JJIJ[B)Z

    move-result v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 53
    :try_start_9
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    return v0

    :cond_4
    add-int/lit8 v13, v13, 0x2e

    add-int/2addr v13, v14

    add-int/2addr v13, v15

    add-int/2addr v6, v13

    add-int/lit8 v5, v5, 0x1

    move/from16 v1, p0

    move/from16 v0, v16

    goto :goto_0

    :cond_5
    move/from16 v16, v0

    :try_start_a
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :catchall_4
    return v16

    :cond_6
    :goto_1
    move/from16 v16, v0

    :try_start_b
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :catchall_5
    return v16

    :catchall_6
    move/from16 v16, v0

    :catchall_7
    move-object v1, v2

    goto :goto_2

    :catchall_8
    move/from16 v16, v0

    :goto_2
    if-eqz v1, :cond_7

    :try_start_c
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    :catchall_9
    :cond_7
    return v16
.end method

.method private static u16([BI)I
    .locals 1

    .line 130
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32([BI)J
    .locals 2

    .line 134
    invoke-static {p0, p1}, Lcn/mhook/npatch/ZipEntryPatcher;->i32([BI)I

    move-result p0

    int-to-long p0, p0

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method

.method private static writeU32LE(Ljava/io/RandomAccessFile;J)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0xff

    and-long v2, p1, v0

    long-to-int v2, v2

    .line 149
    invoke-virtual {p0, v2}, Ljava/io/RandomAccessFile;->write(I)V

    const/16 v2, 0x8

    shr-long v2, p1, v2

    and-long/2addr v2, v0

    long-to-int v2, v2

    .line 150
    invoke-virtual {p0, v2}, Ljava/io/RandomAccessFile;->write(I)V

    const/16 v2, 0x10

    shr-long v2, p1, v2

    and-long/2addr v2, v0

    long-to-int v2, v2

    .line 151
    invoke-virtual {p0, v2}, Ljava/io/RandomAccessFile;->write(I)V

    const/16 v2, 0x18

    shr-long/2addr p1, v2

    and-long/2addr p1, v0

    long-to-int p1, p1

    .line 152
    invoke-virtual {p0, p1}, Ljava/io/RandomAccessFile;->write(I)V

    return-void
.end method
