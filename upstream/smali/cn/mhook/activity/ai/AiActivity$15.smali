.class Lcn/mhook/activity/ai/AiActivity$15;
.super Ljava/lang/Object;
.source "AiActivity.java"

# interfaces
.implements Lcn/mhook/ai/AiSession$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiActivity;->startFix()V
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

    .line 462
    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity$15;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDelta(Ljava/lang/String;)V
    .locals 1

    .line 465
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$15;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {v0}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fgetaiOutput(Lcn/mhook/activity/ai/AiActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 466
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$15;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$mscrollBottom(Lcn/mhook/activity/ai/AiActivity;)V

    return-void
.end method

.method public onDone(Ljava/lang/String;)V
    .locals 3

    .line 481
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$15;->this$0:Lcn/mhook/activity/ai/AiActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fputrunning(Lcn/mhook/activity/ai/AiActivity;Z)V

    .line 483
    :try_start_0
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$15;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1}, Lcn/mhook/ai/ResultParser;->parseRaw(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$mhandleFixDoneResult(Lcn/mhook/activity/ai/AiActivity;Lcom/alibaba/fastjson/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 485
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$15;->this$0:Lcn/mhook/activity/ai/AiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u89e3\u6790\u6539\u5305\u7ed3\u679c\u5931\u8d25\uff1a"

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

.method public onError(Ljava/lang/Throwable;)V
    .locals 3

    .line 491
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$15;->this$0:Lcn/mhook/activity/ai/AiActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$fputrunning(Lcn/mhook/activity/ai/AiActivity;Z)V

    .line 492
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$15;->this$0:Lcn/mhook/activity/ai/AiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u6539\u5305\u5931\u8d25\uff1a"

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

    .line 470
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$15;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {v0, p1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$mappendThinking(Lcn/mhook/activity/ai/AiActivity;Ljava/lang/String;)V

    .line 471
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$15;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$mscrollBottom(Lcn/mhook/activity/ai/AiActivity;)V

    return-void
.end method

.method public onToolEvent(Ljava/lang/String;)V
    .locals 1

    .line 476
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$15;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-static {v0, p1}, Lcn/mhook/activity/ai/AiActivity;->-$$Nest$mappendToolEvent(Lcn/mhook/activity/ai/AiActivity;Ljava/lang/String;)V

    return-void
.end method
