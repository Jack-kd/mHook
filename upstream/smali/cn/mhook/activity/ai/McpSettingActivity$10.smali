.class Lcn/mhook/activity/ai/McpSettingActivity$10;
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

    .line 220
    iput-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$10;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$10;->val$draft:Lcom/alibaba/fastjson/JSONObject;

    iput-object p3, p0, Lcn/mhook/activity/ai/McpSettingActivity$10;->val$target:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Ljava/lang/String;)V
    .locals 2

    .line 223
    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$10;->val$draft:Lcom/alibaba/fastjson/JSONObject;

    const-string/jumbo v1, "token"

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    iget-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$10;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$10;->val$draft:Lcom/alibaba/fastjson/JSONObject;

    iget-object v1, p0, Lcn/mhook/activity/ai/McpSettingActivity$10;->val$target:Lcom/alibaba/fastjson/JSONObject;

    invoke-static {p1, v0, v1}, Lcn/mhook/activity/ai/McpSettingActivity;->-$$Nest$mfinishAdd(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method
