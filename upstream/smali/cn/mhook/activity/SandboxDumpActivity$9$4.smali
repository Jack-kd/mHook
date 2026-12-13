.class Lcn/mhook/activity/SandboxDumpActivity$9$4;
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

    .line 608
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iput-object p2, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->val$zipInfo:Ljava/lang/String;

    iput p3, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->val$c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 611
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iget-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->val$zipInfo:Ljava/lang/String;

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5bfc\u51fa\u5b8c\u6210\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->val$zipInfo:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string/jumbo v1, "\u5bfc\u51fa\u5931\u8d25"

    :goto_0
    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 612
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->val$zipInfo:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u5df2\u6e05\u7406\u4e34\u65f6\u6587\u4ef6"

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 613
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetebpfMode(Lcn/mhook/activity/SandboxDumpActivity;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u5df2\u5378\u8f7d\u6c99\u7bb1\u5185\u5e94\u7528\uff0c\u91ca\u653e\u7a7a\u95f4"

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 614
    :cond_2
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetebpfMode(Lcn/mhook/activity/SandboxDumpActivity;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetsDumpLog(Lcn/mhook/activity/SandboxDumpActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetsDumpLog(Lcn/mhook/activity/SandboxDumpActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 615
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string v1, "\n\u2500\u2500\u2500\u2500 \u6c99\u7bb1\u5206\u6790\u8bca\u65ad\u65e5\u5fd7 \u2500\u2500\u2500\u2500"

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 616
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iget-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v1, v1, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetsDumpLog(Lcn/mhook/activity/SandboxDumpActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$smfilterDumpLog(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 617
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    const-string/jumbo v1, "\u2500\u2500\u2500\u2500 \u8bca\u65ad\u65e5\u5fd7(\u5df2\u968f zip \u6253\u5305 file: dump_log.txt) \u2500\u2500\u2500\u2500"

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 619
    :cond_3
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetebpfMode(Lcn/mhook/activity/SandboxDumpActivity;)Z

    move-result v0

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfputsDoneEbpf(Z)V

    .line 620
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u52a8\u6001\u5206\u6790\u5b8c\u6210\uff0c\u5171 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->val$c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a dex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 621
    iget-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->val$zipInfo:Ljava/lang/String;

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n\u5bfc\u51fa\u5b8c\u6210\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->val$zipInfo:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_4
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfputsDoneStatus(Ljava/lang/String;)V

    .line 622
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetlogBuffer(Lcn/mhook/activity/SandboxDumpActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfputsDoneLog(Ljava/lang/String;)V

    .line 623
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfgetsDoneStatus()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 624
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetlogView(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$sfgetsDoneLog()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 625
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mbringToFront(Lcn/mhook/activity/SandboxDumpActivity;)V

    .line 626
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity$9$4;->this$1:Lcn/mhook/activity/SandboxDumpActivity$9;

    iget-object v0, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mreset(Lcn/mhook/activity/SandboxDumpActivity;)V

    return-void
.end method
