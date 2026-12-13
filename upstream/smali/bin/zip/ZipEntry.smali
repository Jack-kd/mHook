.class public Lbin/zip/ZipEntry;
.super Ljava/lang/Object;
.source "ZipEntry.java"


# static fields
.field public static final UNKNOWN_SIZE:J = -0x1L


# instance fields
.field private commentData:[B

.field private compressedSize:J

.field private crc:I

.field private dataOffset:J

.field private externalAttributes:I

.field private extra:[B

.field private generalPurposeFlag:I

.field private headerOffset:J

.field private internalAttributes:I

.field private method:I

.field private name:Ljava/lang/String;

.field private platform:I

.field private size:J

.field private time:J


# direct methods
.method constructor <init>()V
    .locals 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lbin/zip/ZipEntry;->platform:I

    const-wide/16 v1, -0x1

    .line 19
    iput-wide v1, p0, Lbin/zip/ZipEntry;->compressedSize:J

    .line 20
    iput-wide v1, p0, Lbin/zip/ZipEntry;->size:J

    .line 21
    iput v0, p0, Lbin/zip/ZipEntry;->internalAttributes:I

    .line 22
    iput v0, p0, Lbin/zip/ZipEntry;->externalAttributes:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lbin/zip/ZipEntry;->platform:I

    const-wide/16 v1, -0x1

    .line 19
    iput-wide v1, p0, Lbin/zip/ZipEntry;->compressedSize:J

    .line 20
    iput-wide v1, p0, Lbin/zip/ZipEntry;->size:J

    .line 21
    iput v0, p0, Lbin/zip/ZipEntry;->internalAttributes:I

    .line 22
    iput v0, p0, Lbin/zip/ZipEntry;->externalAttributes:I

    .line 32
    invoke-virtual {p0, p1}, Lbin/zip/ZipEntry;->setName(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getCommentData()[B
    .locals 1

    .line 184
    iget-object v0, p0, Lbin/zip/ZipEntry;->commentData:[B

    return-object v0
.end method

.method public getCompressedSize()J
    .locals 2

    .line 76
    iget-wide v0, p0, Lbin/zip/ZipEntry;->compressedSize:J

    return-wide v0
.end method

.method public getCrc()I
    .locals 1

    .line 68
    iget v0, p0, Lbin/zip/ZipEntry;->crc:I

    return v0
.end method

.method public getDataOffset()J
    .locals 2

    .line 141
    iget-wide v0, p0, Lbin/zip/ZipEntry;->dataOffset:J

    return-wide v0
.end method

.method public getExternalAttributes()I
    .locals 1

    .line 125
    iget v0, p0, Lbin/zip/ZipEntry;->externalAttributes:I

    return v0
.end method

.method public getExtra()[B
    .locals 1

    .line 109
    iget-object v0, p0, Lbin/zip/ZipEntry;->extra:[B

    return-object v0
.end method

.method public getGeneralPurposeFlag()I
    .locals 1

    .line 44
    iget v0, p0, Lbin/zip/ZipEntry;->generalPurposeFlag:I

    return v0
.end method

.method public getHeaderOffset()J
    .locals 2

    .line 133
    iget-wide v0, p0, Lbin/zip/ZipEntry;->headerOffset:J

    return-wide v0
.end method

.method public getInternalAttributes()I
    .locals 1

    .line 117
    iget v0, p0, Lbin/zip/ZipEntry;->internalAttributes:I

    return v0
.end method

.method public getMethod()I
    .locals 1

    .line 52
    iget v0, p0, Lbin/zip/ZipEntry;->method:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lbin/zip/ZipEntry;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPlatform()I
    .locals 1

    .line 36
    iget v0, p0, Lbin/zip/ZipEntry;->platform:I

    return v0
.end method

.method public getSize()J
    .locals 2

    .line 84
    iget-wide v0, p0, Lbin/zip/ZipEntry;->size:J

    return-wide v0
.end method

.method public getTime()J
    .locals 2

    .line 60
    iget-wide v0, p0, Lbin/zip/ZipEntry;->time:J

    return-wide v0
.end method

.method public isDirectory()Z
    .locals 2

    .line 92
    invoke-virtual {p0}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method setCommentData([B)V
    .locals 0

    .line 180
    iput-object p1, p0, Lbin/zip/ZipEntry;->commentData:[B

    return-void
.end method

.method public setCompressedSize(J)V
    .locals 0

    .line 80
    iput-wide p1, p0, Lbin/zip/ZipEntry;->compressedSize:J

    return-void
.end method

.method setCrc(I)V
    .locals 0

    .line 72
    iput p1, p0, Lbin/zip/ZipEntry;->crc:I

    return-void
.end method

.method setDataOffset(J)V
    .locals 0

    .line 145
    iput-wide p1, p0, Lbin/zip/ZipEntry;->dataOffset:J

    return-void
.end method

.method setExternalAttributes(I)V
    .locals 0

    .line 129
    iput p1, p0, Lbin/zip/ZipEntry;->externalAttributes:I

    return-void
.end method

.method setExtra([B)V
    .locals 0

    .line 113
    iput-object p1, p0, Lbin/zip/ZipEntry;->extra:[B

    return-void
.end method

.method setGeneralPurposeFlag(I)V
    .locals 0

    .line 48
    iput p1, p0, Lbin/zip/ZipEntry;->generalPurposeFlag:I

    return-void
.end method

.method setHeaderOffset(J)V
    .locals 0

    .line 137
    iput-wide p1, p0, Lbin/zip/ZipEntry;->headerOffset:J

    return-void
.end method

.method setInternalAttributes(I)V
    .locals 0

    .line 121
    iput p1, p0, Lbin/zip/ZipEntry;->internalAttributes:I

    return-void
.end method

.method public setMethod(I)V
    .locals 0

    .line 56
    iput p1, p0, Lbin/zip/ZipEntry;->method:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    .line 101
    const-string p1, ""

    .line 102
    :cond_0
    invoke-virtual {p0}, Lbin/zip/ZipEntry;->getPlatform()I

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x5c

    const/16 v1, 0x2f

    .line 103
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 105
    :cond_1
    iput-object p1, p0, Lbin/zip/ZipEntry;->name:Ljava/lang/String;

    return-void
.end method

.method setNameData([B)V
    .locals 2

    .line 176
    new-instance v0, Ljava/lang/String;

    sget-object v1, Lbin/zip/ZipConstant;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v0, p0, Lbin/zip/ZipEntry;->name:Ljava/lang/String;

    return-void
.end method

.method setPlatform(I)V
    .locals 0

    .line 40
    iput p1, p0, Lbin/zip/ZipEntry;->platform:I

    return-void
.end method

.method public setSize(J)V
    .locals 0

    .line 88
    iput-wide p1, p0, Lbin/zip/ZipEntry;->size:J

    return-void
.end method

.method public setTime(J)V
    .locals 0

    .line 64
    iput-wide p1, p0, Lbin/zip/ZipEntry;->time:J

    return-void
.end method

.method setupZip64WithCenterDirectoryExtra([B)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 149
    invoke-static {p1, v0}, Lbin/zip/ExtraDataRecord;->find([BI)Lbin/zip/ExtraDataRecord;

    move-result-object p1

    const/4 v1, 0x0

    const-wide v2, 0xffffffffL

    if-nez p1, :cond_1

    .line 151
    iget-wide v4, p0, Lbin/zip/ZipEntry;->compressedSize:J

    cmp-long p1, v4, v2

    if-eqz p1, :cond_0

    iget-wide v4, p0, Lbin/zip/ZipEntry;->size:J

    cmp-long p1, v4, v2

    if-eqz p1, :cond_0

    iget-wide v4, p0, Lbin/zip/ZipEntry;->headerOffset:J

    cmp-long p1, v4, v2

    if-eqz p1, :cond_0

    return v1

    .line 154
    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File contains no zip64 extended information: name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lbin/zip/ZipEntry;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", compressedSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lbin/zip/ZipEntry;->compressedSize:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lbin/zip/ZipEntry;->size:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", headerOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lbin/zip/ZipEntry;->headerOffset:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 161
    :cond_1
    iget-wide v4, p0, Lbin/zip/ZipEntry;->size:J

    cmp-long v4, v4, v2

    if-nez v4, :cond_2

    .line 162
    invoke-virtual {p1, v1}, Lbin/zip/ExtraDataRecord;->readLong(I)J

    move-result-wide v4

    iput-wide v4, p0, Lbin/zip/ZipEntry;->size:J

    const/16 v1, 0x8

    .line 165
    :cond_2
    iget-wide v4, p0, Lbin/zip/ZipEntry;->compressedSize:J

    cmp-long v4, v4, v2

    if-nez v4, :cond_3

    .line 166
    invoke-virtual {p1, v1}, Lbin/zip/ExtraDataRecord;->readLong(I)J

    move-result-wide v4

    iput-wide v4, p0, Lbin/zip/ZipEntry;->compressedSize:J

    add-int/lit8 v1, v1, 0x8

    .line 169
    :cond_3
    iget-wide v4, p0, Lbin/zip/ZipEntry;->headerOffset:J

    cmp-long v2, v4, v2

    if-nez v2, :cond_4

    .line 170
    invoke-virtual {p1, v1}, Lbin/zip/ExtraDataRecord;->readLong(I)J

    move-result-wide v1

    iput-wide v1, p0, Lbin/zip/ZipEntry;->headerOffset:J

    :cond_4
    return v0
.end method
