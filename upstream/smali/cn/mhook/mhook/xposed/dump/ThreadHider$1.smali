.class Lcn/mhook/mhook/xposed/dump/ThreadHider$1;
.super Ljava/lang/Object;
.source "ThreadHider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/dump/ThreadHider;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    move v1, v0

    .line 35
    :catchall_0
    :goto_0
    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "/proc/self/task"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 36
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 38
    array-length v3, v2

    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 40
    :try_start_1
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 41
    invoke-static {v5}, Lcn/mhook/mhook/xposed/dump/ThreadHider;->-$$Nest$smreadComm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 42
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_2

    .line 43
    :cond_0
    invoke-static {v6}, Lcn/mhook/mhook/xposed/dump/ThreadHider;->-$$Nest$smisSuspicious(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 44
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/ThreadHider;->-$$Nest$sfgetPOOL()[Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcn/mhook/mhook/xposed/dump/ThreadHider;->-$$Nest$sfgetPOOL()[Ljava/lang/String;

    move-result-object v7

    array-length v7, v7

    rem-int v7, v1, v7

    aget-object v6, v6, v7

    add-int/lit8 v1, v1, 0x1

    .line 46
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5, v6}, Ltop/niunaijun/blackbox/core/NativeCore;->setThreadName(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_1
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catchall_2
    :cond_2
    const-wide/16 v2, 0xbb8

    .line 55
    :try_start_2
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method
