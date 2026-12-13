.class Ltop/niunaijun/blackbox/BlackBoxCore$6;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackbox/BlackBoxCore;->scheduleServerProcessRecovery(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackbox/BlackBoxCore;


# direct methods
.method public constructor <init>(Ltop/niunaijun/blackbox/BlackBoxCore;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ltop/niunaijun/blackbox/BlackBoxCore$6;->this$0:Ltop/niunaijun/blackbox/BlackBoxCore;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "BlackBoxCore"

    .line 1
    :try_start_0
    const-string v1, "Executing server process recovery"

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    iget-object v1, p0, Ltop/niunaijun/blackbox/BlackBoxCore$6;->this$0:Ltop/niunaijun/blackbox/BlackBoxCore;

    invoke-static {v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->-$$Nest$mrefreshServerProcessContext(Ltop/niunaijun/blackbox/BlackBoxCore;)V

    .line 6
    iget-object v1, p0, Ltop/niunaijun/blackbox/BlackBoxCore$6;->this$0:Ltop/niunaijun/blackbox/BlackBoxCore;

    invoke-virtual {v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->isServerProcess()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Ltop/niunaijun/blackbox/BlackBoxCore$6;->this$0:Ltop/niunaijun/blackbox/BlackBoxCore;

    invoke-static {v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->-$$Nest$fgetmClientConfiguration(Ltop/niunaijun/blackbox/BlackBoxCore;)Ltop/niunaijun/blackbox/app/configuration/ClientConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Ltop/niunaijun/blackbox/app/configuration/ClientConfiguration;->isEnableDaemonService()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 7
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 8
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getContext()Landroid/content/Context;

    move-result-object v2

    const-class v3, Ltop/niunaijun/blackbox/core/system/DaemonService;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const/high16 v2, 0x10000000

    .line 9
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 11
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isOreo()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 12
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void

    .line 14
    :cond_0
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v1

    .line 19
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Server process recovery execution failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    invoke-static {v1, v2, v0}, Ltop/niunaijun/blackbox/c;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    return-void
.end method
