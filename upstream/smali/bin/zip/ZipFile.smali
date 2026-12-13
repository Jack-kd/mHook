.class public Lbin/zip/ZipFile;
.super Ljava/lang/Object;
.source "ZipFile.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbin/zip/ZipFile$EocdRecord;
    }
.end annotation


# instance fields
.field private final archive:Lbin/io/RandomAccessFile;

.field private closed:Z

.field private final entries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lbin/zip/ZipEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lbin/io/RandomAccessFile;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lbin/zip/ZipFile;->entries:Ljava/util/Map;

    const/4 v0, 0x0

    .line 319
    iput-boolean v0, p0, Lbin/zip/ZipFile;->closed:Z

    .line 23
    iput-object p1, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    .line 24
    invoke-direct {p0}, Lbin/zip/ZipFile;->readEntries()V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    const-string v0, "r"

    invoke-static {p1, v0}, Lbin/io/RandomAccessFactory;->from(Ljava/io/File;Ljava/lang/String;)Lbin/io/RandomAccessFile;

    move-result-object p1

    invoke-direct {p0, p1}, Lbin/zip/ZipFile;-><init>(Lbin/io/RandomAccessFile;)V

    return-void
.end method

.method private _length()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 269
    iget-object v0, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0}, Lbin/io/RandomAccessFile;->length()J

    move-result-wide v0

    return-wide v0
.end method

.method private _readBytes(I)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 287
    new-array p1, p1, [B

    .line 288
    iget-object v0, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0, p1}, Lbin/io/RandomAccessFile;->readFully([B)V

    return-object p1
.end method

.method private _readInt()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 293
    iget-object v0, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0}, Lbin/io/RandomAccessFile;->read()I

    move-result v0

    .line 294
    iget-object v1, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v1}, Lbin/io/RandomAccessFile;->read()I

    move-result v1

    .line 295
    iget-object v2, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v2}, Lbin/io/RandomAccessFile;->read()I

    move-result v2

    .line 296
    iget-object v3, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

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

    .line 298
    :cond_0
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method private _readLong()J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 316
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUInt()J

    move-result-wide v0

    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUInt()J

    move-result-wide v2

    const/16 v4, 0x20

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method private _readUInt()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 311
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readInt()I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method private _readUShort()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 303
    iget-object v0, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0}, Lbin/io/RandomAccessFile;->read()I

    move-result v0

    .line 304
    iget-object v1, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v1}, Lbin/io/RandomAccessFile;->read()I

    move-result v1

    or-int v2, v0, v1

    if-ltz v2, :cond_0

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0

    .line 306
    :cond_0
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method private _seek(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 273
    iget-object v0, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0, p1, p2}, Lbin/io/RandomAccessFile;->seek(J)V

    return-void
.end method

.method private _skip(J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_1

    .line 279
    iget-object v0, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0}, Lbin/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 280
    iget-object p1, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {p1}, Lbin/io/RandomAccessFile;->length()J

    move-result-wide p1

    cmp-long p1, v0, p1

    if-gtz p1, :cond_0

    .line 283
    iget-object p1, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {p1, v0, v1}, Lbin/io/RandomAccessFile;->seek(J)V

    return-void

    .line 282
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    .line 278
    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Skip "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic lambda$readEntries$0(Lbin/zip/ZipEntry;Lbin/zip/ZipEntry;)I
    .locals 2

    .line 102
    invoke-virtual {p0}, Lbin/zip/ZipEntry;->getHeaderOffset()J

    move-result-wide v0

    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getHeaderOffset()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private parseEocdRecord(JZ)Lbin/zip/ZipFile$EocdRecord;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 194
    invoke-direct {p0, p1, p2}, Lbin/zip/ZipFile;->_seek(J)V

    if-eqz p3, :cond_0

    const-wide/16 p1, 0x10

    .line 200
    invoke-direct {p0, p1, p2}, Lbin/zip/ZipFile;->_skip(J)V

    const-wide/16 p1, -0x1

    move-wide v3, p1

    move-wide v5, v3

    goto :goto_0

    :cond_0
    const-wide/16 p1, 0x4

    .line 202
    invoke-direct {p0, p1, p2}, Lbin/zip/ZipFile;->_skip(J)V

    .line 203
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUShort()I

    move-result p1

    int-to-long p1, p1

    const-wide/16 v0, 0x6

    .line 204
    invoke-direct {p0, v0, v1}, Lbin/zip/ZipFile;->_skip(J)V

    .line 205
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUInt()J

    move-result-wide v0

    move-wide v3, p1

    move-wide v5, v0

    .line 207
    :goto_0
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUShort()I

    move-result v7

    .line 208
    new-instance v2, Lbin/zip/ZipFile$EocdRecord;

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v8}, Lbin/zip/ZipFile$EocdRecord;-><init>(JJIZ)V

    return-object v2
.end method

.method private parseZip64EocdRecord(JI)Lbin/zip/ZipFile$EocdRecord;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 212
    invoke-direct {p0, p1, p2}, Lbin/zip/ZipFile;->_seek(J)V

    .line 213
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readInt()I

    move-result v0

    const v1, 0x6064b50

    if-ne v0, v1, :cond_1

    const-wide/16 p1, 0xc

    .line 218
    invoke-direct {p0, p1, p2}, Lbin/zip/ZipFile;->_skip(J)V

    .line 219
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readInt()I

    move-result p1

    .line 220
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readInt()I

    move-result p2

    .line 221
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readLong()J

    move-result-wide v1

    .line 222
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readLong()J

    move-result-wide v3

    .line 223
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readLong()J

    move-wide v5, v3

    .line 224
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readLong()J

    move-result-wide v3

    cmp-long v0, v1, v5

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    .line 231
    new-instance v0, Lbin/zip/ZipFile$EocdRecord;

    const/4 v6, 0x1

    move v5, p3

    invoke-direct/range {v0 .. v6}, Lbin/zip/ZipFile$EocdRecord;-><init>(JJIZ)V

    return-object v0

    .line 226
    :cond_0
    new-instance p3, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Spanned archives not supported : numEntries="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", totalNumEntries="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", diskNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", diskWithCentralDirStart="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p3

    .line 215
    :cond_1
    new-instance p3, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid zip64 eocd record offset, sig="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 216
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " offset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method private parseZip64EocdRecordLocator(J)J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x14

    cmp-long v2, p1, v0

    if-lez v2, :cond_1

    sub-long/2addr p1, v0

    .line 179
    invoke-direct {p0, p1, p2}, Lbin/zip/ZipFile;->_seek(J)V

    .line 180
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readInt()I

    move-result p1

    const p2, 0x7064b50

    if-ne p1, p2, :cond_1

    .line 181
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readInt()I

    move-result p1

    .line 182
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readLong()J

    move-result-wide v0

    .line 183
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readInt()I

    move-result p2

    const/4 v2, 0x1

    if-ne p2, v2, :cond_0

    if-nez p1, :cond_0

    return-wide v0

    .line 185
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Spanned archives not supported"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    const-wide/16 p1, -0x1

    return-wide p1
.end method

.method private readEntries()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Lbin/zip/ZipFile;->readEocdRecord()Lbin/zip/ZipFile$EocdRecord;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 52
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 53
    iget-boolean v2, v0, Lbin/zip/ZipFile$EocdRecord;->zip64:Z

    .line 54
    iget-wide v3, v0, Lbin/zip/ZipFile$EocdRecord;->centralDirOffset:J

    invoke-direct {p0, v3, v4}, Lbin/zip/ZipFile;->_seek(J)V

    .line 55
    :goto_0
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readInt()I

    move-result v0

    const v3, 0x2014b50

    if-ne v0, v3, :cond_3

    .line 56
    new-instance v0, Lbin/zip/ZipEntry;

    invoke-direct {v0}, Lbin/zip/ZipEntry;-><init>()V

    .line 57
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUShort()I

    move-result v3

    shr-int/lit8 v3, v3, 0x8

    and-int/lit8 v3, v3, 0xf

    .line 58
    invoke-virtual {v0, v3}, Lbin/zip/ZipEntry;->setPlatform(I)V

    .line 60
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUShort()I

    .line 62
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUShort()I

    move-result v3

    invoke-virtual {v0, v3}, Lbin/zip/ZipEntry;->setGeneralPurposeFlag(I)V

    .line 63
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUShort()I

    move-result v3

    invoke-virtual {v0, v3}, Lbin/zip/ZipEntry;->setMethod(I)V

    .line 64
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUInt()J

    move-result-wide v3

    invoke-static {v3, v4}, Lbin/zip/ZipUtil;->dosToJavaTime(J)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lbin/zip/ZipEntry;->setTime(J)V

    .line 65
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readInt()I

    move-result v3

    invoke-virtual {v0, v3}, Lbin/zip/ZipEntry;->setCrc(I)V

    .line 67
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUInt()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lbin/zip/ZipEntry;->setCompressedSize(J)V

    .line 68
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUInt()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lbin/zip/ZipEntry;->setSize(J)V

    .line 70
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUShort()I

    move-result v3

    .line 71
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUShort()I

    move-result v4

    .line 72
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUShort()I

    move-result v5

    .line 74
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUShort()I

    .line 76
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUShort()I

    move-result v6

    invoke-virtual {v0, v6}, Lbin/zip/ZipEntry;->setInternalAttributes(I)V

    .line 77
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readInt()I

    move-result v6

    invoke-virtual {v0, v6}, Lbin/zip/ZipEntry;->setExternalAttributes(I)V

    .line 79
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUInt()J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Lbin/zip/ZipEntry;->setHeaderOffset(J)V

    .line 81
    invoke-direct {p0, v3}, Lbin/zip/ZipFile;->_readBytes(I)[B

    move-result-object v3

    invoke-virtual {v0, v3}, Lbin/zip/ZipEntry;->setNameData([B)V

    if-lez v4, :cond_1

    if-eqz v2, :cond_0

    .line 85
    invoke-direct {p0, v4}, Lbin/zip/ZipFile;->_readBytes(I)[B

    move-result-object v3

    invoke-virtual {v0, v3}, Lbin/zip/ZipEntry;->setupZip64WithCenterDirectoryExtra([B)Z

    goto :goto_1

    :cond_0
    int-to-long v3, v4

    .line 87
    invoke-direct {p0, v3, v4}, Lbin/zip/ZipFile;->_skip(J)V

    :cond_1
    :goto_1
    if-lez v5, :cond_2

    .line 92
    :try_start_0
    invoke-direct {p0, v5}, Lbin/zip/ZipFile;->_readBytes(I)[B

    move-result-object v3

    .line 93
    invoke-virtual {v0, v3}, Lbin/zip/ZipEntry;->setCommentData([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 98
    :catch_0
    :cond_2
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 102
    :cond_3
    new-instance v0, Lbin/zip/ZipFile$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lbin/zip/ZipFile$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 103
    new-instance v0, Ljava/util/HashSet;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 105
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lbin/zip/ZipEntry;

    .line 107
    :try_start_1
    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getHeaderOffset()J

    move-result-wide v4

    const-wide/16 v6, 0x1a

    add-long/2addr v6, v4

    .line 108
    invoke-direct {p0, v6, v7}, Lbin/zip/ZipFile;->_seek(J)V

    .line 109
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUShort()I

    move-result v6

    .line 110
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readUShort()I

    move-result v7

    int-to-long v8, v6

    .line 111
    invoke-direct {p0, v8, v9}, Lbin/zip/ZipFile;->_skip(J)V

    .line 112
    invoke-direct {p0, v7}, Lbin/zip/ZipFile;->_readBytes(I)[B

    move-result-object v6

    const/4 v10, 0x1

    .line 114
    invoke-static {v6, v10}, Lbin/zip/ExtraDataRecord;->remove([BI)[B

    move-result-object v6

    .line 115
    invoke-virtual {v3, v6}, Lbin/zip/ZipEntry;->setExtra([B)V

    const-wide/16 v10, 0x1e

    add-long/2addr v4, v10

    add-long/2addr v4, v8

    int-to-long v6, v7

    add-long/2addr v4, v6

    .line 116
    invoke-virtual {v3, v4, v5}, Lbin/zip/ZipEntry;->setDataOffset(J)V

    .line 118
    invoke-virtual {v3}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v3

    .line 120
    invoke-virtual {v3}, Ljava/io/EOFException;->printStackTrace()V

    goto :goto_2

    .line 123
    :cond_4
    iget-object v2, p0, Lbin/zip/ZipFile;->entries:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 124
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lbin/zip/ZipEntry;

    .line 125
    invoke-virtual {v2}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    .line 126
    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 127
    iget-object v4, p0, Lbin/zip/ZipFile;->entries:Ljava/util/Map;

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_6
    return-void

    .line 50
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "EOCD not found"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readEocdRecord()Lbin/zip/ZipFile$EocdRecord;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    invoke-direct {p0}, Lbin/zip/ZipFile;->_length()J

    move-result-wide v0

    const-wide/16 v2, 0x16

    sub-long v2, v0, v2

    const-wide/32 v4, 0x10015

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x0

    .line 136
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :goto_0
    cmp-long v4, v2, v0

    const/4 v5, 0x0

    if-ltz v4, :cond_4

    .line 138
    invoke-direct {p0, v2, v3}, Lbin/zip/ZipFile;->_seek(J)V

    .line 139
    invoke-direct {p0}, Lbin/zip/ZipFile;->_readInt()I

    move-result v4

    const v6, 0x6054b50

    if-ne v4, v6, :cond_3

    .line 150
    :try_start_0
    invoke-direct {p0, v2, v3}, Lbin/zip/ZipFile;->parseZip64EocdRecordLocator(J)J

    move-result-wide v0

    const-wide/16 v6, 0x4

    add-long/2addr v2, v6

    const-wide/16 v6, -0x1

    cmp-long v4, v0, v6

    if-eqz v4, :cond_0

    const/4 v6, 0x1

    goto :goto_1

    :cond_0
    const/4 v6, 0x0

    .line 152
    :goto_1
    invoke-direct {p0, v2, v3, v6}, Lbin/zip/ZipFile;->parseEocdRecord(JZ)Lbin/zip/ZipFile$EocdRecord;

    move-result-object v2

    .line 153
    iget v3, v2, Lbin/zip/ZipFile$EocdRecord;->commentLength:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    if-lez v3, :cond_1

    .line 155
    :try_start_1
    iget v3, v2, Lbin/zip/ZipFile$EocdRecord;->commentLength:I

    invoke-direct {p0, v3}, Lbin/zip/ZipFile;->_readBytes(I)[B
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 157
    :catch_0
    :try_start_2
    new-instance v6, Lbin/zip/ZipFile$EocdRecord;

    iget-wide v7, v2, Lbin/zip/ZipFile$EocdRecord;->numEntries:J

    iget-wide v9, v2, Lbin/zip/ZipFile$EocdRecord;->centralDirOffset:J

    iget-boolean v12, v2, Lbin/zip/ZipFile$EocdRecord;->zip64:Z

    const/4 v11, 0x0

    invoke-direct/range {v6 .. v12}, Lbin/zip/ZipFile$EocdRecord;-><init>(JJIZ)V

    move-object v2, v6

    :cond_1
    :goto_2
    if-eqz v4, :cond_2

    .line 162
    iget v2, v2, Lbin/zip/ZipFile$EocdRecord;->commentLength:I

    invoke-direct {p0, v0, v1, v2}, Lbin/zip/ZipFile;->parseZip64EocdRecord(JI)Lbin/zip/ZipFile$EocdRecord;

    move-result-object v2
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    :cond_2
    return-object v2

    :catch_1
    move-exception v0

    .line 167
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    return-object v5

    :cond_3
    const-wide/16 v4, 0x1

    sub-long/2addr v2, v4

    goto :goto_0

    :cond_4
    return-object v5
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 323
    iget-boolean v0, p0, Lbin/zip/ZipFile;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 325
    :cond_0
    iget-object v0, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0}, Lbin/io/RandomAccessFile;->close()V

    const/4 v0, 0x1

    .line 326
    iput-boolean v0, p0, Lbin/zip/ZipFile;->closed:Z

    return-void
.end method

.method public getArchive()Lbin/io/RandomAccessFile;
    .locals 1

    .line 265
    iget-object v0, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    return-object v0
.end method

.method public getEntries()Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lbin/zip/ZipEntry;",
            ">;"
        }
    .end annotation

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lbin/zip/ZipFile;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getEntry(Ljava/lang/String;)Lbin/zip/ZipEntry;
    .locals 1

    .line 28
    iget-object v0, p0, Lbin/zip/ZipFile;->entries:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lbin/zip/ZipEntry;

    return-object p1
.end method

.method public getEntryNonNull(Ljava/lang/String;)Lbin/zip/ZipEntry;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lbin/zip/ZipFile;->entries:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbin/zip/ZipEntry;

    if-eqz v0, :cond_0

    return-object v0

    .line 34
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Entry not found: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getEntrySize()I
    .locals 1

    .line 44
    iget-object v0, p0, Lbin/zip/ZipFile;->entries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

.method public getInputStream(Lbin/zip/ZipEntry;)Ljava/io/InputStream;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 239
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getDataOffset()J

    move-result-wide v2

    .line 240
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getMethod()I

    move-result v6

    .line 241
    new-instance v0, Lbin/zip/BridgeInputStream;

    iget-object v1, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    if-nez v6, :cond_0

    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getSize()J

    move-result-wide v4

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v4

    :goto_0
    invoke-direct/range {v0 .. v5}, Lbin/zip/BridgeInputStream;-><init>(Lbin/io/RandomAccessFile;JJ)V

    if-eqz v6, :cond_2

    const/16 v1, 0x8

    if-ne v6, v1, :cond_1

    .line 244
    new-instance v1, Lbin/zip/NoWrapInflaterInputStream;

    invoke-direct {v1, p1, v0}, Lbin/zip/NoWrapInflaterInputStream;-><init>(Lbin/zip/ZipEntry;Ljava/io/InputStream;)V

    move-object v0, v1

    goto :goto_1

    .line 249
    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported compression method "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getMethod()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_1
    if-eqz v6, :cond_3

    .line 252
    new-instance p1, Ljava/io/BufferedInputStream;

    const/high16 v1, 0x10000

    invoke-direct {p1, v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    return-object p1

    :cond_3
    return-object v0
.end method

.method public getRawInputStream(Lbin/zip/ZipEntry;)Ljava/io/InputStream;
    .locals 6

    .line 235
    new-instance v0, Lbin/zip/BridgeInputStream;

    iget-object v1, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getDataOffset()J

    move-result-wide v2

    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v4

    invoke-direct/range {v0 .. v5}, Lbin/zip/BridgeInputStream;-><init>(Lbin/io/RandomAccessFile;JJ)V

    return-object v0
.end method

.method public openEntryAsZipFile(Lbin/zip/ZipEntry;)Lbin/zip/ZipFile;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 258
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getMethod()I

    move-result v0

    if-nez v0, :cond_0

    .line 261
    new-instance v0, Lbin/zip/ZipFile;

    iget-object v1, p0, Lbin/zip/ZipFile;->archive:Lbin/io/RandomAccessFile;

    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getDataOffset()J

    move-result-wide v2

    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v4

    invoke-interface {v1, v2, v3, v4, v5}, Lbin/io/RandomAccessFile;->newFragment(JJ)Lbin/io/RandomAccessFile;

    move-result-object p1

    invoke-direct {v0, p1}, Lbin/zip/ZipFile;-><init>(Lbin/io/RandomAccessFile;)V

    return-object v0

    .line 259
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Entry is not stored: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
