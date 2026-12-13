.class Lcn/mhook/activity/ai/AiSettingActivity$7;
.super Ljava/lang/Object;
.source "AiSettingActivity.java"

# interfaces
.implements Lcn/mhook/ai/AiClient$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiSettingActivity;->testConnection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/AiSettingActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/AiSettingActivity;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity$7;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDelta(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onDone(Ljava/lang/String;)V
    .locals 3

    if-nez p1, :cond_0

    .line 128
    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 129
    :goto_0
    iget-object v0, p0, Lcn/mhook/activity/ai/AiSettingActivity$7;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u8fde\u63a5\u6210\u529f\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string/jumbo p1, "\u5df2\u54cd\u5e94"

    :cond_1
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lcn/mhook/activity/ai/AiSettingActivity;->-$$Nest$mshowResult(Lcn/mhook/activity/ai/AiSettingActivity;Ljava/lang/String;Z)V

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 3

    .line 134
    iget-object v0, p0, Lcn/mhook/activity/ai/AiSettingActivity$7;->this$0:Lcn/mhook/activity/ai/AiSettingActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u8fde\u63a5\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcn/mhook/activity/ai/AiSettingActivity;->-$$Nest$mshowResult(Lcn/mhook/activity/ai/AiSettingActivity;Ljava/lang/String;Z)V

    return-void
.end method

.method public onReasoning(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onToolCalls(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 0

    return-void
.end method
