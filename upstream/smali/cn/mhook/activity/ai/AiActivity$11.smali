.class Lcn/mhook/activity/ai/AiActivity$11;
.super Ljava/lang/Object;
.source "AiActivity.java"

# interfaces
.implements Lcn/mhook/ai/AiSession$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiActivity;->startAnalysis()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/AiActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/AiActivity;)V
    .locals 0

    .line 231
    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDelta(Ljava/lang/String;)V
    .locals 1

    .line 234
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {v0}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fgetaiOutput(Lcn/mhook/activity/ai/AiActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 235
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$mscrollBottom(Lcn/mhook/activity/ai/AiActivity;)V

    return-void
.end method

.method public onDone(Ljava/lang/String;)V
    .locals 5

    const-string/jumbo v0, "\u65e0\u6cd5\u8bc6\u522b\u7684\u7ed3\u679c action\uff1a"

    .line 250
    iget-object v1, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fputrunning(Lcn/mhook/activity/ai/AiActivity;Z)V

    if-eqz p1, :cond_4

    .line 251
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 255
    :try_start_0
    invoke-static {p1}, Lcn/mhook/ai/ResultParser;->parseRaw(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    .line 256
    const-string v3, "action"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 257
    const-string v4, "saveHook"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 258
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1}, Lcn/mhook/ai/ResultParser;->parseAndNormalize(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fputparsed(Lcn/mhook/activity/ai/AiActivity;Lcom/alibaba/fastjson/JSONObject;)V

    .line 259
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    const-string/jumbo v0, "\u89e3\u6790\u6210\u529f\uff1a\u53ef\u5bfc\u5165\u7684 Hook \u914d\u7f6e"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 260
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$menableActions(Lcn/mhook/activity/ai/AiActivity;)V

    return-void

    .line 261
    :cond_1
    const-string p1, "fixDone"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 262
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1, v1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fputparsed(Lcn/mhook/activity/ai/AiActivity;Lcom/alibaba/fastjson/JSONObject;)V

    .line 263
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    const-string v0, "AI \u5df2\u901a\u8fc7 MCP \u5b8c\u6210\u6539\u5305"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 264
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1, v2}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$mhandleFixDoneResult(Lcn/mhook/activity/ai/AiActivity;Lcom/alibaba/fastjson/JSONObject;)V

    return-void

    .line 265
    :cond_2
    const-string p1, "patchPlan"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 266
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1, v1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fputparsed(Lcn/mhook/activity/ai/AiActivity;Lcom/alibaba/fastjson/JSONObject;)V

    .line 267
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1, v2}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$mrenderPatchPlan(Lcn/mhook/activity/ai/AiActivity;Lcom/alibaba/fastjson/JSONObject;)V

    return-void

    .line 269
    :cond_3
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1, v1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fputparsed(Lcn/mhook/activity/ai/AiActivity;Lcom/alibaba/fastjson/JSONObject;)V

    .line 270
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 273
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {v0, v1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fputparsed(Lcn/mhook/activity/ai/AiActivity;Lcom/alibaba/fastjson/JSONObject;)V

    .line 274
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u89e3\u6790\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 3

    .line 280
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fputrunning(Lcn/mhook/activity/ai/AiActivity;Z)V

    .line 281
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AI \u8bf7\u6c42\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onReasoning(Ljava/lang/String;)V
    .locals 1

    .line 239
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {v0, p1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$mappendThinking(Lcn/mhook/activity/ai/AiActivity;Ljava/lang/String;)V

    .line 240
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$mscrollBottom(Lcn/mhook/activity/ai/AiActivity;)V

    return-void
.end method

.method public onToolEvent(Ljava/lang/String;)V
    .locals 1

    .line 245
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$11;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {v0, p1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$mappendToolEvent(Lcn/mhook/activity/ai/AiActivity;Ljava/lang/String;)V

    return-void
.end method
