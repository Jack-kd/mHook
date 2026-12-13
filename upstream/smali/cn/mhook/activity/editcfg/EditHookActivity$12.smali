.class Lcn/mhook/activity/editcfg/EditHookActivity$12;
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

    .line 399
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$12;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 402
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$12;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object p2, p2, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v0, "appPkg"

    invoke-virtual {p2, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$12;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v1, v1, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v2, "keyStr"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcn/mhook/mhook/contentprovider/jsonCfg;->delConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$12;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v1, p2, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$12;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v1, v1, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$mdoAddNewConfig(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
