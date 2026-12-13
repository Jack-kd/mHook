.class Lcn/mhook/activity/SandboxDumpActivity$8$10;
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

    .line 496
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$8$10;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 499
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$10;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u6b65\u9aa4 3/4\uff1a\u5e94\u7528\u5df2\u542f\u52a8\uff0c\u6b63\u5728\u52a0\u8f7d dex..."

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 500
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$10;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u5e94\u7528\u8fdb\u7a0b\u5df2\u542f\u52a8\uff0c\u7b49\u5f85 dex \u52a0\u8f7d\u5e76\u5f00\u59cb\u5206\u6790..."

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    return-void
.end method
