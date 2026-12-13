.class Lcn/mhook/activity/editcfg/EditHookActivity$7;
.super Ljava/lang/Object;
.source "EditHookActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditHookActivity;->initForm()V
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

    .line 150
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$7;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 153
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$7;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object p1, p1, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v0, "appPkg"

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 154
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$7;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    const-string/jumbo v0, "\u8bf7\u5148\u9009\u62e9\u5e94\u7528\u518d\u542f\u7528HOOK+"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 157
    :cond_0
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$7;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object p1, p1, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 158
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$7;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-static {p1}, Lcn/mhook/mhook/contentprovider/appCfg;->getAppCfg(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    const-string v2, "hook+"

    if-eqz v1, :cond_2

    invoke-static {p1}, Lcn/mhook/mhook/contentprovider/appCfg;->getAppCfg(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p1}, Lcn/mhook/mhook/contentprovider/appCfg;->getAppCfg(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    :goto_1
    iput-boolean v1, v0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookPlusOn:Z

    .line 159
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$7;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-boolean v0, v0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookPlusOn:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1, v2, v0}, Lcn/mhook/mhook/contentprovider/appCfg;->setAppCfg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 160
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$7;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-static {p1}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$mupdateHookPlusUI(Lcn/mhook/activity/editcfg/EditHookActivity;)V

    return-void
.end method
