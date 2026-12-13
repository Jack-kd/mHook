.class Lcn/mhook/fragment/page/CloudUnpackPage$3$1;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudUnpackPage$3;

.field final synthetic val$dev:Lcom/alibaba/fastjson/JSONObject;

.field final synthetic val$me:Lcom/alibaba/fastjson/JSONObject;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage$3;Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 157
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$3;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->val$dev:Lcom/alibaba/fastjson/JSONObject;

    iput-object p3, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->val$me:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 160
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$3;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudUnpackPage$3;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetalive(Lcn/mhook/fragment/page/CloudUnpackPage;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 163
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->val$dev:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_1

    const-string v1, "online"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 164
    :goto_0
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$3;

    iget-object v1, v1, Lcn/mhook/fragment/page/CloudUnpackPage$3;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgettvDevice(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v0, :cond_2

    const-string/jumbo v2, "\u4e91\u7aef\u8bbe\u5907\uff1a\u5728\u7ebf"

    goto :goto_1

    :cond_2
    const-string/jumbo v2, "\u4e91\u7aef\u8bbe\u5907\uff1a\u79bb\u7ebf"

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$3;

    iget-object v1, v1, Lcn/mhook/fragment/page/CloudUnpackPage$3;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgettvDevice(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$3;

    iget-object v2, v2, Lcn/mhook/fragment/page/CloudUnpackPage$3;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v0, :cond_3

    .line 166
    sget v0, Lcn/mhook/mhook/R$color;->md_success:I

    goto :goto_2

    :cond_3
    sget v0, Lcn/mhook/mhook/R$color;->md_danger:I

    .line 165
    :goto_2
    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 167
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$3;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudUnpackPage$3;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgettvCredits(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u79ef\u5206 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$3;

    iget-object v2, v2, Lcn/mhook/fragment/page/CloudUnpackPage$3;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object v2

    invoke-static {v2}, Lcn/mhook/cloud/CloudApi;->credits(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->val$me:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "queue"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v0

    .line 169
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$3;

    iget-object v1, v1, Lcn/mhook/fragment/page/CloudUnpackPage$3;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgettvMeta(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u5355\u4ef7 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->val$me:Lcom/alibaba/fastjson/JSONObject;

    const-string/jumbo v4, "unpack_price"

    invoke-virtual {v3, v4}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u79ef\u5206 / \u6b21 \u00b7 \u6392\u961f "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u00b7 \u7ed3\u679c\u4fdd\u7559 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;->val$me:Lcom/alibaba/fastjson/JSONObject;

    const-string v3, "retention_min"

    .line 171
    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u5206\u949f"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 169
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
