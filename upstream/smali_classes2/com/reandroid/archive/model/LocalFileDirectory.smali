.class public Lcom/reandroid/archive/model/LocalFileDirectory;
.super Ljava/lang/Object;
.source "LocalFileDirectory.java"


# instance fields
.field private apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

.field private final centralFileDirectory:Lcom/reandroid/archive/model/CentralFileDirectory;

.field private final headerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/archive/block/LocalFileHeader;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/model/CentralFileDirectory;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/reandroid/archive/model/LocalFileDirectory;->centralFileDirectory:Lcom/reandroid/archive/model/CentralFileDirectory;

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/reandroid/archive/model/CentralFileDirectory;->count()I

    move-result p1

    add-int/lit8 p1, p1, 0x2

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/reandroid/archive/model/LocalFileDirectory;->headerList:Ljava/util/List;

    return-void
.end method

.method private visitApkSigBlock(Lcom/reandroid/archive/io/ZipInput;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/archive/model/LocalFileDirectory;->getCentralFileDirectory()Lcom/reandroid/archive/model/CentralFileDirectory;

    move-result-object v0

    .line 82
    invoke-virtual {v0}, Lcom/reandroid/archive/model/CentralFileDirectory;->getSignatureFooter()Lcom/reandroid/archive/block/SignatureFooter;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 83
    invoke-virtual {v1}, Lcom/reandroid/archive/block/SignatureFooter;->isValid()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 86
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/archive/model/CentralFileDirectory;->getEndRecord()Lcom/reandroid/archive/block/EndRecord;

    move-result-object v0

    .line 87
    invoke-virtual {v1}, Lcom/reandroid/archive/block/SignatureFooter;->getSignatureSize()J

    move-result-wide v2

    const-wide/16 v4, 0x8

    add-long/2addr v2, v4

    .line 88
    invoke-virtual {v0}, Lcom/reandroid/archive/block/EndRecord;->getOffsetOfCentralDirectory()J

    move-result-wide v4

    sub-long/2addr v4, v2

    .line 89
    new-instance v0, Lcom/reandroid/archive/block/ApkSignatureBlock;

    invoke-direct {v0, v1}, Lcom/reandroid/archive/block/ApkSignatureBlock;-><init>(Lcom/reandroid/archive/block/SignatureFooter;)V

    .line 90
    new-instance v1, Lcom/reandroid/arsc/io/BlockReader;

    invoke-virtual {p1, v4, v5, v2, v3}, Lcom/reandroid/archive/io/ZipInput;->getInputStream(JJ)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/ApkSignatureBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 91
    iput-object v0, p0, Lcom/reandroid/archive/model/LocalFileDirectory;->apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

    :cond_1
    :goto_0
    return-void
.end method

.method private visitLocalFile(Lcom/reandroid/archive/io/ZipInput;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/archive/model/LocalFileDirectory;->getHeaderList()Ljava/util/List;

    move-result-object v0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/archive/model/LocalFileDirectory;->getCentralFileDirectory()Lcom/reandroid/archive/model/CentralFileDirectory;

    move-result-object v1

    .line 47
    invoke-virtual {p1}, Lcom/reandroid/archive/io/ZipInput;->getLength()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    .line 48
    invoke-virtual {p1, v4, v5, v2, v3}, Lcom/reandroid/archive/io/ZipInput;->getInputStream(JJ)Ljava/io/InputStream;

    move-result-object p1

    .line 49
    invoke-virtual {v1}, Lcom/reandroid/archive/model/CentralFileDirectory;->getHeaderList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/archive/block/CentralEntryHeader;

    .line 50
    invoke-virtual {v4}, Lcom/reandroid/archive/block/CentralEntryHeader;->getLocalRelativeOffset()J

    move-result-wide v5

    .line 51
    invoke-virtual {p1}, Ljava/io/InputStream;->reset()V

    .line 52
    invoke-virtual {p1, v5, v6}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v5

    .line 53
    invoke-static {p1}, Lcom/reandroid/archive/block/LocalFileHeader;->read(Ljava/io/InputStream;)Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 58
    invoke-virtual {v7}, Lcom/reandroid/archive/block/LocalFileHeader;->countBytes()I

    move-result v8

    int-to-long v8, v8

    add-long/2addr v5, v8

    .line 59
    invoke-virtual {v4, v5, v6}, Lcom/reandroid/archive/block/CentralEntryHeader;->setFileOffset(J)V

    .line 61
    invoke-virtual {v7, v4}, Lcom/reandroid/archive/block/LocalFileHeader;->setCentralEntryHeader(Lcom/reandroid/archive/block/CentralEntryHeader;)V

    .line 63
    invoke-virtual {v7}, Lcom/reandroid/archive/block/LocalFileHeader;->getDataSize()J

    move-result-wide v4

    invoke-virtual {p1, v4, v5}, Ljava/io/InputStream;->skip(J)J

    .line 65
    invoke-virtual {v7}, Lcom/reandroid/archive/block/LocalFileHeader;->updateDataDescriptor()V

    .line 66
    invoke-virtual {v7}, Lcom/reandroid/archive/block/LocalFileHeader;->getDataDescriptor()Lcom/reandroid/archive/block/DataDescriptor;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 68
    invoke-virtual {v4, p1}, Lcom/reandroid/archive/block/DataDescriptor;->readBytes(Ljava/io/InputStream;)I

    move-result v5

    .line 69
    invoke-virtual {v4}, Lcom/reandroid/archive/block/DataDescriptor;->countBytes()I

    move-result v4

    if-eq v5, v4, :cond_0

    .line 70
    invoke-virtual {v7, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setHasDataDescriptor(Z)V

    .line 73
    :cond_0
    invoke-virtual {v7, v3}, Lcom/reandroid/archive/block/LocalFileHeader;->setIndex(I)V

    .line 75
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 55
    :cond_1
    new-instance p1, Lcom/reandroid/archive/ArchiveException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error reading LFH at "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", for CEH = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 56
    invoke-virtual {v4}, Lcom/reandroid/archive/block/CentralEntryHeader;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/reandroid/archive/ArchiveException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    return-void
.end method


# virtual methods
.method public buildArchiveEntryList()[Lcom/reandroid/archive/ArchiveEntry;
    .locals 6

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/archive/model/LocalFileDirectory;->getHeaderList()Ljava/util/List;

    move-result-object v0

    .line 104
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 105
    new-array v2, v1, [Lcom/reandroid/archive/ArchiveEntry;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    .line 107
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/archive/block/LocalFileHeader;

    .line 108
    invoke-virtual {v4}, Lcom/reandroid/archive/block/LocalFileHeader;->getCentralEntryHeader()Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 112
    :cond_0
    new-instance v5, Lcom/reandroid/archive/ArchiveEntry;

    invoke-direct {v5, v4}, Lcom/reandroid/archive/ArchiveEntry;-><init>(Lcom/reandroid/archive/block/LocalFileHeader;)V

    aput-object v5, v2, v3

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method public getApkSigBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/reandroid/archive/model/LocalFileDirectory;->apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

    return-object v0
.end method

.method public getCentralFileDirectory()Lcom/reandroid/archive/model/CentralFileDirectory;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/reandroid/archive/model/LocalFileDirectory;->centralFileDirectory:Lcom/reandroid/archive/model/CentralFileDirectory;

    return-object v0
.end method

.method public getHeaderList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/block/LocalFileHeader;",
            ">;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lcom/reandroid/archive/model/LocalFileDirectory;->headerList:Ljava/util/List;

    return-object v0
.end method

.method public visit(Lcom/reandroid/archive/io/ZipInput;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-direct {p0, p1}, Lcom/reandroid/archive/model/LocalFileDirectory;->visitLocalFile(Lcom/reandroid/archive/io/ZipInput;)V

    .line 40
    invoke-direct {p0, p1}, Lcom/reandroid/archive/model/LocalFileDirectory;->visitApkSigBlock(Lcom/reandroid/archive/io/ZipInput;)V

    return-void
.end method
