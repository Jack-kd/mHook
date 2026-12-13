.class Lcn/mhook/fragment/page/CloudAccountPage$8$1;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudAccountPage$8;

.field final synthetic val$d:Lcom/alibaba/fastjson/JSONObject;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudAccountPage$8;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 251
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$8$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$8;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudAccountPage$8$1;->val$d:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 254
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$8$1;->val$d:Lcom/alibaba/fastjson/JSONObject;

    const-string/jumbo v1, "user"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 256
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$8$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$8;

    iget-object v1, v1, Lcn/mhook/fragment/page/CloudAccountPage$8;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgettvUser(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/TextView;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 257
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$8$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$8;

    iget-object v1, v1, Lcn/mhook/fragment/page/CloudAccountPage$8;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    const-string v2, "role"

    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$msetRole(Lcn/mhook/fragment/page/CloudAccountPage;Ljava/lang/String;)V

    .line 259
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$8$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$8;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$8;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgettvCredits(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$8$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$8;

    iget-object v1, v1, Lcn/mhook/fragment/page/CloudAccountPage$8;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/cloud/CloudApi;->credits(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 260
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$8$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$8;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$8;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$mrender(Lcn/mhook/fragment/page/CloudAccountPage;)V

    return-void
.end method
