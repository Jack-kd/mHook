.class public final Lcn/mhook/sodump/core/DexDumper;
.super Ljava/lang/Object;
.source "DexDumper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/sodump/core/DexDumper$DumpResult;
    }
.end annotation


# static fields
.field private static final CDEX_HEADER:I = 0x58

.field private static final DEX_HEADER:I = 0x70

.field private static final MAGICS:[[B

.field public static final MAX_DEX:J = 0x8000000L

.field private static final METADATA_NAME:Ljava/lang/String; = "metadata.tsv"

.field private static final OVERLAP:I = 0x8

.field private static final SCAN_CHUNK:I = 0x100000

.field private static volatile enabled:Z

.field private static volatile repair:Z

.field private static volatile scanLimitBytes:J


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 37
    const-string v0, "dex\n035\u0000"

    .line 38
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    const-string v0, "dex\n036\u0000"

    .line 39
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const-string v0, "dex\n037\u0000"

    .line 40
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    const-string v0, "dex\n038\u0000"

    .line 41
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    const-string v0, "dex\n039\u0000"

    .line 42
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    const-string v0, "cdex001\u0000"

    .line 43
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [[B

    move-result-object v0

    sput-object v0, Lcn/mhook/sodump/core/DexDumper;->MAGICS:[[B

    const/4 v0, 0x1

    .line 46
    sput-boolean v0, Lcn/mhook/sodump/core/DexDumper;->enabled:Z

    .line 47
    sput-boolean v0, Lcn/mhook/sodump/core/DexDumper;->repair:Z

    const-wide/32 v0, 0x40000000

    .line 48
    sput-wide v0, Lcn/mhook/sodump/core/DexDumper;->scanLimitBytes:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static adler(Ljava/io/RandomAccessFile;II)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 344
    new-instance v0, Ljava/util/zip/Adler32;

    invoke-direct {v0}, Ljava/util/zip/Adler32;-><init>()V

    const/high16 v1, 0x40000

    .line 345
    new-array v2, v1, [B

    int-to-long v3, p1

    .line 346
    invoke-virtual {p0, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    :goto_0
    if-ge p1, p2, :cond_1

    sub-int v3, p2, p1

    .line 349
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    .line 350
    invoke-virtual {p0, v2, v4, v3}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v3

    if-gtz v3, :cond_0

    goto :goto_1

    .line 352
    :cond_0
    invoke-virtual {v0, v2, v4, v3}, Ljava/util/zip/Adler32;->update([BII)V

    add-int/2addr p1, v3

    goto :goto_0

    .line 355
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 499
    const-string p0, ""

    return-object p0

    :cond_0
    const/16 v0, 0x9

    const/16 v1, 0x20

    .line 500
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xa

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static copy(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 474
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 475
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 p1, 0x40000

    .line 477
    :try_start_0
    new-array p1, p1, [B

    .line 479
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v1}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto :goto_0

    .line 482
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 484
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 485
    throw p1

    :catchall_1
    move-exception p1

    .line 482
    :try_start_2
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 484
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 486
    throw p1

    :catchall_2
    move-exception p1

    .line 484
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 485
    throw p1
.end method

.method private static deleteRecursively(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :cond_2

    .line 490
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 491
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 493
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcn/mhook/sodump/core/DexDumper;->deleteRecursively(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 495
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_2
    :goto_1
    return-void
.end method

.method private static digest(Ljava/io/RandomAccessFile;II)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 326
    :try_start_0
    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const/high16 v1, 0x40000

    .line 327
    new-array v2, v1, [B

    int-to-long v3, p1

    .line 328
    invoke-virtual {p0, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    :goto_0
    if-ge p1, p2, :cond_1

    sub-int v3, p2, p1

    .line 331
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    .line 332
    invoke-virtual {p0, v2, v4, v3}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v3

    if-gtz v3, :cond_0

    goto :goto_1

    .line 334
    :cond_0
    invoke-virtual {v0, v2, v4, v3}, Ljava/security/MessageDigest;->update([BII)V

    add-int/2addr p1, v3

    goto :goto_0

    .line 337
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 339
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static dump(Ljava/lang/String;ILjava/io/File;Lcn/mhook/sodump/core/RootShell;)Lcn/mhook/sodump/core/DexDumper$DumpResult;
    .locals 15

    move-object/from16 v0, p2

    .line 90
    new-instance v12, Ljava/io/File;

    const-string v1, "dex"

    invoke-direct {v12, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 91
    new-instance v13, Ljava/io/File;

    const-string v1, "metadata.tsv"

    invoke-direct {v13, v12, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 92
    sget-boolean v1, Lcn/mhook/sodump/core/DexDumper;->enabled:Z

    const/4 v14, 0x0

    if-nez v1, :cond_0

    new-instance p0, Lcn/mhook/sodump/core/DexDumper$DumpResult;

    invoke-direct {p0, v14, v12, v13}, Lcn/mhook/sodump/core/DexDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V

    return-object p0

    :cond_0
    if-nez p3, :cond_1

    .line 93
    new-instance v1, Lcn/mhook/sodump/core/RootShell$Su;

    invoke-direct {v1}, Lcn/mhook/sodump/core/RootShell$Su;-><init>()V

    goto :goto_0

    :cond_1
    move-object/from16 v1, p3

    .line 94
    :goto_0
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v12}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_2

    new-instance p0, Lcn/mhook/sodump/core/DexDumper$DumpResult;

    invoke-direct {p0, v14, v12, v13}, Lcn/mhook/sodump/core/DexDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V

    return-object p0

    .line 96
    :cond_2
    new-instance v2, Ljava/io/File;

    const-string v3, ".tmp"

    invoke-direct {v2, v12, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 97
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-nez v3, :cond_3

    new-instance p0, Lcn/mhook/sodump/core/DexDumper$DumpResult;

    invoke-direct {p0, v14, v12, v13}, Lcn/mhook/sodump/core/DexDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V

    return-object p0

    :cond_3
    if-gtz p1, :cond_4

    .line 100
    const-string v10, "false"

    const-string v11, "invalid pid"

    const-string v2, ""

    const-string v3, ""

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, ""

    const-string v8, ""

    const-string v9, "false"

    move-object v0, p0

    move/from16 v1, p1

    invoke-static/range {v0 .. v11}, Lcn/mhook/sodump/core/DexDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v12, p0}, Lcn/mhook/sodump/core/DexDumper;->writeSingle(Ljava/io/File;Ljava/lang/String;)V

    .line 101
    new-instance p0, Lcn/mhook/sodump/core/DexDumper$DumpResult;

    invoke-direct {p0, v14, v12, v13}, Lcn/mhook/sodump/core/DexDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V

    return-object p0

    :cond_4
    move/from16 v3, p1

    .line 104
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "cat /proc/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/maps 2>/dev/null"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-wide/16 v5, 0x3a98

    invoke-interface {v1, v4, v5, v6}, Lcn/mhook/sodump/core/RootShell;->exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;

    move-result-object v4

    .line 105
    iget-object v5, v4, Lcn/mhook/sodump/core/RootShell$Result;->out:Ljava/lang/String;

    invoke-static {v5}, Lcn/mhook/sodump/core/MapsEntry;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    .line 106
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cannot read maps: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v4, Lcn/mhook/sodump/core/RootShell$Result;->out:Ljava/lang/String;

    .line 108
    invoke-static {v1}, Lcn/mhook/sodump/core/DexDumper;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 107
    const-string v2, ""

    const-string v3, ""

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, ""

    const-string v8, ""

    const-string v9, "false"

    const-string v10, "false"

    move-object v0, p0

    move/from16 v1, p1

    invoke-static/range {v0 .. v11}, Lcn/mhook/sodump/core/DexDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v12, p0}, Lcn/mhook/sodump/core/DexDumper;->writeSingle(Ljava/io/File;Ljava/lang/String;)V

    .line 109
    new-instance p0, Lcn/mhook/sodump/core/DexDumper$DumpResult;

    invoke-direct {p0, v14, v12, v13}, Lcn/mhook/sodump/core/DexDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V

    return-object p0

    :cond_5
    move v4, v3

    .line 111
    new-instance v6, Lcn/mhook/sodump/core/ProcessMemory;

    invoke-direct {v6, v4, v2, v1}, Lcn/mhook/sodump/core/ProcessMemory;-><init>(ILjava/io/File;Lcn/mhook/sodump/core/RootShell;)V

    invoke-static {p0, v4, v5, v6, v0}, Lcn/mhook/sodump/core/DexDumper;->scan(Ljava/lang/String;ILjava/util/List;Lcn/mhook/sodump/core/ElfImage$MemoryReader;Ljava/io/File;)Lcn/mhook/sodump/core/DexDumper$DumpResult;

    move-result-object p0

    return-object p0
.end method

.method private static extract(Ljava/lang/String;ILcn/mhook/sodump/core/MapsEntry;JLcn/mhook/sodump/core/ElfImage$MemoryReader;Ljava/io/File;Ljava/io/File;Ljava/util/Set;Ljava/io/Writer;)I
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lcn/mhook/sodump/core/MapsEntry;",
            "J",
            "Lcn/mhook/sodump/core/ElfImage$MemoryReader;",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/Writer;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v5, 0x70

    .line 199
    new-array v3, v5, [B

    const/4 v4, 0x0

    move-wide/from16 v1, p3

    move-object/from16 v0, p5

    .line 200
    invoke-interface/range {v0 .. v5}, Lcn/mhook/sodump/core/ElfImage$MemoryReader;->read(J[BII)I

    move-result v4

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-ge v4, v0, :cond_0

    return v1

    .line 203
    :cond_0
    invoke-static {v3, v4}, Lcn/mhook/sodump/core/DexDumper;->kindOf([BI)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    const/16 v2, 0x2c

    if-ge v4, v2, :cond_1

    goto/16 :goto_7

    :cond_1
    const/16 v2, 0x20

    .line 205
    invoke-static {v3, v2}, Lcn/mhook/sodump/core/DexDumper;->u32([BI)J

    move-result-wide v11

    const/16 v5, 0x24

    .line 206
    invoke-static {v3, v5}, Lcn/mhook/sodump/core/DexDumper;->u32([BI)J

    move-result-wide v5

    const/16 v7, 0x28

    .line 207
    invoke-static {v3, v7}, Lcn/mhook/sodump/core/DexDumper;->u32([BI)J

    move-result-wide v7

    long-to-int v7, v7

    .line 209
    const-string v13, "cdex"

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const/16 v8, 0x58

    goto :goto_0

    :cond_2
    const/16 v8, 0x70

    :goto_0
    int-to-long v8, v8

    cmp-long v8, v5, v8

    if-ltz v8, :cond_f

    cmp-long v5, v11, v5

    if-ltz v5, :cond_f

    const-wide/32 v5, 0x8000000

    cmp-long v5, v11, v5

    if-lez v5, :cond_3

    goto/16 :goto_7

    :cond_3
    const v5, 0x12345678

    if-eq v7, v5, :cond_4

    const v5, 0x78563412

    if-eq v7, v5, :cond_4

    return v1

    .line 213
    :cond_4
    new-instance v14, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "scan_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v15, ".dex"

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v6, p6

    invoke-direct {v14, v6, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 216
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v14}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 218
    :try_start_0
    invoke-virtual {v5, v3, v1, v4}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v6, v4

    const/high16 v3, 0x100000

    .line 222
    new-array v8, v3, [B

    move-wide/from16 v16, v6

    :goto_1
    int-to-long v6, v4

    cmp-long v9, v6, v11

    const/16 v18, 0x1

    if-gez v9, :cond_7

    int-to-long v9, v3

    sub-long v2, v11, v6

    .line 224
    invoke-static {v9, v10, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    long-to-int v10, v2

    add-long v6, p3, v6

    const/4 v9, 0x0

    move-object v2, v5

    move-object/from16 v5, p5

    .line 225
    :try_start_1
    invoke-interface/range {v5 .. v10}, Lcn/mhook/sodump/core/ElfImage$MemoryReader;->read(J[BII)I

    move-result v3

    if-gtz v3, :cond_5

    :goto_2
    move-wide/from16 v3, v16

    move/from16 v5, v18

    goto :goto_3

    .line 230
    :cond_5
    invoke-virtual {v2, v8, v1, v3}, Ljava/io/FileOutputStream;->write([BII)V

    add-int/2addr v4, v3

    int-to-long v5, v3

    add-long v16, v16, v5

    if-ge v3, v10, :cond_6

    goto :goto_2

    :cond_6
    move-object v5, v2

    const/16 v2, 0x20

    const/high16 v3, 0x100000

    goto :goto_1

    :cond_7
    move-object v2, v5

    move v5, v1

    move-wide/from16 v3, v16

    :goto_3
    cmp-long v6, v3, v11

    if-gez v6, :cond_8

    const/high16 v6, 0x100000

    int-to-long v9, v6

    sub-long v6, v11, v3

    .line 239
    invoke-static {v9, v10, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    .line 240
    invoke-virtual {v2, v8, v1, v6}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-long v6, v6

    add-long/2addr v3, v6

    goto :goto_3

    :catchall_0
    move-exception v0

    goto/16 :goto_6

    .line 244
    :cond_8
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    const-wide/16 v6, 0x70

    cmp-long v2, v3, v6

    if-gez v2, :cond_9

    .line 248
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    return v1

    .line 253
    :cond_9
    sget-boolean v2, Lcn/mhook/sodump/core/DexDumper;->repair:Z

    if-eqz v2, :cond_a

    .line 255
    :try_start_2
    invoke-static {v3, v4, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v2, v6

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    invoke-static {v14, v2, v6}, Lcn/mhook/sodump/core/DexDumper;->fixChecksums(Ljava/io/File;IZ)Z

    move-result v2
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_4

    :catch_0
    :cond_a
    move v2, v1

    .line 261
    :goto_4
    invoke-static {v14}, Lcn/mhook/sodump/core/DexDumper;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v7, p8

    .line 262
    invoke-interface {v7, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b

    .line 263
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    return v1

    .line 267
    :cond_b
    invoke-static {v3, v4, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v7, v7

    const/16 v8, 0x20

    invoke-static {v14, v8, v7}, Lcn/mhook/sodump/core/DexDumper;->sha1(Ljava/io/File;II)Ljava/lang/String;

    move-result-object v11

    .line 268
    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    goto :goto_5

    :cond_c
    const-string v13, "classes"

    .line 269
    :goto_5
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v9, 0xc

    invoke-virtual {v6, v1, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v9, p7

    invoke-direct {v7, v9, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 270
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_d

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v12

    cmp-long v8, v8, v12

    if-nez v8, :cond_d

    .line 271
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    return v1

    .line 274
    :cond_d
    invoke-virtual {v14, v7}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 275
    invoke-static {v14, v7}, Lcn/mhook/sodump/core/DexDumper;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 276
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    .line 279
    :cond_e
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v8

    .line 280
    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v9

    .line 281
    invoke-static {v2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v13

    invoke-static {v5}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v1, p2

    iget-object v15, v1, Lcn/mhook/sodump/core/MapsEntry;->path:Ljava/lang/String;

    const-string v16, ""

    move-object/from16 v5, p0

    move-object v10, v0

    move-object v12, v6

    move/from16 v6, p1

    .line 279
    invoke-static/range {v5 .. v16}, Lcn/mhook/sodump/core/DexDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p9

    invoke-virtual {v1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 282
    invoke-virtual {v1}, Ljava/io/Writer;->flush()V

    return v18

    :catchall_1
    move-exception v0

    move-object v2, v5

    .line 244
    :goto_6
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 245
    throw v0

    :cond_f
    :goto_7
    return v1
.end method

.method private static findMagic([BII)I
    .locals 8

    :goto_0
    add-int/lit8 v0, p2, -0x8

    if-gt p1, v0, :cond_4

    .line 371
    aget-byte v0, p0, p1

    const/16 v1, 0x64

    if-eq v0, v1, :cond_0

    const/16 v1, 0x63

    if-eq v0, v1, :cond_0

    goto :goto_3

    .line 372
    :cond_0
    sget-object v0, Lcn/mhook/sodump/core/DexDumper;->MAGICS:[[B

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_3

    aget-object v4, v0, v3

    move v5, v2

    .line 374
    :goto_2
    array-length v6, v4

    if-ge v5, v6, :cond_2

    add-int v6, p1, v5

    .line 375
    aget-byte v6, p0, v6

    aget-byte v7, v4, v5

    if-eq v6, v7, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_2
    return p1

    :cond_3
    :goto_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_4
    const/4 p0, -0x1

    return p0
.end method

.method private static fixChecksums(Ljava/io/File;IZ)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_0

    const/16 p2, 0x58

    goto :goto_0

    :cond_0
    const/16 p2, 0x70

    :goto_0
    const/16 v0, 0x20

    .line 293
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/4 v1, 0x0

    if-ge p1, p2, :cond_1

    return v1

    .line 295
    :cond_1
    new-instance p2, Ljava/io/RandomAccessFile;

    const-string v2, "rw"

    invoke-direct {p2, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 p0, 0x18

    .line 297
    :try_start_0
    new-array v2, p0, [B

    const-wide/16 v3, 0x8

    .line 298
    invoke-virtual {p2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 299
    invoke-virtual {p2, v2}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 301
    invoke-static {p2, v0, p1}, Lcn/mhook/sodump/core/DexDumper;->digest(Ljava/io/RandomAccessFile;II)[B

    move-result-object v0

    const-wide/16 v5, 0xc

    .line 302
    invoke-virtual {p2, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 303
    invoke-virtual {p2, v0}, Ljava/io/RandomAccessFile;->write([B)V

    const/16 v0, 0xc

    .line 305
    invoke-static {p2, v0, p1}, Lcn/mhook/sodump/core/DexDumper;->adler(Ljava/io/RandomAccessFile;II)I

    move-result p1

    .line 306
    invoke-virtual {p2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    int-to-byte v0, p1

    ushr-int/lit8 v5, p1, 0x8

    int-to-byte v5, v5

    ushr-int/lit8 v6, p1, 0x10

    int-to-byte v6, v6

    ushr-int/2addr p1, p0

    int-to-byte p1, p1

    const/4 v7, 0x4

    .line 308
    new-array v7, v7, [B

    aput-byte v0, v7, v1

    const/4 v0, 0x1

    aput-byte v5, v7, v0

    const/4 v5, 0x2

    aput-byte v6, v7, v5

    const/4 v5, 0x3

    aput-byte p1, v7, v5

    invoke-virtual {p2, v7}, Ljava/io/RandomAccessFile;->write([B)V

    .line 312
    new-array p1, p0, [B

    .line 313
    invoke-virtual {p2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 314
    invoke-virtual {p2, p1}, Ljava/io/RandomAccessFile;->readFully([B)V

    move v3, v1

    :goto_1
    if-ge v3, p0, :cond_3

    .line 316
    aget-byte v4, v2, v3

    aget-byte v5, p1, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq v4, v5, :cond_2

    .line 320
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->close()V

    return v0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->close()V

    return v1

    :catchall_0
    move-exception p0

    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->close()V

    .line 321
    throw p0
.end method

.method private static hex([B)Ljava/lang/String;
    .locals 6

    .line 468
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 469
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 470
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isEnabled()Z
    .locals 1

    .line 59
    sget-boolean v0, Lcn/mhook/sodump/core/DexDumper;->enabled:Z

    return v0
.end method

.method public static isRepair()Z
    .locals 1

    .line 68
    sget-boolean v0, Lcn/mhook/sodump/core/DexDumper;->repair:Z

    return v0
.end method

.method private static kindOf([BI)Ljava/lang/String;
    .locals 8

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-ge p1, v0, :cond_0

    return-object v1

    :cond_0
    const/4 p1, 0x0

    .line 388
    aget-byte p1, p0, p1

    const/16 v0, 0x63

    const/4 v2, 0x3

    const/16 v3, 0x78

    const/4 v4, 0x2

    const/16 v5, 0x65

    const/4 v6, 0x1

    const/16 v7, 0x64

    if-ne p1, v0, :cond_1

    aget-byte v0, p0, v6

    if-ne v0, v7, :cond_1

    aget-byte v0, p0, v4

    if-ne v0, v5, :cond_1

    aget-byte v0, p0, v2

    if-ne v0, v3, :cond_1

    const-string p0, "cdex"

    return-object p0

    :cond_1
    if-ne p1, v7, :cond_2

    .line 389
    aget-byte p1, p0, v6

    if-ne p1, v5, :cond_2

    aget-byte p1, p0, v4

    if-ne p1, v3, :cond_2

    aget-byte p0, p0, v2

    const/16 p1, 0xa

    if-ne p0, p1, :cond_2

    const-string p0, "dex"

    return-object p0

    :cond_2
    return-object v1
.end method

.method private static message(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 2

    .line 504
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/sodump/core/DexDumper;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/16 v0, 0xc

    .line 403
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    aput-object p0, v1, p1

    const/4 p0, 0x2

    aput-object p2, v1, p0

    const/4 p0, 0x3

    aput-object p3, v1, p0

    const/4 p0, 0x4

    aput-object p4, v1, p0

    const/4 p0, 0x5

    aput-object p5, v1, p0

    const/4 p0, 0x6

    aput-object p6, v1, p0

    const/4 p0, 0x7

    aput-object p7, v1, p0

    const/16 p0, 0x8

    aput-object p8, v1, p0

    const/16 p0, 0x9

    aput-object p9, v1, p0

    const/16 p2, 0xa

    aput-object p10, v1, p2

    const/16 p3, 0xb

    aput-object p11, v1, p3

    .line 405
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    if-ge v2, v0, :cond_0

    .line 406
    aget-object p4, v1, v2

    invoke-static {p4}, Lcn/mhook/sodump/core/DexDumper;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 407
    :cond_0
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    sub-int/2addr p0, p1

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 408
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 409
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static scan(Ljava/lang/String;ILjava/util/List;Lcn/mhook/sodump/core/ElfImage$MemoryReader;Ljava/io/File;)Lcn/mhook/sodump/core/DexDumper$DumpResult;
    .locals 40
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Lcn/mhook/sodump/core/MapsEntry;",
            ">;",
            "Lcn/mhook/sodump/core/ElfImage$MemoryReader;",
            "Ljava/io/File;",
            ")",
            "Lcn/mhook/sodump/core/DexDumper$DumpResult;"
        }
    .end annotation

    .line 120
    new-instance v8, Ljava/io/File;

    const-string v0, "dex"

    move-object/from16 v1, p4

    invoke-direct {v8, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 121
    new-instance v7, Ljava/io/File;

    const-string v0, ".tmp"

    invoke-direct {v7, v8, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 122
    new-instance v11, Ljava/io/File;

    const-string v0, "metadata.tsv"

    invoke-direct {v11, v8, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 123
    sget-boolean v0, Lcn/mhook/sodump/core/DexDumper;->enabled:Z

    const/4 v12, 0x0

    if-nez v0, :cond_0

    new-instance v0, Lcn/mhook/sodump/core/DexDumper$DumpResult;

    invoke-direct {v0, v12, v8, v11}, Lcn/mhook/sodump/core/DexDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V

    return-object v0

    .line 124
    :cond_0
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Lcn/mhook/sodump/core/DexDumper$DumpResult;

    invoke-direct {v0, v12, v8, v11}, Lcn/mhook/sodump/core/DexDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V

    return-object v0

    .line 125
    :cond_1
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Lcn/mhook/sodump/core/DexDumper$DumpResult;

    invoke-direct {v0, v12, v8, v11}, Lcn/mhook/sodump/core/DexDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V

    return-object v0

    .line 128
    :cond_2
    sget-wide v0, Lcn/mhook/sodump/core/DexDumper;->scanLimitBytes:J

    .line 129
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    const/high16 v2, 0x100000

    .line 131
    new-array v2, v2, [B

    const/4 v3, 0x0

    .line 133
    :try_start_0
    new-instance v10, Ljava/io/OutputStreamWriter;

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const-string v5, "UTF-8"

    invoke-direct {v10, v4, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 134
    :try_start_1
    const-string v3, "package\tpid\tfile\taddress\tsize\tkind\tsha1\tsha256\trepaired\ttruncated\tsource_path\terror\n"

    invoke-virtual {v10, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 136
    invoke-virtual {v10}, Ljava/io/Writer;->flush()V

    .line 139
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v19
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_5
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v3, v12

    move v4, v3

    :goto_0
    :try_start_2
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/mhook/sodump/core/MapsEntry;

    const-wide/16 v20, 0x0

    cmp-long v6, v0, v20

    if-lez v6, :cond_b

    .line 140
    invoke-static {}, Lcn/mhook/sodump/SoDumpHook;->cancelled()Z

    move-result v6

    if-eqz v6, :cond_3

    goto/16 :goto_7

    .line 141
    :cond_3
    invoke-static {v5}, Lcn/mhook/sodump/core/DexDumper;->scannable(Lcn/mhook/sodump/core/MapsEntry;)Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_0

    :cond_4
    add-int/lit8 v4, v4, 0x1

    .line 143
    rem-int/lit8 v6, v4, 0x8

    if-nez v6, :cond_5

    .line 144
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[dex] \u5df2\u626b\u63cf "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v13, " \u6bb5\uff0c\u547d\u4e2d "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcn/mhook/sodump/SoDumpHook;->log(Ljava/lang/String;)V

    .line 147
    :cond_5
    iget-wide v13, v5, Lcn/mhook/sodump/core/MapsEntry;->start:J

    move-wide v14, v13

    .line 148
    :goto_1
    iget-wide v12, v5, Lcn/mhook/sodump/core/MapsEntry;->end:J

    cmp-long v6, v14, v12

    if-gez v6, :cond_a

    cmp-long v6, v0, v20

    if-lez v6, :cond_a

    .line 149
    iget-wide v12, v5, Lcn/mhook/sodump/core/MapsEntry;->end:J

    sub-long/2addr v12, v14

    move-wide/from16 v22, v0

    const-wide/32 v0, 0x100000

    invoke-static {v0, v1, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    long-to-int v1, v0

    const/16 v17, 0x0

    move-object/from16 v13, p3

    move/from16 v18, v1

    move-object/from16 v16, v2

    .line 152
    :try_start_3
    invoke-interface/range {v13 .. v18}, Lcn/mhook/sodump/core/ElfImage$MemoryReader;->read(J[BII)I

    move-result v12
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object/from16 v13, v16

    if-gtz v12, :cond_6

    move/from16 v18, v4

    move-object/from16 v24, v13

    goto/16 :goto_5

    :cond_6
    int-to-long v0, v12

    sub-long v16, v22, v0

    move/from16 v22, v3

    const/4 v0, 0x0

    :goto_2
    add-int/lit8 v1, v12, -0x8

    if-gt v0, v1, :cond_8

    .line 161
    :try_start_4
    invoke-static {v13, v0, v12}, Lcn/mhook/sodump/core/DexDumper;->findMagic([BII)I

    move-result v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-gez v2, :cond_7

    goto :goto_4

    :cond_7
    int-to-long v0, v2

    add-long v23, v14, v0

    move-object/from16 v1, p0

    move-object/from16 v6, p3

    move-object v3, v5

    move/from16 v37, v2

    move/from16 v2, p1

    move-wide/from16 v38, v23

    move/from16 v23, v37

    move-object/from16 v24, v13

    move/from16 v13, v18

    move/from16 v18, v4

    move-wide/from16 v4, v38

    .line 165
    :try_start_5
    invoke-static/range {v1 .. v10}, Lcn/mhook/sodump/core/DexDumper;->extract(Ljava/lang/String;ILcn/mhook/sodump/core/MapsEntry;JLcn/mhook/sodump/core/ElfImage$MemoryReader;Ljava/io/File;Ljava/io/File;Ljava/util/Set;Ljava/io/Writer;)I

    move-result v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    add-int v22, v22, v0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 167
    :try_start_6
    const-string v27, ""

    invoke-static {v4, v5}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v28

    const-string v29, ""

    const-string v30, "dex"

    const-string v31, ""

    const-string v32, ""

    const-string v33, "false"

    const-string/jumbo v34, "true"

    iget-object v1, v3, Lcn/mhook/sodump/core/MapsEntry;->path:Ljava/lang/String;

    .line 168
    invoke-static {v0}, Lcn/mhook/sodump/core/DexDumper;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v36

    move-object/from16 v25, p0

    move/from16 v26, p1

    move-object/from16 v35, v1

    .line 167
    invoke-static/range {v25 .. v36}, Lcn/mhook/sodump/core/DexDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :goto_3
    add-int/lit8 v0, v23, 0x8

    move-object v5, v3

    move/from16 v4, v18

    move/from16 v18, v13

    move-object/from16 v13, v24

    goto :goto_2

    :catch_1
    move-exception v0

    move-object v3, v10

    move/from16 v12, v22

    goto :goto_9

    :cond_8
    :goto_4
    move-object v3, v5

    move-object/from16 v24, v13

    move/from16 v13, v18

    move/from16 v18, v4

    if-ge v12, v13, :cond_9

    move-wide/from16 v0, v16

    move/from16 v3, v22

    goto :goto_6

    :cond_9
    int-to-long v0, v1

    add-long/2addr v14, v0

    move-object v5, v3

    move-wide/from16 v0, v16

    move/from16 v4, v18

    move/from16 v3, v22

    move-object/from16 v2, v24

    goto/16 :goto_1

    :catch_2
    move/from16 v18, v4

    move-object/from16 v24, v16

    goto :goto_5

    :cond_a
    move-wide/from16 v22, v0

    move-object/from16 v24, v2

    move/from16 v18, v4

    :goto_5
    move-wide/from16 v0, v22

    :goto_6
    move/from16 v4, v18

    move-object/from16 v2, v24

    const/4 v12, 0x0

    goto/16 :goto_0

    .line 187
    :cond_b
    :goto_7
    :try_start_7
    invoke-virtual {v10}, Ljava/io/Writer;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    .line 191
    :catch_3
    invoke-static {v7}, Lcn/mhook/sodump/core/DexDumper;->deleteRecursively(Ljava/io/File;)V

    goto :goto_c

    :catch_4
    move-exception v0

    move v12, v3

    move-object v3, v10

    goto :goto_9

    :catchall_0
    move-exception v0

    move-object v3, v10

    goto :goto_a

    :catch_5
    move-exception v0

    move-object v3, v10

    goto :goto_8

    :catchall_1
    move-exception v0

    goto :goto_a

    :catch_6
    move-exception v0

    :goto_8
    const/4 v12, 0x0

    :goto_9
    if-eqz v3, :cond_d

    .line 179
    :try_start_8
    const-string v27, ""

    const-string v28, ""

    const-string v29, ""

    const-string v30, "dex"

    const-string v31, ""

    const-string v32, ""

    const-string v33, "false"

    const-string/jumbo v34, "true"

    const-string v35, ""

    invoke-static {v0}, Lcn/mhook/sodump/core/DexDumper;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v36

    move-object/from16 v25, p0

    move/from16 v26, p1

    invoke-static/range {v25 .. v36}, Lcn/mhook/sodump/core/DexDumper;->row(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 180
    invoke-virtual {v3}, Ljava/io/Writer;->flush()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_b

    :goto_a
    if-eqz v3, :cond_c

    .line 187
    :try_start_9
    invoke-virtual {v3}, Ljava/io/Writer;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_7

    .line 191
    :catch_7
    :cond_c
    invoke-static {v7}, Lcn/mhook/sodump/core/DexDumper;->deleteRecursively(Ljava/io/File;)V

    .line 192
    throw v0

    :catch_8
    :cond_d
    :goto_b
    if-eqz v3, :cond_e

    .line 187
    :try_start_a
    invoke-virtual {v3}, Ljava/io/Writer;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_9

    .line 191
    :catch_9
    :cond_e
    invoke-static {v7}, Lcn/mhook/sodump/core/DexDumper;->deleteRecursively(Ljava/io/File;)V

    move v3, v12

    .line 193
    :goto_c
    new-instance v0, Lcn/mhook/sodump/core/DexDumper$DumpResult;

    invoke-direct {v0, v3, v8, v11}, Lcn/mhook/sodump/core/DexDumper$DumpResult;-><init>(ILjava/io/File;Ljava/io/File;)V

    return-object v0
.end method

.method private static scannable(Lcn/mhook/sodump/core/MapsEntry;)Z
    .locals 6

    .line 359
    invoke-virtual {p0}, Lcn/mhook/sodump/core/MapsEntry;->readable()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcn/mhook/sodump/core/MapsEntry;->size()J

    move-result-wide v2

    const-wide/16 v4, 0x70

    cmp-long v0, v2, v4

    if-gez v0, :cond_0

    goto :goto_0

    .line 360
    :cond_0
    iget-object p0, p0, Lcn/mhook/sodump/core/MapsEntry;->path:Ljava/lang/String;

    .line 361
    const-string v0, "/system/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "/apex/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "/vendor/"

    .line 362
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "/product/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "/system_ext/"

    .line 363
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "/odm/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 366
    :cond_1
    const-string v0, "[vvar]"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "[vsyscall]"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    return v1
.end method

.method public static setEnabled(Z)V
    .locals 0

    .line 55
    sput-boolean p0, Lcn/mhook/sodump/core/DexDumper;->enabled:Z

    return-void
.end method

.method public static setRepair(Z)V
    .locals 0

    .line 64
    sput-boolean p0, Lcn/mhook/sodump/core/DexDumper;->repair:Z

    return-void
.end method

.method public static setScanLimitBytes(J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    move-wide p0, v0

    .line 73
    :cond_0
    sput-wide p0, Lcn/mhook/sodump/core/DexDumper;->scanLimitBytes:J

    return-void
.end method

.method private static sha1(Ljava/io/File;II)Ljava/lang/String;
    .locals 5

    .line 428
    :try_start_0
    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 429
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v2, p1

    .line 431
    :try_start_1
    invoke-virtual {v1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    const/high16 p0, 0x40000

    .line 432
    new-array v2, p0, [B

    :goto_0
    if-ge p1, p2, :cond_1

    sub-int v3, p2, p1

    .line 435
    invoke-static {p0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    .line 436
    invoke-virtual {v1, v2, v4, v3}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v3

    if-gtz v3, :cond_0

    goto :goto_1

    .line 438
    :cond_0
    invoke-virtual {v0, v2, v4, v3}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/2addr p1, v3

    goto :goto_0

    .line 442
    :cond_1
    :goto_1
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 444
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/sodump/core/DexDumper;->hex([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    .line 442
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 443
    throw p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 446
    :catch_0
    const-string p0, ""

    return-object p0
.end method

.method private static sha256(Ljava/io/File;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 452
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 453
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    const/high16 p0, 0x40000

    .line 455
    :try_start_1
    new-array p0, p0, [B

    .line 457
    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 459
    :cond_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 461
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/sodump/core/DexDumper;->hex([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    .line 459
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 460
    throw p0
    :try_end_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p0

    .line 463
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static u32([BI)J
    .locals 5

    .line 394
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    int-to-long v0, v0

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    int-to-long v2, v2

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    int-to-long p0, p0

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static writeSingle(Ljava/io/File;Ljava/lang/String;)V
    .locals 4

    .line 414
    :try_start_0
    new-instance v0, Ljava/io/OutputStreamWriter;

    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/io/File;

    const-string v3, "metadata.tsv"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const-string p0, "UTF-8"

    invoke-direct {v0, v1, p0}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 416
    :try_start_1
    const-string p0, "package\tpid\tfile\taddress\tsize\tkind\tsha1\tsha256\trepaired\ttruncated\tsource_path\terror\n"

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 418
    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 420
    :try_start_2
    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    .line 421
    throw p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    return-void
.end method
