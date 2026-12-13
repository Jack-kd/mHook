.class Lcn/mhook/ai/AiClient$1;
.super Ljava/lang/Object;
.source "AiClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/ai/AiClient;->complete(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;Lcn/mhook/ai/AiClient$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$listener:Lcn/mhook/ai/AiClient$Listener;

.field final synthetic val$main:Landroid/os/Handler;

.field final synthetic val$messages:Lcom/alibaba/fastjson/JSONArray;

.field final synthetic val$tools:Lcom/alibaba/fastjson/JSONArray;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;Landroid/os/Handler;Lcn/mhook/ai/AiClient$Listener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 54
    iput-object p1, p0, Lcn/mhook/ai/AiClient$1;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcn/mhook/ai/AiClient$1;->val$messages:Lcom/alibaba/fastjson/JSONArray;

    iput-object p3, p0, Lcn/mhook/ai/AiClient$1;->val$tools:Lcom/alibaba/fastjson/JSONArray;

    iput-object p4, p0, Lcn/mhook/ai/AiClient$1;->val$main:Landroid/os/Handler;

    iput-object p5, p0, Lcn/mhook/ai/AiClient$1;->val$listener:Lcn/mhook/ai/AiClient$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    move-object/from16 v1, p0

    const-string v0, ": "

    const-string v2, "HTTP "

    const-string v3, "Bearer "

    .line 57
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-static {v4}, Lcn/mhook/ai/AiClient;->-$$Nest$sfputrunningThread(Ljava/lang/Thread;)V

    .line 58
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 59
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 62
    :try_start_0
    iget-object v7, v1, Lcn/mhook/ai/AiClient$1;->val$ctx:Landroid/content/Context;

    invoke-static {v7}, Lcn/mhook/ai/AiSetting;->baseUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcn/mhook/ai/AiClient;->-$$Nest$smbuildEndpoint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 63
    new-instance v8, Lcom/alibaba/fastjson/JSONObject;

    const/4 v9, 0x1

    invoke-direct {v8, v9}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 64
    const-string v10, "model"

    iget-object v11, v1, Lcn/mhook/ai/AiClient$1;->val$ctx:Landroid/content/Context;

    invoke-static {v11}, Lcn/mhook/ai/AiSetting;->model(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    const-string/jumbo v10, "stream"

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    const-string/jumbo v10, "temperature"

    const-wide v11, 0x3fc999999999999aL    # 0.2

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    const-string v10, "max_tokens"

    iget-object v11, v1, Lcn/mhook/ai/AiClient$1;->val$ctx:Landroid/content/Context;

    invoke-static {v11}, Lcn/mhook/ai/AiSetting;->maxTokens(Landroid/content/Context;)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    const-string v10, "messages"

    iget-object v11, v1, Lcn/mhook/ai/AiClient$1;->val$messages:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v8, v10, v11}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    iget-object v10, v1, Lcn/mhook/ai/AiClient$1;->val$tools:Lcom/alibaba/fastjson/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-eqz v10, :cond_0

    :try_start_1
    invoke-virtual {v10}, Lcom/alibaba/fastjson/JSONArray;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_0

    .line 70
    const-string/jumbo v10, "tools"

    iget-object v11, v1, Lcn/mhook/ai/AiClient$1;->val$tools:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v8, v10, v11}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    const/4 v7, 0x0

    :goto_0
    const/16 v16, 0x0

    goto/16 :goto_c

    .line 73
    :cond_0
    :goto_1
    :try_start_2
    new-instance v10, Ljava/net/URL;

    invoke-direct {v10, v7}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v7

    check-cast v7, Ljava/net/HttpURLConnection;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 74
    :try_start_3
    invoke-static {v7}, Lcn/mhook/ai/AiClient;->-$$Nest$sfputactiveConn(Ljava/net/HttpURLConnection;)V

    .line 75
    const-string v10, "POST"

    invoke-virtual {v7, v10}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 76
    iget-object v10, v1, Lcn/mhook/ai/AiClient$1;->val$ctx:Landroid/content/Context;

    invoke-static {v10}, Lcn/mhook/ai/AiSetting;->timeout(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v7, v10}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 77
    iget-object v10, v1, Lcn/mhook/ai/AiClient$1;->val$ctx:Landroid/content/Context;

    invoke-static {v10}, Lcn/mhook/ai/AiSetting;->timeout(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v7, v10}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 78
    const-string v10, "Content-Type"

    const-string v11, "application/json"

    invoke-virtual {v7, v10, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    const-string v10, "Accept"

    const-string/jumbo v11, "text/event-stream"

    invoke-virtual {v7, v10, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    iget-object v10, v1, Lcn/mhook/ai/AiClient$1;->val$ctx:Landroid/content/Context;

    invoke-static {v10}, Lcn/mhook/ai/AiSetting;->apiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_1

    .line 81
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_1

    .line 82
    const-string v11, "Authorization"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v11, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    :cond_1
    invoke-virtual {v7, v9}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 85
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    .line 86
    invoke-virtual {v8}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v8

    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v8, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/io/OutputStream;->write([B)V

    .line 87
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V

    .line 88
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 90
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    const/16 v8, 0xc8

    if-eq v3, v8, :cond_4

    const/16 v5, 0x190

    if-lt v3, v5, :cond_2

    .line 92
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v5

    goto :goto_2

    :cond_2
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    :goto_2
    invoke-static {v5}, Lcn/mhook/ai/AiClient;->-$$Nest$smreadStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v5

    .line 93
    new-instance v8, Ljava/io/IOException;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v0, ""

    goto :goto_3

    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 96
    :cond_4
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 98
    :catchall_1
    :cond_5
    :goto_4
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    const-string v3, "AiClient"

    if-eqz v2, :cond_12

    .line 99
    :try_start_4
    invoke-static {}, Lcn/mhook/ai/AiClient;->-$$Nest$sfgetstopFlag()Z

    move-result v8

    if-eqz v8, :cond_6

    goto/16 :goto_9

    .line 102
    :cond_6
    const-string v8, "data:"

    invoke-virtual {v2, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_7

    goto :goto_4

    :cond_7
    const/4 v8, 0x5

    .line 105
    invoke-virtual {v2, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 106
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_5

    const-string v8, "[DONE]"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-eqz v8, :cond_8

    goto :goto_4

    .line 110
    :cond_8
    :try_start_5
    invoke-static {v2}, Lcom/alibaba/fastjson/JSON;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    .line 111
    const-string v8, "choices"

    invoke-virtual {v2, v8}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_11

    .line 112
    invoke-virtual {v2}, Lcom/alibaba/fastjson/JSONArray;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_9

    goto/16 :goto_8

    :cond_9
    const/4 v8, 0x0

    .line 115
    invoke-virtual {v2, v8}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    .line 116
    const-string v10, "message"

    invoke-virtual {v2, v10}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v10
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 117
    const-string/jumbo v11, "tool_calls"

    const-string v12, "reasoning_content"

    const-string v13, "content"

    if-eqz v10, :cond_d

    .line 118
    :try_start_6
    invoke-virtual {v10, v13}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_a

    .line 119
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_a

    .line 120
    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    iget-object v15, v1, Lcn/mhook/ai/AiClient$1;->val$main:Landroid/os/Handler;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    const/16 v16, 0x0

    :try_start_7
    new-instance v6, Lcn/mhook/ai/AiClient$1$1;

    invoke-direct {v6, v1, v14}, Lcn/mhook/ai/AiClient$1$1;-><init>(Lcn/mhook/ai/AiClient$1;Ljava/lang/String;)V

    invoke-virtual {v15, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5

    :cond_a
    const/16 v16, 0x0

    .line 129
    :goto_5
    invoke-virtual {v10, v12}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_b

    .line 130
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_b

    .line 132
    iget-object v14, v1, Lcn/mhook/ai/AiClient$1;->val$main:Landroid/os/Handler;

    new-instance v15, Lcn/mhook/ai/AiClient$1$2;

    invoke-direct {v15, v1, v6}, Lcn/mhook/ai/AiClient$1$2;-><init>(Lcn/mhook/ai/AiClient$1;Ljava/lang/String;)V

    invoke-virtual {v14, v15}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 139
    :cond_b
    invoke-virtual {v10, v11}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_c

    .line 141
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "stream message tool_calls="

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v6}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    invoke-virtual {v6}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 143
    check-cast v10, Lcom/alibaba/fastjson/JSONObject;

    invoke-static {v5, v10, v9}, Lcn/mhook/ai/AiClient;->-$$Nest$smaddToolCall(Ljava/util/Map;Lcom/alibaba/fastjson/JSONObject;Z)V

    goto :goto_6

    .line 146
    :cond_c
    const-string v6, "finish_reason"

    invoke-virtual {v2, v6}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_e

    goto/16 :goto_a

    :cond_d
    const/16 v16, 0x0

    .line 150
    :cond_e
    const-string v6, "delta"

    invoke-virtual {v2, v6}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 152
    invoke-virtual {v2, v13}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_f

    .line 153
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_f

    .line 154
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    iget-object v10, v1, Lcn/mhook/ai/AiClient$1;->val$main:Landroid/os/Handler;

    new-instance v13, Lcn/mhook/ai/AiClient$1$3;

    invoke-direct {v13, v1, v6}, Lcn/mhook/ai/AiClient$1$3;-><init>(Lcn/mhook/ai/AiClient$1;Ljava/lang/String;)V

    invoke-virtual {v10, v13}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 163
    :cond_f
    invoke-virtual {v2, v12}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_10

    .line 164
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_10

    .line 166
    iget-object v10, v1, Lcn/mhook/ai/AiClient$1;->val$main:Landroid/os/Handler;

    new-instance v12, Lcn/mhook/ai/AiClient$1$4;

    invoke-direct {v12, v1, v6}, Lcn/mhook/ai/AiClient$1$4;-><init>(Lcn/mhook/ai/AiClient$1;Ljava/lang/String;)V

    invoke-virtual {v10, v12}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 173
    :cond_10
    invoke-virtual {v2, v11}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 175
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "stream delta tool_calls="

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v2}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    invoke-virtual {v2}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 177
    check-cast v3, Lcom/alibaba/fastjson/JSONObject;

    invoke-static {v5, v3, v8}, Lcn/mhook/ai/AiClient;->-$$Nest$smaddToolCall(Ljava/util/Map;Lcom/alibaba/fastjson/JSONObject;Z)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_7

    :catchall_2
    :cond_11
    :goto_8
    const/16 v16, 0x0

    goto/16 :goto_4

    :cond_12
    :goto_9
    const/16 v16, 0x0

    .line 184
    :goto_a
    :try_start_8
    new-instance v0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 185
    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_13

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/alibaba/fastjson/JSONObject;

    .line 186
    invoke-virtual {v0, v5}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 188
    :cond_13
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->isEmpty()Z

    move-result v2

    xor-int/lit8 v5, v2, 0x1

    if-nez v2, :cond_14

    .line 190
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "final tool_calls="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    :cond_14
    iget-object v2, v1, Lcn/mhook/ai/AiClient$1;->val$main:Landroid/os/Handler;

    new-instance v3, Lcn/mhook/ai/AiClient$1$5;

    invoke-direct {v3, v1, v5, v0, v4}, Lcn/mhook/ai/AiClient$1$5;-><init>(Lcn/mhook/ai/AiClient$1;ZLcom/alibaba/fastjson/JSONArray;Ljava/lang/StringBuilder;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    if-eqz v7, :cond_15

    .line 221
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 223
    :cond_15
    invoke-static {}, Lcn/mhook/ai/AiClient;->-$$Nest$sfgetactiveConn()Ljava/net/HttpURLConnection;

    move-result-object v0

    if-ne v0, v7, :cond_18

    goto :goto_e

    :catchall_3
    move-exception v0

    goto :goto_c

    :catchall_4
    move-exception v0

    goto/16 :goto_0

    :catchall_5
    move-exception v0

    const/16 v16, 0x0

    move-object/from16 v7, v16

    .line 203
    :goto_c
    :try_start_9
    invoke-static {}, Lcn/mhook/ai/AiClient;->-$$Nest$sfgetstopFlag()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 205
    iget-object v0, v1, Lcn/mhook/ai/AiClient$1;->val$main:Landroid/os/Handler;

    new-instance v2, Lcn/mhook/ai/AiClient$1$6;

    invoke-direct {v2, v1, v4}, Lcn/mhook/ai/AiClient$1$6;-><init>(Lcn/mhook/ai/AiClient$1;Ljava/lang/StringBuilder;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_d

    .line 212
    :cond_16
    iget-object v2, v1, Lcn/mhook/ai/AiClient$1;->val$main:Landroid/os/Handler;

    new-instance v3, Lcn/mhook/ai/AiClient$1$7;

    invoke-direct {v3, v1, v0}, Lcn/mhook/ai/AiClient$1$7;-><init>(Lcn/mhook/ai/AiClient$1;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    :goto_d
    if-eqz v7, :cond_17

    .line 221
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 223
    :cond_17
    invoke-static {}, Lcn/mhook/ai/AiClient;->-$$Nest$sfgetactiveConn()Ljava/net/HttpURLConnection;

    move-result-object v0

    if-ne v0, v7, :cond_18

    :goto_e
    invoke-static/range {v16 .. v16}, Lcn/mhook/ai/AiClient;->-$$Nest$sfputactiveConn(Ljava/net/HttpURLConnection;)V

    .line 224
    :cond_18
    invoke-static/range {v16 .. v16}, Lcn/mhook/ai/AiClient;->-$$Nest$sfputrunningThread(Ljava/lang/Thread;)V

    return-void

    :catchall_6
    move-exception v0

    if-eqz v7, :cond_19

    .line 221
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 223
    :cond_19
    invoke-static {}, Lcn/mhook/ai/AiClient;->-$$Nest$sfgetactiveConn()Ljava/net/HttpURLConnection;

    move-result-object v2

    if-ne v2, v7, :cond_1a

    invoke-static/range {v16 .. v16}, Lcn/mhook/ai/AiClient;->-$$Nest$sfputactiveConn(Ljava/net/HttpURLConnection;)V

    .line 224
    :cond_1a
    invoke-static/range {v16 .. v16}, Lcn/mhook/ai/AiClient;->-$$Nest$sfputrunningThread(Ljava/lang/Thread;)V

    .line 225
    throw v0
.end method
