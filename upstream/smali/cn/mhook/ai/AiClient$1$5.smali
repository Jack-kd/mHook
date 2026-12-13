.class Lcn/mhook/ai/AiClient$1$5;
.super Ljava/lang/Object;
.source "AiClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/ai/AiClient$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/ai/AiClient$1;

.field final synthetic val$full:Ljava/lang/StringBuilder;

.field final synthetic val$hasTool:Z

.field final synthetic val$tcArr:Lcom/alibaba/fastjson/JSONArray;


# direct methods
.method constructor <init>(Lcn/mhook/ai/AiClient$1;ZLcom/alibaba/fastjson/JSONArray;Ljava/lang/StringBuilder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 192
    iput-object p1, p0, Lcn/mhook/ai/AiClient$1$5;->this$0:Lcn/mhook/ai/AiClient$1;

    iput-boolean p2, p0, Lcn/mhook/ai/AiClient$1$5;->val$hasTool:Z

    iput-object p3, p0, Lcn/mhook/ai/AiClient$1$5;->val$tcArr:Lcom/alibaba/fastjson/JSONArray;

    iput-object p4, p0, Lcn/mhook/ai/AiClient$1$5;->val$full:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 195
    iget-boolean v0, p0, Lcn/mhook/ai/AiClient$1$5;->val$hasTool:Z

    if-eqz v0, :cond_0

    .line 196
    iget-object v0, p0, Lcn/mhook/ai/AiClient$1$5;->this$0:Lcn/mhook/ai/AiClient$1;

    iget-object v0, v0, Lcn/mhook/ai/AiClient$1;->val$listener:Lcn/mhook/ai/AiClient$Listener;

    iget-object v1, p0, Lcn/mhook/ai/AiClient$1$5;->val$tcArr:Lcom/alibaba/fastjson/JSONArray;

    invoke-interface {v0, v1}, Lcn/mhook/ai/AiClient$Listener;->onToolCalls(Lcom/alibaba/fastjson/JSONArray;)V

    return-void

    .line 198
    :cond_0
    iget-object v0, p0, Lcn/mhook/ai/AiClient$1$5;->this$0:Lcn/mhook/ai/AiClient$1;

    iget-object v0, v0, Lcn/mhook/ai/AiClient$1;->val$listener:Lcn/mhook/ai/AiClient$Listener;

    iget-object v1, p0, Lcn/mhook/ai/AiClient$1$5;->val$full:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcn/mhook/ai/AiClient$Listener;->onDone(Ljava/lang/String;)V

    return-void
.end method
