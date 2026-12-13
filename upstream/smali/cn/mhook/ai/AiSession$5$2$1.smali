.class Lcn/mhook/ai/AiSession$5$2$1;
.super Ljava/lang/Object;
.source "AiSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/ai/AiSession$5$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/ai/AiSession$5$2;

.field final synthetic val$argsStr:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$raw:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/ai/AiSession$5$2;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 238
    iput-object p1, p0, Lcn/mhook/ai/AiSession$5$2$1;->this$1:Lcn/mhook/ai/AiSession$5$2;

    iput-object p2, p0, Lcn/mhook/ai/AiSession$5$2$1;->val$name:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/ai/AiSession$5$2$1;->val$raw:Ljava/lang/String;

    iput-object p4, p0, Lcn/mhook/ai/AiSession$5$2$1;->val$argsStr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 241
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$2$1;->val$name:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 244
    :cond_0
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$2$1;->this$1:Lcn/mhook/ai/AiSession$5$2;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2192 \u8c03\u7528\u5de5\u5177: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/ai/AiSession$5$2$1;->val$name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/ai/AiSession$5$2$1;->val$argsStr:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcn/mhook/ai/AiSession$Listener;->onToolEvent(Ljava/lang/String;)V

    return-void

    .line 242
    :cond_1
    :goto_0
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$2$1;->this$1:Lcn/mhook/ai/AiSession$5$2;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2192 \u8c03\u7528\u5de5\u5177: [\u540d\u79f0\u4e3a\u7a7a] "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/ai/AiSession$5$2$1;->val$raw:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcn/mhook/ai/AiSession$Listener;->onToolEvent(Ljava/lang/String;)V

    return-void
.end method
