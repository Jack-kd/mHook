.class Lcn/mhook/ai/AiSession$5;
.super Ljava/lang/Object;
.source "AiSession.java"

# interfaces
.implements Lcn/mhook/ai/AiClient$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/ai/AiSession;->runRound(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;ILandroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$lastChunk:[Ljava/lang/String;

.field final synthetic val$lastChunkTime:[J

.field final synthetic val$listener:Lcn/mhook/ai/AiSession$Listener;

.field final synthetic val$main:Landroid/os/Handler;

.field final synthetic val$messages:Lcom/alibaba/fastjson/JSONArray;

.field final synthetic val$retries:[I

.field final synthetic val$sameChunkCount:[I

.field final synthetic val$step:I

.field final synthetic val$tools:Lcom/alibaba/fastjson/JSONArray;

.field final synthetic val$watchdog:[Ljava/lang/Runnable;

.field final synthetic val$watchdogMs:J


# direct methods
.method constructor <init>(Landroid/os/Handler;[Ljava/lang/Runnable;J[Ljava/lang/String;[J[ILcn/mhook/ai/AiSession$Listener;ILcom/alibaba/fastjson/JSONArray;Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 148
    iput-object p1, p0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    iput-object p2, p0, Lcn/mhook/ai/AiSession$5;->val$watchdog:[Ljava/lang/Runnable;

    iput-wide p3, p0, Lcn/mhook/ai/AiSession$5;->val$watchdogMs:J

    iput-object p5, p0, Lcn/mhook/ai/AiSession$5;->val$lastChunk:[Ljava/lang/String;

    iput-object p6, p0, Lcn/mhook/ai/AiSession$5;->val$lastChunkTime:[J

    iput-object p7, p0, Lcn/mhook/ai/AiSession$5;->val$sameChunkCount:[I

    iput-object p8, p0, Lcn/mhook/ai/AiSession$5;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    iput p9, p0, Lcn/mhook/ai/AiSession$5;->val$step:I

    iput-object p10, p0, Lcn/mhook/ai/AiSession$5;->val$messages:Lcom/alibaba/fastjson/JSONArray;

    iput-object p11, p0, Lcn/mhook/ai/AiSession$5;->val$ctx:Landroid/content/Context;

    iput-object p12, p0, Lcn/mhook/ai/AiSession$5;->val$tools:Lcom/alibaba/fastjson/JSONArray;

    iput-object p13, p0, Lcn/mhook/ai/AiSession$5;->val$retries:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDelta(Ljava/lang/String;)V
    .locals 10

    .line 151
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/ai/AiSession$5;->val$watchdog:[Ljava/lang/Runnable;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 152
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/ai/AiSession$5;->val$watchdog:[Ljava/lang/Runnable;

    aget-object v1, v1, v2

    iget-wide v3, p0, Lcn/mhook/ai/AiSession$5;->val$watchdogMs:J

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    if-eqz p1, :cond_2

    .line 153
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_2

    .line 154
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 155
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 156
    iget-object v1, p0, Lcn/mhook/ai/AiSession$5;->val$lastChunk:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v5, 0x1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcn/mhook/ai/AiSession$5;->val$lastChunkTime:[J

    aget-wide v6, v1, v2

    sub-long v6, v3, v6

    const-wide/16 v8, 0xfa0

    cmp-long v1, v6, v8

    if-gez v1, :cond_0

    .line 157
    iget-object v1, p0, Lcn/mhook/ai/AiSession$5;->val$sameChunkCount:[I

    aget v6, v1, v2

    add-int/2addr v6, v5

    aput v6, v1, v2

    const/16 v1, 0xc

    if-lt v6, v1, :cond_1

    .line 159
    invoke-static {v5}, Lcn/mhook/ai/AiSession;->-$$Nest$sfputstopFlag(Z)V

    .line 162
    iget-object p1, p0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    new-instance v0, Lcn/mhook/ai/AiSession$5$1;

    invoke-direct {v0, p0}, Lcn/mhook/ai/AiSession$5$1;-><init>(Lcn/mhook/ai/AiSession$5;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 176
    :cond_0
    iget-object v1, p0, Lcn/mhook/ai/AiSession$5;->val$sameChunkCount:[I

    aput v5, v1, v2

    .line 178
    :cond_1
    iget-object v1, p0, Lcn/mhook/ai/AiSession$5;->val$lastChunk:[Ljava/lang/String;

    aput-object v0, v1, v2

    .line 179
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$lastChunkTime:[J

    aput-wide v3, v0, v2

    .line 181
    :cond_2
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    invoke-interface {v0, p1}, Lcn/mhook/ai/AiSession$Listener;->onDelta(Ljava/lang/String;)V

    return-void
.end method

.method public onDone(Ljava/lang/String;)V
    .locals 4

    .line 299
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/ai/AiSession$5;->val$watchdog:[Ljava/lang/Runnable;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_0

    .line 300
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 301
    :cond_0
    iget v0, p0, Lcn/mhook/ai/AiSession$5;->val$step:I

    invoke-static {}, Lcn/mhook/ai/AiSession;->-$$Nest$sfgetmaxSteps()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$retries:[I

    aget v0, v0, v2

    const/4 v1, 0x2

    if-ge v0, v1, :cond_1

    invoke-static {}, Lcn/mhook/ai/AiSession;->-$$Nest$sfgetstopFlag()Z

    move-result v0

    if-nez v0, :cond_1

    .line 302
    iget-object p1, p0, Lcn/mhook/ai/AiSession$5;->val$retries:[I

    aget v0, p1, v2

    add-int/lit8 v0, v0, 0x1

    aput v0, p1, v2

    .line 303
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "empty response, retrying round "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcn/mhook/ai/AiSession$5;->val$step:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$retries:[I

    aget v0, v0, v2

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/2)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AiSession"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    iget-object p1, p0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    new-instance v0, Lcn/mhook/ai/AiSession$5$3;

    invoke-direct {v0, p0}, Lcn/mhook/ai/AiSession$5$3;-><init>(Lcn/mhook/ai/AiSession$5;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 312
    :cond_1
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\n\n[AI \u7a7a\u54cd\u5e94] \u8bf7\u6c42\u8fd4\u56de HTTP 200 \u4f46\u65e0\u5185\u5bb9\uff08\u53ef\u80fd\u4e0a\u4e0b\u6587\u8fc7\u957f\u6216\u8f93\u51fa\u88ab\u622a\u65ad\uff0c\u5df2\u81ea\u52a8\u91cd\u8bd5 "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcn/mhook/ai/AiSession$5;->val$retries:[I

    aget v2, v3, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u6b21\uff09\u3002\u5efa\u8bae\u7f29\u77ed\u5206\u6790\u8303\u56f4\u6216\u5728 AI \u8bbe\u7f6e\u4e2d\u8c03\u5927 max_tokens\u3002\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcn/mhook/ai/AiSession$Listener;->onToolEvent(Ljava/lang/String;)V

    .line 314
    :cond_2
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    invoke-interface {v0, p1}, Lcn/mhook/ai/AiSession$Listener;->onDone(Ljava/lang/String;)V

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 3

    .line 319
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/ai/AiSession$5;->val$watchdog:[Ljava/lang/Runnable;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 320
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    invoke-interface {v0, p1}, Lcn/mhook/ai/AiSession$Listener;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onReasoning(Ljava/lang/String;)V
    .locals 4

    .line 186
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/ai/AiSession$5;->val$watchdog:[Ljava/lang/Runnable;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 187
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/ai/AiSession$5;->val$watchdog:[Ljava/lang/Runnable;

    aget-object v1, v1, v2

    iget-wide v2, p0, Lcn/mhook/ai/AiSession$5;->val$watchdogMs:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 188
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    invoke-interface {v0, p1}, Lcn/mhook/ai/AiSession$Listener;->onReasoning(Ljava/lang/String;)V

    return-void
.end method

.method public onToolCalls(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 3

    .line 193
    invoke-static {}, Lcn/mhook/ai/AiSession;->-$$Nest$sfgetstopFlag()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 196
    :cond_0
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/ai/AiSession$5;->val$watchdog:[Ljava/lang/Runnable;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 197
    iget v0, p0, Lcn/mhook/ai/AiSession$5;->val$step:I

    add-int/lit8 v0, v0, 0x1

    .line 198
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/mhook/ai/AiSession$5$2;

    invoke-direct {v2, p0, p1, v0}, Lcn/mhook/ai/AiSession$5$2;-><init>(Lcn/mhook/ai/AiSession$5;Lcom/alibaba/fastjson/JSONArray;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 294
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method
