.class Lcn/mhook/activity/ai/McpSettingActivity$13$1;
.super Ljava/lang/Object;
.source "McpSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/McpSettingActivity$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/ai/McpSettingActivity$13;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/McpSettingActivity$13;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 309
    iput-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity$13$1;->this$1:Lcn/mhook/activity/ai/McpSettingActivity$13;

    iput-object p2, p0, Lcn/mhook/activity/ai/McpSettingActivity$13$1;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 312
    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$13$1;->val$msg:Ljava/lang/String;

    const-string/jumbo v1, "\u8fde\u63a5\u6210\u529f"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 313
    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$13$1;->this$1:Lcn/mhook/activity/ai/McpSettingActivity$13;

    iget-object v0, v0, Lcn/mhook/activity/ai/McpSettingActivity$13;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iget-object v1, p0, Lcn/mhook/activity/ai/McpSettingActivity$13$1;->val$msg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 315
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity$13$1;->this$1:Lcn/mhook/activity/ai/McpSettingActivity$13;

    iget-object v0, v0, Lcn/mhook/activity/ai/McpSettingActivity$13;->this$0:Lcn/mhook/activity/ai/McpSettingActivity;

    iget-object v1, p0, Lcn/mhook/activity/ai/McpSettingActivity$13$1;->val$msg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
