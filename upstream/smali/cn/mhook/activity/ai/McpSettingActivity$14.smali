.class Lcn/mhook/activity/ai/McpSettingActivity$14;
.super Ljava/lang/Object;
.source "McpSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/McpSettingActivity;->probeAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/McpSettingActivity;

.field final synthetic val$servers:Lcom/alibaba/fastjson/JSONArray;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 337
    iput-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$14;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$14;->val$servers:Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 340
    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$14;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iget-object v1, p0, Lcn/mhook/activity/ai/McpSettingActivity$14;->val$servers:Lcom/alibaba/fastjson/JSONArray;

    invoke-static {v0, v1}, Lcn/mhook/ai/McpManager;->probeAndEnable(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;)V

    .line 341
    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$14;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    new-instance v1, Lcn/mhook/activity/ai/McpSettingActivity$14$1;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ai/McpSettingActivity$14$1;-><init>(Lcn/mhook/activity/ai/McpSettingActivity$14;)V

    invoke-virtual {v0, v1}, Lcn/mhook/activity/ai/McpSettingActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
