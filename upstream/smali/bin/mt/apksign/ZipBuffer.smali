.class Lbin/mt/apksign/ZipBuffer;
.super Ljava/lang/Object;
.source "ZipBuffer.java"


# static fields
.field static final APK_SIG_BLOCK_MAGIC_HI:J = 0x3234206b636f6c42L

.field static final APK_SIG_BLOCK_MAGIC_LO:J = 0x20676953204b5041L

.field static final APK_SIG_BLOCK_MIN_SIZE:I = 0x20

.field static final EOCD_SIG:I = 0x6054b50

.field static final MAX_EOCD_SIZE:I = 0x10015

.field static final MIN_EOCD_SIZE:I = 0x16


# instance fields
.field private final centralDirectoryOffset:J

.field private final centralDirectorySizeBytes:J

.field private final entriesDataSizeBytes:J

.field private final eocdOffset:J

.field private final file:Lbin/io/RandomAccessFile;

.field private final hasApkSigBlock:Z


# direct methods
.method constructor <init>(Lbin/io/RandomAccessFile;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    .line 26
    invoke-virtual {p0}, Lbin/mt/apksign/ZipBuffer;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x16

    sub-long v2, v0, v2

    const-wide/32 v4, 0x10015

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x0

    .line 29
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :goto_0
    cmp-long p1, v2, v0

    if-ltz p1, :cond_2

    .line 31
    invoke-virtual {p0, v2, v3}, Lbin/mt/apksign/ZipBuffer;->seek(J)V

    .line 32
    invoke-virtual {p0}, Lbin/mt/apksign/ZipBuffer;->readInt()I

    move-result p1

    const v4, 0x6054b50

    if-ne p1, v4, :cond_1

    .line 42
    iput-wide v2, p0, Lbin/mt/apksign/ZipBuffer;->eocdOffset:J

    const-wide/16 v0, 0xc

    add-long/2addr v2, v0

    .line 44
    invoke-virtual {p0, v2, v3}, Lbin/mt/apksign/ZipBuffer;->seek(J)V

    .line 45
    invoke-virtual {p0}, Lbin/mt/apksign/ZipBuffer;->readUInt()J

    move-result-wide v0

    iput-wide v0, p0, Lbin/mt/apksign/ZipBuffer;->centralDirectorySizeBytes:J

    .line 46
    invoke-virtual {p0}, Lbin/mt/apksign/ZipBuffer;->readUInt()J

    move-result-wide v0

    iput-wide v0, p0, Lbin/mt/apksign/ZipBuffer;->centralDirectoryOffset:J

    const-wide/16 v2, 0x20

    cmp-long p1, v0, v2

    const/4 v2, 0x0

    if-ltz p1, :cond_0

    const-wide/16 v3, 0x10

    sub-long v3, v0, v3

    .line 52
    :try_start_0
    invoke-virtual {p0, v3, v4}, Lbin/mt/apksign/ZipBuffer;->seek(J)V

    .line 53
    invoke-virtual {p0}, Lbin/mt/apksign/ZipBuffer;->readLong()J

    move-result-wide v3

    const-wide v5, 0x20676953204b5041L

    cmp-long p1, v3, v5

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lbin/mt/apksign/ZipBuffer;->readLong()J

    move-result-wide v3

    const-wide v5, 0x3234206b636f6c42L    # 7.465385175170059E-67

    cmp-long p1, v3, v5

    if-nez p1, :cond_0

    const-wide/16 v3, 0x18

    sub-long v3, v0, v3

    .line 54
    invoke-virtual {p0, v3, v4}, Lbin/mt/apksign/ZipBuffer;->seek(J)V

    .line 55
    invoke-virtual {p0}, Lbin/mt/apksign/ZipBuffer;->readLong()J

    move-result-wide v3

    sub-long v5, v0, v3

    const-wide/16 v7, 0x8

    sub-long/2addr v5, v7

    .line 57
    invoke-virtual {p0, v5, v6}, Lbin/mt/apksign/ZipBuffer;->seek(J)V

    .line 58
    invoke-virtual {p0}, Lbin/mt/apksign/ZipBuffer;->readLong()J

    move-result-wide v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    cmp-long p1, v7, v3

    if-nez p1, :cond_0

    const/4 p1, 0x1

    move v2, p1

    move-wide v0, v5

    goto :goto_1

    :catch_0
    move-exception p1

    .line 65
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 67
    :cond_0
    :goto_1
    iput-wide v0, p0, Lbin/mt/apksign/ZipBuffer;->entriesDataSizeBytes:J

    .line 68
    iput-boolean v2, p0, Lbin/mt/apksign/ZipBuffer;->hasApkSigBlock:Z

    return-void

    :cond_1
    const-wide/16 v4, 0x1

    sub-long/2addr v2, v4

    goto :goto_0

    .line 39
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Archive is not a ZIP archive"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getCentralDirectoryOffset()J
    .locals 2

    .line 133
    iget-wide v0, p0, Lbin/mt/apksign/ZipBuffer;->centralDirectoryOffset:J

    return-wide v0
.end method

.method public getCentralDirectorySizeBytes()J
    .locals 2

    .line 137
    iget-wide v0, p0, Lbin/mt/apksign/ZipBuffer;->centralDirectorySizeBytes:J

    return-wide v0
.end method

.method public getEntriesDataSizeBytes()J
    .locals 2

    .line 129
    iget-wide v0, p0, Lbin/mt/apksign/ZipBuffer;->entriesDataSizeBytes:J

    return-wide v0
.end method

.method public getEocdOffset()J
    .locals 2

    .line 141
    iget-wide v0, p0, Lbin/mt/apksign/ZipBuffer;->eocdOffset:J

    return-wide v0
.end method

.method public getFile()Lbin/io/RandomAccessFile;
    .locals 1

    .line 149
    iget-object v0, p0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    return-object v0
.end method

.method public hasApkSigBlock()Z
    .locals 1

    .line 145
    iget-boolean v0, p0, Lbin/mt/apksign/ZipBuffer;->hasApkSigBlock:Z

    return v0
.end method

.method public length()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v0}, Lbin/io/RandomAccessFile;->length()J

    move-result-wide v0

    return-wide v0
.end method

.method public position()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v0}, Lbin/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    return-wide v0
.end method

.method public readBytes(I)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    new-array p1, p1, [B

    .line 95
    iget-object v0, p0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v0, p1}, Lbin/io/RandomAccessFile;->readFully([B)V

    return-object p1
.end method

.method public readInt()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v0}, Lbin/io/RandomAccessFile;->read()I

    move-result v0

    .line 101
    iget-object v1, p0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v1}, Lbin/io/RandomAccessFile;->read()I

    move-result v1

    .line 102
    iget-object v2, p0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v2}, Lbin/io/RandomAccessFile;->read()I

    move-result v2

    .line 103
    iget-object v3, p0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v3}, Lbin/io/RandomAccessFile;->read()I

    move-result v3

    or-int v4, v0, v1

    or-int/2addr v4, v2

    or-int/2addr v4, v3

    if-ltz v4, :cond_0

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    shl-int/lit8 v1, v2, 0x10

    or-int/2addr v0, v1

    shl-int/lit8 v1, v3, 0x18

    or-int/2addr v0, v1

    return v0

    .line 105
    :cond_0
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public readLong()J
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 110
    iget-object v1, v0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v1}, Lbin/io/RandomAccessFile;->read()I

    move-result v1

    int-to-long v1, v1

    .line 111
    iget-object v3, v0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v3}, Lbin/io/RandomAccessFile;->read()I

    move-result v3

    int-to-long v3, v3

    .line 112
    iget-object v5, v0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v5}, Lbin/io/RandomAccessFile;->read()I

    move-result v5

    int-to-long v5, v5

    .line 113
    iget-object v7, v0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v7}, Lbin/io/RandomAccessFile;->read()I

    move-result v7

    int-to-long v7, v7

    .line 114
    iget-object v9, v0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v9}, Lbin/io/RandomAccessFile;->read()I

    move-result v9

    int-to-long v9, v9

    .line 115
    iget-object v11, v0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v11}, Lbin/io/RandomAccessFile;->read()I

    move-result v11

    int-to-long v11, v11

    .line 116
    iget-object v13, v0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v13}, Lbin/io/RandomAccessFile;->read()I

    move-result v13

    int-to-long v13, v13

    .line 117
    iget-object v15, v0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v15}, Lbin/io/RandomAccessFile;->read()I

    move-result v15

    move-wide/from16 v16, v1

    int-to-long v0, v15

    or-long v18, v16, v3

    or-long v18, v18, v5

    or-long v18, v18, v7

    const-wide/16 v20, 0x0

    cmp-long v2, v18, v20

    if-ltz v2, :cond_0

    const/16 v2, 0x8

    shl-long v2, v3, v2

    or-long v2, v16, v2

    const/16 v4, 0x10

    shl-long v4, v5, v4

    or-long/2addr v2, v4

    const/16 v4, 0x18

    shl-long v4, v7, v4

    or-long/2addr v2, v4

    const/16 v4, 0x20

    shl-long v4, v9, v4

    or-long/2addr v2, v4

    const/16 v4, 0x28

    shl-long v4, v11, v4

    or-long/2addr v2, v4

    const/16 v4, 0x30

    shl-long v4, v13, v4

    or-long/2addr v2, v4

    const/16 v4, 0x38

    shl-long/2addr v0, v4

    or-long/2addr v0, v2

    return-wide v0

    .line 119
    :cond_0
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public readUInt()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    invoke-virtual {p0}, Lbin/mt/apksign/ZipBuffer;->readInt()I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public seek(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v0, p1, p2}, Lbin/io/RandomAccessFile;->seek(J)V

    return-void
.end method

.method public skip(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 86
    iget-object v0, p0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {v0}, Lbin/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    int-to-long v2, p1

    add-long/2addr v0, v2

    .line 87
    iget-object p1, p0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {p1}, Lbin/io/RandomAccessFile;->length()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-gtz p1, :cond_0

    .line 90
    iget-object p1, p0, Lbin/mt/apksign/ZipBuffer;->file:Lbin/io/RandomAccessFile;

    invoke-interface {p1, v0, v1}, Lbin/io/RandomAccessFile;->seek(J)V

    return-void

    .line 89
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    .line 85
    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Skip "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
