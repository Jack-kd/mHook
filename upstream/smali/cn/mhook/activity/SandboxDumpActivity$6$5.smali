.class Lcn/mhook/activity/SandboxDumpActivity$6$5;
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

.field final synthetic val$merged:I

.field final synthetic val$zipInfo:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity$6;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 242
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iput p2, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->val$merged:I

    iput-object p3, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->val$zipInfo:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 245
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5408\u5e76\u4fee\u590d\u5b8c\u6210\uff1a\u6700\u7ec8 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->val$merged:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a dex\uff08classes.dex\u2026\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 246
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iget-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->val$zipInfo:Ljava/lang/String;

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5bfc\u51fa\u5b8c\u6210\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->val$zipInfo:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string/jumbo v1, "\u5bfc\u51fa\u5931\u8d25"

    :goto_0
    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 247
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "eBPF \u5b8c\u6210\uff1a\u5408\u5e76\u4fee\u590d\u4e3a "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->val$merged:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a dex"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 249
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 250
    invoke-static {v3}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfputsDoneEbpf(Z)V

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "eBPF \u6df1\u5ea6\u8c03\u8bd5\u5b8c\u6210\uff0c\u5408\u5e76\u4fee\u590d\u540e "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->val$merged:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 252
    iget-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->val$zipInfo:Ljava/lang/String;

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n\u5bfc\u51fa\u5b8c\u6210\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->val$zipInfo:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfputsDoneStatus(Ljava/lang/String;)V

    .line 253
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetlogBuffer(Lcn/mhook/activity/SandboxDumpActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfputsDoneLog(Ljava/lang/String;)V

    .line 254
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfgetsDoneStatus()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 255
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetlogView(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfgetsDoneLog()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 256
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$6$5;->this$1:Lcn/mhook/activity/SandboxDumpActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$6;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mreset(Lcn/mhook/activity/SandboxDumpActivity;)V

    return-void
.end method
