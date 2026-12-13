.class Lcn/mhook/activity/ai/McpSettingActivity$11;
.super Ljava/lang/Object;
.source "McpSettingActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/McpSettingActivity;->deleteServer(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/McpSettingActivity;

.field final synthetic val$s:Lcom/alibaba/fastjson/JSONObject;

.field final synthetic val$servers:Lcom/alibaba/fastjson/JSONArray;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 287
    iput-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$11;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$11;->val$servers:Lcom/alibaba/fastjson/JSONArray;

    iput-object p3, p0, Lcn/mhook/activity/ai/McpSettingActivity$11;->val$s:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 290
    iget-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$11;->val$servers:Lcom/alibaba/fastjson/JSONArray;

    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$11;->val$s:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {p2, v0}, Lcom/alibaba/fastjson/JSONArray;->remove(Ljava/lang/Object;)Z

    .line 291
    iget-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$11;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$11;->val$servers:Lcom/alibaba/fastjson/JSONArray;

    invoke-static {p2, v0}, Lcn/mhook/ai/McpSetting;->saveServers(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;)V

    .line 292
    invoke-static {}, Lcn/mhook/ai/McpManager;->resetClients()V

    .line 293
    iget-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$11;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    invoke-static {p2}, Lcn/mhook/activity/ai/McpSettingActivity;->-$$Nest$mrefresh(Lcn/mhook/activity/ai/McpSettingActivity;)V

    .line 294
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
