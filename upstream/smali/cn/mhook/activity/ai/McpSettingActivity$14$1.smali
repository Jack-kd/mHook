.class Lcn/mhook/activity/ai/McpSettingActivity$14$1;
.super Ljava/lang/Object;
.source "McpSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/McpSettingActivity$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/ai/McpSettingActivity$14;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/McpSettingActivity$14;)V
    .locals 0

    .line 341
    iput-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$14$1;->this$1:Lcn/mhook/activity/ai/McpSettingActivity$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 344
    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$14$1;->this$1:Lcn/mhook/activity/ai/McpSettingActivity$14;

    iget-object v0, v0, Lcn/mhook/activity/ai/McpSettingActivity$14;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iget-object v1, p0, Lcn/mhook/activity/ai/McpSettingActivity$14$1;->this$1:Lcn/mhook/activity/ai/McpSettingActivity$14;

    iget-object v1, v1, Lcn/mhook/activity/ai/McpSettingActivity$14;->val$servers:Lcom/alibaba/fastjson/JSONArray;

    invoke-static {v0, v1}, Lcn/mhook/ai/McpSetting;->saveServers(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;)V

    .line 345
    invoke-static {}, Lcn/mhook/ai/McpManager;->resetClients()V

    .line 346
    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$14$1;->this$1:Lcn/mhook/activity/ai/McpSettingActivity$14;

    iget-object v0, v0, Lcn/mhook/activity/ai/McpSettingActivity$14;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    invoke-static {v0}, Lcn/mhook/activity/ai/McpSettingActivity;->-$$Nest$mrefresh(Lcn/mhook/activity/ai/McpSettingActivity;)V

    .line 347
    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$14$1;->this$1:Lcn/mhook/activity/ai/McpSettingActivity$14;

    iget-object v0, v0, Lcn/mhook/activity/ai/McpSettingActivity$14;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    const-string/jumbo v1, "\u63a2\u6d4b\u5b8c\u6210\uff0c\u53ef\u7528\u540e\u7aef\u5df2\u542f\u7528"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
