.class public Lcn/mhook/ai/AiClient;
.super Ljava/lang/Object;
.source "AiClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/ai/AiClient$Listener;
    }
.end annotation


# static fields
.field private static volatile activeConn:Ljava/net/HttpURLConnection;

.field private static final pool:Ljava/util/concurrent/ExecutorService;

.field private static volatile runningThread:Ljava/lang/Thread;

.field private static volatile stopFlag:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetactiveConn()Ljava/net/HttpURLConnection;
    .locals 1

    sget-object v0, Lcn/mhook/ai/AiClient;->activeConn:Ljava/net/HttpURLConnection;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetstopFlag()Z
    .locals 1

    sget-boolean v0, Lcn/mhook/ai/AiClient;->stopFlag:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputactiveConn(Ljava/net/HttpURLConnection;)V
    .locals 0

    sput-object p0, Lcn/mhook/ai/AiClient;->activeConn:Ljava/net/HttpURLConnection;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputrunningThread(Ljava/lang/Thread;)V
    .locals 0

    sput-object p0, Lcn/mhook/ai/AiClient;->runningThread:Ljava/lang/Thread;

    return-void
.end method

.method static bridge synthetic -$$Nest$smaddToolCall(Ljava/util/Map;Lcom/alibaba/fastjson/JSONObject;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcn/mhook/ai/AiClient;->addToolCall(Ljava/util/Map;Lcom/alibaba/fastjson/JSONObject;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smbuildEndpoint(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcn/mhook/ai/AiClient;->buildEndpoint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smreadStream(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcn/mhook/ai/AiClient;->readStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 39
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcn/mhook/ai/AiClient;->pool:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x0

    .line 40
    sput-boolean v0, Lcn/mhook/ai/AiClient;->stopFlag:Z

    const/4 v0, 0x0

    .line 41
    sput-object v0, Lcn/mhook/ai/AiClient;->runningThread:Ljava/lang/Thread;

    .line 42
    sput-object v0, Lcn/mhook/ai/AiClient;->activeConn:Ljava/net/HttpURLConnection;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addToolCall(Ljava/util/Map;Lcom/alibaba/fastjson/JSONObject;Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/alibaba/fastjson/JSONObject;",
            ">;",
            "Lcom/alibaba/fastjson/JSONObject;",
            "Z)V"
        }
    .end annotation

    .line 243
    const-string v0, "index"

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v1

    .line 244
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/alibaba/fastjson/JSONObject;

    .line 245
    const-string v3, "function"

    const-string v4, "name"

    const-string v5, "arguments"

    const-string/jumbo v6, "type"

    const-string v7, "id"

    if-nez v2, :cond_2

    .line 246
    new-instance p2, Lcom/alibaba/fastjson/JSONObject;

    const/4 v2, 0x1

    invoke-direct {p2, v2}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 247
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {p2, v0, v8}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    invoke-virtual {p1, v7}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v7, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    invoke-virtual {p1, v6}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v6, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0, v2}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 251
    invoke-static {p1}, Lcn/mhook/ai/AiClient;->fieldName(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;

    move-result-object v2

    .line 252
    invoke-static {p1}, Lcn/mhook/ai/AiClient;->fieldArgs(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;

    move-result-object p1

    if-eqz v2, :cond_0

    .line 254
    invoke-virtual {v0, v4, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    if-eqz p1, :cond_1

    .line 257
    invoke-virtual {v0, v5, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    :cond_1
    invoke-virtual {p2, v3, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 260
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 262
    :cond_2
    invoke-virtual {p1, v7}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 263
    invoke-virtual {p1, v7}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, v7, p0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    :cond_3
    invoke-virtual {p1, v6}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 266
    invoke-virtual {p1, v6}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, v6, p0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    :cond_4
    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p0

    .line 269
    invoke-static {p1}, Lcn/mhook/ai/AiClient;->fieldName(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 271
    invoke-virtual {p0, v4, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    :cond_5
    invoke-static {p1}, Lcn/mhook/ai/AiClient;->fieldArgs(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 277
    invoke-virtual {p0, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_6

    .line 278
    const-string v0, ""

    :cond_6
    if-eqz p2, :cond_7

    .line 279
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    goto :goto_0

    .line 282
    :cond_7
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge p2, v1, :cond_8

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_8

    goto :goto_0

    .line 285
    :cond_8
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v5, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    :goto_0
    return-void
.end method

.method private static buildEndpoint(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    .line 318
    const-string p0, ""

    .line 320
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 321
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 322
    const-string p0, "https://api.openai.com/v1/chat/completions"

    return-object p0

    .line 324
    :cond_1
    const-string v0, "/chat/completions"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-object p0

    .line 327
    :cond_2
    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 328
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 330
    :cond_3
    const-string v1, "/v1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 331
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 333
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/v1/chat/completions"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static complete(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;Lcn/mhook/ai/AiClient$Listener;)V
    .locals 7

    .line 52
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v4, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 v0, 0x0

    .line 53
    sput-boolean v0, Lcn/mhook/ai/AiClient;->stopFlag:Z

    .line 54
    sget-object v6, Lcn/mhook/ai/AiClient;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcn/mhook/ai/AiClient$1;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcn/mhook/ai/AiClient$1;-><init>(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;Landroid/os/Handler;Lcn/mhook/ai/AiClient$Listener;)V

    invoke-interface {v6, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static fieldArgs(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;
    .locals 3

    .line 300
    const-string v0, "function"

    invoke-virtual {p0, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    const/4 v1, 0x0

    .line 301
    const-string v2, "arguments"

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_2

    .line 303
    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v1

    .line 304
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method private static fieldName(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;
    .locals 3

    .line 291
    const-string v0, "function"

    invoke-virtual {p0, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 292
    const-string v1, "name"

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_2

    .line 293
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    return-object v0

    .line 294
    :cond_2
    :goto_1
    invoke-virtual {p0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static msg(Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2

    .line 310
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 311
    const-string v1, "role"

    invoke-virtual {v0, v1, p0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p1, :cond_0

    .line 312
    const-string p1, ""

    :cond_0
    const-string p0, "content"

    invoke-virtual {v0, p0, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private static readStream(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p0, :cond_0

    .line 338
    const-string p0, ""

    return-object p0

    .line 340
    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 341
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 343
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 344
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 346
    :cond_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 347
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static stop()V
    .locals 1

    const/4 v0, 0x1

    .line 231
    sput-boolean v0, Lcn/mhook/ai/AiClient;->stopFlag:Z

    .line 233
    sget-object v0, Lcn/mhook/ai/AiClient;->runningThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 234
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 236
    :cond_0
    sget-object v0, Lcn/mhook/ai/AiClient;->activeConn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_1

    .line 238
    :try_start_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static stream(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/ai/AiClient$Listener;)V
    .locals 2

    .line 45
    new-instance v0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 46
    const-string/jumbo v1, "system"

    invoke-static {v1, p1}, Lcn/mhook/ai/AiClient;->msg(Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 47
    const-string/jumbo p1, "user"

    invoke-static {p1, p2}, Lcn/mhook/ai/AiClient;->msg(Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 48
    invoke-static {p0, v0, p1, p3}, Lcn/mhook/ai/AiClient;->complete(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;Lcn/mhook/ai/AiClient$Listener;)V

    return-void
.end method
