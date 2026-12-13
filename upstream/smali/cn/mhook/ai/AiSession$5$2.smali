.class Lcn/mhook/ai/AiSession$5$2;
.super Ljava/lang/Object;
.source "AiSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/ai/AiSession$5;->onToolCalls(Lcom/alibaba/fastjson/JSONArray;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/ai/AiSession$5;

.field final synthetic val$next:I

.field final synthetic val$toolCalls:Lcom/alibaba/fastjson/JSONArray;


# direct methods
.method constructor <init>(Lcn/mhook/ai/AiSession$5;Lcom/alibaba/fastjson/JSONArray;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 198
    iput-object p1, p0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iput-object p2, p0, Lcn/mhook/ai/AiSession$5$2;->val$toolCalls:Lcom/alibaba/fastjson/JSONArray;

    iput p3, p0, Lcn/mhook/ai/AiSession$5$2;->val$next:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 15

    .line 202
    const-string v0, "id"

    const-string v1, ""

    const-string v2, "content"

    const-string v3, "role"

    :try_start_0
    new-instance v4, Lcom/alibaba/fastjson/JSONObject;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 203
    const-string v6, "assistant"

    invoke-virtual {v4, v3, v6}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    invoke-virtual {v4, v2, v1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    iget-object v6, p0, Lcn/mhook/ai/AiSession$5$2;->val$toolCalls:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v6}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :catchall_0
    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const-string/jumbo v8, "{}"

    const-string v9, "function"

    const-string v10, "arguments"

    if-eqz v7, :cond_3

    :try_start_1
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 208
    :try_start_2
    move-object v11, v7

    check-cast v11, Lcom/alibaba/fastjson/JSONObject;

    .line 209
    invoke-virtual {v11, v9}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v11

    if-eqz v11, :cond_0

    .line 211
    invoke-virtual {v11, v10}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_2

    .line 212
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_1

    goto :goto_1

    .line 215
    :cond_1
    invoke-static {v12}, Lcom/alibaba/fastjson/JSON;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    .line 216
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v10, v12}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 213
    :cond_2
    :goto_1
    invoke-virtual {v11, v10, v8}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    .line 221
    :catchall_1
    :try_start_3
    check-cast v7, Lcom/alibaba/fastjson/JSONObject;

    .line 222
    invoke-virtual {v7, v9}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_0

    .line 223
    invoke-virtual {v7, v10, v8}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 227
    :cond_3
    :try_start_4
    const-string/jumbo v6, "tool_calls"

    iget-object v7, p0, Lcn/mhook/ai/AiSession$5$2;->val$toolCalls:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v4, v6, v7}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    iget-object v6, p0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v6, v6, Lcn/mhook/ai/AiSession$5;->val$messages:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v6, v4}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 229
    iget-object v4, p0, Lcn/mhook/ai/AiSession$5$2;->val$toolCalls:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v4}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 230
    invoke-static {}, Lcn/mhook/ai/AiSession;->-$$Nest$sfgetstopFlag()Z

    move-result v7

    if-eqz v7, :cond_4

    goto/16 :goto_5

    .line 233
    :cond_4
    check-cast v6, Lcom/alibaba/fastjson/JSONObject;

    .line 234
    invoke-virtual {v6, v9}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v7

    if-nez v7, :cond_5

    move-object v11, v1

    goto :goto_3

    .line 235
    :cond_5
    const-string v11, "name"

    invoke-virtual {v7, v11}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    :goto_3
    if-nez v7, :cond_6

    move-object v7, v8

    goto :goto_4

    .line 236
    :cond_6
    invoke-virtual {v7, v10}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 237
    :goto_4
    invoke-virtual {v6}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v12

    .line 238
    iget-object v13, p0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v13, v13, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    new-instance v14, Lcn/mhook/ai/AiSession$5$2$1;

    invoke-direct {v14, p0, v11, v12, v7}, Lcn/mhook/ai/AiSession$5$2$1;-><init>(Lcn/mhook/ai/AiSession$5$2;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v13, v14}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 248
    new-instance v12, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v12, v5}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v7, :cond_7

    .line 250
    :try_start_5
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_7

    .line 251
    invoke-static {v7}, Lcom/alibaba/fastjson/JSON;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz v7, :cond_7

    move-object v12, v7

    .line 258
    :catchall_2
    :cond_7
    :try_start_6
    iget-object v7, p0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v7, v7, Lcn/mhook/ai/AiSession$5;->val$ctx:Landroid/content/Context;

    iget-object v13, p0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v13, v13, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    iget-object v14, p0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v14, v14, Lcn/mhook/ai/AiSession$5;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    invoke-static {v7, v11, v12, v13, v14}, Lcn/mhook/ai/AiSession;->-$$Nest$smexecuteTool(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Landroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)Ljava/lang/String;

    move-result-object v7

    .line 259
    invoke-virtual {v6, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_8

    .line 260
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_9

    .line 261
    :cond_8
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "call_"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 262
    invoke-virtual {v6, v0, v11}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    :cond_9
    new-instance v6, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v6, v5}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 265
    const-string/jumbo v12, "tool"

    invoke-virtual {v6, v3, v12}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    const-string/jumbo v12, "tool_call_id"

    invoke-virtual {v6, v12, v11}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    invoke-virtual {v6, v2, v7}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    iget-object v7, p0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v7, v7, Lcn/mhook/ai/AiSession$5;->val$messages:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v7, v6}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 270
    :cond_a
    :goto_5
    invoke-static {}, Lcn/mhook/ai/AiSession;->-$$Nest$sfgetstopFlag()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 271
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    new-instance v1, Lcn/mhook/ai/AiSession$5$2$2;

    invoke-direct {v1, p0}, Lcn/mhook/ai/AiSession$5$2$2;-><init>(Lcn/mhook/ai/AiSession$5$2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6

    .line 279
    :cond_b
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    new-instance v1, Lcn/mhook/ai/AiSession$5$2$3;

    invoke-direct {v1, p0}, Lcn/mhook/ai/AiSession$5$2$3;-><init>(Lcn/mhook/ai/AiSession$5$2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception v0

    .line 286
    iget-object v1, p0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v1, v1, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    new-instance v2, Lcn/mhook/ai/AiSession$5$2$4;

    invoke-direct {v2, p0, v0}, Lcn/mhook/ai/AiSession$5$2$4;-><init>(Lcn/mhook/ai/AiSession$5$2;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_6
    return-void
.end method
