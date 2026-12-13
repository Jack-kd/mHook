.class Lcn/mhook/rpgmv/RpgmvActivity$4$1;
.super Ljava/lang/Object;
.source "RpgmvActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/rpgmv/RpgmvActivity$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/rpgmv/RpgmvActivity$4;

.field final synthetic val$r:Lcn/mhook/rpgmv/RpgmvDetector$Result;

.field final synthetic val$sb:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Lcn/mhook/rpgmv/RpgmvActivity$4;Ljava/lang/StringBuilder;Lcn/mhook/rpgmv/RpgmvDetector$Result;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 188
    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$4;

    iput-object p2, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->val$sb:Ljava/lang/StringBuilder;

    iput-object p3, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->val$r:Lcn/mhook/rpgmv/RpgmvDetector$Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 191
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$4;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fputbusy(Lcn/mhook/rpgmv/RpgmvActivity;Z)V

    .line 192
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$4;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgettvResult(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$4;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgettvResult(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->val$sb:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 193
    :cond_0
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->val$r:Lcn/mhook/rpgmv/RpgmvDetector$Result;

    iget-boolean v0, v0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->isRpgmv:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->val$r:Lcn/mhook/rpgmv/RpgmvDetector$Result;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlEntry:Ljava/lang/String;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    .line 194
    :cond_1
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$4;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetbtnStart(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$4;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetbtnStart(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_2
    if-eqz v1, :cond_3

    .line 196
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$4;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    const-string/jumbo v1, "\u8bc6\u522b\u901a\u8fc7\uff0c\u53ef\u6267\u884c\u6ce8\u5165"

    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$mlog(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/lang/String;)V

    .line 197
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$4;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u8bc6\u522b\u4e3a "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->val$r:Lcn/mhook/rpgmv/RpgmvDetector$Result;

    iget-object v2, v2, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff0c\u53ef\u6ce8\u5165"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 200
    :cond_3
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$4;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    const-string/jumbo v1, "\u672a\u8bc6\u522b\u4e3a RPG Maker \u6e38\u620f\uff0c\u6ce8\u5165\u5df2\u7981\u7528"

    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$mlog(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/lang/String;)V

    .line 201
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4$1;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$4;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    const-string/jumbo v1, "\u672a\u8bc6\u522b\u4e3a RPG Maker \u6e38\u620f"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
