.class Lcn/mhook/activity/ai/McpSettingActivity$3;
.super Ljava/lang/Object;
.source "McpSettingActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/McpSettingActivity;->buildServerRow(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)Landroid/view/View;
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

    .line 70
    iput-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$3;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$3;->val$servers:Lcom/alibaba/fastjson/JSONArray;

    iput-object p3, p0, Lcn/mhook/activity/ai/McpSettingActivity$3;->val$s:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 73
    iget-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$3;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$3;->val$servers:Lcom/alibaba/fastjson/JSONArray;

    iget-object v1, p0, Lcn/mhook/activity/ai/McpSettingActivity$3;->val$s:Lcom/alibaba/fastjson/JSONObject;

    invoke-static {p1, v0, v1}, Lcn/mhook/activity/ai/McpSettingActivity;->-$$Nest$mshowServerMenu(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V

    const/4 p1, 0x1

    return p1
.end method
