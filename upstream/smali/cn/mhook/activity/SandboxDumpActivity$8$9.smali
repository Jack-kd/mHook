.class Lcn/mhook/activity/SandboxDumpActivity$8$9;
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

    .line 485
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$8$9;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 488
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$9;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u8fdb\u7a0b\u542f\u52a8\u5931\u8d25\uff08\u53ef\u80fd\u662f\u52a0\u56fa\u5e94\u7528\u65e0\u6cd5\u5728\u6c99\u7bb1\u8fd0\u884c\uff09"

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 489
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$9;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u9519\u8bef\uff1a\u5e94\u7528\u8fdb\u7a0b\u542f\u52a8\u5931\u8d25"

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 490
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$9;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u5df2\u5378\u8f7d\u6c99\u7bb1\u5185\u5e94\u7528\uff0c\u91ca\u653e\u7a7a\u95f4"

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 491
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$9;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mreset(Lcn/mhook/activity/SandboxDumpActivity;)V

    return-void
.end method
