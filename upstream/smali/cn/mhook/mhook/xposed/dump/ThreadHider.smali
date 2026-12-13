.class public Lcn/mhook/mhook/xposed/dump/ThreadHider;
.super Ljava/lang/Object;
.source "ThreadHider.java"


# static fields
.field private static final POOL:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "ThreadHider"

.field private static volatile sStarted:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetPOOL()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcn/mhook/mhook/xposed/dump/ThreadHider;->POOL:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smisSuspicious(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/ThreadHider;->isSuspicious(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smreadComm(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/ThreadHider;->readComm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0xf

    .line 19
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "FinalizerDaemon"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "HeapTaskDaemon"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "ReferenceQueueDaemon"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Binder:1"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "Binder:2"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "RenderThread"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Jit thread pool"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Signal Catcher"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "hwuiTask1"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "hwuiTask2"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "OkHttp"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "AsyncTask #1"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "ThreadPoolWorker1"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "ThreadPoolWorker2"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "SharedPreferences"

    aput-object v2, v0, v1

    sput-object v0, Lcn/mhook/mhook/xposed/dump/ThreadHider;->POOL:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isSuspicious(Ljava/lang/String;)Z
    .locals 2

    .line 65
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 66
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 67
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 68
    const-string v1, "sandbox"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "blackbox"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string/jumbo v1, "va_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string/jumbo v1, "xposed"

    .line 69
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "dumper"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "crashmonitor"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "niunaijun"

    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "mhook"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "applaunch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "hook"

    .line 71
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 74
    :cond_1
    const-string v0, "Thread-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static readComm(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, "/proc/self/task/"

    const/4 v1, 0x0

    .line 79
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/comm"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/16 p0, 0x20

    .line 80
    new-array p0, p0, [B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 83
    :try_start_1
    invoke-virtual {v2, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 85
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    if-gtz v0, :cond_0

    return-object v1

    .line 88
    :cond_0
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3, v0}, Ljava/lang/String;-><init>([BII)V

    return-object v2

    :catchall_0
    move-exception p0

    .line 85
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 86
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-object v1
.end method

.method public static start()V
    .locals 2

    .line 27
    sget-boolean v0, Lcn/mhook/mhook/xposed/dump/ThreadHider;->sStarted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 28
    sput-boolean v0, Lcn/mhook/mhook/xposed/dump/ThreadHider;->sStarted:Z

    .line 29
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/mhook/xposed/dump/ThreadHider$1;

    invoke-direct {v1}, Lcn/mhook/mhook/xposed/dump/ThreadHider$1;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 60
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 61
    const-string v0, "ThreadHider"

    const-string v1, "ThreadHider started"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
