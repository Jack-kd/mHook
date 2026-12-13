.class Lcn/mhook/activity/ai/McpSettingActivity$8;
.super Ljava/lang/Object;
.source "McpSettingActivity.java"

# interfaces
.implements Lcn/mhook/activity/ai/McpSettingActivity$InputCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/McpSettingActivity;->promptField(ILcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/McpSettingActivity;

.field final synthetic val$draft:Lcom/alibaba/fastjson/JSONObject;

.field final synthetic val$target:Lcom/alibaba/fastjson/JSONObject;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 185
    iput-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$8;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$8;->val$draft:Lcom/alibaba/fastjson/JSONObject;

    iput-object p3, p0, Lcn/mhook/activity/ai/McpSettingActivity$8;->val$target:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Ljava/lang/String;)V
    .locals 3

    .line 188
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 189
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 192
    :cond_0
    const-string v0, "[A-Za-z0-9_]+"

    invoke-static {v0, p1}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 193
    iget-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$8;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    const-string/jumbo v0, "\u540d\u79f0\u53ea\u80fd\u5305\u542b\u5b57\u6bcd/\u6570\u5b57/\u4e0b\u5212\u7ebf"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    .line 194
    iget-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$8;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$8;->val$draft:Lcom/alibaba/fastjson/JSONObject;

    iget-object v1, p0, Lcn/mhook/activity/ai/McpSettingActivity$8;->val$target:Lcom/alibaba/fastjson/JSONObject;

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Lcn/mhook/activity/ai/McpSettingActivity;->-$$Nest$mpromptField(Lcn/mhook/activity/ai/McpSettingActivity;ILcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V

    return-void

    .line 197
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$8;->val$draft:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "name"

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    iget-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$8;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$8;->val$draft:Lcom/alibaba/fastjson/JSONObject;

    iget-object v1, p0, Lcn/mhook/activity/ai/McpSettingActivity$8;->val$target:Lcom/alibaba/fastjson/JSONObject;

    const/4 v2, 0x1

    invoke-static {p1, v2, v0, v1}, Lcn/mhook/activity/ai/McpSettingActivity;->-$$Nest$mpromptField(Lcn/mhook/activity/ai/McpSettingActivity;ILcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method
