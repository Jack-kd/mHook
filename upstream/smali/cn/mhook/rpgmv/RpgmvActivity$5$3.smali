.class Lcn/mhook/rpgmv/RpgmvActivity$5$3;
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

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcn/mhook/rpgmv/RpgmvActivity$5;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 270
    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$3;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iput-object p2, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$3;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 273
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$3;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fputbusy(Lcn/mhook/rpgmv/RpgmvActivity;Z)V

    .line 274
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$3;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetbtnStart(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$3;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetbtnStart(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 275
    :cond_0
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$3;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgettvResult(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$3;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgettvResult(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string/jumbo v1, "\u6ce8\u5165\u5931\u8d25\uff0c\u89c1\u4e0b\u65b9\u65e5\u5fd7"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 276
    :cond_1
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$3;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u6ce8\u5165\u5931\u8d25: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$3;->val$t:Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$mlog(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/lang/String;)V

    .line 277
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$3;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    const-string/jumbo v1, "\u6ce8\u5165\u5931\u8d25"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
