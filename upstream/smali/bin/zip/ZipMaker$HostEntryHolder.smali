.class public Lbin/zip/ZipMaker$HostEntryHolder;
.super Ljava/lang/Object;
.source "ZipMaker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbin/zip/ZipMaker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "HostEntryHolder"
.end annotation


# instance fields
.field private final hostHeader:Lbin/zip/CenterFileHeader;

.field final synthetic this$0:Lbin/zip/ZipMaker;

.field private final zipFile:Lbin/zip/ZipFile;


# direct methods
.method private constructor <init>(Lbin/zip/ZipMaker;Lbin/zip/ZipFile;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 201
    iput-object p1, p0, Lbin/zip/ZipMaker$HostEntryHolder;->this$0:Lbin/zip/ZipMaker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 202
    invoke-static {p1}, Lbin/zip/ZipMaker;->-$$Nest$fgetcurrentHeader(Lbin/zip/ZipMaker;)Lbin/zip/CenterFileHeader;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbin/zip/CenterFileHeader;

    iput-object v0, p0, Lbin/zip/ZipMaker$HostEntryHolder;->hostHeader:Lbin/zip/CenterFileHeader;

    .line 203
    iput-object p2, p0, Lbin/zip/ZipMaker$HostEntryHolder;->zipFile:Lbin/zip/ZipFile;

    .line 204
    invoke-virtual {p2}, Lbin/zip/ZipFile;->getArchive()Lbin/io/RandomAccessFile;

    move-result-object p2

    invoke-interface {p2}, Lbin/io/RandomAccessFile;->newSameInstance()Lbin/io/RandomAccessFile;

    move-result-object v1

    .line 205
    :try_start_0
    new-instance v0, Lbin/zip/BridgeInputStream;

    invoke-interface {v1}, Lbin/io/RandomAccessFile;->length()J

    move-result-wide v4

    const-wide/16 v2, 0x0

    invoke-direct/range {v0 .. v5}, Lbin/zip/BridgeInputStream;-><init>(Lbin/io/RandomAccessFile;JJ)V

    invoke-virtual {p1, v0}, Lbin/zip/ZipMaker;->writeFully(Ljava/io/InputStream;)V

    .line 206
    invoke-virtual {p1}, Lbin/zip/ZipMaker;->closeEntry()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 207
    invoke-interface {v1}, Lbin/io/RandomAccessFile;->close()V

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    if-eqz v1, :cond_1

    .line 204
    :try_start_1
    invoke-interface {v1}, Lbin/io/RandomAccessFile;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p2, v0

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1
.end method

.method synthetic constructor <init>(Lbin/zip/ZipMaker;Lbin/zip/ZipFile;Lbin/zip/ZipMaker-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lbin/zip/ZipMaker$HostEntryHolder;-><init>(Lbin/zip/ZipMaker;Lbin/zip/ZipFile;)V

    return-void
.end method


# virtual methods
.method public getHostEntryHeaderOffset()J
    .locals 2

    .line 211
    iget-object v0, p0, Lbin/zip/ZipMaker$HostEntryHolder;->hostHeader:Lbin/zip/CenterFileHeader;

    iget-wide v0, v0, Lbin/zip/CenterFileHeader;->headerOffset:J

    return-wide v0
.end method

.method public putNextVirtualEntry(Ljava/lang/String;)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 218
    iget-object v0, p0, Lbin/zip/ZipMaker$HostEntryHolder;->zipFile:Lbin/zip/ZipFile;

    invoke-virtual {v0, p1}, Lbin/zip/ZipFile;->getEntryNonNull(Ljava/lang/String;)Lbin/zip/ZipEntry;

    move-result-object p1

    .line 219
    new-instance v0, Lbin/zip/CenterFileHeader;

    invoke-direct {v0, p1}, Lbin/zip/CenterFileHeader;-><init>(Lbin/zip/ZipEntry;)V

    .line 220
    iget-object v1, p0, Lbin/zip/ZipMaker$HostEntryHolder;->this$0:Lbin/zip/ZipMaker;

    invoke-static {v1, v0}, Lbin/zip/ZipMaker;->-$$Nest$msetupNeedZip64(Lbin/zip/ZipMaker;Lbin/zip/CenterFileHeader;)V

    .line 221
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getGeneralPurposeFlag()I

    move-result v1

    iput v1, v0, Lbin/zip/CenterFileHeader;->generalPurposeFlag:I

    .line 222
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getHeaderOffset()J

    move-result-wide v1

    iget-object v3, p0, Lbin/zip/ZipMaker$HostEntryHolder;->hostHeader:Lbin/zip/CenterFileHeader;

    iget-wide v3, v3, Lbin/zip/CenterFileHeader;->dataOffset:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lbin/zip/CenterFileHeader;->headerOffset:J

    .line 223
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getDataOffset()J

    move-result-wide v1

    iget-object p1, p0, Lbin/zip/ZipMaker$HostEntryHolder;->hostHeader:Lbin/zip/CenterFileHeader;

    iget-wide v3, p1, Lbin/zip/CenterFileHeader;->dataOffset:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lbin/zip/CenterFileHeader;->dataOffset:J

    .line 224
    iget-object p1, p0, Lbin/zip/ZipMaker$HostEntryHolder;->this$0:Lbin/zip/ZipMaker;

    invoke-static {p1}, Lbin/zip/ZipMaker;->-$$Nest$fgetheaders(Lbin/zip/ZipMaker;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 225
    iget-wide v0, v0, Lbin/zip/CenterFileHeader;->headerOffset:J

    iget-object p1, p0, Lbin/zip/ZipMaker$HostEntryHolder;->hostHeader:Lbin/zip/CenterFileHeader;

    iget-wide v2, p1, Lbin/zip/CenterFileHeader;->headerOffset:J

    sub-long/2addr v0, v2

    return-wide v0
.end method
