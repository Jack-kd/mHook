.class Lcn/mhook/activity/appxw/AppSetCfg$8;
.super Ljava/lang/Object;
.source "AppSetCfg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppSetCfg;->showMethodReturnDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/appxw/AppSetCfg;

.field final synthetic val$cls:Landroid/widget/EditText;

.field final synthetic val$data:Lcom/alibaba/fastjson/JSONArray;

.field final synthetic val$list:Landroid/widget/TextView;

.field final synthetic val$mth:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcn/mhook/activity/appxw/AppSetCfg;Landroid/widget/EditText;Landroid/widget/EditText;Lcom/alibaba/fastjson/JSONArray;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 380
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iput-object p2, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->val$cls:Landroid/widget/EditText;

    iput-object p3, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->val$mth:Landroid/widget/EditText;

    iput-object p4, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->val$data:Lcom/alibaba/fastjson/JSONArray;

    iput-object p5, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->val$list:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 383
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->val$cls:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 384
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->val$mth:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 385
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 389
    :cond_0
    new-instance v1, Lcom/alibaba/fastjson/JSONObject;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 390
    const-string v2, "className"

    invoke-virtual {v1, v2, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 391
    const-string p1, "methodName"

    invoke-virtual {v1, p1, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 392
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->val$data:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 393
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->val$cls:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 394
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->val$mth:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 395
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->val$list:Landroid/widget/TextView;

    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iget-object v1, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->val$data:Lcom/alibaba/fastjson/JSONArray;

    invoke-static {v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$mformatProbeList(Lcn/mhook/activity/appxw/AppSetCfg;Lcom/alibaba/fastjson/JSONArray;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 386
    :cond_1
    :goto_0
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$8;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    const-string/jumbo v0, "\u8bf7\u586b\u5199\u7c7b\u540d\u548c\u65b9\u6cd5\u540d"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
