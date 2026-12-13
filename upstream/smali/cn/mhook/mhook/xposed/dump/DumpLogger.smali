.class public Lcn/mhook/mhook/xposed/dump/DumpLogger;
.super Ljava/lang/Object;
.source "DumpLogger.java"


# static fields
.field private static final BUF:Ljava/lang/StringBuilder;

.field private static final START:J

.field private static dumpedTotal:I

.field private static enumDumped:I

.field private static goEnum:I

.field private static hookDexClassLoader:I

.field private static hookDexClassLoaderValid:I

.field private static hookDexFile:I

.field private static hookDexFileValid:I

.field private static hookInMemory:I

.field private static hookInMemoryValid:I

.field private static lastTs:J

.field private static pkg:Ljava/lang/String;

.field private static skeletonCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->BUF:Ljava/lang/StringBuilder;

    .line 19
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->START:J

    .line 20
    sput-wide v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->lastTs:J

    .line 21
    const-string v0, ""

    sput-object v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->pkg:Ljava/lang/String;

    const/4 v0, 0x0

    .line 24
    sput v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookInMemory:I

    sput v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookInMemoryValid:I

    .line 25
    sput v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexClassLoader:I

    sput v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexClassLoaderValid:I

    .line 26
    sput v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexFile:I

    sput v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexFileValid:I

    .line 27
    sput v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->goEnum:I

    sput v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->enumDumped:I

    .line 28
    sput v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->dumpedTotal:I

    sput v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->skeletonCount:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized dumpedCount()I
    .locals 2

    const-class v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;

    monitor-enter v0

    .line 53
    :try_start_0
    sget v1, Lcn/mhook/mhook/xposed/dump/DumpLogger;->dumpedTotal:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static enumHit(Z)V
    .locals 1

    .line 64
    sget v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->goEnum:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->goEnum:I

    if-eqz p0, :cond_0

    .line 65
    sget p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->enumDumped:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->enumDumped:I

    :cond_0
    return-void
.end method

.method public static enumRun()V
    .locals 1

    .line 68
    sget v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->goEnum:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->goEnum:I

    return-void
.end method

.method public static declared-synchronized event(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const-string v0, "DumpLog "

    const-class v1, Lcn/mhook/mhook/xposed/dump/DumpLogger;

    monitor-enter v1

    .line 33
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 34
    sget-wide v4, Lcn/mhook/mhook/xposed/dump/DumpLogger;->START:J

    sub-long/2addr v2, v4

    .line 35
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "[+%6dms] %s: %s%n"

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v2, p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v4, v5, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 36
    sget-object p1, Lcn/mhook/mhook/xposed/dump/DumpLogger;->BUF:Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static flush()V
    .locals 4

    .line 89
    :try_start_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcn/mhook/mhook/xposed/utils/mHookCfg;->dumpDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 90
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 91
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "dump_log.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 92
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 93
    sget-object v1, Lcn/mhook/mhook/xposed/dump/DumpLogger;->BUF:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 94
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 95
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    const/4 v0, 0x0

    .line 96
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->setLength(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 98
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DumpLog write failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    return-void
.end method

.method public static hookHit(Ljava/lang/String;)V
    .locals 1

    .line 41
    const-string v0, "InMemoryDexClassLoader"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookInMemory:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookInMemory:I

    return-void

    .line 42
    :cond_0
    const-string v0, "DexClassLoader"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexClassLoader:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexClassLoader:I

    return-void

    .line 43
    :cond_1
    const-string v0, "DexFile"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    sget p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexFile:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexFile:I

    :cond_2
    return-void
.end method

.method public static hookValid(Ljava/lang/String;)V
    .locals 1

    .line 47
    const-string v0, "InMemoryDexClassLoader"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookInMemoryValid:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookInMemoryValid:I

    return-void

    .line 48
    :cond_0
    const-string v0, "DexClassLoader"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexClassLoaderValid:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexClassLoaderValid:I

    return-void

    .line 49
    :cond_1
    const-string v0, "DexFile"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    sget p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexFileValid:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexFileValid:I

    :cond_2
    return-void
.end method

.method public static logNow(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 104
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->flush()V

    return-void
.end method

.method public static registerDump(ZLjava/lang/String;)V
    .locals 2

    .line 57
    sget v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->dumpedTotal:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->dumpedTotal:I

    if-eqz p0, :cond_0

    .line 58
    sget p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->skeletonCount:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->skeletonCount:I

    .line 59
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->lastTs:J

    .line 60
    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u4fdd\u5b58 dex, \u660e\u7ec6="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo p1, "\u4ea7\u51fa"

    invoke-static {p1, p0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->event(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setPkg(Ljava/lang/String;)V
    .locals 0

    if-nez p0, :cond_0

    .line 30
    const-string p0, ""

    :cond_0
    sput-object p0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->pkg:Ljava/lang/String;

    return-void
.end method

.method public static declared-synchronized writeSummary()V
    .locals 11

    const-string v0, "\n========== \u52a8\u6001\u5206\u6790\u603b\u7ed3 ==========\n"

    const-class v1, Lcn/mhook/mhook/xposed/dump/DumpLogger;

    monitor-enter v1

    .line 72
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 74
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "hook\u547d\u4e2d: InMemoryDex=%d(\u6709\u6548%d) DexClassLoader=%d(\u6709\u6548%d) DexFile=%d(\u6709\u6548%d)%n"

    sget v4, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookInMemory:I

    .line 76
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    sget v4, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookInMemoryValid:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    sget v4, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexClassLoader:I

    .line 77
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    sget v4, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexClassLoaderValid:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    sget v4, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexFile:I

    .line 78
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    sget v4, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookDexFileValid:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array/range {v5 .. v10}, [Ljava/lang/Object;

    move-result-object v4

    .line 74
    invoke-static {v0, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v3, "\u5b9a\u65f6\u679a\u4e3e: \u8fd0\u884c%d\u6b21, \u65b0\u589edex=%d%n"

    sget v4, Lcn/mhook/mhook/xposed/dump/DumpLogger;->goEnum:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget v5, Lcn/mhook/mhook/xposed/dump/DumpLogger;->enumDumped:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v3, "\u603bdump: %d, \u5176\u4e2d\u9aa8\u67b6(\u7591\u4f3c\u62bd\u53d6)=%d%n"

    sget v4, Lcn/mhook/mhook/xposed/dump/DumpLogger;->dumpedTotal:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget v5, Lcn/mhook/mhook/xposed/dump/DumpLogger;->skeletonCount:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    const-string v0, "loadClass hook: \u672a\u542f\u7528(\u9632\u52a0\u56fa\u68c0\u6d4b, \u6ce8\u91ca\u89c1 MemoryDexDumper)\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    sget-object v0, Lcn/mhook/mhook/xposed/dump/DumpLogger;->BUF:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 83
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
