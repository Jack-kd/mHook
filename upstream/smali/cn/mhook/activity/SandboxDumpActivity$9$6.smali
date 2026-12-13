.class Lcn/mhook/activity/SandboxDumpActivity$9$6;
.super Ljava/lang/Object;
.source "SandboxDumpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SandboxDumpActivity$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

.field final synthetic val$c:I

.field final synthetic val$zipInfo:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity$9;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 650
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iput-object p2, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->val$zipInfo:Ljava/lang/String;

    iput p3, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->val$c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 653
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iget-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->val$zipInfo:Ljava/lang/String;

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5bfc\u51fa\u5b8c\u6210\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->val$zipInfo:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string/jumbo v1, "\u5bfc\u51fa\u5931\u8d25"

    :goto_0
    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 654
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->val$zipInfo:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u5df2\u6e05\u7406\u5e94\u7528\u76ee\u5f55\u4e2d\u7684\u4e34\u65f6\u52a8\u6001\u5206\u6790\u6587\u4ef6"

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 655
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u5df2\u5378\u8f7d\u6c99\u7bb1\u5185\u5e94\u7528\uff0c\u91ca\u653e\u7a7a\u95f4"

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 656
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u8d85\u65f6\u7ed3\u675f\uff0c\u5171\u53d1\u73b0 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->val$c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a dex\uff08\u52a0\u56fa\u5e94\u7528\u53ef\u80fd\u65e0\u6cd5\u5728\u6c99\u7bb1\u8fd0\u884c\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 657
    iget-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->val$zipInfo:Ljava/lang/String;

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n\u5bfc\u51fa\u5b8c\u6210\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->val$zipInfo:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfputsDoneStatus(Ljava/lang/String;)V

    .line 658
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetlogBuffer(Lcn/mhook/activity/SandboxDumpActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfputsDoneLog(Ljava/lang/String;)V

    .line 659
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfgetsDoneStatus()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 660
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetlogView(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfgetsDoneLog()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 661
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mbringToFront(Lcn/mhook/activity/SandboxDumpActivity;)V

    .line 662
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$6;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mreset(Lcn/mhook/activity/SandboxDumpActivity;)V

    return-void
.end method
