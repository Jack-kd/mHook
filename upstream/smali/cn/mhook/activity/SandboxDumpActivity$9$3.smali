.class Lcn/mhook/activity/SandboxDumpActivity$9$3;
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


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity$9;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 588
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$9$3;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iput p2, p0, Lcn/mhook/activity/SandboxDumpActivity$9$3;->val$c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 591
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$3;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u6b63\u5728\u6253\u5305\u5bfc\u51fa zip..."

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 592
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$3;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u52a8\u6001\u5206\u6790\u5b8c\u6210\uff1a\u5171 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/mhook/activity/SandboxDumpActivity$9$3;->val$c:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a dex"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 593
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$3;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u6b63\u5728\u6253\u5305\u5bfc\u51fa\u5230 Download..."

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    return-void
.end method
