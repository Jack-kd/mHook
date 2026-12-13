.class public Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;
.super Ljava/lang/Object;
.source "SandboxDexDumper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;,
        Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;
    }
.end annotation


# static fields
.field private static final DEX_MAGIC:[B

.field private static final TAG:Ljava/lang/String; = "SandboxDexDumper"

.field private static volatile sApp:Landroid/app/Application;

.field private static volatile sDiagLogged:Z

.field private static final sDumped:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sFailCounts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sHooksInstalled:Z

.field private static final sHostDexKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sHostKeysDone:Z

.field private static volatile sImmediatePass:Z

.field private static volatile sOutDir:Ljava/io/File;

.field private static final sSeenCookies:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSkeletonCookies:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSkeletonSaved:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sStartCl:Ljava/lang/ClassLoader;

.field private static volatile sStarted:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetsApp()Landroid/app/Application;
    .locals 1

    sget-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sApp:Landroid/app/Application;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsOutDir()Ljava/io/File;
    .locals 1

    sget-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sOutDir:Ljava/io/File;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsStartCl()Ljava/lang/ClassLoader;
    .locals 1

    sget-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sStartCl:Ljava/lang/ClassLoader;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smcaptureBuffer(Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->captureBuffer(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcaptureDexPath(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->captureDexPath(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcarveAnonymousRegions(Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V
    .locals 0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->carveAnonymousRegions(Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdumpAllLoadedDexes(Ljava/lang/ClassLoader;)Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;
    .locals 0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->dumpAllLoadedDexes(Ljava/lang/ClassLoader;)Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sminstallLoadHooks(Ljava/io/File;Ljava/lang/ClassLoader;)V
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->installLoadHooks(Ljava/io/File;Ljava/lang/ClassLoader;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smredumpFilled()I
    .locals 1

    invoke-static {}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->redumpFilled()I

    move-result v0

    return v0
.end method

.method static bridge synthetic -$$Nest$smscanMapsForDex(Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V
    .locals 0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->scanMapsForDex(Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x8

    .line 23
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->DEX_MAGIC:[B

    .line 25
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sDumped:Ljava/util/Set;

    .line 26
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sSeenCookies:Ljava/util/Set;

    .line 28
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sSkeletonCookies:Ljava/util/Set;

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sSkeletonSaved:Ljava/util/HashMap;

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sFailCounts:Ljava/util/HashMap;

    const/4 v0, 0x0

    .line 40
    sput-boolean v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sDiagLogged:Z

    .line 42
    sput-boolean v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sImmediatePass:Z

    .line 45
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sHostDexKeys:Ljava/util/Set;

    .line 46
    sput-boolean v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sHostKeysDone:Z

    .line 455
    sput-boolean v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sHooksInstalled:Z

    return-void

    nop

    :array_0
    .array-data 1
        0x64t
        0x65t
        0x78t
        0xat
        0x30t
        0x33t
        0x35t
        0x0t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static captureBuffer(Ljava/nio/ByteBuffer;)V
    .locals 8

    if-nez p0, :cond_0

    goto :goto_0

    .line 507
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 508
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v1, v0, [B

    .line 509
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 510
    invoke-static {v1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->indexOfDexMagic([B)I

    move-result p0

    if-gez p0, :cond_1

    goto :goto_0

    :cond_1
    add-int/lit8 v2, p0, 0x20

    .line 512
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->readU32LE([BI)J

    move-result-wide v2

    add-int/lit8 v4, p0, 0x28

    .line 513
    invoke-static {v1, v4}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->readU32LE([BI)J

    move-result-wide v4

    const-wide/16 v6, 0x70

    cmp-long v6, v2, v6

    if-ltz v6, :cond_4

    const-wide/32 v6, 0x12345678

    cmp-long v4, v4, v6

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    int-to-long v4, p0

    add-long/2addr v4, v2

    int-to-long v2, v0

    cmp-long v0, v4, v2

    if-lez v0, :cond_3

    goto :goto_0

    :cond_3
    long-to-int v0, v4

    .line 516
    invoke-static {v1, p0, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    const-wide/16 v0, 0x0

    invoke-static {p0, v0, v1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->saveDex([BJ)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    :goto_0
    return-void
.end method

.method private static captureDexPath(Ljava/lang/String;)V
    .locals 12

    if-nez p0, :cond_0

    goto/16 :goto_4

    .line 524
    :cond_0
    :try_start_0
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_8

    aget-object v3, p0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 526
    :try_start_1
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 527
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_1

    goto/16 :goto_3

    .line 528
    :cond_1
    const-string v5, ".dex"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    const-wide/16 v6, 0x0

    if-eqz v5, :cond_2

    .line 529
    invoke-static {v4}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->readFileBytes(Ljava/io/File;)[B

    move-result-object v3

    invoke-static {v3, v6, v7}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->saveDex([BJ)Z

    goto :goto_3

    .line 530
    :cond_2
    const-string v5, ".jar"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, ".apk"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 531
    :cond_3
    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, v4}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 533
    :try_start_2
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v4

    .line 534
    :cond_4
    :goto_1
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 535
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/zip/ZipEntry;

    .line 536
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "classes\\d*\\.dex"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 537
    invoke-virtual {v3, v5}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v5

    .line 538
    new-instance v8, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v8}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v9, 0x10000

    .line 539
    new-array v9, v9, [B

    .line 541
    :goto_2
    invoke-virtual {v5, v9}, Ljava/io/InputStream;->read([B)I

    move-result v10

    const/4 v11, -0x1

    if-eq v10, v11, :cond_5

    invoke-virtual {v8, v9, v1, v10}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2

    .line 542
    :cond_5
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 543
    invoke-virtual {v8}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    invoke-static {v5, v6, v7}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->saveDex([BJ)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 547
    :cond_6
    :try_start_3
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V

    goto :goto_3

    :catchall_0
    move-exception v4

    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V

    .line 548
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :cond_7
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :catchall_2
    :cond_8
    :goto_4
    return-void
.end method

.method private static carveAnonymousRegions(Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V
    .locals 14

    .line 596
    const-string v0, "r"

    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "/proc/self/mem"

    invoke-direct {v1, v2, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 602
    :try_start_1
    new-instance v7, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    const-string v3, "/proc/self/maps"

    invoke-direct {v2, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const v3, 0x8000

    invoke-direct {v7, v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    const-wide/32 v2, 0x10000000

    move-wide v8, v2

    .line 605
    :goto_0
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v2, :cond_a

    const-wide/16 v3, 0x0

    cmp-long v3, v8, v3

    if-gtz v3, :cond_0

    goto/16 :goto_5

    :cond_0
    const/16 v3, 0x20

    .line 608
    :try_start_2
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gtz v3, :cond_2

    :catchall_0
    :cond_1
    :goto_1
    move-object v6, p0

    goto/16 :goto_4

    :cond_2
    const/16 v4, 0x2d

    .line 610
    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_1

    if-lt v4, v3, :cond_3

    goto :goto_1

    :cond_3
    const/4 v5, 0x0

    .line 612
    invoke-virtual {v2, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v10

    add-int/lit8 v4, v4, 0x1

    .line 613
    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v4

    sub-long/2addr v4, v10

    const-wide/16 v12, 0x70

    cmp-long v6, v4, v12

    if-ltz v6, :cond_1

    const-wide/32 v12, 0x8000000

    cmp-long v6, v4, v12

    if-lez v6, :cond_4

    goto :goto_1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    .line 616
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 617
    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_1

    .line 618
    :cond_5
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v6, 0x4

    if-le v3, v6, :cond_6

    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_6
    const-string v2, ""

    .line 619
    :goto_2
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    const-string v3, "[anon"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_9

    const-string v3, "[heap]"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_3

    .line 622
    :cond_7
    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    goto :goto_1

    .line 623
    :cond_8
    const-string v3, "/system"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "/apex"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "/vendor"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "/product"

    .line 624
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "/system_ext"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "/data/dalvik-cache"

    .line 625
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "/data/misc"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "/dev/"

    .line 626
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v2, :cond_9

    goto/16 :goto_1

    :cond_9
    :goto_3
    move-object v6, p0

    move-wide v2, v10

    .line 628
    :try_start_3
    invoke-static/range {v1 .. v6}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->carveRegion(Ljava/io/RandomAccessFile;JJLcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)I

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    int-to-long v2, p0

    sub-long/2addr v8, v2

    :catchall_1
    :goto_4
    move-object p0, v6

    goto/16 :goto_0

    .line 635
    :catchall_2
    :cond_a
    :goto_5
    :try_start_4
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_3
    return-void
.end method

.method private static carveRegion(Ljava/io/RandomAccessFile;JJLcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)I
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    :goto_0
    cmp-long v8, v5, p3

    if-gez v8, :cond_6

    const/high16 v8, 0x100000

    int-to-long v8, v8

    const/16 v10, 0x100

    int-to-long v10, v10

    add-long/2addr v10, v8

    sub-long v12, p3, v5

    .line 647
    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v10, v10

    add-long v11, p1, v5

    .line 648
    invoke-static {v0, v11, v12, v10}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->memRead(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v10

    if-eqz v10, :cond_5

    .line 650
    array-length v13, v10

    add-int/2addr v7, v13

    const/4 v13, 0x0

    :goto_1
    add-int/lit8 v14, v13, 0x70

    .line 651
    array-length v15, v10

    if-gt v14, v15, :cond_5

    .line 652
    aget-byte v14, v10, v13

    const/16 v15, 0x64

    if-ne v14, v15, :cond_2

    add-int/lit8 v14, v13, 0x1

    aget-byte v14, v10, v14

    const/16 v15, 0x65

    if-ne v14, v15, :cond_2

    add-int/lit8 v14, v13, 0x2

    aget-byte v14, v10, v14

    const/16 v15, 0x78

    if-ne v14, v15, :cond_2

    add-int/lit8 v14, v13, 0x3

    aget-byte v14, v10, v14

    const/16 v15, 0xa

    if-ne v14, v15, :cond_2

    int-to-long v14, v13

    add-long/2addr v14, v11

    const-wide/16 v16, 0x20

    move-wide/from16 v18, v5

    add-long v4, v14, v16

    .line 654
    invoke-static {v0, v4, v5}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->readU32At(Ljava/io/RandomAccessFile;J)J

    move-result-wide v4

    const-wide/16 v16, 0x28

    add-long v2, v14, v16

    .line 655
    invoke-static {v0, v2, v3}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->readU32At(Ljava/io/RandomAccessFile;J)J

    move-result-wide v2

    const-wide/16 v16, 0x70

    cmp-long v6, v4, v16

    if-ltz v6, :cond_3

    const-wide/32 v16, 0x8000000

    cmp-long v6, v4, v16

    if-gtz v6, :cond_3

    const-wide/32 v16, 0x12345678

    cmp-long v2, v2, v16

    if-eqz v2, :cond_0

    goto :goto_2

    :cond_0
    long-to-int v2, v4

    .line 657
    invoke-static {v0, v14, v15, v2}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->memRead(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_2

    .line 659
    :cond_1
    iget v3, v1, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->mapsScanned:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v1, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->mapsScanned:I

    const-wide/16 v3, 0x0

    .line 660
    invoke-static {v2, v3, v4}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->saveDex([BJ)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 661
    iget v2, v1, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->mapsSaved:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->mapsSaved:I

    .line 662
    iget v2, v1, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->saved:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->saved:I

    goto :goto_3

    :cond_2
    move-wide/from16 v18, v5

    :cond_3
    :goto_2
    const-wide/16 v3, 0x0

    :cond_4
    :goto_3
    add-int/lit8 v13, v13, 0x1

    move-wide/from16 v5, v18

    goto :goto_1

    :cond_5
    move-wide/from16 v18, v5

    const-wide/16 v3, 0x0

    add-long v5, v18, v8

    goto/16 :goto_0

    :cond_6
    return v7
.end method

.method private static collectHostDexKeys(Ljava/io/File;)V
    .locals 17

    .line 282
    const-string v1, "SandboxDexDumper"

    sget-boolean v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sHostKeysDone:Z

    if-eqz v0, :cond_0

    goto/16 :goto_9

    :cond_0
    const/4 v0, 0x1

    .line 283
    sput-boolean v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sHostKeysDone:Z

    .line 285
    :try_start_0
    const-class v2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-eqz v2, :cond_b

    add-int/lit8 v5, v4, 0x1

    const/4 v6, 0x2

    if-ge v4, v6, :cond_b

    .line 289
    :try_start_1
    const-string v4, "pathList"

    invoke-static {v2, v4}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const/4 v6, 0x0

    if-eqz v4, :cond_1

    .line 290
    const-string v7, "dexElements"

    invoke-static {v4, v7}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/Object;

    goto :goto_1

    :cond_1
    move-object v4, v6

    :goto_1
    if-eqz v4, :cond_a

    .line 292
    array-length v7, v4

    move v8, v3

    :goto_2
    if-ge v8, v7, :cond_a

    aget-object v9, v4, v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 294
    :try_start_2
    const-string v10, "dexFile"

    invoke-static {v9, v10}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_3

    :catchall_0
    :cond_2
    :goto_3
    move-object/from16 v16, v4

    goto/16 :goto_8

    .line 296
    :cond_3
    const-string v10, "mCookie"

    invoke-static {v9, v10}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 298
    instance-of v10, v9, [J

    if-eqz v10, :cond_4

    check-cast v9, [J

    goto :goto_4

    .line 299
    :cond_4
    instance-of v10, v9, Ljava/lang/Number;

    if-eqz v10, :cond_5

    new-array v10, v0, [J

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    aput-wide v11, v10, v3

    move-object v9, v10

    goto :goto_4

    :cond_5
    move-object v9, v6

    :goto_4
    if-nez v9, :cond_6

    goto :goto_3

    .line 301
    :cond_6
    array-length v10, v9

    move v11, v3

    :goto_5
    if-ge v11, v10, :cond_2

    aget-wide v12, v9, v11

    const-wide/16 v14, 0x0

    cmp-long v14, v12, v14

    if-nez v14, :cond_8

    :cond_7
    :goto_6
    move-object/from16 v16, v4

    goto :goto_7

    .line 303
    :cond_8
    invoke-static {v12, v13}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readArtDex(J)[B

    move-result-object v12

    if-eqz v12, :cond_7

    .line 304
    array-length v13, v12

    const/16 v14, 0x70

    if-ge v13, v14, :cond_9

    goto :goto_6

    .line 305
    :cond_9
    new-instance v13, Ljava/util/zip/CRC32;

    invoke-direct {v13}, Ljava/util/zip/CRC32;-><init>()V

    .line 306
    invoke-virtual {v13, v12}, Ljava/util/zip/CRC32;->update([B)V

    .line 307
    sget-object v14, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sHostDexKeys:Ljava/util/Set;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    array-length v12, v12

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v15, "-"

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v16, v4

    :try_start_3
    invoke-virtual {v13}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v3

    invoke-virtual {v12, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v14, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_7
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v4, v16

    const/4 v3, 0x0

    goto :goto_5

    :catchall_1
    :goto_8
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v4, v16

    const/4 v3, 0x0

    goto/16 :goto_2

    .line 315
    :catchall_2
    :cond_a
    :try_start_4
    invoke-virtual {v2}, Ljava/lang/ClassLoader;->getParent()Ljava/lang/ClassLoader;

    move-result-object v2

    move v4, v5

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 317
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "host dex excluded="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sHostDexKeys:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    const-string/jumbo v0, "\u5bbf\u4e3b\u6392\u9664"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\u5df2\u767b\u8bb0\u5bbf\u4e3b dex "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u4e2a\uff08\u843d\u76d8\u65f6\u8df3\u8fc7\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, p0

    invoke-static {v3, v0, v2}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_9

    :catchall_3
    move-exception v0

    .line 320
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "collectHostDexKeys fail: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_9
    return-void
.end method

.method private static collectRoots(Ljava/lang/ClassLoader;)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ClassLoader;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/ClassLoader;",
            ">;"
        }
    .end annotation

    .line 217
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_0

    .line 218
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 220
    :cond_0
    :try_start_0
    sget-object p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sApp:Landroid/app/Application;

    if-eqz p0, :cond_1

    .line 222
    invoke-virtual {p0}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 223
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 228
    :catchall_0
    :cond_1
    :try_start_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    .line 229
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->getParent()Ljava/lang/ThreadGroup;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->getParent()Ljava/lang/ThreadGroup;

    move-result-object p0

    goto :goto_0

    :cond_2
    if-eqz p0, :cond_4

    .line 231
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->activeCount()I

    move-result v1

    if-lez v1, :cond_4

    add-int/lit8 v1, v1, 0x8

    .line 233
    new-array v1, v1, [Ljava/lang/Thread;

    .line 234
    invoke-virtual {p0, v1}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/Thread;)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v2, 0x0

    :goto_1
    if-ge v2, p0, :cond_4

    .line 237
    :try_start_2
    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 238
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :catchall_2
    :cond_4
    return-object v0
.end method

.method private static dumpAllLoadedDexes(Ljava/lang/ClassLoader;)Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;
    .locals 6

    .line 202
    new-instance v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;-><init>(Lcn/mhook/mhook/xposed/dump/SandboxDexDumper-IA;)V

    .line 203
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 204
    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->collectRoots(Ljava/lang/ClassLoader;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ClassLoader;

    const/4 v3, 0x0

    :goto_0
    if-eqz v2, :cond_0

    add-int/lit8 v4, v3, 0x1

    const/16 v5, 0x10

    if-ge v3, v5, :cond_0

    .line 207
    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 208
    iget v3, v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->loaders:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->loaders:I

    .line 209
    invoke-static {v2, v0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->enumerateLoader(Ljava/lang/ClassLoader;Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V

    .line 210
    invoke-virtual {v2}, Ljava/lang/ClassLoader;->getParent()Ljava/lang/ClassLoader;

    move-result-object v2

    move v3, v4

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static dumpCookie(JLcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V
    .locals 6

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 326
    :cond_0
    sget-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sSeenCookies:Ljava/util/Set;

    monitor-enter v0

    .line 327
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    .line 328
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 329
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readArtDex(J)[B

    move-result-object v1

    const/4 v2, 0x1

    if-nez v1, :cond_6

    .line 332
    sget-boolean v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sDiagLogged:Z

    if-nez v0, :cond_2

    .line 333
    sput-boolean v2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sDiagLogged:Z

    .line 335
    :try_start_1
    sget-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sOutDir:Ljava/io/File;

    const-string/jumbo v1, "\u8bfb\u5931\u8d25\u8bca\u65ad"

    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->describe(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1, v3}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 342
    :catchall_0
    :cond_2
    sget-object v3, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sFailCounts:Ljava/util/HashMap;

    monitor-enter v3

    .line 343
    :try_start_2
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    const/4 v1, 0x0

    if-nez v0, :cond_3

    move v0, v1

    goto :goto_0

    .line 344
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_0
    add-int/2addr v0, v2

    .line 345
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v4, 0xa

    if-lt v0, v4, :cond_4

    move v1, v2

    .line 347
    :cond_4
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-eqz v1, :cond_5

    .line 349
    sget-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sSeenCookies:Ljava/util/Set;

    monitor-enter v0

    .line 350
    :try_start_3
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 351
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 352
    monitor-enter v3

    .line 353
    :try_start_4
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 354
    monitor-exit v3

    goto :goto_1

    :catchall_1
    move-exception p0

    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0

    :catchall_2
    move-exception p0

    .line 351
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p0

    .line 356
    :cond_5
    :goto_1
    iget p0, p2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->readFail:I

    add-int/2addr p0, v2

    iput p0, p2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->readFail:I

    return-void

    :catchall_3
    move-exception p0

    .line 347
    :try_start_6
    monitor-exit v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    throw p0

    .line 359
    :cond_6
    monitor-enter v0

    .line 360
    :try_start_7
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 361
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 362
    sget-object v3, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sFailCounts:Ljava/util/HashMap;

    monitor-enter v3

    .line 363
    :try_start_8
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    monitor-exit v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 365
    iget v0, p2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->newCookies:I

    add-int/2addr v0, v2

    iput v0, p2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->newCookies:I

    .line 366
    invoke-static {v1, p0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->saveDex([BJ)Z

    move-result p0

    if-eqz p0, :cond_7

    iget p0, p2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->saved:I

    add-int/2addr p0, v2

    iput p0, p2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->saved:I

    :cond_7
    :goto_2
    return-void

    :catchall_4
    move-exception p0

    .line 364
    :try_start_9
    monitor-exit v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    throw p0

    :catchall_5
    move-exception p0

    .line 361
    :try_start_a
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    throw p0

    :catchall_6
    move-exception p0

    .line 328
    :try_start_b
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    throw p0
.end method

.method private static enumerateLoader(Ljava/lang/ClassLoader;Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V
    .locals 8

    .line 251
    :try_start_0
    const-string v0, "pathList"

    invoke-static {p0, v0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 253
    const-string v0, "dexElements"

    invoke-static {p0, v0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    if-eqz p0, :cond_3

    .line 255
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 257
    :try_start_1
    const-string v4, "dexFile"

    invoke-static {v3, v4}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_2

    .line 259
    :cond_0
    const-string v4, "mCookie"

    invoke-static {v3, v4}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 260
    instance-of v4, v3, [J

    if-eqz v4, :cond_1

    .line 261
    check-cast v3, [J

    .line 262
    array-length v4, v3

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_2

    aget-wide v6, v3, v5

    .line 263
    invoke-static {v6, v7, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->dumpCookie(JLcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 265
    :cond_1
    instance-of v4, v3, Ljava/lang/Number;

    if-eqz v4, :cond_2

    .line 266
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->dumpCookie(JLcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_2
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_1
    :cond_3
    return-void
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    .line 813
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    .line 816
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 817
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 818
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 820
    :catchall_0
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 6

    if-nez p0, :cond_0

    goto :goto_0

    .line 830
    :cond_0
    :try_start_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "[+%5dms] %s: %s%n"

    .line 831
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    filled-new-array {v2, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 830
    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->writeLog(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private static indexOfDexMagic([B)I
    .locals 4

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, v1, 0x8

    .line 571
    array-length v3, p0

    if-gt v2, v3, :cond_2

    .line 572
    aget-byte v2, p0, v1

    const/16 v3, 0x64

    if-ne v2, v3, :cond_1

    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p0, v2

    const/16 v3, 0x65

    if-ne v2, v3, :cond_1

    add-int/lit8 v2, v1, 0x2

    aget-byte v2, p0, v2

    const/16 v3, 0x78

    if-ne v2, v3, :cond_1

    add-int/lit8 v2, v1, 0x3

    aget-byte v2, p0, v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private static installLoadHooks(Ljava/io/File;Ljava/lang/ClassLoader;)V
    .locals 5

    .line 463
    const-string/jumbo v0, "\u52a0\u8f7d\u70b9hook"

    const-string v1, "SandboxDexDumper"

    sget-boolean v2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sHooksInstalled:Z

    if-eqz v2, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x1

    .line 464
    sput-boolean v2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sHooksInstalled:Z

    .line 466
    :try_start_0
    const-string v2, "dalvik.system.InMemoryDexClassLoader"

    const/4 v3, 0x0

    .line 467
    invoke-static {v2, v3, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    new-instance v4, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$2;

    invoke-direct {v4}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$2;-><init>()V

    .line 466
    invoke-static {v2, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 483
    const-string v2, "dalvik.system.DexClassLoader"

    .line 484
    invoke-static {v2, v3, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    new-instance v2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$3;

    invoke-direct {v2}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$3;-><init>()V

    .line 483
    invoke-static {p1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 496
    const-string p1, "installLoadHooks ok"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    const-string/jumbo p1, "\u5df2\u5b89\u88c5 InMemoryDexClassLoader / DexClassLoader hook"

    invoke-static {p0, v0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 499
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "installLoadHooks skip: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    const-string/jumbo p1, "\u4e0d\u53ef\u7528\uff08\u65e0 Xposed\uff09\uff0c\u6539\u7528\u5185\u5b58 carve \u515c\u5e95"

    invoke-static {p0, v0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static memRead(Ljava/io/RandomAccessFile;JI)[B
    .locals 0

    .line 732
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 733
    new-array p1, p3, [B

    .line 734
    invoke-virtual {p0, p1}, Ljava/io/RandomAccessFile;->readFully([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readFileBytes(Ljava/io/File;)[B
    .locals 4

    .line 558
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 559
    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 560
    new-array v1, v1, [B

    .line 562
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 563
    :cond_0
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 564
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_0
    move-exception p0

    .line 558
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readU32At(Ljava/io/RandomAccessFile;J)J
    .locals 5

    const/4 v0, 0x4

    .line 583
    invoke-static {p0, p1, p2, v0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->memRead(Ljava/io/RandomAccessFile;JI)[B

    move-result-object p0

    if-nez p0, :cond_0

    const-wide/16 p0, -0x1

    return-wide p0

    :cond_0
    const/4 p1, 0x0

    .line 585
    aget-byte p1, p0, p1

    int-to-long p1, p1

    const-wide/16 v0, 0xff

    and-long/2addr p1, v0

    const/4 v2, 0x1

    aget-byte v2, p0, v2

    int-to-long v2, v2

    and-long/2addr v2, v0

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    or-long/2addr p1, v2

    const/4 v2, 0x2

    aget-byte v2, p0, v2

    int-to-long v2, v2

    and-long/2addr v2, v0

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr p1, v2

    const/4 v2, 0x3

    aget-byte p0, p0, v2

    int-to-long v2, p0

    and-long/2addr v0, v2

    const/16 p0, 0x18

    shl-long/2addr v0, p0

    or-long p0, p1, v0

    return-wide p0
.end method

.method private static readU32LE([BI)J
    .locals 7

    if-eqz p0, :cond_1

    add-int/lit8 v0, p1, 0x4

    .line 578
    array-length v1, p0

    if-le v0, v1, :cond_0

    goto :goto_0

    .line 579
    :cond_0
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0

    :cond_1
    :goto_0
    const-wide/16 p0, -0x1

    return-wide p0
.end method

.method private static redumpFilled()I
    .locals 16

    .line 751
    sget-object v1, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sSkeletonCookies:Ljava/util/Set;

    monitor-enter v1

    .line 752
    :try_start_0
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    monitor-exit v1

    return v2

    .line 753
    :cond_0
    new-array v0, v2, [Ljava/lang/Long;

    invoke-interface {v1, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [Ljava/lang/Long;

    .line 754
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_b

    .line 755
    sget-object v1, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sOutDir:Ljava/io/File;

    if-nez v1, :cond_1

    return v2

    .line 758
    :cond_1
    array-length v4, v3

    move v5, v2

    move v6, v5

    :goto_0
    if-ge v5, v4, :cond_7

    aget-object v0, v3, v5

    .line 759
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    .line 761
    :try_start_1
    invoke-static {v7, v8}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readArtDex(J)[B

    move-result-object v9

    if-eqz v9, :cond_6

    .line 762
    array-length v10, v9

    const/16 v11, 0x70

    if-ge v10, v11, :cond_2

    goto/16 :goto_3

    .line 763
    :cond_2
    new-instance v10, Ljava/util/zip/CRC32;

    invoke-direct {v10}, Ljava/util/zip/CRC32;-><init>()V

    .line 764
    invoke-virtual {v10, v9}, Ljava/util/zip/CRC32;->update([B)V

    .line 765
    invoke-virtual {v10}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v10

    .line 767
    const-string v11, ""
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_a

    const/4 v12, 0x1

    .line 769
    :try_start_2
    invoke-static {v9}, Lcn/mhook/mhook/xposed/dump/DexInspector;->inspect([B)Lcn/mhook/mhook/xposed/dump/DexInspector$Result;

    move-result-object v13

    if-eqz v13, :cond_3

    .line 771
    iget-boolean v14, v13, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->isSkeleton:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 772
    :try_start_3
    iget-object v11, v13, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->summary:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_0
    :cond_3
    move v14, v12

    .line 777
    :catchall_1
    :goto_1
    :try_start_4
    sget-object v13, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sSkeletonSaved:Ljava/util/HashMap;

    monitor-enter v13
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_a

    .line 778
    :try_start_5
    invoke-virtual {v13, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 779
    monitor-exit v13
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    .line 780
    :try_start_6
    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    goto/16 :goto_3

    .line 781
    :cond_4
    new-instance v13, Ljava/io/File;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_a

    :try_start_7
    const-string/jumbo v2, "source-"

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v15, v9

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v15, "-"

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v15, "-filled.dex"

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v13, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 782
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 784
    :try_start_8
    invoke-virtual {v2, v9}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 786
    :try_start_9
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    const/4 v9, 0x0

    .line 789
    :try_start_a
    invoke-virtual {v13, v12, v9}, Ljava/io/File;->setReadable(ZZ)Z

    .line 790
    invoke-virtual {v13, v12, v9}, Ljava/io/File;->setWritable(ZZ)Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 793
    :catchall_2
    :try_start_b
    sget-object v2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sSkeletonSaved:Ljava/util/HashMap;

    monitor-enter v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    .line 794
    :try_start_c
    invoke-virtual {v2, v0, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 795
    monitor-exit v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    add-int/lit8 v6, v6, 0x1

    if-eqz v14, :cond_5

    .line 798
    :try_start_d
    const-string/jumbo v0, "\u8865\u7801\u56de\u6536"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v10, " \u5185\u5bb9\u6709\u53d8\u5316\u4f46\u4ecd\u7591\u4f3c\u7a7a\u58f3(\u7ee7\u7eed\u7b49\u5f85) "

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5

    .line 800
    :cond_5
    const-string/jumbo v2, "\u8865\u7801\u56de\u6536"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " \u65b9\u6cd5\u4f53\u5df2\u56de\u586b\u5b8c\u6574 \u2713 "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v2, v10}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V

    .line 801
    sget-object v2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sSkeletonCookies:Ljava/util/Set;

    monitor-enter v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    .line 802
    :try_start_e
    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 803
    monitor-exit v2

    goto :goto_5

    :catchall_3
    move-exception v0

    monitor-exit v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    :try_start_f
    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    :catchall_4
    move-exception v0

    .line 795
    :try_start_10
    monitor-exit v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    :try_start_11
    throw v0

    :catchall_5
    move-exception v0

    const/4 v9, 0x0

    .line 786
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 787
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    :catchall_6
    move-exception v0

    const/4 v9, 0x0

    goto :goto_4

    :catchall_7
    move-exception v0

    move v9, v2

    .line 779
    :goto_2
    :try_start_12
    monitor-exit v13
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    :try_start_13
    throw v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    :catchall_8
    move-exception v0

    goto :goto_4

    :catchall_9
    move-exception v0

    goto :goto_2

    :cond_6
    :goto_3
    move v9, v2

    goto :goto_5

    :catchall_a
    move-exception v0

    move v9, v2

    .line 806
    :goto_4
    const-string/jumbo v2, "\u8865\u7801\u56de\u6536"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "cookie@"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v7, v8}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u91cd\u8bfb\u5f02\u5e38: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V

    :goto_5
    add-int/lit8 v5, v5, 0x1

    move v2, v9

    goto/16 :goto_0

    :cond_7
    return v6

    :catchall_b
    move-exception v0

    .line 754
    :try_start_14
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_b

    throw v0
.end method

.method private static saveDex([BJ)Z
    .locals 10

    const-string v0, "inspect: "

    const-string v1, "dump: "

    const-string/jumbo v2, "source-"

    const/4 v3, 0x0

    if-eqz p0, :cond_a

    .line 371
    array-length v4, p0

    const/16 v5, 0x70

    if-ge v4, v5, :cond_0

    goto/16 :goto_2

    .line 372
    :cond_0
    aget-byte v4, p0, v3

    const/16 v5, 0x64

    if-ne v4, v5, :cond_a

    const/4 v4, 0x1

    aget-byte v5, p0, v4

    const/16 v6, 0x65

    if-ne v5, v6, :cond_a

    const/4 v5, 0x2

    aget-byte v5, p0, v5

    const/16 v6, 0x78

    if-ne v5, v6, :cond_a

    const/4 v5, 0x3

    aget-byte v5, p0, v5

    const/16 v6, 0xa

    if-eq v5, v6, :cond_1

    goto/16 :goto_2

    .line 373
    :cond_1
    new-instance v5, Ljava/util/zip/CRC32;

    invoke-direct {v5}, Ljava/util/zip/CRC32;-><init>()V

    .line 374
    invoke-virtual {v5, p0}, Ljava/util/zip/CRC32;->update([B)V

    .line 375
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    array-length v7, p0

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 377
    sget-object v7, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sHostDexKeys:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 378
    sget-object v7, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sDumped:Ljava/util/Set;

    monitor-enter v7

    .line 379
    :try_start_0
    invoke-interface {v7, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 380
    monitor-exit v7

    return v3

    :catchall_0
    move-exception p0

    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 383
    :cond_2
    sget-object v7, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sDumped:Ljava/util/Set;

    monitor-enter v7

    .line 384
    :try_start_1
    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    monitor-exit v7

    return v3

    .line 385
    :cond_3
    invoke-interface {v7, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 386
    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    .line 387
    sget-object v6, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sOutDir:Ljava/io/File;

    if-nez v6, :cond_4

    return v3

    .line 390
    :cond_4
    :try_start_2
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_5

    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 391
    :cond_5
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v2, p0

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, "-"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v5}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, ".dex"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v7, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 392
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    .line 394
    :try_start_3
    invoke-virtual {v2, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 396
    :try_start_4
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    .line 399
    :try_start_5
    invoke-virtual {v7, v4, v3}, Ljava/io/File;->setReadable(ZZ)Z

    .line 400
    invoke-virtual {v7, v4, v3}, Ljava/io/File;->setWritable(ZZ)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 403
    :catchall_1
    :try_start_6
    const-string v2, "SandboxDexDumper"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, " size="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v8, p0

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    .line 408
    :try_start_7
    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/DexInspector;->inspect([B)Lcn/mhook/mhook/xposed/dump/DexInspector$Result;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 410
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v2, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->summary:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 411
    const-string v8, "SandboxDexDumper"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v2, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->summary:Ljava/lang/String;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    iget-boolean v0, v2, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->isSkeleton:Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_0

    :catchall_2
    :cond_6
    move v0, v3

    .line 416
    :goto_0
    :try_start_8
    const-string/jumbo v2, "\u4ea7\u51fadex"

    invoke-static {v6, v2, v1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v0, :cond_9

    .line 421
    sget-boolean v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sImmediatePass:Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    if-nez v0, :cond_9

    .line 423
    :try_start_9
    sget-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sStartCl:Ljava/lang/ClassLoader;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sApp:Landroid/app/Application;

    invoke-static {p0, v0, v6, v1, v2}, Lcn/mhook/mhook/xposed/dump/ActiveClassLoader;->dumpAndTrigger([BLjava/lang/ClassLoader;Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)I

    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-eqz p0, :cond_8

    .line 425
    sget-object p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sSkeletonSaved:Ljava/util/HashMap;

    monitor-enter p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 426
    :try_start_a
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 427
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v5}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    :cond_7
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 430
    :try_start_b
    sget-object p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sSkeletonCookies:Ljava/util/Set;

    monitor-enter p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 431
    :try_start_c
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 432
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 433
    :try_start_d
    const-string/jumbo p0, "\u4e3b\u52a8\u52a0\u8f7d"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5df2\u89e6\u53d1\u8865\u7801(\u5b9a\u65f6\u8f6e\u6b21\u5c06\u5c1d\u8bd5\u8865\u7801\u56de\u6536)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_1

    :catchall_3
    move-exception p1

    .line 432
    :try_start_e
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    :try_start_f
    throw p1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    :catchall_4
    move-exception p1

    .line 429
    :try_start_10
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    :try_start_11
    throw p1

    .line 435
    :cond_8
    const-string/jumbo p0, "\u4e3b\u52a8\u52a0\u8f7d"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5df2\u89e6\u53d1\u8865\u7801(cookie\u65e0\u6548,\u65e0\u6cd5\u56de\u6536)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    goto :goto_1

    :catchall_5
    move-exception p0

    .line 438
    :try_start_12
    const-string/jumbo p1, "\u4e3b\u52a8\u52a0\u8f7d"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u89e6\u53d1\u5f02\u5e38: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p1, p0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_9
    :goto_1
    return v4

    :catchall_6
    move-exception p0

    .line 396
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 397
    throw p0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_7

    :catchall_7
    return v3

    :catchall_8
    move-exception p0

    .line 386
    :try_start_13
    monitor-exit v7
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    throw p0

    :cond_a
    :goto_2
    return v3
.end method

.method private static scanMapsForDex(Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;)V
    .locals 23

    move-object/from16 v0, p0

    .line 675
    const-string v1, "r"

    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "/proc/self/mem"

    invoke-direct {v2, v3, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 680
    :try_start_1
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    const-string v5, "/proc/self/maps"

    invoke-direct {v4, v5}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const v5, 0x8000

    invoke-direct {v3, v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 683
    :catchall_0
    :cond_0
    :goto_0
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v4, :cond_a

    const/16 v5, 0x20

    .line 685
    :try_start_2
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gtz v5, :cond_1

    goto :goto_0

    :cond_1
    const/16 v6, 0x2d

    .line 687
    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-lez v6, :cond_0

    if-lt v6, v5, :cond_2

    goto :goto_0

    :cond_2
    const/4 v7, 0x0

    .line 689
    invoke-virtual {v4, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x10

    invoke-static {v8, v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v10

    add-int/lit8 v6, v6, 0x1

    .line 690
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v12

    sub-long/2addr v12, v10

    const-wide/16 v14, 0x70

    cmp-long v6, v12, v14

    if-ltz v6, :cond_0

    const-wide/32 v16, 0x8000000

    cmp-long v6, v12, v16

    if-lez v6, :cond_3

    goto :goto_0

    :cond_3
    add-int/lit8 v5, v5, 0x1

    .line 693
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 694
    invoke-virtual {v4, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_0

    .line 696
    :cond_4
    const-string v5, "/system"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "/apex"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "/vendor"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "/product"

    .line 697
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "/system_ext"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "/data/dalvik-cache"

    .line 698
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "[v"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v4, 0x8

    .line 701
    invoke-static {v2, v10, v11, v4}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->memRead(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v5

    if-eqz v5, :cond_0

    .line 702
    aget-byte v6, v5, v7

    const/16 v8, 0x64

    if-ne v6, v8, :cond_0

    const/4 v6, 0x1

    aget-byte v8, v5, v6

    move/from16 v18, v4

    const/16 v4, 0x65

    if-ne v8, v4, :cond_0

    const/4 v4, 0x2

    aget-byte v8, v5, v4

    move/from16 v19, v4

    const/16 v4, 0x78

    if-ne v8, v4, :cond_0

    const/4 v4, 0x3

    aget-byte v5, v5, v4

    const/16 v8, 0xa

    if-eq v5, v8, :cond_6

    goto/16 :goto_0

    :cond_6
    const-wide/16 v20, 0x20

    move v8, v4

    add-long v4, v10, v20

    move/from16 v20, v6

    const/4 v6, 0x4

    .line 706
    invoke-static {v2, v4, v5, v6}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->memRead(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v4

    if-nez v4, :cond_7

    goto/16 :goto_0

    .line 708
    :cond_7
    aget-byte v5, v4, v8

    int-to-long v5, v5

    const-wide/16 v21, 0xff

    and-long v5, v5, v21

    const/16 v8, 0x18

    shl-long/2addr v5, v8

    aget-byte v8, v4, v19

    move/from16 v19, v7

    int-to-long v7, v8

    and-long v7, v7, v21

    shl-long/2addr v7, v9

    or-long/2addr v5, v7

    aget-byte v7, v4, v20

    int-to-long v7, v7

    and-long v7, v7, v21

    shl-long v7, v7, v18

    or-long/2addr v5, v7

    aget-byte v4, v4, v19

    int-to-long v7, v4

    and-long v7, v7, v21

    or-long v4, v5, v7

    cmp-long v6, v4, v14

    if-ltz v6, :cond_0

    cmp-long v6, v4, v12

    if-gtz v6, :cond_0

    cmp-long v6, v4, v16

    if-lez v6, :cond_8

    goto/16 :goto_0

    :cond_8
    long-to-int v4, v4

    .line 711
    invoke-static {v2, v10, v11, v4}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->memRead(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v4

    if-nez v4, :cond_9

    goto/16 :goto_0

    .line 713
    :cond_9
    iget v5, v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->mapsScanned:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->mapsScanned:I

    const-wide/16 v5, 0x0

    .line 714
    invoke-static {v4, v5, v6}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->saveDex([BJ)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 715
    iget v4, v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->mapsSaved:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->mapsSaved:I

    .line 716
    iget v4, v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->saved:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->saved:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_0

    .line 724
    :catchall_1
    :cond_a
    :try_start_3
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    return-void
.end method

.method public static start(Ljava/io/File;Ljava/lang/ClassLoader;)V
    .locals 1

    const/4 v0, 0x0

    .line 49
    invoke-static {p0, p1, v0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->start(Ljava/io/File;Ljava/lang/ClassLoader;Landroid/app/Application;)V

    return-void
.end method

.method public static start(Ljava/io/File;Ljava/lang/ClassLoader;Landroid/app/Application;)V
    .locals 9

    const-string v0, "immediate dump "

    .line 53
    sput-object p2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sApp:Landroid/app/Application;

    if-eqz p1, :cond_0

    goto :goto_0

    .line 55
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    .line 56
    :goto_0
    sput-object p0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sOutDir:Ljava/io/File;

    .line 59
    sput-object p1, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sStartCl:Ljava/lang/ClassLoader;

    .line 60
    sget-boolean v1, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sStarted:Z

    xor-int/lit8 v2, v1, 0x1

    const/4 v3, 0x1

    .line 61
    sput-boolean v3, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sStarted:Z

    .line 62
    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "start: first="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " outDir="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " app="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v2, "SandboxDexDumper"

    invoke-static {v2, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    :catchall_0
    :cond_1
    :try_start_1
    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 70
    const-string v4, "[+%5dms] \u5165\u53e3: \u6c99\u7bb1\u5206\u6790\u88c5\u8f7d pkg/out=%s cl=%s%n"

    .line 71
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v5, v6, p1}, [Ljava/lang/Object;

    move-result-object v5

    .line 70
    invoke-static {p2, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->writeLog(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 74
    :catchall_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v4, "SandboxDexDumper.start out="

    invoke-direct {p2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v4, " cl="

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    :try_start_2
    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->collectHostDexKeys(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    const/4 p2, 0x0

    .line 84
    :try_start_3
    sput-boolean v3, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sImmediatePass:Z

    .line 85
    invoke-static {p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->dumpAllLoadedDexes(Ljava/lang/ClassLoader;)Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;

    move-result-object p1

    .line 86
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->summary()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    const-string/jumbo v0, "\u7acb\u5373\u679a\u4e3e"

    invoke-virtual {p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$EnumStats;->summary()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->hookHitLog(Ljava/io/File;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 90
    :catchall_3
    sput-boolean p2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->sImmediatePass:Z

    if-eqz v1, :cond_2

    return-void

    .line 93
    :cond_2
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$1;

    invoke-direct {p2, p0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$1;-><init>(Ljava/io/File;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 170
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static writeLog(Ljava/io/File;Ljava/lang/String;)V
    .locals 2

    .line 838
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 839
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "dump_log.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 840
    new-instance p0, Ljava/io/FileOutputStream;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 842
    :try_start_1
    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 844
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 845
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p0

    .line 847
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "writeLog fail: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SandboxDexDumper"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
