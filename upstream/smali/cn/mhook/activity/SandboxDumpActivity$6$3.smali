.class Lcn/mhook/activity/SandboxDumpActivity$6$3;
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

.field final synthetic val$n:I


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity$6;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 215
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$6$3;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iput p2, p0, Lcn/mhook/activity/SandboxDumpActivity$6$3;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 218
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$3;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u6b65\u9aa4 3/3\uff1a\u6b63\u5728\u68c0\u6d4b/\u53bb\u91cd/\u5408\u5e76/\u4fee\u590d dex..."

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 219
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$3;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "eBPF \u5171\u6293\u53d6 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/mhook/activity/SandboxDumpActivity$6$3;->val$n:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a dex\uff0c\u5f00\u59cb\u68c0\u6d4b\u53bb\u91cd + \u5408\u5e76\u4fee\u590d..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    return-void
.end method
