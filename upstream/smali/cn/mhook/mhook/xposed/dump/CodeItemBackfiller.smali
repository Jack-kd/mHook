.class public Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;
.super Ljava/lang/Object;
.source "CodeItemBackfiller.java"


# static fields
.field private static final HDR:I = 0x70

.field private static final TAG:Ljava/lang/String; = "CodeItemBackfiller"

.field private static sArtMethodField:Ljava/lang/reflect/Field;

.field private static sGetInt:Ljava/lang/reflect/Method;

.field private static sGetLong:Ljava/lang/reflect/Method;

.field private static volatile sMapsAt:J

.field private static volatile sReadable:[[J

.field private static sUnsafe:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static backfill([BLjava/lang/ClassLoader;)I
    .locals 13

    const/4 v0, 0x0

    if-eqz p0, :cond_9

    .line 57
    array-length v1, p0

    const/16 v2, 0x70

    if-ge v1, v2, :cond_0

    goto/16 :goto_5

    :cond_0
    const/16 v1, 0x3c

    .line 58
    invoke-static {p0, v1}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->le32([BI)I

    move-result v1

    const/16 v2, 0x44

    .line 59
    invoke-static {p0, v2}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->le32([BI)I

    move-result v2

    const/16 v3, 0x5c

    .line 60
    invoke-static {p0, v3}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->le32([BI)I

    move-result v3

    const/16 v4, 0x60

    .line 61
    invoke-static {p0, v4}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->le32([BI)I

    move-result v4

    const/16 v5, 0x64

    .line 62
    invoke-static {p0, v5}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->le32([BI)I

    move-result v5

    if-lez v1, :cond_9

    if-lez v2, :cond_9

    if-lez v3, :cond_9

    if-gtz v5, :cond_1

    goto/16 :goto_5

    .line 66
    :cond_1
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    move v6, v0

    move v7, v6

    :goto_0
    if-ge v6, v4, :cond_8

    mul-int/lit8 v8, v6, 0x20

    add-int/2addr v8, v5

    add-int/lit8 v9, v8, 0x20

    .line 69
    array-length v10, p0

    if-le v9, v10, :cond_2

    goto/16 :goto_4

    .line 70
    :cond_2
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->le32([BI)I

    move-result v9

    add-int/lit8 v8, v8, 0x18

    .line 71
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->le32([BI)I

    move-result v8

    if-gtz v8, :cond_3

    goto :goto_3

    .line 73
    :cond_3
    invoke-static {p0, v9, v2, v1}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->typeDesc([BIII)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_4

    goto :goto_3

    .line 77
    :cond_4
    :try_start_0
    invoke-static {v9}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->descName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v0, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 82
    invoke-static {v9, v3}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->collectRuntime(Ljava/lang/Class;Ljava/util/Map;)V

    .line 83
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_5

    goto :goto_3

    .line 85
    :cond_5
    filled-new-array {v8}, [I

    move-result-object v8

    .line 86
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->skipUleb([B[I)V

    .line 87
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->skipUleb([B[I)V

    .line 88
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->uleb([B[I)I

    move-result v9

    move v10, v0

    move v11, v10

    :goto_1
    if-ge v10, v9, :cond_6

    .line 91
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->uleb([B[I)I

    move-result v12

    add-int/2addr v11, v12

    .line 92
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->uleb([B[I)I

    .line 93
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->uleb([B[I)I

    move-result v12

    .line 94
    invoke-static {p0, v11, v12, v3}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->backfillMethod([BIILjava/util/Map;)I

    move-result v12

    add-int/2addr v7, v12

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 96
    :cond_6
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->uleb([B[I)I

    move-result v9

    move v10, v0

    move v11, v10

    :goto_2
    if-ge v10, v9, :cond_7

    .line 99
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->uleb([B[I)I

    move-result v12

    add-int/2addr v11, v12

    .line 100
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->uleb([B[I)I

    .line 101
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->uleb([B[I)I

    move-result v12

    .line 102
    invoke-static {p0, v11, v12, v3}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->backfillMethod([BIILjava/util/Map;)I

    move-result v12

    add-int/2addr v7, v12

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :catchall_0
    :cond_7
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_8
    :goto_4
    return v7

    :cond_9
    :goto_5
    return v0
.end method

.method public static backfillDir(Ljava/io/File;Ljava/lang/ClassLoader;)I
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    if-nez p1, :cond_0

    goto :goto_2

    .line 31
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    .line 34
    :cond_1
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v0, v1, :cond_6

    aget-object v3, p0, v0

    .line 36
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".dex"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    .line 37
    :cond_2
    invoke-static {v3}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->readAll(Ljava/io/File;)[B

    move-result-object v4

    if-eqz v4, :cond_5

    .line 38
    array-length v5, v4

    const/16 v6, 0x70

    if-ge v5, v6, :cond_3

    goto :goto_1

    .line 39
    :cond_3
    invoke-static {v4}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->isDex([B)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_1

    .line 40
    :cond_4
    invoke-static {v4, p1}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->backfill([BLjava/lang/ClassLoader;)I

    move-result v5

    if-lez v5, :cond_5

    .line 42
    invoke-static {v3, v4}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->writeAll(Ljava/io/File;[B)V

    add-int/2addr v2, v5

    .line 44
    const-string v4, "CodeItemBackfiller"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " backfill insns="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_6
    return v2

    :cond_7
    :goto_2
    return v0
.end method

.method private static backfillMethod([BIILjava/util/Map;)I
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-lez p2, :cond_c

    add-int/lit8 v1, p2, 0x10

    .line 110
    :try_start_0
    array-length v2, p0

    if-le v1, v2, :cond_0

    goto/16 :goto_4

    :cond_0
    add-int/lit8 p2, p2, 0xc

    .line 111
    invoke-static {p0, p2}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->le32([BI)I

    move-result p2

    if-gtz p2, :cond_1

    return v0

    :cond_1
    move v2, v0

    :goto_0
    if-ge v2, p2, :cond_5

    mul-int/lit8 v3, v2, 0x2

    add-int/2addr v3, v1

    add-int/lit8 v4, v3, 0x2

    .line 117
    array-length v5, p0

    if-le v4, v5, :cond_2

    return v0

    .line 118
    :cond_2
    aget-byte v4, p0, v3

    if-nez v4, :cond_4

    add-int/lit8 v3, v3, 0x1

    aget-byte v3, p0, v3

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return v0

    .line 120
    :cond_5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    if-eqz p1, :cond_c

    .line 121
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p3, v2, v4

    if-nez p3, :cond_6

    goto :goto_4

    .line 122
    :cond_6
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const/16 p1, 0x10

    .line 123
    invoke-static {v2, v3, p1}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->isReadable(JI)Z

    move-result p1

    if-nez p1, :cond_7

    return v0

    :cond_7
    const-wide/16 v4, 0xc

    add-long/2addr v4, v2

    .line 124
    invoke-static {v4, v5}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->readInt(J)I

    move-result p1

    if-lez p1, :cond_c

    if-le p1, p2, :cond_8

    goto :goto_4

    :cond_8
    const-wide/16 p2, 0x10

    add-long/2addr v2, p2

    mul-int/lit8 p2, p1, 0x2

    .line 126
    invoke-static {v2, v3, p2}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->isReadable(JI)Z

    move-result p2

    if-nez p2, :cond_9

    return v0

    :cond_9
    move p2, v0

    :goto_2
    if-ge p2, p1, :cond_b

    mul-int/lit8 p3, p2, 0x2

    add-int v4, v1, p3

    add-int/lit8 v5, v4, 0x2

    .line 129
    array-length v6, p0

    if-le v5, v6, :cond_a

    goto :goto_3

    :cond_a
    int-to-long v5, p3

    add-long/2addr v5, v2

    .line 130
    invoke-static {v5, v6}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->readInt(J)I

    move-result p3

    const v5, 0xffff

    and-int/2addr v5, p3

    and-int/lit16 p3, p3, 0xff

    int-to-byte p3, p3

    .line 131
    aput-byte p3, p0, v4

    add-int/lit8 v4, v4, 0x1

    shr-int/lit8 p3, v5, 0x8

    and-int/lit16 p3, p3, 0xff

    int-to-byte p3, p3

    .line 132
    aput-byte p3, p0, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    :cond_b
    :goto_3
    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_c
    :goto_4
    return v0
.end method

.method private static collectRuntime(Ljava/lang/Class;Ljava/util/Map;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 144
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    invoke-static {p1, v4}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->put(Ljava/util/Map;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 148
    :catchall_0
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object p0

    array-length v1, p0

    :goto_1
    if-ge v0, v1, :cond_1

    aget-object v2, p0, v0

    invoke-static {p1, v2}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->put(Ljava/util/Map;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    return-void
.end method

.method private static descName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_1

    .line 205
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_1

    const-string v0, "L"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 206
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    const/16 v1, 0x2e

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    :cond_1
    :goto_0
    return-object p0
.end method

.method private static fix(J)J
    .locals 2

    const-wide v0, 0xffffffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method

.method private static initUnsafe()Z
    .locals 6

    .line 261
    sget-object v0, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sUnsafe:Ljava/lang/Object;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 263
    :try_start_0
    const-string/jumbo v2, "sun.misc.Unsafe"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 264
    const-string/jumbo v3, "theUnsafe"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 265
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v4, 0x0

    .line 266
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sput-object v3, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sUnsafe:Ljava/lang/Object;

    .line 267
    const-string v3, "getInt"

    new-array v4, v1, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sGetInt:Ljava/lang/reflect/Method;

    .line 268
    const-string v3, "getLong"

    new-array v4, v1, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sGetLong:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    :catchall_0
    return v0
.end method

.method private static isDex([B)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 53
    array-length v1, p0

    const/16 v2, 0x8

    if-le v1, v2, :cond_0

    aget-byte v1, p0, v0

    const/16 v2, 0x64

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    aget-byte v2, p0, v1

    const/16 v3, 0x65

    if-ne v2, v3, :cond_0

    const/4 v2, 0x2

    aget-byte v2, p0, v2

    const/16 v3, 0x78

    if-ne v2, v3, :cond_0

    const/4 v2, 0x3

    aget-byte p0, p0, v2

    const/16 v2, 0xa

    if-ne p0, v2, :cond_0

    return v1

    :cond_0
    return v0
.end method

.method private static isReadable(JI)Z
    .locals 9

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x0

    if-lez v0, :cond_5

    if-gez p2, :cond_0

    goto :goto_1

    .line 327
    :cond_0
    sget-object v0, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sReadable:[[J

    if-eqz v0, :cond_1

    .line 328
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sMapsAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-lez v2, :cond_2

    .line 329
    :cond_1
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->loadMaps()V

    .line 330
    sget-object v0, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sReadable:[[J

    :cond_2
    if-nez v0, :cond_3

    return v1

    :cond_3
    int-to-long v2, p2

    add-long/2addr v2, p0

    .line 334
    array-length p2, v0

    move v4, v1

    :goto_0
    if-ge v4, p2, :cond_5

    aget-object v5, v0, v4

    .line 335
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

.method private static le32([BI)I
    .locals 2

    .line 210
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static loadMaps()V
    .locals 9

    .line 294
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 297
    :try_start_0
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    const-string v5, "/proc/self/maps"

    invoke-direct {v4, v5}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const v5, 0x8000

    invoke-direct {v3, v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 299
    :catchall_0
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    const/16 v4, 0x20

    .line 300
    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gtz v4, :cond_1

    goto :goto_0

    .line 302
    :cond_1
    invoke-virtual {v2, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x2d

    .line 303
    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-gtz v6, :cond_2

    goto :goto_0

    .line 305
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

    .line 306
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

    .line 308
    :cond_4
    :try_start_2
    invoke-virtual {v5, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x10

    invoke-static {v2, v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v7

    add-int/lit8 v6, v6, 0x1

    .line 309
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v4

    const/4 v2, 0x2

    .line 310
    new-array v2, v2, [J

    aput-wide v7, v2, v1

    const/4 v6, 0x1

    aput-wide v4, v2, v6

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 317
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

    .line 321
    :catchall_3
    :cond_6
    :goto_2
    new-array v1, v1, [[J

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[J

    sput-object v0, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sReadable:[[J

    .line 322
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sMapsAt:J

    return-void
.end method

.method private static put(Ljava/util/Map;Ljava/lang/Object;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 157
    :try_start_0
    sget-object v0, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sArtMethodField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_3

    .line 158
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 159
    sget-object v1, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sArtMethodField:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_1

    .line 161
    :try_start_1
    const-string v1, "artMethod"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 162
    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v2, v3, :cond_0

    sput-object v1, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sArtMethodField:Ljava/lang/reflect/Field;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 165
    :catchall_0
    :cond_0
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    .line 167
    :cond_1
    sget-object v0, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sArtMethodField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x1

    .line 168
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 170
    :cond_3
    sget-object v0, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sArtMethodField:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->fix(J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    const/16 p1, 0x18

    .line 172
    invoke-static {v0, v1, p1}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->isReadable(JI)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    const-wide/16 v4, 0x8

    add-long/2addr v4, v0

    .line 173
    invoke-static {v4, v5}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->readInt(J)I

    move-result p1

    const-wide/16 v4, 0x10

    add-long/2addr v0, v4

    .line 174
    invoke-static {v0, v1}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->readPtr(J)J

    move-result-wide v0

    if-ltz p1, :cond_7

    cmp-long v2, v0, v2

    if-nez v2, :cond_6

    goto :goto_1

    .line 176
    :cond_6
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_7
    :goto_1
    return-void
.end method

.method private static readAll(Ljava/io/File;)[B
    .locals 4

    .line 230
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 231
    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 232
    new-array v1, v1, [B

    .line 234
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 235
    :cond_0
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 236
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_0
    move-exception p0

    .line 230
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

.method private static readInt(J)I
    .locals 3

    const/4 v0, 0x0

    .line 277
    :try_start_0
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->initUnsafe()Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 278
    :cond_0
    sget-object v1, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sGetInt:Ljava/lang/reflect/Method;

    sget-object v2, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sUnsafe:Ljava/lang/Object;

    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->fix(J)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v0
.end method

.method private static readPtr(J)J
    .locals 4

    const-wide/16 v0, 0x0

    .line 286
    :try_start_0
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->initUnsafe()Z

    move-result v2

    if-nez v2, :cond_0

    return-wide v0

    .line 287
    :cond_0
    sget-object v2, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sGetLong:Ljava/lang/reflect/Method;

    sget-object v3, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->sUnsafe:Ljava/lang/Object;

    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->fix(J)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v3, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->fix(J)J

    move-result-wide p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide p0

    :catchall_0
    return-wide v0
.end method

.method private static skipUleb([B[I)V
    .locals 0

    .line 226
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->uleb([B[I)I

    return-void
.end method

.method private static typeDesc([BIII)Ljava/lang/String;
    .locals 3

    mul-int/lit8 p1, p1, 0x4

    add-int/2addr p2, p1

    add-int/lit8 p1, p2, 0x4

    const/4 v0, 0x0

    .line 186
    :try_start_0
    array-length v1, p0

    if-le p1, v1, :cond_0

    return-object v0

    .line 187
    :cond_0
    invoke-static {p0, p2}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->le32([BI)I

    move-result p1

    mul-int/lit8 p1, p1, 0x4

    add-int/2addr p3, p1

    add-int/lit8 p1, p3, 0x4

    .line 189
    array-length p2, p0

    if-le p1, p2, :cond_1

    return-object v0

    .line 190
    :cond_1
    invoke-static {p0, p3}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->le32([BI)I

    move-result p1

    .line 192
    filled-new-array {p1}, [I

    move-result-object p2

    invoke-static {p0, p2}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->uleb([B[I)I

    .line 193
    filled-new-array {p1}, [I

    move-result-object p1

    .line 194
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/CodeItemBackfiller;->uleb([B[I)I

    move-result p2

    const/4 p3, 0x0

    .line 195
    aget p1, p1, p3

    .line 196
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, p0, p1, p2, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 197
    :goto_0
    const-string p0, "\u0000"

    invoke-virtual {v1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v1, p3, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_2
    return-object v1

    :catchall_0
    return-object v0
.end method

.method private static uleb([B[I)I
    .locals 6

    const/4 v0, 0x0

    .line 214
    aget v1, p1, v0

    move v2, v0

    move v3, v2

    .line 215
    :goto_0
    array-length v4, p0

    if-ge v1, v4, :cond_1

    add-int/lit8 v4, v1, 0x1

    .line 216
    aget-byte v1, p0, v1

    and-int/lit8 v5, v1, 0x7f

    shl-int/2addr v5, v3

    or-int/2addr v2, v5

    add-int/lit8 v3, v3, 0x7

    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_0

    move v1, v4

    goto :goto_1

    :cond_0
    move v1, v4

    goto :goto_0

    .line 221
    :cond_1
    :goto_1
    aput v1, p1, v0

    return v2
.end method

.method private static writeAll(Ljava/io/File;[B)V
    .locals 1

    .line 242
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 243
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 244
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-void

    :catchall_0
    move-exception p0

    .line 242
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return-void
.end method
