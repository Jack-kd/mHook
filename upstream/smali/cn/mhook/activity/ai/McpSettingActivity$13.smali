.class Lcn/mhook/activity/ai/McpSettingActivity$13;
.super Ljava/lang/Object;
.source "McpSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/McpSettingActivity;->testServer(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/McpSettingActivity;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$token:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/McpSettingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 305
    iput-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$13;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$13;->val$name:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/activity/ai/McpSettingActivity$13;->val$url:Ljava/lang/String;

    iput-object p4, p0, Lcn/mhook/activity/ai/McpSettingActivity$13;->val$token:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 308
    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$13;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iget-object v1, p0, Lcn/mhook/activity/ai/McpSettingActivity$13;->val$name:Ljava/lang/String;

    iget-object v2, p0, Lcn/mhook/activity/ai/McpSettingActivity$13;->val$url:Ljava/lang/String;

    iget-object v3, p0, Lcn/mhook/activity/ai/McpSettingActivity$13;->val$token:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcn/mhook/activity/ai/McpSettingActivity;->-$$Nest$mdoTest(Lcn/mhook/activity/ai/McpSettingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 309
    iget-object v1, p0, Lcn/mhook/activity/ai/McpSettingActivity$13;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    new-instance v2, Lcn/mhook/activity/ai/McpSettingActivity$13$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/ai/McpSettingActivity$13$1;-><init>(Lcn/mhook/activity/ai/McpSettingActivity$13;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcn/mhook/activity/ai/McpSettingActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
