.class public Lbin/zip/ZipMaker;
.super Ljava/lang/Object;
.source "ZipMaker.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbin/zip/ZipMaker$HostEntryHolder;
    }
.end annotation


# static fields
.field public static final LEVEL_BEST:I = 0x9

.field public static final LEVEL_BETTER:I = 0x7

.field public static final LEVEL_DEFAULT:I = -0x1

.field public static final LEVEL_FASTER:I = 0x3

.field public static final LEVEL_FASTEST:I = 0x1

.field public static final METHOD_DEFLATED:I = 0x8

.field public static final METHOD_STORED:I


# instance fields
.field private final archive:Lbin/io/RandomAccessFile;

.field private bottomOutput:Lbin/zip/BridgeOutputStream;

.field private comment:Ljava/lang/String;

.field private final copyEntryBuffer:[B

.field private currentHeader:Lbin/zip/CenterFileHeader;

.field private encoding:Ljava/nio/charset/Charset;

.field private forceZip64:Z

.field private final headers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lbin/zip/CenterFileHeader;",
            ">;"
        }
    .end annotation
.end field

.field private level:I

.field private method:I

.field private needsZip64EocdRecord:Z

.field private topOutput:Lbin/zip/CrcOutputStream;


# direct methods
.method static bridge synthetic -$$Nest$fgetcurrentHeader(Lbin/zip/ZipMaker;)Lbin/zip/CenterFileHeader;
    .locals 0

    iget-object p0, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetheaders(Lbin/zip/ZipMaker;)Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lbin/zip/ZipMaker;->headers:Ljava/util/ArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msetupNeedZip64(Lbin/zip/ZipMaker;Lbin/zip/CenterFileHeader;)V
    .locals 0

    invoke-direct {p0, p1}, Lbin/zip/ZipMaker;->setupNeedZip64(Lbin/zip/CenterFileHeader;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lbin/zip/ZipMaker;->headers:Ljava/util/ArrayList;

    const/16 v0, 0x8

    .line 35
    iput v0, p0, Lbin/zip/ZipMaker;->method:I

    const/4 v0, -0x1

    .line 37
    iput v0, p0, Lbin/zip/ZipMaker;->level:I

    .line 39
    sget-object v0, Lbin/zip/ZipConstant;->UTF_8:Ljava/nio/charset/Charset;

    iput-object v0, p0, Lbin/zip/ZipMaker;->encoding:Ljava/nio/charset/Charset;

    const/16 v0, 0x2000

    .line 98
    new-array v0, v0, [B

    iput-object v0, p0, Lbin/zip/ZipMaker;->copyEntryBuffer:[B

    .line 56
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 59
    :cond_0
    const-string v0, "rw"

    invoke-static {p1, v0}, Lbin/io/RandomAccessFactory;->from(Ljava/io/File;Ljava/lang/String;)Lbin/io/RandomAccessFile;

    move-result-object p1

    iput-object p1, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;-><init>(Ljava/io/File;)V

    return-void
.end method

.method private _getFilePointer()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 491
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0}, Lbin/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    return-wide v0
.end method

.method private _seek(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 487
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0, p1, p2}, Lbin/io/RandomAccessFile;->seek(J)V

    return-void
.end method

.method private _skip(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 495
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0, p1}, Lbin/io/RandomAccessFile;->skipBytes(I)I

    return-void
.end method

.method private _writeBytes([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 499
    array-length v0, p1

    if-lez v0, :cond_0

    .line 500
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0, p1}, Lbin/io/RandomAccessFile;->write([B)V

    :cond_0
    return-void
.end method

.method private _writeInt(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 509
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    and-int/lit16 v1, p1, 0xff

    invoke-interface {v0, v1}, Lbin/io/RandomAccessFile;->write(I)V

    .line 510
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    ushr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    invoke-interface {v0, v1}, Lbin/io/RandomAccessFile;->write(I)V

    .line 511
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    ushr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    invoke-interface {v0, v1}, Lbin/io/RandomAccessFile;->write(I)V

    .line 512
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    ushr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    invoke-interface {v0, p1}, Lbin/io/RandomAccessFile;->write(I)V

    return-void
.end method

.method private _writeLong(J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 516
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    const-wide/16 v1, 0xff

    and-long v3, p1, v1

    long-to-int v3, v3

    invoke-interface {v0, v3}, Lbin/io/RandomAccessFile;->write(I)V

    .line 517
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    const/16 v3, 0x8

    ushr-long v3, p1, v3

    and-long/2addr v3, v1

    long-to-int v3, v3

    invoke-interface {v0, v3}, Lbin/io/RandomAccessFile;->write(I)V

    .line 518
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    const/16 v3, 0x10

    ushr-long v3, p1, v3

    and-long/2addr v3, v1

    long-to-int v3, v3

    invoke-interface {v0, v3}, Lbin/io/RandomAccessFile;->write(I)V

    .line 519
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    const/16 v3, 0x18

    ushr-long v3, p1, v3

    and-long/2addr v3, v1

    long-to-int v3, v3

    invoke-interface {v0, v3}, Lbin/io/RandomAccessFile;->write(I)V

    .line 520
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    const/16 v3, 0x20

    ushr-long v3, p1, v3

    and-long/2addr v3, v1

    long-to-int v3, v3

    invoke-interface {v0, v3}, Lbin/io/RandomAccessFile;->write(I)V

    .line 521
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    const/16 v3, 0x28

    ushr-long v3, p1, v3

    and-long/2addr v3, v1

    long-to-int v3, v3

    invoke-interface {v0, v3}, Lbin/io/RandomAccessFile;->write(I)V

    .line 522
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    const/16 v3, 0x30

    ushr-long v3, p1, v3

    and-long/2addr v3, v1

    long-to-int v3, v3

    invoke-interface {v0, v3}, Lbin/io/RandomAccessFile;->write(I)V

    .line 523
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    const/16 v3, 0x38

    ushr-long/2addr p1, v3

    and-long/2addr p1, v1

    long-to-int p1, p1

    invoke-interface {v0, p1}, Lbin/io/RandomAccessFile;->write(I)V

    return-void
.end method

.method private _writeShort(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 504
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    and-int/lit16 v1, p1, 0xff

    invoke-interface {v0, v1}, Lbin/io/RandomAccessFile;->write(I)V

    .line 505
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    ushr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    invoke-interface {v0, p1}, Lbin/io/RandomAccessFile;->write(I)V

    return-void
.end method

.method private _writeUInt(J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    const-wide v0, 0xffffffffL

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    .line 530
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    const-wide/16 v1, 0xff

    and-long v3, p1, v1

    long-to-int v3, v3

    invoke-interface {v0, v3}, Lbin/io/RandomAccessFile;->write(I)V

    .line 531
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    const/16 v3, 0x8

    ushr-long v3, p1, v3

    and-long/2addr v3, v1

    long-to-int v3, v3

    invoke-interface {v0, v3}, Lbin/io/RandomAccessFile;->write(I)V

    .line 532
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    const/16 v3, 0x10

    ushr-long v3, p1, v3

    and-long/2addr v3, v1

    long-to-int v3, v3

    invoke-interface {v0, v3}, Lbin/io/RandomAccessFile;->write(I)V

    .line 533
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    const/16 v3, 0x18

    ushr-long/2addr p1, v3

    and-long/2addr p1, v1

    long-to-int p1, p1

    invoke-interface {v0, p1}, Lbin/io/RandomAccessFile;->write(I)V

    return-void

    .line 528
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Value out of unsigned int."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private align(I[BJ)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 385
    array-length v0, p2

    int-to-long v0, v0

    add-long/2addr v0, p3

    invoke-static {v0, v1, p1}, Lbin/zip/ZipMaker;->isAligned(JI)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p2

    .line 388
    :cond_0
    invoke-static {p2}, Lbin/zip/ExtraDataRecord;->trim([B)[B

    move-result-object p2

    .line 389
    array-length v0, p2

    int-to-long v0, v0

    add-long/2addr p3, v0

    invoke-static {p3, p4, p1}, Lbin/zip/ZipMaker;->getAlignedPadding(JI)I

    move-result p1

    .line 390
    array-length p3, p2

    add-int/2addr p3, p1

    invoke-static {p2, p3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    return-object p1
.end method

.method private static getAlignedPadding(JI)I
    .locals 2

    int-to-long v0, p2

    .line 398
    rem-long/2addr p0, v0

    sub-long/2addr v0, p0

    long-to-int p0, v0

    rem-int/2addr p0, p2

    return p0
.end method

.method private static isAligned(JI)Z
    .locals 2

    int-to-long v0, p2

    .line 394
    rem-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private putNextEntry(Lbin/zip/CenterFileHeader;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {p0}, Lbin/zip/ZipMaker;->closeEntry()V

    .line 112
    :cond_0
    invoke-direct {p0}, Lbin/zip/ZipMaker;->_getFilePointer()J

    move-result-wide v0

    iput-wide v0, p1, Lbin/zip/CenterFileHeader;->headerOffset:J

    .line 113
    iget-object v0, p0, Lbin/zip/ZipMaker;->headers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 115
    iget-boolean v0, p1, Lbin/zip/CenterFileHeader;->isDirectory:Z

    const/16 v1, 0x800

    const/4 v2, 0x0

    if-nez v0, :cond_4

    .line 116
    iput-object p1, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    .line 119
    iget v0, p0, Lbin/zip/ZipMaker;->method:I

    .line 121
    new-instance v3, Lbin/zip/BridgeOutputStream;

    iget-object v4, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    invoke-direct {v3, v4}, Lbin/zip/BridgeOutputStream;-><init>(Lbin/io/RandomAccessFile;)V

    iput-object v3, p0, Lbin/zip/ZipMaker;->bottomOutput:Lbin/zip/BridgeOutputStream;

    .line 124
    iget-boolean v4, p1, Lbin/zip/CenterFileHeader;->isUtf8:Z

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    .line 127
    :goto_0
    iget v2, p0, Lbin/zip/ZipMaker;->method:I

    if-eqz v2, :cond_3

    const/16 v4, 0x8

    if-ne v2, v4, :cond_2

    .line 129
    new-instance v2, Lbin/zip/NoWrapDeflaterOutputStream;

    iget v4, p0, Lbin/zip/ZipMaker;->level:I

    invoke-direct {v2, v3, v4}, Lbin/zip/NoWrapDeflaterOutputStream;-><init>(Ljava/io/OutputStream;I)V

    move-object v3, v2

    goto :goto_1

    .line 134
    :cond_2
    new-instance p1, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported compression method "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 137
    :cond_3
    :goto_1
    new-instance v2, Lbin/zip/CrcOutputStream;

    invoke-direct {v2, v3}, Lbin/zip/CrcOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v2, p0, Lbin/zip/ZipMaker;->topOutput:Lbin/zip/CrcOutputStream;

    .line 139
    iput v1, p1, Lbin/zip/CenterFileHeader;->generalPurposeFlag:I

    .line 140
    iput v0, p1, Lbin/zip/CenterFileHeader;->method:I

    goto :goto_2

    .line 142
    :cond_4
    iput v2, p1, Lbin/zip/CenterFileHeader;->method:I

    .line 143
    iget-boolean v0, p1, Lbin/zip/CenterFileHeader;->isUtf8:Z

    if-eqz v0, :cond_5

    .line 144
    iput v1, p1, Lbin/zip/CenterFileHeader;->generalPurposeFlag:I

    .line 148
    :cond_5
    :goto_2
    invoke-direct {p0, p1}, Lbin/zip/ZipMaker;->writeHeader(Lbin/zip/CenterFileHeader;)V

    .line 149
    invoke-direct {p0}, Lbin/zip/ZipMaker;->_getFilePointer()J

    move-result-wide v0

    iput-wide v0, p1, Lbin/zip/CenterFileHeader;->dataOffset:J

    return-void
.end method

.method private setupNeedZip64(Lbin/zip/CenterFileHeader;)V
    .locals 8

    .line 275
    iget-boolean v0, p0, Lbin/zip/ZipMaker;->forceZip64:Z

    const-wide/16 v1, -0x1

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    .line 276
    iput-boolean v3, p1, Lbin/zip/CenterFileHeader;->sizeNeedZip64:Z

    .line 277
    iput-boolean v3, p1, Lbin/zip/CenterFileHeader;->offsetNeedZip64:Z

    goto :goto_1

    .line 280
    :cond_0
    iget-wide v4, p1, Lbin/zip/CenterFileHeader;->size:J

    const-wide v6, 0xf0000000L

    cmp-long v0, v4, v6

    const-wide v4, 0xffffffffL

    if-ltz v0, :cond_1

    iget-wide v6, p1, Lbin/zip/CenterFileHeader;->compressedSize:J

    cmp-long v0, v6, v1

    if-nez v0, :cond_1

    .line 281
    iput-boolean v3, p1, Lbin/zip/CenterFileHeader;->sizeNeedZip64:Z

    goto :goto_0

    .line 282
    :cond_1
    iget-wide v6, p1, Lbin/zip/CenterFileHeader;->size:J

    cmp-long v0, v6, v4

    if-gez v0, :cond_2

    iget-wide v6, p1, Lbin/zip/CenterFileHeader;->compressedSize:J

    cmp-long v0, v6, v4

    if-ltz v0, :cond_3

    .line 284
    :cond_2
    iput-boolean v3, p1, Lbin/zip/CenterFileHeader;->sizeNeedZip64:Z

    .line 286
    :cond_3
    :goto_0
    iget-wide v6, p1, Lbin/zip/CenterFileHeader;->headerOffset:J

    cmp-long v0, v6, v4

    if-ltz v0, :cond_4

    .line 287
    iput-boolean v3, p1, Lbin/zip/CenterFileHeader;->offsetNeedZip64:Z

    .line 289
    :cond_4
    :goto_1
    invoke-virtual {p1}, Lbin/zip/CenterFileHeader;->needZip64()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 290
    iput-boolean v3, p0, Lbin/zip/ZipMaker;->needsZip64EocdRecord:Z

    .line 292
    :cond_5
    iget-wide v3, p1, Lbin/zip/CenterFileHeader;->size:J

    cmp-long v0, v3, v1

    const-wide/16 v3, 0x0

    if-nez v0, :cond_6

    .line 293
    iput-wide v3, p1, Lbin/zip/CenterFileHeader;->size:J

    .line 295
    :cond_6
    iget-wide v5, p1, Lbin/zip/CenterFileHeader;->compressedSize:J

    cmp-long v0, v5, v1

    if-nez v0, :cond_7

    .line 296
    iput-wide v3, p1, Lbin/zip/CenterFileHeader;->compressedSize:J

    :cond_7
    return-void
.end method

.method private writeCentralDirectoryEnd(JJ)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 445
    iget-object v0, p0, Lbin/zip/ZipMaker;->headers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    const v2, 0xffff

    if-lt v0, v2, :cond_0

    .line 446
    iput-boolean v1, p0, Lbin/zip/ZipMaker;->needsZip64EocdRecord:Z

    .line 448
    :cond_0
    iget-boolean v0, p0, Lbin/zip/ZipMaker;->needsZip64EocdRecord:Z

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    const v0, 0x6064b50

    .line 450
    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeInt(I)V

    const-wide/16 v4, 0x2c

    .line 451
    invoke-direct {p0, v4, v5}, Lbin/zip/ZipMaker;->_writeLong(J)V

    const/16 v0, 0x14

    .line 452
    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 453
    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 454
    invoke-direct {p0, v3}, Lbin/zip/ZipMaker;->_writeInt(I)V

    .line 455
    invoke-direct {p0, v3}, Lbin/zip/ZipMaker;->_writeInt(I)V

    .line 456
    iget-object v0, p0, Lbin/zip/ZipMaker;->headers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    int-to-long v4, v0

    invoke-direct {p0, v4, v5}, Lbin/zip/ZipMaker;->_writeLong(J)V

    .line 457
    iget-object v0, p0, Lbin/zip/ZipMaker;->headers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    int-to-long v4, v0

    invoke-direct {p0, v4, v5}, Lbin/zip/ZipMaker;->_writeLong(J)V

    .line 458
    invoke-direct {p0, p1, p2}, Lbin/zip/ZipMaker;->_writeLong(J)V

    .line 459
    invoke-direct {p0, p3, p4}, Lbin/zip/ZipMaker;->_writeLong(J)V

    const v0, 0x7064b50

    .line 462
    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeInt(I)V

    .line 463
    invoke-direct {p0, v3}, Lbin/zip/ZipMaker;->_writeInt(I)V

    add-long v4, p1, p3

    .line 464
    invoke-direct {p0, v4, v5}, Lbin/zip/ZipMaker;->_writeLong(J)V

    .line 465
    invoke-direct {p0, v1}, Lbin/zip/ZipMaker;->_writeInt(I)V

    .line 467
    :cond_1
    iget-object v0, p0, Lbin/zip/ZipMaker;->comment:Ljava/lang/String;

    if-nez v0, :cond_2

    new-array v0, v3, [B

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lbin/zip/ZipMaker;->encoding:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    :goto_0
    const v1, 0x6054b50

    .line 468
    invoke-direct {p0, v1}, Lbin/zip/ZipMaker;->_writeInt(I)V

    .line 469
    invoke-direct {p0, v3}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 470
    invoke-direct {p0, v3}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 471
    iget-boolean v1, p0, Lbin/zip/ZipMaker;->needsZip64EocdRecord:Z

    if-eqz v1, :cond_3

    .line 472
    invoke-direct {p0, v2}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 473
    invoke-direct {p0, v2}, Lbin/zip/ZipMaker;->_writeShort(I)V

    const-wide p1, 0xffffffffL

    .line 474
    invoke-direct {p0, p1, p2}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 475
    invoke-direct {p0, p1, p2}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    goto :goto_1

    .line 477
    :cond_3
    iget-object v1, p0, Lbin/zip/ZipMaker;->headers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {p0, v1}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 478
    iget-object v1, p0, Lbin/zip/ZipMaker;->headers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {p0, v1}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 479
    invoke-direct {p0, p1, p2}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 480
    invoke-direct {p0, p3, p4}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 482
    :goto_1
    array-length p1, v0

    invoke-direct {p0, p1}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 483
    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeBytes([B)V

    return-void
.end method

.method private writeCentralFileHeader(Lbin/zip/CenterFileHeader;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 402
    invoke-virtual {p1}, Lbin/zip/CenterFileHeader;->needZip64()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/16 v2, 0x18

    .line 405
    new-array v2, v2, [B

    const/4 v3, 0x0

    .line 406
    iget-wide v4, p1, Lbin/zip/CenterFileHeader;->size:J

    invoke-static {v2, v3, v4, v5}, Lbin/zip/ZipUtil;->writeLong([BIJ)V

    const/16 v3, 0x8

    .line 407
    iget-wide v4, p1, Lbin/zip/CenterFileHeader;->compressedSize:J

    invoke-static {v2, v3, v4, v5}, Lbin/zip/ZipUtil;->writeLong([BIJ)V

    const/16 v3, 0x10

    .line 408
    iget-wide v4, p1, Lbin/zip/CenterFileHeader;->headerOffset:J

    invoke-static {v2, v3, v4, v5}, Lbin/zip/ZipUtil;->writeLong([BIJ)V

    .line 409
    iget-object v3, p1, Lbin/zip/CenterFileHeader;->extra:[B

    invoke-static {v3, v1, v2}, Lbin/zip/ExtraDataRecord;->set([BI[B)[B

    move-result-object v1

    goto :goto_0

    .line 411
    :cond_0
    iget-object v2, p1, Lbin/zip/CenterFileHeader;->extra:[B

    invoke-static {v2, v1}, Lbin/zip/ExtraDataRecord;->remove([BI)[B

    move-result-object v1

    :goto_0
    const v2, 0x2014b50

    .line 414
    invoke-direct {p0, v2}, Lbin/zip/ZipMaker;->_writeInt(I)V

    const/16 v2, 0x14

    .line 415
    invoke-virtual {p1}, Lbin/zip/CenterFileHeader;->version()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {p0, v2}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 416
    invoke-virtual {p1}, Lbin/zip/CenterFileHeader;->version()I

    move-result v2

    invoke-direct {p0, v2}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 417
    iget v2, p1, Lbin/zip/CenterFileHeader;->generalPurposeFlag:I

    invoke-direct {p0, v2}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 418
    iget v2, p1, Lbin/zip/CenterFileHeader;->method:I

    invoke-direct {p0, v2}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 419
    iget v2, p1, Lbin/zip/CenterFileHeader;->time:I

    invoke-direct {p0, v2}, Lbin/zip/ZipMaker;->_writeInt(I)V

    .line 420
    iget v2, p1, Lbin/zip/CenterFileHeader;->crc:I

    invoke-direct {p0, v2}, Lbin/zip/ZipMaker;->_writeInt(I)V

    const-wide v2, 0xffffffffL

    if-eqz v0, :cond_1

    .line 422
    invoke-direct {p0, v2, v3}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 423
    invoke-direct {p0, v2, v3}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    goto :goto_1

    .line 425
    :cond_1
    iget-wide v4, p1, Lbin/zip/CenterFileHeader;->compressedSize:J

    invoke-direct {p0, v4, v5}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 426
    iget-wide v4, p1, Lbin/zip/CenterFileHeader;->size:J

    invoke-direct {p0, v4, v5}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 428
    :goto_1
    iget-object v4, p1, Lbin/zip/CenterFileHeader;->name:[B

    array-length v4, v4

    invoke-direct {p0, v4}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 429
    array-length v4, v1

    invoke-direct {p0, v4}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 430
    iget-object v4, p1, Lbin/zip/CenterFileHeader;->comment:[B

    array-length v4, v4

    invoke-direct {p0, v4}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 431
    iget v4, p1, Lbin/zip/CenterFileHeader;->diskNumberStart:I

    invoke-direct {p0, v4}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 432
    iget v4, p1, Lbin/zip/CenterFileHeader;->internalAttributes:I

    invoke-direct {p0, v4}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 433
    iget v4, p1, Lbin/zip/CenterFileHeader;->externalAttributes:I

    invoke-direct {p0, v4}, Lbin/zip/ZipMaker;->_writeInt(I)V

    if-eqz v0, :cond_2

    .line 435
    invoke-direct {p0, v2, v3}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    goto :goto_2

    .line 437
    :cond_2
    iget-wide v2, p1, Lbin/zip/CenterFileHeader;->headerOffset:J

    invoke-direct {p0, v2, v3}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 439
    :goto_2
    iget-object v0, p1, Lbin/zip/CenterFileHeader;->name:[B

    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeBytes([B)V

    .line 440
    invoke-direct {p0, v1}, Lbin/zip/ZipMaker;->_writeBytes([B)V

    .line 441
    iget-object p1, p1, Lbin/zip/CenterFileHeader;->comment:[B

    invoke-direct {p0, p1}, Lbin/zip/ZipMaker;->_writeBytes([B)V

    return-void
.end method

.method private writeHeader(Lbin/zip/CenterFileHeader;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 230
    invoke-direct {p0, p1}, Lbin/zip/ZipMaker;->setupNeedZip64(Lbin/zip/CenterFileHeader;)V

    const v0, 0x4034b50

    .line 232
    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeInt(I)V

    .line 233
    invoke-virtual {p1}, Lbin/zip/CenterFileHeader;->version()I

    move-result v0

    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 234
    iget v0, p1, Lbin/zip/CenterFileHeader;->generalPurposeFlag:I

    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 235
    iget v0, p1, Lbin/zip/CenterFileHeader;->method:I

    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 236
    iget v0, p1, Lbin/zip/CenterFileHeader;->time:I

    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeInt(I)V

    .line 237
    iget v0, p1, Lbin/zip/CenterFileHeader;->crc:I

    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeInt(I)V

    .line 238
    iget-boolean v0, p1, Lbin/zip/CenterFileHeader;->sizeNeedZip64:Z

    if-eqz v0, :cond_0

    const-wide v0, 0xffffffffL

    .line 239
    invoke-direct {p0, v0, v1}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 240
    invoke-direct {p0, v0, v1}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    goto :goto_0

    .line 242
    :cond_0
    iget-wide v0, p1, Lbin/zip/CenterFileHeader;->compressedSize:J

    invoke-direct {p0, v0, v1}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 243
    iget-wide v0, p1, Lbin/zip/CenterFileHeader;->size:J

    invoke-direct {p0, v0, v1}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 245
    :goto_0
    iget-object v0, p1, Lbin/zip/CenterFileHeader;->name:[B

    array-length v0, v0

    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 248
    iget-boolean v0, p1, Lbin/zip/CenterFileHeader;->sizeNeedZip64:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    const/16 v0, 0x10

    .line 249
    new-array v0, v0, [B

    const/4 v2, 0x0

    .line 250
    iget-wide v3, p1, Lbin/zip/CenterFileHeader;->size:J

    invoke-static {v0, v2, v3, v4}, Lbin/zip/ZipUtil;->writeLong([BIJ)V

    const/16 v2, 0x8

    .line 251
    iget-wide v3, p1, Lbin/zip/CenterFileHeader;->compressedSize:J

    invoke-static {v0, v2, v3, v4}, Lbin/zip/ZipUtil;->writeLong([BIJ)V

    .line 252
    iget-object v2, p1, Lbin/zip/CenterFileHeader;->extra:[B

    invoke-static {v2, v1, v0}, Lbin/zip/ExtraDataRecord;->set([BI[B)[B

    move-result-object v0

    goto :goto_1

    .line 254
    :cond_1
    iget-object v0, p1, Lbin/zip/CenterFileHeader;->extra:[B

    invoke-static {v0, v1}, Lbin/zip/ExtraDataRecord;->remove([BI)[B

    move-result-object v0

    .line 257
    :goto_1
    iget v1, p1, Lbin/zip/CenterFileHeader;->method:I

    if-nez v1, :cond_4

    .line 259
    iget-boolean v1, p1, Lbin/zip/CenterFileHeader;->isHost:Z

    if-nez v1, :cond_3

    new-instance v1, Ljava/lang/String;

    iget-object v2, p1, Lbin/zip/CenterFileHeader;->name:[B

    sget-object v3, Lbin/zip/ZipConstant;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v2, ".so"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x4

    goto :goto_3

    :cond_3
    :goto_2
    const/16 v1, 0x1000

    .line 265
    :goto_3
    invoke-direct {p0}, Lbin/zip/ZipMaker;->_getFilePointer()J

    move-result-wide v2

    const-wide/16 v4, 0x2

    add-long/2addr v2, v4

    iget-object v4, p1, Lbin/zip/CenterFileHeader;->name:[B

    array-length v4, v4

    int-to-long v4, v4

    add-long/2addr v2, v4

    .line 266
    invoke-direct {p0, v1, v0, v2, v3}, Lbin/zip/ZipMaker;->align(I[BJ)[B

    move-result-object v0

    .line 268
    :cond_4
    array-length v1, v0

    invoke-direct {p0, v1}, Lbin/zip/ZipMaker;->_writeShort(I)V

    .line 269
    iget-object p1, p1, Lbin/zip/CenterFileHeader;->name:[B

    invoke-direct {p0, p1}, Lbin/zip/ZipMaker;->_writeBytes([B)V

    .line 271
    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->_writeBytes([B)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 366
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0}, Lbin/io/RandomAccessFile;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 368
    :cond_0
    iget-object v0, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    if-eqz v0, :cond_1

    .line 369
    invoke-virtual {p0}, Lbin/zip/ZipMaker;->closeEntry()V

    .line 370
    :cond_1
    invoke-direct {p0}, Lbin/zip/ZipMaker;->_getFilePointer()J

    move-result-wide v0

    .line 372
    :try_start_0
    iget-object v2, p0, Lbin/zip/ZipMaker;->headers:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 376
    iget-object v2, p0, Lbin/zip/ZipMaker;->headers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lbin/zip/CenterFileHeader;

    .line 377
    invoke-direct {p0, v3}, Lbin/zip/ZipMaker;->writeCentralFileHeader(Lbin/zip/CenterFileHeader;)V

    goto :goto_0

    .line 379
    :cond_2
    invoke-direct {p0}, Lbin/zip/ZipMaker;->_getFilePointer()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 380
    invoke-direct {p0, v2, v3, v0, v1}, Lbin/zip/ZipMaker;->writeCentralDirectoryEnd(JJ)V

    .line 381
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0}, Lbin/io/RandomAccessFile;->close()V

    return-void

    :catch_0
    move-exception v0

    .line 374
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public closeEntry()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 320
    iget-object v0, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    if-nez v0, :cond_0

    return-void

    .line 323
    :cond_0
    iget-object v0, p0, Lbin/zip/ZipMaker;->topOutput:Lbin/zip/CrcOutputStream;

    invoke-virtual {v0}, Lbin/zip/CrcOutputStream;->close()V

    .line 325
    iget-object v0, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-object v1, p0, Lbin/zip/ZipMaker;->topOutput:Lbin/zip/CrcOutputStream;

    invoke-virtual {v1}, Lbin/zip/CrcOutputStream;->getCrc()I

    move-result v1

    iput v1, v0, Lbin/zip/CenterFileHeader;->crc:I

    .line 326
    iget-object v0, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-object v1, p0, Lbin/zip/ZipMaker;->bottomOutput:Lbin/zip/BridgeOutputStream;

    invoke-virtual {v1}, Lbin/zip/BridgeOutputStream;->getCount()J

    move-result-wide v1

    iput-wide v1, v0, Lbin/zip/CenterFileHeader;->compressedSize:J

    .line 327
    iget-object v0, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-object v1, p0, Lbin/zip/ZipMaker;->topOutput:Lbin/zip/CrcOutputStream;

    invoke-virtual {v1}, Lbin/zip/CrcOutputStream;->getCount()J

    move-result-wide v1

    iput-wide v1, v0, Lbin/zip/CenterFileHeader;->size:J

    .line 329
    invoke-direct {p0}, Lbin/zip/ZipMaker;->_getFilePointer()J

    move-result-wide v0

    .line 330
    iget-object v2, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-wide v2, v2, Lbin/zip/CenterFileHeader;->headerOffset:J

    const-wide/16 v4, 0xe

    add-long/2addr v2, v4

    invoke-direct {p0, v2, v3}, Lbin/zip/ZipMaker;->_seek(J)V

    .line 331
    iget-object v2, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget v2, v2, Lbin/zip/CenterFileHeader;->crc:I

    invoke-direct {p0, v2}, Lbin/zip/ZipMaker;->_writeInt(I)V

    .line 332
    iget-object v2, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-boolean v2, v2, Lbin/zip/CenterFileHeader;->sizeNeedZip64:Z

    const-wide v3, 0xffffffffL

    if-eqz v2, :cond_1

    .line 333
    invoke-direct {p0, v3, v4}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 334
    invoke-direct {p0, v3, v4}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 337
    iget-object v2, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-object v2, v2, Lbin/zip/CenterFileHeader;->name:[B

    array-length v2, v2

    const/4 v3, 0x4

    add-int/2addr v2, v3

    invoke-direct {p0, v2}, Lbin/zip/ZipMaker;->_skip(I)V

    .line 340
    invoke-direct {p0, v3}, Lbin/zip/ZipMaker;->_skip(I)V

    .line 343
    iget-object v2, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-wide v2, v2, Lbin/zip/CenterFileHeader;->size:J

    invoke-direct {p0, v2, v3}, Lbin/zip/ZipMaker;->_writeLong(J)V

    .line 344
    iget-object v2, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-wide v2, v2, Lbin/zip/CenterFileHeader;->compressedSize:J

    invoke-direct {p0, v2, v3}, Lbin/zip/ZipMaker;->_writeLong(J)V

    goto :goto_0

    .line 346
    :cond_1
    iget-object v2, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-wide v5, v2, Lbin/zip/CenterFileHeader;->compressedSize:J

    cmp-long v2, v5, v3

    if-gez v2, :cond_2

    iget-object v2, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-wide v5, v2, Lbin/zip/CenterFileHeader;->size:J

    cmp-long v2, v5, v3

    if-gez v2, :cond_2

    .line 353
    iget-object v2, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-wide v2, v2, Lbin/zip/CenterFileHeader;->compressedSize:J

    invoke-direct {p0, v2, v3}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 354
    iget-object v2, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-wide v2, v2, Lbin/zip/CenterFileHeader;->size:J

    invoke-direct {p0, v2, v3}, Lbin/zip/ZipMaker;->_writeUInt(J)V

    .line 357
    :goto_0
    iget-object v2, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v2, v0, v1}, Lbin/io/RandomAccessFile;->seek(J)V

    const/4 v0, 0x0

    .line 359
    iput-object v0, p0, Lbin/zip/ZipMaker;->topOutput:Lbin/zip/CrcOutputStream;

    .line 360
    iput-object v0, p0, Lbin/zip/ZipMaker;->bottomOutput:Lbin/zip/BridgeOutputStream;

    .line 361
    iput-object v0, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    return-void

    .line 348
    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Zip entry size needs zip64: name="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/String;

    iget-object v3, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-object v3, v3, Lbin/zip/CenterFileHeader;->name:[B

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", compressedSize="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-wide v2, v2, Lbin/zip/CenterFileHeader;->compressedSize:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    iget-wide v2, v2, Lbin/zip/CenterFileHeader;->size:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public copyZipEntry(Lbin/zip/ZipEntry;Lbin/zip/ZipFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 173
    invoke-virtual {p0, p1}, Lbin/zip/ZipMaker;->putNextRawEntry(Lbin/zip/ZipEntry;)V

    .line 174
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    .line 175
    invoke-virtual {p2, p1}, Lbin/zip/ZipFile;->getRawInputStream(Lbin/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p1

    .line 176
    iget-object p2, p0, Lbin/zip/ZipMaker;->copyEntryBuffer:[B

    .line 178
    :goto_0
    invoke-virtual {p1, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x0

    .line 179
    invoke-virtual {p0, p2, v1, v0}, Lbin/zip/ZipMaker;->writeRaw([BII)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getComment()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lbin/zip/ZipMaker;->comment:Ljava/lang/String;

    return-object v0
.end method

.method public getLevel()I
    .locals 1

    .line 87
    iget v0, p0, Lbin/zip/ZipMaker;->level:I

    return v0
.end method

.method public getMethod()I
    .locals 1

    .line 79
    iget v0, p0, Lbin/zip/ZipMaker;->method:I

    return v0
.end method

.method public putNextEntry(Lbin/zip/ZipEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    new-instance v0, Lbin/zip/CenterFileHeader;

    invoke-direct {v0, p1}, Lbin/zip/CenterFileHeader;-><init>(Lbin/zip/ZipEntry;)V

    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->putNextEntry(Lbin/zip/CenterFileHeader;)V

    return-void
.end method

.method public putNextEntry(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    new-instance v0, Lbin/zip/CenterFileHeader;

    invoke-direct {v0, p1}, Lbin/zip/CenterFileHeader;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->putNextEntry(Lbin/zip/CenterFileHeader;)V

    return-void
.end method

.method public putNextHostEntry(Ljava/lang/String;Lbin/zip/ZipFile;)Lbin/zip/ZipMaker$HostEntryHolder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 185
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\\"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 188
    iget v0, p0, Lbin/zip/ZipMaker;->method:I

    const/4 v1, 0x0

    .line 189
    iput v1, p0, Lbin/zip/ZipMaker;->method:I

    .line 190
    new-instance v1, Lbin/zip/CenterFileHeader;

    invoke-direct {v1, p1}, Lbin/zip/CenterFileHeader;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 191
    iput-boolean p1, v1, Lbin/zip/CenterFileHeader;->isHost:Z

    .line 192
    invoke-direct {p0, v1}, Lbin/zip/ZipMaker;->putNextEntry(Lbin/zip/CenterFileHeader;)V

    .line 193
    iput v0, p0, Lbin/zip/ZipMaker;->method:I

    .line 194
    new-instance p1, Lbin/zip/ZipMaker$HostEntryHolder;

    const/4 v0, 0x0

    invoke-direct {p1, p0, p2, v0}, Lbin/zip/ZipMaker$HostEntryHolder;-><init>(Lbin/zip/ZipMaker;Lbin/zip/ZipFile;Lbin/zip/ZipMaker-IA;)V

    return-object p1

    .line 186
    :cond_0
    new-instance p2, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid host entry name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public putNextRawEntry(Lbin/zip/ZipEntry;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    iget-object v0, p0, Lbin/zip/ZipMaker;->currentHeader:Lbin/zip/CenterFileHeader;

    if-eqz v0, :cond_0

    .line 154
    invoke-virtual {p0}, Lbin/zip/ZipMaker;->closeEntry()V

    .line 155
    :cond_0
    new-instance v0, Lbin/zip/CenterFileHeader;

    invoke-direct {v0, p1}, Lbin/zip/CenterFileHeader;-><init>(Lbin/zip/ZipEntry;)V

    .line 156
    iget-boolean p1, v0, Lbin/zip/CenterFileHeader;->isUtf8:Z

    if-eqz p1, :cond_1

    .line 157
    iget p1, v0, Lbin/zip/CenterFileHeader;->generalPurposeFlag:I

    or-int/lit16 p1, p1, 0x800

    iput p1, v0, Lbin/zip/CenterFileHeader;->generalPurposeFlag:I

    .line 158
    :cond_1
    invoke-direct {p0}, Lbin/zip/ZipMaker;->_getFilePointer()J

    move-result-wide v1

    iput-wide v1, v0, Lbin/zip/CenterFileHeader;->headerOffset:J

    .line 159
    iget-object p1, p0, Lbin/zip/ZipMaker;->headers:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 160
    invoke-direct {p0, v0}, Lbin/zip/ZipMaker;->writeHeader(Lbin/zip/CenterFileHeader;)V

    .line 161
    invoke-direct {p0}, Lbin/zip/ZipMaker;->_getFilePointer()J

    move-result-wide v1

    iput-wide v1, v0, Lbin/zip/CenterFileHeader;->dataOffset:J

    return-void
.end method

.method public setComment(Ljava/lang/String;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lbin/zip/ZipMaker;->comment:Ljava/lang/String;

    return-void
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 0

    .line 71
    invoke-static {p1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p1

    iput-object p1, p0, Lbin/zip/ZipMaker;->encoding:Ljava/nio/charset/Charset;

    return-void
.end method

.method public setEncoding(Ljava/nio/charset/Charset;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lbin/zip/ZipMaker;->encoding:Ljava/nio/charset/Charset;

    return-void
.end method

.method public setForceZip64(Z)V
    .locals 0

    .line 63
    iput-boolean p1, p0, Lbin/zip/ZipMaker;->forceZip64:Z

    return-void
.end method

.method public setLevel(I)V
    .locals 0

    .line 83
    iput p1, p0, Lbin/zip/ZipMaker;->level:I

    return-void
.end method

.method public setMethod(I)V
    .locals 0

    .line 75
    iput p1, p0, Lbin/zip/ZipMaker;->method:I

    return-void
.end method

.method public write(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 301
    iget-object v0, p0, Lbin/zip/ZipMaker;->topOutput:Lbin/zip/CrcOutputStream;

    invoke-virtual {v0, p1}, Lbin/zip/CrcOutputStream;->write(I)V

    return-void
.end method

.method public write([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 305
    iget-object v0, p0, Lbin/zip/ZipMaker;->topOutput:Lbin/zip/CrcOutputStream;

    invoke-virtual {v0, p1}, Lbin/zip/CrcOutputStream;->write([B)V

    return-void
.end method

.method public write([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 309
    iget-object v0, p0, Lbin/zip/ZipMaker;->topOutput:Lbin/zip/CrcOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Lbin/zip/CrcOutputStream;->write([BII)V

    return-void
.end method

.method public writeFully(Ljava/io/InputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x1000

    .line 314
    new-array v0, v0, [B

    .line 315
    :goto_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    .line 316
    invoke-virtual {p0, v0, v2, v1}, Lbin/zip/ZipMaker;->write([BII)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeRaw([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 165
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lbin/zip/ZipMaker;->writeRaw([BII)V

    return-void
.end method

.method public writeRaw([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    iget-object v0, p0, Lbin/zip/ZipMaker;->archive:Lbin/io/RandomAccessFile;

    invoke-interface {v0, p1, p2, p3}, Lbin/io/RandomAccessFile;->write([BII)V

    return-void
.end method
