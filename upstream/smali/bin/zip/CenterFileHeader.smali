.class Lbin/zip/CenterFileHeader;
.super Ljava/lang/Object;
.source "CenterFileHeader.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lbin/zip/CenterFileHeader;",
        ">;"
    }
.end annotation


# instance fields
.field comment:[B

.field compressedSize:J

.field crc:I

.field dataOffset:J

.field diskNumberStart:I

.field externalAttributes:I

.field extra:[B

.field generalPurposeFlag:I

.field headerOffset:J

.field internalAttributes:I

.field isDirectory:Z

.field isHost:Z

.field isUtf8:Z

.field method:I

.field name:[B

.field nameStr:Ljava/lang/String;

.field offsetNeedZip64:Z

.field size:J

.field sizeNeedZip64:Z

.field time:I


# direct methods
.method constructor <init>(Lbin/zip/ZipEntry;)V
    .locals 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lbin/zip/CenterFileHeader;->nameStr:Ljava/lang/String;

    .line 42
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lbin/zip/ZipConstant;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    iput-object v0, p0, Lbin/zip/CenterFileHeader;->name:[B

    const/4 v0, 0x1

    .line 43
    iput-boolean v0, p0, Lbin/zip/CenterFileHeader;->isUtf8:Z

    .line 44
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lbin/zip/ZipUtil;->javaToDosTime(J)J

    move-result-wide v0

    long-to-int v0, v0

    iput v0, p0, Lbin/zip/CenterFileHeader;->time:I

    .line 45
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getMethod()I

    move-result v0

    iput v0, p0, Lbin/zip/CenterFileHeader;->method:I

    .line 46
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getCrc()I

    move-result v0

    iput v0, p0, Lbin/zip/CenterFileHeader;->crc:I

    .line 47
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v0

    iput-wide v0, p0, Lbin/zip/CenterFileHeader;->compressedSize:J

    .line 48
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getSize()J

    move-result-wide v0

    iput-wide v0, p0, Lbin/zip/CenterFileHeader;->size:J

    .line 49
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getExtra()[B

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-array v0, v1, [B

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getExtra()[B

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lbin/zip/CenterFileHeader;->extra:[B

    .line 50
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getCommentData()[B

    move-result-object v0

    if-nez v0, :cond_1

    new-array v0, v1, [B

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getCommentData()[B

    move-result-object v0

    :goto_1
    iput-object v0, p0, Lbin/zip/CenterFileHeader;->comment:[B

    .line 51
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getInternalAttributes()I

    move-result v0

    iput v0, p0, Lbin/zip/CenterFileHeader;->internalAttributes:I

    .line 52
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getExternalAttributes()I

    move-result v0

    iput v0, p0, Lbin/zip/CenterFileHeader;->externalAttributes:I

    .line 53
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->isDirectory()Z

    move-result p1

    iput-boolean p1, p0, Lbin/zip/CenterFileHeader;->isDirectory:Z

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 4

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lbin/zip/CenterFileHeader;->nameStr:Ljava/lang/String;

    .line 30
    sget-object v0, Lbin/zip/ZipConstant;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    iput-object v0, p0, Lbin/zip/CenterFileHeader;->name:[B

    const/4 v0, 0x1

    .line 31
    iput-boolean v0, p0, Lbin/zip/CenterFileHeader;->isUtf8:Z

    const/4 v1, 0x0

    .line 32
    new-array v2, v1, [B

    iput-object v2, p0, Lbin/zip/CenterFileHeader;->extra:[B

    .line 33
    new-array v2, v1, [B

    iput-object v2, p0, Lbin/zip/CenterFileHeader;->comment:[B

    .line 34
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Lbin/zip/ZipUtil;->javaToDosTime(J)J

    move-result-wide v2

    long-to-int v2, v2

    iput v2, p0, Lbin/zip/CenterFileHeader;->time:I

    .line 35
    const-string v2, "/"

    invoke-virtual {p1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "\\"

    invoke-virtual {p1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :cond_1
    :goto_0
    iput-boolean v0, p0, Lbin/zip/CenterFileHeader;->isDirectory:Z

    const-wide/16 v0, -0x1

    .line 36
    iput-wide v0, p0, Lbin/zip/CenterFileHeader;->compressedSize:J

    .line 37
    iput-wide v0, p0, Lbin/zip/CenterFileHeader;->size:J

    return-void
.end method


# virtual methods
.method public compareTo(Lbin/zip/CenterFileHeader;)I
    .locals 1

    .line 76
    iget-object v0, p0, Lbin/zip/CenterFileHeader;->nameStr:Ljava/lang/String;

    iget-object p1, p1, Lbin/zip/CenterFileHeader;->nameStr:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 6
    check-cast p1, Lbin/zip/CenterFileHeader;

    invoke-virtual {p0, p1}, Lbin/zip/CenterFileHeader;->compareTo(Lbin/zip/CenterFileHeader;)I

    move-result p1

    return p1
.end method

.method isEncrypted()Z
    .locals 2

    .line 61
    iget v0, p0, Lbin/zip/CenterFileHeader;->generalPurposeFlag:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method needZip64()Z
    .locals 1

    .line 57
    iget-boolean v0, p0, Lbin/zip/CenterFileHeader;->sizeNeedZip64:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lbin/zip/CenterFileHeader;->offsetNeedZip64:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method version()I
    .locals 1

    .line 65
    invoke-virtual {p0}, Lbin/zip/CenterFileHeader;->needZip64()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2d

    return v0

    .line 67
    :cond_0
    iget v0, p0, Lbin/zip/CenterFileHeader;->method:I

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lbin/zip/CenterFileHeader;->isEncrypted()Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0xa

    return v0

    :cond_1
    const/16 v0, 0x14

    return v0
.end method
