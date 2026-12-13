.class Lcn/mhook/activity/ai/McpSettingActivity$7;
.super Ljava/lang/Object;
.source "McpSettingActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/McpSettingActivity;->showServerMenu(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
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

    .line 151
    iput-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$7;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$7;->val$servers:Lcom/alibaba/fastjson/JSONArray;

    iput-object p3, p0, Lcn/mhook/activity/ai/McpSettingActivity$7;->val$s:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 154
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    if-nez p2, :cond_0

    .line 156
    iget-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$7;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iget-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$7;->val$servers:Lcom/alibaba/fastjson/JSONArray;

    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$7;->val$s:Lcom/alibaba/fastjson/JSONObject;

    invoke-static {p1, p2, v0}, Lcn/mhook/activity/ai/McpSettingActivity;->-$$Nest$meditServer(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V

    return-void

    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    .line 158
    iget-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$7;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iget-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$7;->val$servers:Lcom/alibaba/fastjson/JSONArray;

    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$7;->val$s:Lcom/alibaba/fastjson/JSONObject;

    invoke-static {p1, p2, v0}, Lcn/mhook/activity/ai/McpSettingActivity;->-$$Nest$mtestServer(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V

    return-void

    .line 160
    :cond_1
    iget-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$7;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iget-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$7;->val$servers:Lcom/alibaba/fastjson/JSONArray;

    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$7;->val$s:Lcom/alibaba/fastjson/JSONObject;

    invoke-static {p1, p2, v0}, Lcn/mhook/activity/ai/McpSettingActivity;->-$$Nest$mdeleteServer(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method
