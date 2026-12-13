.class final Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;
.super Ljava/lang/Object;
.source "SandboxDexDumper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;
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

.field private static volatile sReadable:[[J

.field private static unsafe:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/4 v0, 0x0

    .line 861
    :try_start_0
    const-string/jumbo v1, "sun.misc.Unsafe"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 862
    const-string/jumbo v2, "theUnsafe"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    .line 863
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 864
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sput-object v2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->unsafe:Ljava/lang/Object;

    .line 865
    const-string v2, "getLong"

    new-array v4, v3, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->getLong:Ljava/lang/reflect/Method;

    .line 866
    const-string v2, "getInt"

    new-array v4, v3, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->getInt:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 868
    :try_start_1
    const-string v2, "copyMemory"

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Object;

    aput-object v5, v4, v6

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v3

    const-class v3, Ljava/lang/Object;

    const/4 v5, 0x2

    aput-object v3, v4, v5

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x3

    aput-object v3, v4, v5

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x4

    aput-object v3, v4, v5

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->copyMemory:Ljava/lang/reflect/Method;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 870
    :catchall_0
    :try_start_2
    sput-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->copyMemory:Ljava/lang/reflect/Method;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 873
    :goto_0
    :try_start_3
    const-string v2, "ARRAY_BYTE_BASE_OFFSET"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    int-to-long v0, v0

    sput-wide v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->byteArrayBaseOffset:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    .line 877
    :catchall_1
    sput-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->unsafe:Ljava/lang/Object;

    :catchall_2
    :goto_1
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 852
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static describe(J)Ljava/lang/String;
    .locals 13

    .line 934
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cookie=0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 935
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->fix(J)J

    move-result-wide v1

    .line 936
    invoke-static {p0, p1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " fixed=0x"

    .line 937
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " mapped="

    .line 938
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0x8

    invoke-static {v1, v2, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->isReadable(JI)Z

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 p0, 0x0

    move v3, p0

    :goto_0
    const/16 v4, 0x40

    const-wide/16 v5, 0x0

    if-ge v3, v4, :cond_1

    int-to-long v7, v3

    add-long/2addr v7, v1

    .line 940
    invoke-static {v7, v8}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readPtr(J)J

    move-result-wide v7

    cmp-long v4, v7, v5

    .line 941
    const-string v5, " o"

    if-nez v4, :cond_0

    .line 942
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "=0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 945
    :cond_0
    invoke-static {v7, v8}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->fix(J)J

    move-result-wide v9

    .line 946
    invoke-static {v9, v10}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readInt(J)I

    move-result v4

    .line 947
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "=0x"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v7, v8}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/m"

    .line 948
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/r"

    .line 949
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v9, v10, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->isReadable(JI)Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v3, v3, 0x8

    goto :goto_0

    :cond_1
    :goto_2
    const/16 p1, 0x80

    if-ge p0, p1, :cond_a

    int-to-long v3, p0

    add-long/2addr v3, v1

    .line 952
    invoke-static {v3, v4}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readPtr(J)J

    move-result-wide v3

    cmp-long p1, v3, v5

    if-eqz p1, :cond_9

    const-wide/16 v7, 0x3

    and-long/2addr v7, v3

    cmp-long p1, v7, v5

    if-eqz p1, :cond_2

    goto/16 :goto_7

    .line 954
    :cond_2
    invoke-static {v3, v4}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readInt(J)I

    move-result p1

    const v7, 0xa786564

    if-eq p1, v7, :cond_3

    goto/16 :goto_7

    :cond_3
    const-wide/16 v1, 0x20

    add-long/2addr v1, v3

    .line 955
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readInt(J)I

    move-result p1

    int-to-long v1, p1

    const-wide v7, 0xffffffffL

    and-long/2addr v1, v7

    .line 956
    invoke-static {v3, v4}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->mapEnd(J)J

    move-result-wide v7

    const-wide/16 v9, 0x70

    cmp-long p1, v1, v9

    const-wide/32 v11, 0x10000000

    if-ltz p1, :cond_5

    cmp-long p1, v1, v11

    if-lez p1, :cond_4

    goto :goto_3

    :cond_4
    move-wide v5, v1

    goto :goto_4

    :cond_5
    :goto_3
    cmp-long p1, v7, v3

    if-lez p1, :cond_6

    sub-long v5, v7, v3

    .line 957
    invoke-static {v5, v6, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    :cond_6
    :goto_4
    cmp-long p1, v5, v9

    if-ltz p1, :cond_7

    long-to-int p1, v5

    .line 958
    invoke-static {v3, v4, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readMem(JI)[B

    move-result-object p1

    goto :goto_5

    :cond_7
    const/4 p1, 0x0

    .line 959
    :goto_5
    const-string v9, " [HIT off="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v9, " p=0x"

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v3, v4}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " fs="

    .line 960
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " mapEnd=0x"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v7, v8}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " use="

    .line 961
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " read="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez p1, :cond_8

    const-string p1, "null"

    goto :goto_6

    :cond_8
    array-length p1, p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    :goto_6
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "]"

    .line 962
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    :cond_9
    :goto_7
    add-int/lit8 p0, p0, 0x8

    goto/16 :goto_2

    .line 965
    :cond_a
    :goto_8
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static fix(J)J
    .locals 2

    const-wide v0, 0xffffffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method

.method private static isReadable(JI)Z
    .locals 9

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x0

    if-lez v0, :cond_5

    if-gez p2, :cond_0

    goto :goto_1

    .line 919
    :cond_0
    sget-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->sReadable:[[J

    if-eqz v0, :cond_1

    .line 920
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->sMapsAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-lez v2, :cond_2

    .line 921
    :cond_1
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->loadMaps()V

    .line 922
    sget-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->sReadable:[[J

    :cond_2
    if-nez v0, :cond_3

    return v1

    :cond_3
    int-to-long v2, p2

    add-long/2addr v2, p0

    .line 926
    array-length p2, v0

    move v4, v1

    :goto_0
    if-ge v4, p2, :cond_5

    aget-object v5, v0, v4

    .line 927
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

    .line 886
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 889
    :try_start_0
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    const-string v5, "/proc/self/maps"

    invoke-direct {v4, v5}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const v5, 0x8000

    invoke-direct {v3, v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 891
    :catchall_0
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    const/16 v4, 0x20

    .line 892
    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gtz v4, :cond_1

    goto :goto_0

    .line 894
    :cond_1
    invoke-virtual {v2, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x2d

    .line 895
    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-gtz v6, :cond_2

    goto :goto_0

    .line 897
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

    .line 898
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

    .line 900
    :cond_4
    :try_start_2
    invoke-virtual {v5, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x10

    invoke-static {v2, v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v7

    add-int/lit8 v6, v6, 0x1

    .line 901
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v4

    const/4 v2, 0x2

    .line 902
    new-array v2, v2, [J

    aput-wide v7, v2, v1

    const/4 v6, 0x1

    aput-wide v4, v2, v6

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 909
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

    .line 913
    :catchall_3
    :cond_6
    :goto_2
    new-array v1, v1, [[J

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[J

    sput-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->sReadable:[[J

    .line 914
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->sMapsAt:J

    return-void
.end method

.method private static mapEnd(J)J
    .locals 9

    .line 1022
    sget-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->sReadable:[[J

    if-eqz v0, :cond_0

    .line 1023
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->sMapsAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x1388

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    .line 1024
    :cond_0
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->loadMaps()V

    .line 1025
    sget-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->sReadable:[[J

    :cond_1
    const-wide/16 v1, 0x0

    if-nez v0, :cond_2

    return-wide v1

    .line 1028
    :cond_2
    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_4

    aget-object v6, v0, v5

    .line 1029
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

    .line 1036
    aput-byte v2, p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static readArtDex(J)[B
    .locals 14

    .line 1073
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->fix(J)J

    move-result-wide p0

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x80

    if-ge v0, v1, :cond_7

    int-to-long v1, v0

    add-long/2addr v1, p0

    .line 1075
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readPtr(J)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_6

    const-wide/16 v5, 0x3

    and-long/2addr v5, v1

    cmp-long v5, v5, v3

    if-eqz v5, :cond_0

    goto :goto_3

    .line 1077
    :cond_0
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readInt(J)I

    move-result v5

    const v6, 0xa786564

    if-eq v5, v6, :cond_1

    goto :goto_3

    :cond_1
    const-wide/16 v5, 0x20

    add-long/2addr v5, v1

    .line 1078
    invoke-static {v5, v6}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readInt(J)I

    move-result v5

    int-to-long v5, v5

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    .line 1079
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->mapEnd(J)J

    move-result-wide v7

    const-wide/16 v9, 0x70

    cmp-long v11, v5, v9

    const-wide/32 v12, 0x10000000

    if-ltz v11, :cond_3

    cmp-long v11, v5, v12

    if-lez v11, :cond_2

    goto :goto_1

    :cond_2
    move-wide v3, v5

    goto :goto_2

    :cond_3
    :goto_1
    cmp-long v5, v7, v1

    if-lez v5, :cond_4

    sub-long/2addr v7, v1

    .line 1080
    invoke-static {v7, v8, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    :cond_4
    :goto_2
    cmp-long v5, v3, v9

    if-gez v5, :cond_5

    goto :goto_3

    :cond_5
    long-to-int v3, v3

    .line 1082
    invoke-static {v1, v2, v3}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readMem(JI)[B

    move-result-object v1

    if-eqz v1, :cond_6

    return-object v1

    :cond_6
    :goto_3
    add-int/lit8 v0, v0, 0x8

    goto :goto_0

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readInt(J)I
    .locals 2

    const/4 v0, 0x4

    .line 1051
    invoke-static {p0, p1, v0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readMem(JI)[B

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    :cond_0
    const/4 v0, 0x3

    .line 1053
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
    .locals 10

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x0

    if-lez v0, :cond_6

    if-gtz p2, :cond_0

    goto/16 :goto_3

    .line 973
    :cond_0
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->fix(J)J

    move-result-wide p0

    .line 976
    invoke-static {p0, p1, p2}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->isReadable(JI)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    sget-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->unsafe:Ljava/lang/Object;

    if-eqz v0, :cond_3

    sget-object v0, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->getLong:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_3

    .line 978
    :try_start_0
    new-array v0, p2, [B

    move-wide v4, p0

    move v3, v2

    :goto_0
    add-int/lit8 v6, v3, 0x8

    if-gt v6, p2, :cond_1

    .line 982
    sget-object v7, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->getLong:Ljava/lang/reflect/Method;

    sget-object v8, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->unsafe:Ljava/lang/Object;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    .line 983
    invoke-static {v0, v3, v7, v8}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->putLongLE([BIJ)V

    const-wide/16 v7, 0x8

    add-long/2addr v4, v7

    move v3, v6

    goto :goto_0

    :cond_1
    if-ge v3, p2, :cond_2

    .line 987
    sget-object v6, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->getLong:Ljava/lang/reflect/Method;

    sget-object v7, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->unsafe:Ljava/lang/Object;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v6, v7, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    move v6, v2

    :goto_1
    sub-int v7, p2, v3

    if-ge v6, v7, :cond_2

    add-int v7, v3, v6

    mul-int/lit8 v8, v6, 0x8

    ushr-long v8, v4, v8

    long-to-int v8, v8

    int-to-byte v8, v8

    .line 989
    aput-byte v8, v0, v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    return-object v0

    .line 994
    :catchall_0
    sput-object v1, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->unsafe:Ljava/lang/Object;

    .line 998
    :cond_3
    :try_start_1
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v3, "/proc/self/mem"

    const-string v4, "r"

    invoke-direct {v0, v3, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1000
    :try_start_2
    new-array v3, p2, [B

    :goto_2
    if-ge v2, p2, :cond_5

    int-to-long v4, v2

    add-long/2addr v4, p0

    .line 1004
    invoke-static {v4, v5}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->mapEnd(J)J

    move-result-wide v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    cmp-long v8, v6, v4

    if-gtz v8, :cond_4

    .line 1013
    :try_start_3
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    return-object v1

    :cond_4
    sub-int v8, p2, v2

    int-to-long v8, v8

    sub-long/2addr v6, v4

    .line 1006
    :try_start_4
    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    .line 1007
    invoke-virtual {v0, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1008
    invoke-virtual {v0, v3, v2, v6}, Ljava/io/RandomAccessFile;->readFully([BII)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    add-int/2addr v2, v6

    goto :goto_2

    .line 1013
    :cond_5
    :try_start_5
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-object v3

    :catchall_1
    move-exception p0

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 1014
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    :cond_6
    :goto_3
    return-object v1
.end method

.method private static readPtr(J)J
    .locals 7

    const/16 v0, 0x8

    .line 1041
    invoke-static {p0, p1, v0}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readMem(JI)[B

    move-result-object p0

    const-wide/16 v1, 0x0

    if-nez p0, :cond_0

    return-wide v1

    :cond_0
    const/4 p1, 0x7

    :goto_0
    if-ltz p1, :cond_1

    shl-long/2addr v1, v0

    .line 1045
    aget-byte v3, p0, p1

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    or-long/2addr v1, v3

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    .line 1047
    :cond_1
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->fix(J)J

    move-result-wide p0

    return-wide p0
.end method

.method private static tryReadDex(J)[B
    .locals 8

    const/4 v0, 0x0

    .line 1058
    :try_start_0
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readInt(J)I

    move-result v1

    const v2, 0xa786564

    if-eq v1, v2, :cond_0

    return-object v0

    :cond_0
    const-wide/16 v1, 0x20

    add-long/2addr v1, p0

    .line 1059
    invoke-static {v1, v2}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readInt(J)I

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

    .line 1061
    :cond_1
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->mapEnd(J)J

    move-result-wide v1

    cmp-long v5, v1, p0

    if-lez v5, :cond_2

    sub-long/2addr v1, p0

    .line 1062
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

    .line 1065
    invoke-static {p0, p1, v1}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$UnsafeAccess;->readMem(JI)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method
