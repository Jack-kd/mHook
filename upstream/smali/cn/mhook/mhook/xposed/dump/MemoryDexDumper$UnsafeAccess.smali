.class final Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;
.super Ljava/lang/Object;
.source "MemoryDexDumper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "UnsafeAccess"
.end annotation


# static fields
.field private static byteArrayBaseOffset:J

.field private static copyMemory:Ljava/lang/reflect/Method;

.field private static getInt:Ljava/lang/reflect/Method;

.field private static getLong:Ljava/lang/reflect/Method;

.field private static volatile sMapsAt:J

.field private static sMemDiag:Z

.field private static volatile sReadable:[[J

.field private static unsafe:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 671
    const-string v0, "MemoryDexDumper MemAccess Unsafe OK getLong="

    const/4 v1, 0x0

    :try_start_0
    const-string/jumbo v2, "sun.misc.Unsafe"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 672
    const-string/jumbo v3, "theUnsafe"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x1

    .line 673
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 674
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sput-object v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->unsafe:Ljava/lang/Object;

    .line 675
    const-string v3, "getLong"

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->getLong:Ljava/lang/reflect/Method;

    .line 676
    const-string v3, "getInt"

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v7

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->getInt:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 678
    :try_start_1
    const-string v3, "copyMemory"

    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Ljava/lang/Object;

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v4

    const-class v6, Ljava/lang/Object;

    const/4 v8, 0x2

    aput-object v6, v5, v8

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x3

    aput-object v6, v5, v8

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x4

    aput-object v6, v5, v8

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->copyMemory:Ljava/lang/reflect/Method;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 680
    :catchall_0
    :try_start_2
    sput-object v1, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->copyMemory:Ljava/lang/reflect/Method;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 683
    :goto_0
    :try_start_3
    const-string v3, "ARRAY_BYTE_BASE_OFFSET"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    int-to-long v2, v2

    sput-wide v2, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->byteArrayBaseOffset:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 686
    :catchall_1
    :try_start_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->getLong:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    move v0, v4

    goto :goto_1

    :cond_0
    move v0, v7

    :goto_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " copyMemory="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->copyMemory:Ljava/lang/reflect/Method;

    if-eqz v2, :cond_1

    goto :goto_2

    :cond_1
    move v4, v7

    :goto_2
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    .line 689
    sput-object v1, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->unsafe:Ljava/lang/Object;

    .line 690
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MemoryDexDumper MemAccess Unsafe failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 662
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fix(J)J
    .locals 2

    const-wide v0, 0xffffffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method

.method static hexDump(JI)Ljava/lang/String;
    .locals 5

    .line 844
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_0

    .line 847
    :try_start_0
    const-string v2, "%08x "

    mul-int/lit8 v3, v1, 0x8

    int-to-long v3, v3

    add-long/2addr v3, p0

    invoke-static {v3, v4}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readPtr(J)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 850
    const-string p1, "err:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 852
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isReadable(JI)Z
    .locals 9

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x0

    if-lez v0, :cond_5

    if-gez p2, :cond_0

    goto :goto_1

    .line 734
    :cond_0
    sget-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->sReadable:[[J

    if-eqz v0, :cond_1

    .line 735
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->sMapsAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-lez v2, :cond_2

    .line 736
    :cond_1
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->loadMaps()V

    .line 737
    sget-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->sReadable:[[J

    :cond_2
    if-nez v0, :cond_3

    return v1

    :cond_3
    int-to-long v2, p2

    add-long/2addr v2, p0

    .line 741
    array-length p2, v0

    move v4, v1

    :goto_0
    if-ge v4, p2, :cond_5

    aget-object v5, v0, v4

    .line 742
    aget-wide v6, v5, v1

    cmp-long v6, p0, v6

    if-ltz v6, :cond_4

    const/4 v6, 0x1

    aget-wide v7, v5, v6

    cmp-long v5, v2, v7

    if-gtz v5, :cond_4

    return v6

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    :goto_1
    return v1
.end method

.method private static loadMaps()V
    .locals 9

    .line 701
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 704
    :try_start_0
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    const-string v5, "/proc/self/maps"

    invoke-direct {v4, v5}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const v5, 0x8000

    invoke-direct {v3, v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 706
    :catchall_0
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    const/16 v4, 0x20

    .line 707
    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gtz v4, :cond_1

    goto :goto_0

    .line 709
    :cond_1
    invoke-virtual {v2, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x2d

    .line 710
    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-gtz v6, :cond_2

    goto :goto_0

    .line 712
    :cond_2
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v8, v4, 0x1

    if-le v7, v8, :cond_3

    add-int/lit8 v4, v4, 0x5

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v2, v8, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    const-string v2, ""

    .line 713
    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v4, 0x72

    if-eq v2, v4, :cond_4

    goto :goto_0

    .line 715
    :cond_4
    :try_start_2
    invoke-virtual {v5, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x10

    invoke-static {v2, v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v7

    add-int/lit8 v6, v6, 0x1

    .line 716
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v4

    const/4 v2, 0x2

    .line 717
    new-array v2, v2, [J

    aput-wide v7, v2, v1

    const/4 v6, 0x1

    aput-wide v4, v2, v6

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 724
    :cond_5
    :try_start_3
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    goto :goto_2

    :catchall_1
    move-object v2, v3

    :catchall_2
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 728
    :catchall_3
    :cond_6
    :goto_2
    new-array v1, v1, [[J

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[J

    sput-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->sReadable:[[J

    .line 729
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->sMapsAt:J

    return-void
.end method

.method private static mapEnd(J)J
    .locals 9

    .line 754
    sget-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->sReadable:[[J

    if-eqz v0, :cond_0

    .line 755
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->sMapsAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x1388

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    .line 756
    :cond_0
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->loadMaps()V

    .line 757
    sget-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->sReadable:[[J

    :cond_1
    const-wide/16 v1, 0x0

    if-nez v0, :cond_2

    return-wide v1

    .line 760
    :cond_2
    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_4

    aget-object v6, v0, v5

    .line 761
    aget-wide v7, v6, v4

    cmp-long v7, p0, v7

    if-ltz v7, :cond_3

    const/4 v7, 0x1

    aget-wide v7, v6, v7

    cmp-long v6, p0, v7

    if-gez v6, :cond_3

    return-wide v7

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    return-wide v1
.end method

.method private static putLongLE([BIJ)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    add-int v1, p1, v0

    mul-int/lit8 v2, v0, 0x8

    ushr-long v2, p2, v2

    long-to-int v2, v2

    int-to-byte v2, v2

    .line 823
    aput-byte v2, p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static readArtDex(J)[B
    .locals 12

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x80

    if-ge v0, v1, :cond_7

    int-to-long v1, v0

    add-long/2addr v1, p0

    .line 893
    :try_start_0
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readPtr(J)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_6

    const-wide/16 v5, 0x3

    and-long/2addr v5, v1

    cmp-long v5, v5, v3

    if-eqz v5, :cond_0

    goto :goto_1

    .line 895
    :cond_0
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readInt(J)I

    move-result v5

    const v6, 0xa786564

    if-eq v5, v6, :cond_1

    goto :goto_1

    :cond_1
    const-wide/16 v5, 0x20

    add-long/2addr v5, v1

    .line 896
    invoke-static {v5, v6}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readInt(J)I

    move-result v5

    int-to-long v5, v5

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    const-wide/16 v7, 0x70

    cmp-long v9, v5, v7

    const-wide/32 v10, 0x10000000

    if-ltz v9, :cond_2

    cmp-long v9, v5, v10

    if-lez v9, :cond_4

    .line 898
    :cond_2
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->mapEnd(J)J

    move-result-wide v5

    cmp-long v9, v5, v1

    if-lez v9, :cond_3

    sub-long/2addr v5, v1

    .line 899
    invoke-static {v5, v6, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    :cond_3
    move-wide v5, v3

    :cond_4
    cmp-long v3, v5, v7

    if-gez v3, :cond_5

    goto :goto_1

    :cond_5
    long-to-int p0, v5

    .line 902
    invoke-static {v1, v2, p0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readMem(JI)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_6
    :goto_1
    add-int/lit8 v0, v0, 0x8

    goto :goto_0

    :catchall_0
    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method static readDexFile(J)[B
    .locals 9

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x200

    if-ge v0, v1, :cond_3

    int-to-long v1, v0

    add-long/2addr v1, p0

    .line 858
    :try_start_0
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readPtr(J)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_2

    const-wide/16 v5, 0x3

    and-long v7, v1, v5

    cmp-long v7, v7, v3

    if-eqz v7, :cond_0

    goto :goto_1

    .line 860
    :cond_0
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->tryReadDex(J)[B

    move-result-object v7

    if-eqz v7, :cond_1

    return-object v7

    .line 862
    :cond_1
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readPtr(J)J

    move-result-wide v1

    cmp-long v7, v1, v3

    if-eqz v7, :cond_2

    and-long/2addr v5, v1

    cmp-long v3, v5, v3

    if-nez v3, :cond_2

    .line 864
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->tryReadDex(J)[B

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    return-object v1

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x8

    goto :goto_0

    :catchall_0
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readInt(J)I
    .locals 2

    const/4 v0, 0x4

    .line 838
    invoke-static {p0, p1, v0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readMem(JI)[B

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    :cond_0
    const/4 v0, 0x3

    .line 840
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/4 v1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method private static readMem(JI)[B
    .locals 11

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x0

    if-lez v0, :cond_6

    if-gtz p2, :cond_0

    goto/16 :goto_3

    .line 767
    :cond_0
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->fix(J)J

    move-result-wide p0

    .line 769
    invoke-static {p0, p1, p2}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->isReadable(JI)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    sget-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->unsafe:Ljava/lang/Object;

    if-eqz v0, :cond_3

    sget-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->getLong:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_3

    .line 771
    :try_start_0
    new-array v0, p2, [B

    move-wide v5, p0

    move v4, v2

    :goto_0
    add-int/lit8 v7, v4, 0x8

    if-gt v7, p2, :cond_1

    .line 775
    sget-object v8, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->getLong:Ljava/lang/reflect/Method;

    sget-object v9, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->unsafe:Ljava/lang/Object;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    .line 776
    invoke-static {v0, v4, v8, v9}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->putLongLE([BIJ)V

    const-wide/16 v8, 0x8

    add-long/2addr v5, v8

    move v4, v7

    goto :goto_0

    :cond_1
    if-ge v4, p2, :cond_2

    .line 780
    sget-object v7, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->getLong:Ljava/lang/reflect/Method;

    sget-object v8, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->unsafe:Ljava/lang/Object;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v7, v8, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    move v7, v2

    :goto_1
    sub-int v8, p2, v4

    if-ge v7, v8, :cond_2

    add-int v8, v4, v7

    mul-int/lit8 v9, v7, 0x8

    ushr-long v9, v5, v9

    long-to-int v9, v9

    int-to-byte v9, v9

    .line 782
    aput-byte v9, v0, v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    return-object v0

    :catchall_0
    move-exception v0

    .line 787
    sput-object v1, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->unsafe:Ljava/lang/Object;

    .line 788
    sget-boolean v4, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->sMemDiag:Z

    if-nez v4, :cond_3

    .line 789
    sput-boolean v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->sMemDiag:Z

    .line 790
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "MemoryDexDumper getLong invoke failed: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 795
    :cond_3
    :try_start_1
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v4, "/proc/self/mem"

    const-string v5, "r"

    invoke-direct {v0, v4, v5}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 797
    :try_start_2
    new-array v4, p2, [B

    :goto_2
    if-ge v2, p2, :cond_5

    int-to-long v5, v2

    add-long/2addr v5, p0

    .line 801
    invoke-static {v5, v6}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->mapEnd(J)J

    move-result-wide v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    cmp-long v9, v7, v5

    if-gtz v9, :cond_4

    .line 810
    :try_start_3
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    return-object v1

    :cond_4
    sub-int v9, p2, v2

    int-to-long v9, v9

    sub-long/2addr v7, v5

    .line 803
    :try_start_4
    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v7, v7

    .line 804
    invoke-virtual {v0, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 805
    invoke-virtual {v0, v4, v2, v7}, Ljava/io/RandomAccessFile;->readFully([BII)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    add-int/2addr v2, v7

    goto :goto_2

    .line 810
    :cond_5
    :try_start_5
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-object v4

    :catchall_1
    move-exception p0

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 811
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p0

    .line 813
    sget-boolean p1, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->sMemDiag:Z

    if-nez p1, :cond_6

    .line 814
    sput-boolean v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->sMemDiag:Z

    .line 815
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "MemoryDexDumper /proc/self/mem failed: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    :cond_6
    :goto_3
    return-object v1
.end method

.method private static readPtr(J)J
    .locals 7

    const/16 v0, 0x8

    .line 828
    invoke-static {p0, p1, v0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readMem(JI)[B

    move-result-object p0

    const-wide/16 v1, 0x0

    if-nez p0, :cond_0

    return-wide v1

    :cond_0
    const/4 p1, 0x7

    :goto_0
    if-ltz p1, :cond_1

    shl-long/2addr v1, v0

    .line 832
    aget-byte v3, p0, p1

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    or-long/2addr v1, v3

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    .line 834
    :cond_1
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->fix(J)J

    move-result-wide p0

    return-wide p0
.end method

.method private static tryReadDex(J)[B
    .locals 8

    const/4 v0, 0x0

    .line 875
    :try_start_0
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readInt(J)I

    move-result v1

    const v2, 0xa786564

    if-eq v1, v2, :cond_0

    return-object v0

    :cond_0
    const-wide/16 v1, 0x20

    add-long/2addr v1, p0

    .line 876
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readInt(J)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    const-wide/16 v3, 0x70

    cmp-long v5, v1, v3

    const-wide/32 v6, 0x10000000

    if-ltz v5, :cond_1

    cmp-long v5, v1, v6

    if-lez v5, :cond_3

    .line 878
    :cond_1
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->mapEnd(J)J

    move-result-wide v1

    cmp-long v5, v1, p0

    if-lez v5, :cond_2

    sub-long/2addr v1, p0

    .line 879
    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    goto :goto_0

    :cond_2
    const-wide/16 v1, 0x0

    :cond_3
    :goto_0
    cmp-long v3, v1, v3

    if-gez v3, :cond_4

    return-object v0

    :cond_4
    long-to-int v1, v1

    .line 882
    invoke-static {p0, p1, v1}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readMem(JI)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method
