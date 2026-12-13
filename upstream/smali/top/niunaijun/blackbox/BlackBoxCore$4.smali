.class Ltop/niunaijun/blackbox/BlackBoxCore$4;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackbox/BlackBoxCore;->scheduleDelayedServiceStart()V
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
    iput-object p1, p0, Ltop/niunaijun/blackbox/BlackBoxCore$4;->this$0:Ltop/niunaijun/blackbox/BlackBoxCore;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    const-string v0, "BlackBoxCore"

    const-string v1, "Executing delayed service start"

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    iget-object v0, p0, Ltop/niunaijun/blackbox/BlackBoxCore$4;->this$0:Ltop/niunaijun/blackbox/BlackBoxCore;

    invoke-virtual {v0}, Ltop/niunaijun/blackbox/BlackBoxCore;->isMainProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ltop/niunaijun/blackbox/BlackBoxCore$4;->this$0:Ltop/niunaijun/blackbox/BlackBoxCore;

    invoke-static {v0}, Ltop/niunaijun/blackbox/BlackBoxCore;->-$$Nest$misBlackProcessRunning(Ltop/niunaijun/blackbox/BlackBoxCore;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 3
    iget-object v0, p0, Ltop/niunaijun/blackbox/BlackBoxCore$4;->this$0:Ltop/niunaijun/blackbox/BlackBoxCore;

    invoke-static {v0}, Ltop/niunaijun/blackbox/BlackBoxCore;->-$$Nest$mstartBlackProcess(Ltop/niunaijun/blackbox/BlackBoxCore;)V

    :cond_0
    return-void
.end method
