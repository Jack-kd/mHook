.class Lcn/mhook/activity/SandboxDumpActivity$8$8;
.super Ljava/lang/Object;
.source "SandboxDumpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SandboxDumpActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/SandboxDumpActivity$8;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity$8;)V
    .locals 0

    .line 473
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$8$8;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 476
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$8;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u6b65\u9aa4 2/4\uff1a\u5b89\u88c5\u6210\u529f\uff0c\u6b63\u5728\u9759\u9ed8\u542f\u52a8\u5e94\u7528..."

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 477
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$8;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5b89\u88c5\u6210\u529f\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/SandboxDumpActivity$8$8;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v2, v2, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v2}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetcurrentPkg(Lcn/mhook/activity/SandboxDumpActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 478
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$8;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u6b63\u5728\u9759\u9ed8\u542f\u52a8\u5e94\u7528\uff08\u540e\u53f0\u8fd0\u884c\uff0c\u4e0d\u663e\u793a\u754c\u9762\uff09..."

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    return-void
.end method
