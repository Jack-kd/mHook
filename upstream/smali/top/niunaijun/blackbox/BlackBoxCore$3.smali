.class Ltop/niunaijun/blackbox/BlackBoxCore$3;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackbox/BlackBoxCore;->scheduleProcessRecovery(II)V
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
    iput-object p1, p0, Ltop/niunaijun/blackbox/BlackBoxCore$3;->this$0:Ltop/niunaijun/blackbox/BlackBoxCore;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "BlackBoxCore"

    .line 1
    :try_start_0
    const-string v1, "Executing process recovery"

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    iget-object v1, p0, Ltop/niunaijun/blackbox/BlackBoxCore$3;->this$0:Ltop/niunaijun/blackbox/BlackBoxCore;

    invoke-static {v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->-$$Nest$mrefreshProcessContext(Ltop/niunaijun/blackbox/BlackBoxCore;)V

    .line 6
    iget-object v1, p0, Ltop/niunaijun/blackbox/BlackBoxCore$3;->this$0:Ltop/niunaijun/blackbox/BlackBoxCore;

    invoke-virtual {v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->isMainProcess()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Ltop/niunaijun/blackbox/BlackBoxCore$3;->this$0:Ltop/niunaijun/blackbox/BlackBoxCore;

    invoke-static {v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->-$$Nest$misBlackProcessRunning(Ltop/niunaijun/blackbox/BlackBoxCore;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 7
    iget-object v1, p0, Ltop/niunaijun/blackbox/BlackBoxCore$3;->this$0:Ltop/niunaijun/blackbox/BlackBoxCore;

    invoke-static {v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->-$$Nest$mstartBlackProcess(Ltop/niunaijun/blackbox/BlackBoxCore;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v1

    .line 11
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Process recovery execution failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12
    invoke-static {v1, v2, v0}, Ltop/niunaijun/blackbox/c;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    return-void
.end method
