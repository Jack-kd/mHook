.class Lcn/mhook/ai/AiSession$4;
.super Ljava/lang/Object;
.source "AiSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/ai/AiSession;->runRound(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;ILandroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$listener:Lcn/mhook/ai/AiSession$Listener;

.field final synthetic val$watchdogMs:J


# direct methods
.method constructor <init>(JLcn/mhook/ai/AiSession$Listener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 128
    iput-wide p1, p0, Lcn/mhook/ai/AiSession$4;->val$watchdogMs:J

    iput-object p3, p0, Lcn/mhook/ai/AiSession$4;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 131
    invoke-static {}, Lcn/mhook/ai/AiSession;->-$$Nest$sfgetstopFlag()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 134
    invoke-static {v0}, Lcn/mhook/ai/AiSession;->-$$Nest$sfputstopFlag(Z)V

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n\n[AI \u65e0\u54cd\u5e94] \u672c\u8f6e\u5728 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcn/mhook/ai/AiSession$4;->val$watchdogMs:J

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u79d2\u5185\u6ca1\u6709\u4efb\u4f55\u8f93\u51fa\uff0c\u5df2\u81ea\u52a8\u7ec8\u6b62\u4f1a\u8bdd\u3002\u82e5\u76ee\u6807\u5206\u6790\u786e\u5b9e\u590d\u6742\uff0c\u8bf7\u518d\u6b21\u53d1\u8d77\u5206\u6790\uff08\u53ef\u8c03\u5927 AI \u8bbe\u7f6e\u4e2d\u7684\u8d85\u65f6\uff09\u3002\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 137
    iget-object v1, p0, Lcn/mhook/ai/AiSession$4;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    invoke-interface {v1, v0}, Lcn/mhook/ai/AiSession$Listener;->onToolEvent(Ljava/lang/String;)V

    .line 138
    iget-object v0, p0, Lcn/mhook/ai/AiSession$4;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    const-string v1, ""

    invoke-interface {v0, v1}, Lcn/mhook/ai/AiSession$Listener;->onDone(Ljava/lang/String;)V

    return-void
.end method
