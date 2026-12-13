.class Lcn/mhook/fragment/page/CloudRegisterPage$6$1;
.super Ljava/lang/Object;
.source "CloudRegisterPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudRegisterPage$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudRegisterPage$6;

.field final synthetic val$d:Lcom/alibaba/fastjson/JSONObject;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudRegisterPage$6;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 205
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$6$1;->this$1:Lcn/mhook/fragment/page/CloudRegisterPage$6;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudRegisterPage$6$1;->val$d:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 208
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$6$1;->val$d:Lcom/alibaba/fastjson/JSONObject;

    const-string/jumbo v1, "usable"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v0

    .line 209
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$6$1;->val$d:Lcom/alibaba/fastjson/JSONObject;

    const-string v2, "ok"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 210
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$6$1;->this$1:Lcn/mhook/fragment/page/CloudRegisterPage$6;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudRegisterPage$6;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    const-string/jumbo v1, "\u9080\u8bf7\u7801\u53ef\u7528"

    sget v2, Lcn/mhook/mhook/R$color;->md_success:I

    invoke-static {v0, v1, v2}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$mhintCode(Lcn/mhook/fragment/page/CloudRegisterPage;Ljava/lang/String;I)V

    return-void

    .line 212
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$6$1;->val$d:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "error"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 214
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$6$1;->val$d:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "msg"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 216
    :cond_1
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$6$1;->this$1:Lcn/mhook/fragment/page/CloudRegisterPage$6;

    iget-object v1, v1, Lcn/mhook/fragment/page/CloudRegisterPage$6;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    if-nez v0, :cond_2

    const-string/jumbo v0, "\u9080\u8bf7\u7801\u65e0\u6548"

    :cond_2
    sget v2, Lcn/mhook/mhook/R$color;->md_danger:I

    invoke-static {v1, v0, v2}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$mhintCode(Lcn/mhook/fragment/page/CloudRegisterPage;Ljava/lang/String;I)V

    return-void
.end method
