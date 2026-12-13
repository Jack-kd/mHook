.class Lcn/mhook/activity/SandboxDumpActivity$8$6;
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

.field final synthetic val$packer:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity$8;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 443
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$8$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iput-object p2, p0, Lcn/mhook/activity/SandboxDumpActivity$8$6;->val$packer:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 446
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$6;->val$packer:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 447
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u68c0\u6d4b\u5230\u8be5\u5e94\u7528\u4e3a\u300c"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/SandboxDumpActivity$8$6;->val$packer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\u300d\u52a0\u56fa"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 448
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u68c0\u6d4b\u5230\u52a0\u56fa\u7279\u5f81\uff1a\u8be5\u5e94\u7528\u4e3a\u300c"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/SandboxDumpActivity$8$6;->val$packer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\u300d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    goto :goto_0

    .line 450
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u672a\u68c0\u6d4b\u5230\u52a0\u56fa\u7279\u5f81\uff08\u666e\u901a\u5e94\u7528\uff09"

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 452
    :goto_0
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u6b65\u9aa4 1/4\uff1a\u6b63\u5728\u5b89\u88c5 APK \u5230\u6c99\u7bb1..."

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 453
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$8$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$8;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u5f00\u59cb\uff1a\u6b63\u5728\u5b89\u88c5 APK \u5230\u6c99\u7bb1"

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    return-void
.end method
