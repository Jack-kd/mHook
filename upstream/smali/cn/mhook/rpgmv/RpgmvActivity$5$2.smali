.class Lcn/mhook/rpgmv/RpgmvActivity$5$2;
.super Ljava/lang/Object;
.source "RpgmvActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/rpgmv/RpgmvActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

.field final synthetic val$exported:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/rpgmv/RpgmvActivity$5;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 254
    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iput-object p2, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->val$exported:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 257
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fputbusy(Lcn/mhook/rpgmv/RpgmvActivity;Z)V

    .line 258
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetbtnStart(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetbtnStart(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 259
    :cond_0
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgettvResult(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgettvResult(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string/jumbo v1, "\u6ce8\u5165\u5b8c\u6210\uff0c\u89c1\u4e0b\u65b9\u65e5\u5fd7"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 260
    :cond_1
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->val$exported:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 261
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5df2\u8f93\u51fa: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->val$exported:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$mlog(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/lang/String;)V

    .line 262
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->val$exported:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 264
    :cond_2
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    const-string/jumbo v1, "\u8f93\u51fa\u5931\u8d25\uff08\u89c1\u65e5\u5fd7\uff09"

    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$mlog(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/lang/String;)V

    .line 265
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$2;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    const-string/jumbo v1, "\u8f93\u51fa\u5931\u8d25\uff0c\u8bf7\u67e5\u770b\u65e5\u5fd7"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
