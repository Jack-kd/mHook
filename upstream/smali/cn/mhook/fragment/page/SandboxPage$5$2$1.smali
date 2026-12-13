.class Lcn/mhook/fragment/page/SandboxPage$5$2$1;
.super Ljava/lang/Object;
.source "SandboxPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SandboxPage$5$2;->onTick(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcn/mhook/fragment/page/SandboxPage$5$2;

.field final synthetic val$r:I


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SandboxPage$5$2;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 199
    iput-object p1, p0, Lcn/mhook/fragment/page/SandboxPage$5$2$1;->this$2:Lcn/mhook/fragment/page/SandboxPage$5$2;

    iput p2, p0, Lcn/mhook/fragment/page/SandboxPage$5$2$1;->val$r:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 202
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$5$2$1;->this$2:Lcn/mhook/fragment/page/SandboxPage$5$2;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$5$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    const-string/jumbo v1, "\u6b65\u9aa4 2/3\uff1aeBPF \u6293\u53d6\u4e2d \u2014\u2014 \u8bf7\u4fdd\u6301\u76ee\u6807\u5e94\u7528\u5728\u524d\u53f0\u5e76\u591a\u5207\u6362\u9875\u9762"

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$msetStatus(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 205
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 206
    iget v2, p0, Lcn/mhook/fragment/page/SandboxPage$5$2$1;->val$r:I

    if-nez v2, :cond_0

    .line 209
    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$5$2$1;->this$2:Lcn/mhook/fragment/page/SandboxPage$5$2;

    iget-object v2, v2, Lcn/mhook/fragment/page/SandboxPage$5$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$5;

    iget-object v2, v2, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetebpfTimeUpToast(Lcn/mhook/fragment/page/SandboxPage;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 210
    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$5$2$1;->this$2:Lcn/mhook/fragment/page/SandboxPage$5$2;

    iget-object v2, v2, Lcn/mhook/fragment/page/SandboxPage$5$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$5;

    iget-object v2, v2, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fputebpfTimeUpToast(Lcn/mhook/fragment/page/SandboxPage;Z)V

    .line 211
    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$5$2$1;->this$2:Lcn/mhook/fragment/page/SandboxPage$5$2;

    iget-object v2, v2, Lcn/mhook/fragment/page/SandboxPage$5$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$5;

    iget-object v2, v2, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v2, v0, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fputlastEbpfToast(Lcn/mhook/fragment/page/SandboxPage;J)V

    .line 212
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$5$2$1;->this$2:Lcn/mhook/fragment/page/SandboxPage$5$2;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$5$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SandboxPage;)Landroid/app/Activity;

    move-result-object v0

    const-string v1, "eBPF \u6293\u53d6\u65f6\u95f4\u5230\uff0c\u6b63\u5728\u56de\u586b\u4fee\u590d dex\uff08\u9700\u8981\u51e0\u5206\u949f\uff0c\u8bf7\u8010\u5fc3\u7b49\u5f85\uff09..."

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 214
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    if-lez v2, :cond_1

    .line 216
    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$5$2$1;->this$2:Lcn/mhook/fragment/page/SandboxPage$5$2;

    iget-object v2, v2, Lcn/mhook/fragment/page/SandboxPage$5$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$5;

    iget-object v2, v2, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetlastEbpfToast(Lcn/mhook/fragment/page/SandboxPage;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2710

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    .line 217
    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$5$2$1;->this$2:Lcn/mhook/fragment/page/SandboxPage$5$2;

    iget-object v2, v2, Lcn/mhook/fragment/page/SandboxPage$5$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$5;

    iget-object v2, v2, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v2, v0, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fputlastEbpfToast(Lcn/mhook/fragment/page/SandboxPage;J)V

    .line 218
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$5$2$1;->this$2:Lcn/mhook/fragment/page/SandboxPage$5$2;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$5$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SandboxPage;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "eBPF \u6293\u53d6\u4e2d\uff1a\u8fd8\u5269 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/mhook/fragment/page/SandboxPage$5$2$1;->val$r:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u79d2\n\u8bf7\u4fdd\u6301\u76ee\u6807\u5e94\u7528\u5728\u524d\u53f0\u5e76\u591a\u70b9\u9875\u9762"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 220
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void
.end method
