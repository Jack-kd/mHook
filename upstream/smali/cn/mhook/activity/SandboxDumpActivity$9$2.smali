.class Lcn/mhook/activity/SandboxDumpActivity$9$2;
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

.field final synthetic val$cur:I

.field final synthetic val$remain:I


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity$9;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 570
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iput p2, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->val$cur:I

    iput p3, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->val$remain:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 573
    iget v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->val$cur:I

    const-string/jumbo v1, "\u8fd8\u5269 "

    const-string/jumbo v2, "\u6b65\u9aa4 4/4\uff1a\u6b63\u5728\u52a8\u6001\u5206\u6790... \u8fd8\u5269 "

    if-nez v0, :cond_0

    .line 574
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->val$remain:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "s\uff0c\u5c1a\u672a\u53d1\u73b0 dex\uff08\u5e94\u7528\u53ef\u80fd\u4ecd\u5728\u52a0\u8f7d\u6216\u5df2\u5d29\u6e83\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 575
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->val$remain:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "s\uff0c\u4ecd\u672a\u53d1\u73b0 dex\uff08\u5e94\u7528\u53ef\u80fd\u4ecd\u5728\u52a0\u8f7d\u6216\u5df2\u5d29\u6e83\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    return-void

    .line 577
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->val$remain:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "s\uff0c\u5df2\u53d1\u73b0 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->val$cur:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u4e2a dex\uff08\u7b49\u5f85\u7a33\u5b9a\uff09"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 578
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->val$remain:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcn/mhook/activity/SandboxDumpActivity$9$2;->val$cur:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a dex\uff08\u7b49\u5f85\u7a33\u5b9a\u540e\u81ea\u52a8\u5b8c\u6210\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    return-void
.end method
