.class Lcn/mhook/activity/editcfg/EditHookActivity$13;
.super Ljava/lang/Object;
.source "EditHookActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditHookActivity;->saveCfg()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/editcfg/EditHookActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/editcfg/EditHookActivity;)V
    .locals 0

    .line 391
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$13;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 394
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$13;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object p2, p2, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$13;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v0, v0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5ToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "keyStr"

    invoke-virtual {p2, v1, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 395
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$13;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v0, p2, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v2, "appPkg"

    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$13;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v2, v2, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v2, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$mdoAddNewConfig(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
