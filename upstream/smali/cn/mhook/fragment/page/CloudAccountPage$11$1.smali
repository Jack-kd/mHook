.class Lcn/mhook/fragment/page/CloudAccountPage$11$1;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudAccountPage$11;

.field final synthetic val$d:Lcom/alibaba/fastjson/JSONObject;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudAccountPage$11;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 399
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$11$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$11;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudAccountPage$11$1;->val$d:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 402
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$11$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$11;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$11;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetetCode(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 403
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$11$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$11;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$11;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgettvCredits(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$11$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$11;

    iget-object v1, v1, Lcn/mhook/fragment/page/CloudAccountPage$11;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/cloud/CloudApi;->credits(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 404
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$11$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$11;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$11;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5145\u503c\u6210\u529f +"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudAccountPage$11$1;->val$d:Lcom/alibaba/fastjson/JSONObject;

    const-string v3, "credits"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff0c\u5f53\u524d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudAccountPage$11$1;->val$d:Lcom/alibaba/fastjson/JSONObject;

    const-string v3, "balance"

    .line 405
    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u79ef\u5206"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 404
    invoke-static {v0, v1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$mtoastUser(Lcn/mhook/fragment/page/CloudAccountPage;Ljava/lang/String;)V

    .line 406
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$11$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$11;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$11;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v0

    const-string/jumbo v1, "\u5145\u503c\u6210\u529f"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
