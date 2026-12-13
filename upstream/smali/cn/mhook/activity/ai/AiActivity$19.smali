.class Lcn/mhook/activity/ai/AiActivity$19;
.super Ljava/lang/Object;
.source "AiActivity.java"

# interfaces
.implements Lcn/mhook/ai/AiClient$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiActivity;->testConnection()V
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

    .line 753
    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity$19;->this$0:Lcn/mhook/activity/ai/AiActivity;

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

    .line 768
    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 769
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "conn ok: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XpAiTest"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 770
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$19;->this$0:Lcn/mhook/activity/ai/AiActivity;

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

    invoke-static {v0, p1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 3

    .line 775
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "conn fail: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XpAiTest"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 776
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$19;->this$0:Lcn/mhook/activity/ai/AiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u8fde\u63a5\u5931\u8d25\uff1a"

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
    .locals 0

    return-void
.end method

.method public onToolCalls(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 0

    return-void
.end method
