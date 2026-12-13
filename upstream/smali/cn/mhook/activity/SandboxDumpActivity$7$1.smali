.class Lcn/mhook/activity/SandboxDumpActivity$7$1;
.super Ljava/lang/Object;
.source "SandboxDumpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SandboxDumpActivity$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/SandboxDumpActivity$7;

.field final synthetic val$count:I


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity$7;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 308
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$7$1;->this$1:Lcn/mhook/activity/SandboxDumpActivity$7;

    iput p2, p0, Lcn/mhook/activity/SandboxDumpActivity$7$1;->val$count:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 311
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$7$1;->this$1:Lcn/mhook/activity/SandboxDumpActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$7;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u6e05\u7406\u5b8c\u6210\uff0c\u5171\u5378\u8f7d "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcn/mhook/activity/SandboxDumpActivity$7$1;->val$count:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u4e2a\u6c99\u7bb1\u5e94\u7528"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 312
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$7$1;->this$1:Lcn/mhook/activity/SandboxDumpActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$7;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/mhook/activity/SandboxDumpActivity$7$1;->val$count:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 313
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$7$1;->this$1:Lcn/mhook/activity/SandboxDumpActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$7;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fputbusy(Lcn/mhook/activity/SandboxDumpActivity;Z)V

    .line 314
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$7$1;->this$1:Lcn/mhook/activity/SandboxDumpActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$7;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetbtnChoose(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 315
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$7$1;->this$1:Lcn/mhook/activity/SandboxDumpActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$7;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetcleanBtn(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method
