.class Lcn/mhook/activity/SandboxDumpActivity$6$6;
.super Ljava/lang/Object;
.source "SandboxDumpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SandboxDumpActivity$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/SandboxDumpActivity$6;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity$6;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$6$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 263
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string v1, "eBPF \u672a\u8131\u5230 dex\uff08\u5e94\u7528\u53ef\u80fd\u672a\u542f\u52a8\u6210\u529f\u6216\u88ab\u53cd\u8c03\u8bd5\uff09"

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 264
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mreset(Lcn/mhook/activity/SandboxDumpActivity;)V

    return-void
.end method
