.class Lcn/mhook/ai/AiSession$5$1;
.super Ljava/lang/Object;
.source "AiSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/ai/AiSession$5;->onDelta(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/ai/AiSession$5;


# direct methods
.method constructor <init>(Lcn/mhook/ai/AiSession$5;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcn/mhook/ai/AiSession$5$1;->this$0:Lcn/mhook/ai/AiSession$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 166
    :try_start_0
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$1;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/ai/AiSession$5$1;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v1, v1, Lcn/mhook/ai/AiSession$5;->val$watchdog:[Ljava/lang/Runnable;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 169
    :catchall_0
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$1;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    const-string v1, "\n\n[\u5df2\u81ea\u52a8\u7ec8\u6b62] \u68c0\u6d4b\u5230 AI \u8f93\u51fa\u9677\u5165\u91cd\u590d\u5faa\u73af\uff08\u540c\u4e00\u7247\u6bb5\u8fde\u7eed\u51fa\u73b0 12 \u6b21\uff09\uff0c\u5df2\u505c\u6b62\u4ee5\u514d\u6d6a\u8d39 token\u3002\u8bf7\u91cd\u65b0\u53d1\u8d77\u5206\u6790\u3002\n\n"

    invoke-interface {v0, v1}, Lcn/mhook/ai/AiSession$Listener;->onToolEvent(Ljava/lang/String;)V

    .line 170
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$1;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    const-string v1, ""

    invoke-interface {v0, v1}, Lcn/mhook/ai/AiSession$Listener;->onDone(Ljava/lang/String;)V

    return-void
.end method
