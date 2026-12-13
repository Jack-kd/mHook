.class public Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;
.super Ljava/lang/Object;
.source "MemoryDexDumper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;
    }
.end annotation


# static fields
.field private static final DEX_MAGIC:[B

.field private static sActiveCookie:J

.field private static sActiveIdx:J

.field private static sAppClassLoader:Ljava/lang/ClassLoader;

.field private static sDiagnosedNative:Z

.field private static final sDumped:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sProbedLayout:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSeenCookies:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSeenPaths:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSkeletonBase:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sSkeletonClasses:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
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


# direct methods
.method static bridge synthetic -$$Nest$smactiveCallOnce()V
    .locals 0

    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->activeCallOnce()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdumpAllLoadedDexes()V
    .locals 0

    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->dumpAllLoadedDexes()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdumpByteBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->dumpByteBuffer(Ljava/nio/ByteBuffer;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smdumpClassDex(Ljava/lang/Class;)V
    .locals 0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->dumpClassDex(Ljava/lang/Class;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdumpDexPath(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->dumpDexPath(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smredumpFilled()I
    .locals 1

    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->redumpFilled()I

    move-result v0

    return v0
.end method

.method static bridge synthetic -$$Nest$smscanAndWriteRealApp()V
    .locals 0

    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->scanAndWriteRealApp()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    .line 36
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->DEX_MAGIC:[B

    .line 46
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sDumped:Ljava/util/Set;

    .line 47
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSeenPaths:Ljava/util/Set;

    .line 48
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSeenCookies:Ljava/util/Set;

    .line 49
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sProbedLayout:Ljava/util/Set;

    .line 53
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonCookies:Ljava/util/Set;

    .line 54
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonBase:Ljava/util/Map;

    .line 55
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonClasses:Ljava/util/Map;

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

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static activeCallOnce()V
    .locals 10

    .line 192
    sget-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonCookies:Ljava/util/Set;

    monitor-enter v0

    .line 193
    :try_start_0
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 194
    :cond_0
    sget-wide v1, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sActiveCookie:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_3

    .line 198
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move-wide v5, v3

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    .line 199
    sget-object v8, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonClasses:Ljava/util/Map;

    invoke-interface {v8, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    if-eqz v8, :cond_1

    .line 200
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    if-le v9, v2, :cond_1

    .line 201
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    .line 202
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    goto :goto_0

    .line 205
    :cond_2
    sput-wide v5, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sActiveCookie:J

    .line 206
    sput-wide v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sActiveIdx:J

    .line 208
    :cond_3
    sget-wide v1, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sActiveCookie:J

    .line 209
    sget-object v5, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonClasses:Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 210
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    cmp-long v0, v1, v3

    if-eqz v0, :cond_7

    if-eqz v5, :cond_7

    .line 211
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    goto/16 :goto_1

    .line 212
    :cond_4
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcn/mhook/mhook/xposed/utils/mHookCfg;->dumpDir:Ljava/lang/String;

    const-string v2, ".active_done"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_5

    goto/16 :goto_1

    .line 215
    :cond_5
    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 217
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pid="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 220
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 224
    :catchall_0
    :try_start_4
    sget-wide v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sActiveIdx:J

    .line 225
    sget-object v2, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sAppClassLoader:Ljava/lang/ClassLoader;

    const/16 v6, 0xfa0

    invoke-static {v2, v5, v6, v0, v1}, Lcn/mhook/mhook/xposed/dump/MethodActiveCaller;->run(Ljava/lang/ClassLoader;Ljava/util/List;IJ)J

    move-result-wide v0

    .line 226
    sput-wide v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sActiveIdx:J

    .line 227
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    int-to-long v6, v2

    cmp-long v0, v0, v6

    if-ltz v0, :cond_6

    .line 228
    const-string/jumbo v0, "\u4e3b\u52a8\u8c03\u7528"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u5b8c\u6210\u4e00\u8f6e\u5168\u90e8\u7c7b\u8c03\u7528 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    sput-wide v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sActiveIdx:J

    .line 231
    :cond_6
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->redumpFilled()I

    move-result v0

    if-lez v0, :cond_7

    .line 233
    const-string/jumbo v1, "\u4e3b\u52a8\u8c03\u7528"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u8c03\u7528\u540e\u7acb\u5373\u56de\u6536\u5feb\u7167 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4efd"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 220
    :try_start_5
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 223
    :catchall_2
    :try_start_6
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception v0

    .line 236
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MemoryDexDumper activeCallOnce err "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    :cond_7
    :goto_1
    return-void

    :catchall_4
    move-exception v1

    .line 210
    :try_start_7
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    throw v1
.end method

.method private static dumpAllLoadedDexes()V
    .locals 12

    .line 133
    sget-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sAppClassLoader:Ljava/lang/ClassLoader;

    if-nez v0, :cond_0

    .line 134
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-eqz v0, :cond_6

    add-int/lit8 v4, v2, 0x1

    const/16 v5, 0x10

    if-ge v2, v5, :cond_6

    .line 140
    :try_start_0
    const-string v2, "pathList"

    invoke-static {v0, v2}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 142
    const-string v5, "dexElements"

    invoke-static {v2, v5}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Object;

    if-eqz v2, :cond_5

    .line 144
    array-length v5, v2

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_5

    aget-object v7, v2, v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 146
    :try_start_1
    const-string v8, "dexFile"

    invoke-static {v7, v8}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_1

    goto :goto_3

    .line 148
    :cond_1
    const-string v8, "mCookie"

    invoke-static {v7, v8}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 149
    instance-of v8, v7, [J

    if-eqz v8, :cond_3

    .line 150
    check-cast v7, [J

    .line 151
    array-length v8, v7

    move v9, v1

    :goto_2
    if-ge v9, v8, :cond_4

    aget-wide v10, v7, v9

    .line 152
    invoke-static {v10, v11}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->dumpCookie(J)Z

    move-result v10

    if-eqz v10, :cond_2

    add-int/lit8 v3, v3, 0x1

    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 154
    :cond_3
    instance-of v8, v7, Ljava/lang/Number;

    if-eqz v8, :cond_4

    .line 155
    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    invoke-static {v7, v8}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->dumpCookie(J)Z

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v7, :cond_4

    add-int/lit8 v3, v3, 0x1

    :catchall_0
    :cond_4
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 164
    :catchall_1
    :cond_5
    invoke-virtual {v0}, Ljava/lang/ClassLoader;->getParent()Ljava/lang/ClassLoader;

    move-result-object v0

    move v2, v4

    goto :goto_0

    .line 166
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MemoryDexDumper enumerate done, newDex="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    return-void
.end method

.method private static dumpByteBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 429
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 430
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 431
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    const/16 v2, 0x70

    if-lt v1, v2, :cond_3

    int-to-long v2, v1

    const-wide/32 v4, 0x10000000

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    goto :goto_0

    .line 433
    :cond_1
    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->isDexBuffer(Ljava/nio/ByteBuffer;)Z

    move-result v2

    if-nez v2, :cond_2

    return v0

    .line 434
    :cond_2
    new-array v1, v1, [B

    .line 435
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 436
    invoke-static {v1}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->dumpDex([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    return v0

    :catchall_0
    move-exception p0

    .line 439
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MemoryDexDumper dumpByteBuffer failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    return v0
.end method

.method private static dumpClassDex(Ljava/lang/Class;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    const-string v0, "MemoryDexDumper long-branch fail: dexFilePtr=0x"

    const-string v1, "MemoryDexDumper obj-branch: dexCache="

    const-string v2, "MemoryDexDumper obj-branch: dexFileObj="

    .line 499
    :try_start_0
    const-string v3, "dexCache"

    invoke-static {p0, v3}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    .line 501
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->probeLayout(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    return-void

    :cond_0
    const-wide/16 v4, 0x0

    .line 507
    :try_start_1
    const-string v6, "dexFile"

    invoke-static {v3, v6}, Lde/robv/android/xposed/XposedHelpers;->getLongField(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v8, 0x0

    goto :goto_0

    .line 510
    :catchall_0
    :try_start_2
    const-string v6, "dexFile"

    invoke-static {v3, v6}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    move-wide v6, v4

    :goto_0
    cmp-long v9, v6, v4

    const/4 v10, 0x1

    if-eqz v9, :cond_3

    .line 517
    :try_start_3
    sget-object v1, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSeenCookies:Ljava/util/Set;

    monitor-enter v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 518
    :try_start_4
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    monitor-exit v1

    goto/16 :goto_3

    .line 519
    :cond_1
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 520
    :try_start_5
    invoke-static {v6, v7}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readDexFile(J)[B

    move-result-object v1

    if-eqz v1, :cond_2

    .line 522
    invoke-static {v1}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->dumpDex([B)V

    goto/16 :goto_3

    .line 525
    :cond_2
    sget-boolean v1, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sDiagnosedNative:Z

    if-nez v1, :cond_a

    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 526
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "java."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_a

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 527
    sput-boolean v10, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sDiagnosedNative:Z

    .line 528
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v6, v7}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dexCache="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 529
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " clazz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " hex="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x18

    .line 530
    invoke-static {v6, v7, v0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->hexDump(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 528
    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    goto/16 :goto_3

    :catchall_1
    move-exception p0

    .line 519
    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    throw p0

    :cond_3
    if-eqz v8, :cond_9

    .line 533
    instance-of v0, v8, Ljava/lang/Long;

    if-eqz v0, :cond_5

    .line 534
    move-object p0, v8

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 535
    sget-object p0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSeenCookies:Ljava/util/Set;

    monitor-enter p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 536
    :try_start_8
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    monitor-exit p0

    goto/16 :goto_3

    .line 537
    :cond_4
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 538
    :try_start_9
    invoke-static {v0, v1}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readDexFile(J)[B

    move-result-object p0

    if-eqz p0, :cond_6

    .line 540
    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->dumpDex([B)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    goto/16 :goto_3

    :catchall_2
    move-exception v0

    .line 537
    :try_start_a
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :try_start_b
    throw v0

    .line 543
    :cond_5
    sget-boolean v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sDiagnosedNative:Z

    if-nez v0, :cond_6

    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 544
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v6, "java."

    invoke-virtual {v0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v6, "android."

    invoke-virtual {v0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 545
    sput-boolean v10, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sDiagnosedNative:Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 547
    :try_start_c
    const-string v0, "mCookie"

    invoke-static {v8, v0}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 548
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " dexFileObj="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 549
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " mCookie="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " clazz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 550
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 548
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    .line 552
    :try_start_d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " no-mCookie("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") clazz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 553
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 552
    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 557
    :cond_6
    :goto_1
    const-string p0, "mCookie"

    invoke-static {v8, p0}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_a

    .line 559
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_7

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    goto :goto_2

    :cond_7
    move-wide v0, v4

    :goto_2
    cmp-long p0, v0, v4

    if-eqz p0, :cond_a

    .line 561
    sget-object p0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSeenCookies:Ljava/util/Set;

    monitor-enter p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 562
    :try_start_e
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    monitor-exit p0

    goto :goto_3

    .line 563
    :cond_8
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    .line 564
    :try_start_f
    invoke-static {v0, v1}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readArtDex(J)[B

    move-result-object p0

    if-eqz p0, :cond_a

    .line 565
    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->dumpDex([B)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    goto :goto_3

    :catchall_4
    move-exception v0

    .line 563
    :try_start_10
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    :try_start_11
    throw v0

    .line 571
    :cond_9
    const-string p0, "DexCache"

    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->probeLayout(Ljava/lang/String;)V

    goto :goto_3

    .line 512
    :catchall_5
    const-string p0, "DexCache"

    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->probeLayout(Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    :catchall_6
    :cond_a
    :goto_3
    return-void
.end method

.method private static dumpCookie(J)Z
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 294
    :cond_0
    sget-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSeenCookies:Ljava/util/Set;

    monitor-enter v0

    .line 295
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    monitor-exit v0

    return v1

    .line 296
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 297
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readArtDex(J)[B

    move-result-object v0

    if-eqz v0, :cond_2

    .line 299
    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->dumpDex([B)V

    .line 300
    invoke-static {p0, p1, v0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->recordSkeleton(J[B)V

    const/4 p0, 0x1

    .line 301
    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->enumHit(Z)V

    return p0

    .line 304
    :cond_2
    invoke-static {v1}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->enumHit(Z)V

    return v1

    :catchall_0
    move-exception p0

    .line 296
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static dumpDex([B)V
    .locals 10

    const-string v0, "MemoryDexDumper dump: "

    const-string v1, "MemoryDexDumper dump: "

    if-eqz p0, :cond_4

    .line 602
    array-length v2, p0

    const/16 v3, 0x70

    if-ge v2, v3, :cond_0

    goto/16 :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 603
    aget-byte v3, p0, v2

    const/16 v4, 0x64

    if-ne v3, v4, :cond_4

    const/4 v3, 0x1

    aget-byte v4, p0, v3

    const/16 v5, 0x65

    if-ne v4, v5, :cond_4

    const/4 v4, 0x2

    aget-byte v4, p0, v4

    const/16 v5, 0x78

    if-ne v4, v5, :cond_4

    const/4 v4, 0x3

    aget-byte v4, p0, v4

    const/16 v5, 0xa

    if-eq v4, v5, :cond_1

    goto/16 :goto_0

    .line 604
    :cond_1
    new-instance v4, Ljava/util/zip/CRC32;

    invoke-direct {v4}, Ljava/util/zip/CRC32;-><init>()V

    .line 605
    invoke-virtual {v4, p0}, Ljava/util/zip/CRC32;->update([B)V

    .line 606
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    array-length v6, p0

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 607
    sget-object v6, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sDumped:Ljava/util/Set;

    monitor-enter v6

    .line 608
    :try_start_0
    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    monitor-exit v6

    return-void

    .line 609
    :cond_2
    invoke-interface {v6, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 610
    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 611
    new-instance v5, Ljava/io/File;

    sget-object v6, Lcn/mhook/mhook/xposed/utils/mHookCfg;->dumpDir:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string/jumbo v8, "source-"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v8, p0

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "-"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v4}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ".dex"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v6, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 612
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcn/mhook/mhook/xposed/dump/util/FileUtils;->writeByteToFile([BLjava/lang/String;)V

    .line 614
    :try_start_1
    invoke-virtual {v5, v3, v2}, Ljava/io/File;->setReadable(ZZ)Z

    .line 615
    invoke-virtual {v5, v3, v2}, Ljava/io/File;->setWritable(ZZ)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 620
    :catchall_0
    :try_start_2
    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/DexInspector;->inspect([B)Lcn/mhook/mhook/xposed/dump/DexInspector$Result;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 622
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4f53\u68c0=("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v3, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->summary:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 624
    iget-boolean v0, v3, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->isSkeleton:Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v3, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->summary:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->registerDump(ZLjava/lang/String;)V

    goto :goto_0

    .line 626
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 627
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->registerDump(ZLjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    .line 630
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "MemoryDexDumper dump: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " size="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length p0, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " \u4f53\u68c0\u5f02\u5e38="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 632
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->registerDump(ZLjava/lang/String;)V

    goto :goto_0

    :catchall_2
    move-exception p0

    .line 610
    :try_start_3
    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p0

    :cond_4
    :goto_0
    return-void
.end method

.method private static dumpDexPath(Ljava/lang/String;)V
    .locals 11

    if-nez p0, :cond_0

    goto/16 :goto_6

    .line 453
    :cond_0
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 454
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_b

    aget-object v3, p0, v2

    if-eqz v3, :cond_a

    .line 455
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto/16 :goto_5

    .line 457
    :cond_1
    :try_start_0
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 458
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-virtual {v4}, Ljava/io/File;->canRead()Z

    move-result v5

    if-nez v5, :cond_2

    goto/16 :goto_5

    .line 459
    :cond_2
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-lez v7, :cond_a

    const-wide/32 v7, 0x10000000

    cmp-long v7, v5, v7

    if-lez v7, :cond_3

    goto/16 :goto_5

    .line 461
    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "@"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 462
    sget-object v7, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSeenPaths:Ljava/util/Set;

    monitor-enter v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 463
    :try_start_1
    invoke-interface {v7, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    monitor-exit v7

    goto :goto_5

    .line 464
    :cond_4
    invoke-interface {v7, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 465
    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 466
    :try_start_2
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 v7, 0x8

    .line 467
    new-array v8, v7, [B
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    move v9, v1

    :goto_1
    if-ge v9, v7, :cond_6

    rsub-int/lit8 v10, v9, 0x8

    .line 471
    :try_start_3
    invoke-virtual {v3, v8, v9, v10}, Ljava/io/FileInputStream;->read([BII)I

    move-result v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-gez v10, :cond_5

    goto :goto_2

    :cond_5
    add-int/2addr v9, v10

    goto :goto_1

    :catchall_0
    move-exception v4

    .line 476
    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 477
    throw v4

    .line 476
    :cond_6
    :goto_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    if-lt v9, v7, :cond_a

    .line 478
    invoke-static {v8}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->startsWithMagic([B)Z

    move-result v3

    if-nez v3, :cond_7

    goto :goto_5

    :cond_7
    long-to-int v3, v5

    .line 479
    new-array v5, v3, [B

    .line 480
    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    move v4, v1

    :goto_3
    if-ge v4, v3, :cond_9

    sub-int v7, v3, v4

    .line 484
    :try_start_5
    invoke-virtual {v6, v5, v4, v7}, Ljava/io/FileInputStream;->read([BII)I

    move-result v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-gez v7, :cond_8

    goto :goto_4

    :cond_8
    add-int/2addr v4, v7

    goto :goto_3

    :catchall_1
    move-exception v3

    .line 489
    :try_start_6
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V

    .line 490
    throw v3

    .line 489
    :cond_9
    :goto_4
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V

    .line 491
    invoke-static {v5}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->dumpDex([B)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_5

    :catchall_2
    move-exception v3

    .line 465
    :try_start_7
    monitor-exit v7
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    throw v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    :cond_a
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_b
    :goto_6
    return-void
.end method

.method private static hookDexClassLoader(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 6

    .line 344
    :try_start_0
    const-string v0, "dalvik.system.DexClassLoader"

    iget-object p0, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/lang/ClassLoader;

    new-instance v5, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$4;

    invoke-direct {v5}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$4;-><init>()V

    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, v1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookConstructor(Ljava/lang/String;Ljava/lang/ClassLoader;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static hookDexFile(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 6

    .line 360
    const-string v0, "dalvik.system.DexFile"

    :try_start_0
    iget-object v1, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    const-class v2, Ljava/lang/String;

    new-instance v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$5;

    invoke-direct {v3}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$5;-><init>()V

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookConstructor(Ljava/lang/String;Ljava/lang/ClassLoader;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 373
    :catchall_0
    :try_start_1
    iget-object v1, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    const-class v2, Ljava/io/File;

    new-instance v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$6;

    invoke-direct {v3}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$6;-><init>()V

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookConstructor(Ljava/lang/String;Ljava/lang/ClassLoader;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 389
    :catchall_1
    :try_start_2
    iget-object p0, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    const-string v1, "loadDex"

    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/lang/String;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v5, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$7;

    invoke-direct {v5}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$7;-><init>()V

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, p0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    return-void
.end method

.method private static hookInMemoryDexClassLoader(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 5

    .line 311
    const-string v0, "dalvik.system.InMemoryDexClassLoader"

    :try_start_0
    iget-object v1, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    const-class v2, Ljava/nio/ByteBuffer;

    const-class v3, Ljava/lang/ClassLoader;

    new-instance v4, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$2;

    invoke-direct {v4}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$2;-><init>()V

    filled-new-array {v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookConstructor(Ljava/lang/String;Ljava/lang/ClassLoader;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 323
    :catchall_0
    :try_start_1
    iget-object p0, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    const-class v1, [Ljava/nio/ByteBuffer;

    const-class v2, Ljava/lang/ClassLoader;

    new-instance v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$3;

    invoke-direct {v3}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$3;-><init>()V

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, v1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookConstructor(Ljava/lang/String;Ljava/lang/ClassLoader;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method private static hookLoadClass(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 4

    .line 403
    :try_start_0
    const-class p0, Ljava/lang/ClassLoader;

    const-string v0, "loadClass"

    const-class v1, Ljava/lang/String;

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    new-instance v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$8;

    invoke-direct {v3}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$8;-><init>()V

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static init(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 2

    .line 60
    iget-object v0, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->setPkg(Ljava/lang/String;)V

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Application.attachBaseContext / \u52a8\u6001\u5206\u6790\u6a21\u5757\u88c5\u8f7d, pkg="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "\u5165\u53e3"

    invoke-static {v1, v0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v0, "DexCache"

    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->probeLayout(Ljava/lang/String;)V

    .line 63
    const-string v0, "DexFile"

    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->probeLayout(Ljava/lang/String;)V

    .line 64
    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->hookInMemoryDexClassLoader(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V

    .line 65
    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->hookDexClassLoader(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V

    .line 66
    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->hookDexFile(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V

    .line 69
    const-string v0, "hook \u6ce8\u518c\u5b8c\u6210: InMemoryDex/DexClassLoader/DexFile"

    invoke-static {v1, v0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    iget-object p0, p0, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    sput-object p0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sAppClassLoader:Ljava/lang/ClassLoader;

    .line 71
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->scheduleDumpAll()V

    return-void
.end method

.method private static isDexBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 4

    .line 445
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x8

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 446
    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 447
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 448
    :cond_0
    invoke-static {v1}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->startsWithMagic([B)Z

    move-result p0

    return p0
.end method

.method private static probeLayout(Ljava/lang/String;)V
    .locals 6

    const-string v0, "MemoryDexDumper layout probe: "

    .line 578
    sget-object v1, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sProbedLayout:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 580
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 582
    const-string v0, "DexCache"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 583
    const-string p0, "dalvik.system.DexCache"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    .line 584
    :cond_1
    const-string v0, "DexFile"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 585
    const-string p0, "dalvik.system.DexFile"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    .line 587
    :cond_2
    const-class p0, Ljava/lang/Class;

    .line 589
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object p0

    .line 590
    array-length v0, p0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_5

    aget-object v3, p0, v2

    .line 591
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v4

    .line 592
    const-string v5, "dex"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "Dex"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "cookie"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "Cookie"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "cache"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "Cache"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 593
    :cond_3
    const-string v5, "\n  "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 596
    :cond_5
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_2
    return-void
.end method

.method private static recordSkeleton(J[B)V
    .locals 7

    const-string v0, "MemoryDexDumper \u767b\u8bb0\u9aa8\u67b6 dex cookie=0x"

    .line 172
    :try_start_0
    invoke-static {p2}, Lcn/mhook/mhook/xposed/dump/DexInspector;->inspect([B)Lcn/mhook/mhook/xposed/dump/DexInspector$Result;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 173
    iget-boolean v1, v1, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->isSkeleton:Z

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 174
    :cond_0
    sget-object v1, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonCookies:Ljava/util/Set;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 175
    :try_start_1
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    monitor-exit v1

    return-void

    .line 176
    :cond_1
    new-instance v2, Ljava/util/zip/CRC32;

    invoke-direct {v2}, Ljava/util/zip/CRC32;-><init>()V

    .line 177
    invoke-virtual {v2, p2}, Ljava/util/zip/CRC32;->update([B)V

    .line 178
    sget-object v3, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonBase:Ljava/util/Map;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    invoke-static {p2}, Lcn/mhook/mhook/xposed/dump/DexInspector;->listClassDescriptors([B)Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 180
    sget-object v2, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonClasses:Ljava/util/Map;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    :cond_2
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 182
    :try_start_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " classes="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 183
    sget-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonClasses:Ljava/util/Map;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3

    const-string p0, "?"

    goto :goto_0

    :cond_3
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    :goto_0
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 182
    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_0
    move-exception p0

    .line 181
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_4
    :goto_1
    return-void
.end method

.method private static redumpFilled()I
    .locals 16

    .line 243
    sget-object v0, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonCookies:Ljava/util/Set;

    monitor-enter v0

    .line 244
    :try_start_0
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    monitor-exit v0

    return v2

    .line 245
    :cond_0
    new-array v1, v2, [Ljava/lang/Long;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Long;

    .line 246
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 248
    array-length v0, v1

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v0, :cond_7

    aget-object v5, v1, v3

    .line 249
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 251
    :try_start_1
    invoke-static {v5, v6}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$UnsafeAccess;->readArtDex(J)[B

    move-result-object v7

    if-eqz v7, :cond_6

    .line 252
    array-length v8, v7

    const/16 v9, 0x70

    if-ge v8, v9, :cond_1

    goto/16 :goto_5

    .line 253
    :cond_1
    new-instance v8, Ljava/util/zip/CRC32;

    invoke-direct {v8}, Ljava/util/zip/CRC32;-><init>()V

    .line 254
    invoke-virtual {v8, v7}, Ljava/util/zip/CRC32;->update([B)V

    .line 255
    invoke-virtual {v8}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v8

    .line 257
    sget-object v9, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonCookies:Ljava/util/Set;

    monitor-enter v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 258
    :try_start_2
    sget-object v10, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonBase:Ljava/util/Map;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 259
    monitor-exit v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 260
    :try_start_3
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    goto/16 :goto_5

    .line 262
    :cond_2
    const-string v9, ""
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    const/4 v10, 0x1

    .line 264
    :try_start_4
    invoke-static {v7}, Lcn/mhook/mhook/xposed/dump/DexInspector;->inspect([B)Lcn/mhook/mhook/xposed/dump/DexInspector$Result;

    move-result-object v11

    if-eqz v11, :cond_3

    .line 266
    iget-boolean v12, v11, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->isSkeleton:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 267
    :try_start_5
    iget-object v9, v11, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->summary:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_0
    :cond_3
    move v12, v10

    .line 271
    :catchall_1
    :goto_1
    :try_start_6
    new-instance v11, Ljava/io/File;

    sget-object v13, Lcn/mhook/mhook/xposed/utils/mHookCfg;->dumpDir:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v15, "source-"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    array-length v15, v7

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "-"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "-filled.dex"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v11, v13, v14}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    invoke-static {v7, v13}, Lcn/mhook/mhook/xposed/dump/util/FileUtils;->writeByteToFile([BLjava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 274
    :try_start_7
    invoke-virtual {v11, v10, v2}, Ljava/io/File;->setReadable(ZZ)Z

    .line 275
    invoke-virtual {v11, v10, v2}, Ljava/io/File;->setWritable(ZZ)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 278
    :catchall_2
    :try_start_8
    sget-object v7, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonCookies:Ljava/util/Set;

    monitor-enter v7
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 279
    :try_start_9
    sget-object v10, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->sSkeletonBase:Ljava/util/Map;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-interface {v10, v13, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    monitor-exit v7
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    add-int/lit8 v4, v4, 0x1

    .line 282
    :try_start_a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "MemoryDexDumper \u8865\u7801\u56de\u6536 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-eqz v12, :cond_4

    .line 283
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " \u4ecd\u6709\u7a7a\u58f3(\u7ee7\u7eed\u7b49\u5f85) "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    :goto_2
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " \u65b9\u6cd5\u4f53\u5df2\u56de\u586b\u5b8c\u6574 \u2713 "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    goto :goto_2

    :goto_3
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 282
    invoke-static {v7}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 284
    const-string/jumbo v7, "\u8865\u7801\u56de\u6536"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    if-eqz v12, :cond_5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " \u5f85\u56de\u586b "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_4

    :cond_5
    const-string v9, " \u5df2\u56de\u586b\u5b8c\u6574 \u2713"

    :goto_4
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_5

    :catchall_3
    move-exception v8

    .line 280
    :try_start_b
    monitor-exit v7
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    :try_start_c
    throw v8
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_4
    move-exception v7

    .line 259
    :try_start_d
    monitor-exit v9
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    :try_start_e
    throw v7
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    :catchall_5
    move-exception v7

    .line 286
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "MemoryDexDumper \u8865\u7801\u56de\u6536 cookie=0x"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5, v6}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u5f02\u5e38 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    :cond_6
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_7
    return v4

    :catchall_6
    move-exception v1

    .line 246
    :try_start_f
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    throw v1
.end method

.method private static scanAndWriteRealApp()V
    .locals 8

    .line 639
    :try_start_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcn/mhook/mhook/xposed/utils/mHookCfg;->dumpDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 640
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 641
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 643
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 644
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, ".dex"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 647
    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_2

    goto :goto_3

    :cond_2
    const/4 v2, 0x0

    .line 650
    :try_start_1
    invoke-static {v1}, Lcn/mhook/npatch/DexScanner;->findApplicationHierarchy(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 651
    invoke-static {v1, v2}, Lcn/mhook/npatch/DexScanner;->pickRealApplication(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 654
    :catchall_0
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u771f\u5b9e Application: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v3, "(\u672a\u77e5)"

    if-eqz v2, :cond_3

    move-object v4, v2

    goto :goto_1

    :cond_3
    move-object v4, v3

    :goto_1
    :try_start_3
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 655
    const-string v4, "UTF-8"

    invoke-virtual {v1, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    new-instance v4, Ljava/io/File;

    const-string v5, "real_app.txt"

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/mhook/xposed/dump/util/FileUtils;->writeByteToFile([BLjava/lang/String;)V

    .line 656
    const-string/jumbo v0, "\u771f\u5b9eApplication"

    if-eqz v2, :cond_4

    goto :goto_2

    :cond_4
    move-object v2, v3

    :goto_2
    invoke-static {v0, v2}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :goto_3
    return-void
.end method

.method private static scheduleDumpAll()V
    .locals 2

    .line 82
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$1;

    invoke-direct {v1}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$1;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 128
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static startsWithMagic([B)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 40
    array-length v1, p0

    const/16 v2, 0x8

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 41
    :cond_0
    aget-byte v1, p0, v0

    const/16 v2, 0x64

    if-ne v1, v2, :cond_3

    const/4 v1, 0x1

    aget-byte v2, p0, v1

    const/16 v3, 0x65

    if-ne v2, v3, :cond_3

    const/4 v2, 0x2

    aget-byte v2, p0, v2

    const/16 v3, 0x78

    if-ne v2, v3, :cond_3

    const/4 v2, 0x3

    aget-byte v2, p0, v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x4

    .line 42
    aget-byte v2, p0, v2

    const/16 v3, 0x30

    if-ne v2, v3, :cond_3

    const/4 v2, 0x7

    aget-byte v2, p0, v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x5

    .line 43
    aget-byte p0, p0, v2

    const/16 v2, 0x33

    if-lt p0, v2, :cond_3

    const/16 v2, 0x39

    if-gt p0, v2, :cond_3

    return v1

    :cond_3
    :goto_0
    return v0
.end method
