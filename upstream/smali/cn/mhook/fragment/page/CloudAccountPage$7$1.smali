.class Lcn/mhook/fragment/page/CloudAccountPage$7$1;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudAccountPage$7;

.field final synthetic val$dR:Lcom/alibaba/fastjson/JSONObject;

.field final synthetic val$errR:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudAccountPage$7;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 212
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$7;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->val$dR:Lcom/alibaba/fastjson/JSONObject;

    iput-object p3, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->val$errR:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 215
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$7;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetbtnVipRedeem(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 216
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$7;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetbtnVipRedeem(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 217
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$7;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetbtnVipRedeem(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/TextView;

    move-result-object v0

    const-string/jumbo v1, "\u5151\u6362"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->val$dR:Lcom/alibaba/fastjson/JSONObject;

    if-nez v0, :cond_1

    .line 220
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$7;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->val$errR:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 223
    :cond_1
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$7;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetetVipCode(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 224
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$7;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetetVipCode(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 226
    :cond_2
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->val$dR:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "kind_label"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 227
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$7;

    iget-object v1, v1, Lcn/mhook/fragment/page/CloudAccountPage$7;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v0, :cond_3

    const-string v0, "VIP"

    :cond_3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u5df2\u751f\u6548 \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$7;

    iget-object v2, v2, Lcn/mhook/fragment/page/CloudAccountPage$7;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v2

    .line 228
    invoke-static {v2}, Lcn/mhook/cloud/CloudApi;->vipText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 227
    invoke-static {v1, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 229
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$7;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$mrender(Lcn/mhook/fragment/page/CloudAccountPage;)V

    .line 231
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$7$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$7;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/cloud/FeatureGate;->markStale(Landroid/content/Context;)V

    return-void
.end method
