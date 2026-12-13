.class Ltop/niunaijun/blackbox/core/system/am/BActivityManagerService$1;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackbox/core/system/am/BActivityManagerService;->initProcess(Ljava/lang/String;Ljava/lang/String;I)Ltop/niunaijun/blackbox/entity/AppConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackbox/core/system/am/BActivityManagerService;

.field final synthetic val$pr:Ltop/niunaijun/blackbox/core/system/ProcessRecord;


# direct methods
.method public constructor <init>(Ltop/niunaijun/blackbox/core/system/am/BActivityManagerService;Ltop/niunaijun/blackbox/core/system/ProcessRecord;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Ltop/niunaijun/blackbox/core/system/am/BActivityManagerService$1;->this$0:Ltop/niunaijun/blackbox/core/system/am/BActivityManagerService;

    iput-object p2, p0, Ltop/niunaijun/blackbox/core/system/am/BActivityManagerService$1;->val$pr:Ltop/niunaijun/blackbox/core/system/ProcessRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v0, "mhook-bind-app"

    const-wide/16 v1, 0x1e

    .line 1
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5
    :catchall_0
    :try_start_1
    iget-object v1, p0, Ltop/niunaijun/blackbox/core/system/am/BActivityManagerService$1;->val$pr:Ltop/niunaijun/blackbox/core/system/ProcessRecord;

    iget-object v1, v1, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->bActivityThread:Ltop/niunaijun/blackbox/core/IBActivityThread;

    if-nez v1, :cond_0

    .line 6
    const-string v1, "bActivityThread == null, skip bind"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 9
    :cond_0
    const-string v1, "bindApplication() start"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    iget-object v1, p0, Ltop/niunaijun/blackbox/core/system/am/BActivityManagerService$1;->val$pr:Ltop/niunaijun/blackbox/core/system/ProcessRecord;

    iget-object v1, v1, Ltop/niunaijun/blackbox/core/system/ProcessRecord;->bActivityThread:Ltop/niunaijun/blackbox/core/IBActivityThread;

    invoke-interface {v1}, Ltop/niunaijun/blackbox/core/IBActivityThread;->bindApplication()V

    .line 11
    const-string v1, "bindApplication() done"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    .line 13
    const-string v2, "bindApplication() failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
