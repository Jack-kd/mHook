.class public Lcn/mhook/ai/AiSession;
.super Ljava/lang/Object;
.source "AiSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/ai/AiSession$Listener;
    }
.end annotation


# static fields
.field public static final MAX_STEPS:I = 0x20

.field private static final availableTools:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile maxSteps:I = 0x20

.field private static volatile stopFlag:Z = false

.field private static volatile unlimited:Z = false


# direct methods
.method static bridge synthetic -$$Nest$sfgetavailableTools()Ljava/util/List;
    .locals 1

    sget-object v0, Lcn/mhook/ai/AiSession;->availableTools:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmaxSteps()I
    .locals 1

    sget v0, Lcn/mhook/ai/AiSession;->maxSteps:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetstopFlag()Z
    .locals 1

    sget-boolean v0, Lcn/mhook/ai/AiSession;->stopFlag:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputstopFlag(Z)V
    .locals 0

    sput-boolean p0, Lcn/mhook/ai/AiSession;->stopFlag:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smaddFridaTools(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 0

    invoke-static {p0}, Lcn/mhook/ai/AiSession;->addFridaTools(Lcom/alibaba/fastjson/JSONArray;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smaddUseSkill(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;)V
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/ai/AiSession;->addUseSkill(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smexecuteTool(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Landroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcn/mhook/ai/AiSession;->executeTool(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Landroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smjoin(Ljava/util/List;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcn/mhook/ai/AiSession;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smmsg(Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/ai/AiSession;->msg(Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smrunRound(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;ILandroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcn/mhook/ai/AiSession;->runRound(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;ILandroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcn/mhook/ai/AiSession;->availableTools:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addFridaTools(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 3

    .line 401
    :try_start_0
    invoke-static {}, Lcn/mhook/debug/FridaTools;->buildTools()Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    .line 402
    :goto_0
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 403
    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static addUseSkill(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;)V
    .locals 10

    .line 410
    invoke-static {p0}, Lcn/mhook/ai/SkillReader;->listSkills(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    .line 411
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 412
    new-instance v2, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v2, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 413
    new-instance v3, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v3, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 414
    const-string/jumbo v4, "string"

    const-string/jumbo v5, "type"

    invoke-virtual {v3, v5, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    const-string/jumbo v4, "\u8981\u8bfb\u53d6\u7684\u9006\u5411\u6280\u80fd\u540d\u79f0"

    const-string v6, "description"

    invoke-virtual {v3, v6, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 416
    new-instance v4, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v4}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 417
    array-length v7, p0

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v7, :cond_0

    aget-object v9, p0, v8

    .line 418
    invoke-virtual {v4, v9}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 420
    :cond_0
    const-string p0, "enum"

    invoke-virtual {v3, p0, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 421
    const-string p0, "name"

    invoke-virtual {v2, p0, v3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 422
    const-string v3, "object"

    invoke-virtual {v0, v5, v3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    const-string v3, "properties"

    invoke-virtual {v0, v3, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 424
    new-instance v2, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v2}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 425
    invoke-virtual {v2, p0}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 426
    const-string v3, "required"

    invoke-virtual {v0, v3, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 428
    new-instance v2, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v2, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 429
    const-string/jumbo v3, "use_skill"

    invoke-virtual {v2, p0, v3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 430
    const-string/jumbo p0, "\u8bfb\u53d6\u5185\u7f6e\u9006\u5411\u6280\u80fd\u6587\u6863\uff08SKILL.md\uff09\u7684\u5185\u5bb9\uff0c\u5305\u542b\u6807\u51c6\u505a\u6cd5\u3001\u547d\u4ee4\u4e0e\u811a\u672c\u6a21\u677f\u3002\u4efb\u52a1\u4e0d\u660e\u786e\u65f6\u5148\u8c03\u7528 ai-reverse-workflow\u3002"

    invoke-virtual {v2, v6, p0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 431
    const-string p0, "parameters"

    invoke-virtual {v2, p0, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 432
    new-instance p0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 433
    const-string v0, "function"

    invoke-virtual {p0, v5, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    invoke-virtual {p0, v0, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 435
    invoke-virtual {p1, p0}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static executeTool(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Landroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)Ljava/lang/String;
    .locals 7

    const-string v0, "\n\n[MCP \u8fde\u63a5\u65ad\u5f00] "

    const-string v1, "[\u6280\u80fd\u4e0d\u5b58\u5728] \u53ef\u7528\u6280\u80fd: "

    const-string v2, "[\u672a\u77e5\u5de5\u5177: "

    const-string v3, "[\u5de5\u5177\u8c03\u7528\u5f02\u5e38] function.name \u4e3a\u7a7a\uff1a\u5de5\u5177\u540d\u5fc5\u987b\u586b\u5728 function.name \u5b57\u6bb5\uff08\u53ef\u7528\u5de5\u5177: "

    .line 328
    const-string v4, ": "

    const-string v5, "[\u5de5\u5177\u6267\u884c\u5f02\u5e38] "

    if-eqz p1, :cond_8

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    goto/16 :goto_1

    .line 332
    :cond_0
    invoke-static {p1}, Lcn/mhook/debug/FridaTools;->isFridaTool(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 333
    invoke-static {p0, p1, p2}, Lcn/mhook/debug/FridaTools;->execute(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 335
    :cond_1
    const-string/jumbo v3, "use_skill"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/16 v6, 0x7530

    if-eqz v3, :cond_5

    .line 336
    const-string p3, "name"

    invoke-virtual {p2, p3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 337
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_2

    goto :goto_0

    .line 340
    :cond_2
    invoke-static {p0, p2}, Lcn/mhook/ai/SkillReader;->readSkill(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_3

    .line 342
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcn/mhook/ai/SkillReader;->listSkills(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/ai/AiSession;->joinArr([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 344
    :cond_3
    invoke-static {p2, v6}, Lcn/mhook/ai/McpManager;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 338
    :cond_4
    :goto_0
    const-string p0, "[use_skill] \u9700\u8981\u53c2\u6570 name"

    return-object p0

    .line 346
    :cond_5
    const-string v1, "mcp__"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_7

    .line 348
    :try_start_1
    invoke-static {p0, p1, p2}, Lcn/mhook/ai/McpManager;->callTool(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v6}, Lcn/mhook/ai/McpManager;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 350
    :try_start_2
    invoke-static {p0}, Lcn/mhook/ai/AiSession;->isConnectionFailure(Ljava/lang/Throwable;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 351
    invoke-static {p1}, Lcn/mhook/ai/AiSession;->serverOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x1

    .line 352
    sput-boolean v1, Lcn/mhook/ai/AiSession;->stopFlag:Z

    .line 353
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u7684 MCP \u670d\u52a1\u8fde\u63a5\u5df2\u65ad\u5f00\uff08"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 354
    invoke-static {p0}, Lcn/mhook/ai/AiSession;->shortMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo p2, "\uff09\uff0c\u672c\u6b21\u4f1a\u8bdd\u5df2\u7ec8\u6b62\u3002\u8bf7\u5230 MT \u7ba1\u7406\u5668\u4fa7\u8fb9\u680f\u91cd\u65b0\u5f00\u542f APK MCP \u5e76\u4fdd\u6301\u540e\u53f0\u8fd0\u884c\u540e\u518d\u8bd5\u3002\n\n"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 356
    new-instance p2, Lcn/mhook/ai/AiSession$6;

    invoke-direct {p2, p4, p0}, Lcn/mhook/ai/AiSession$6;-><init>(Lcn/mhook/ai/AiSession$Listener;Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-object p0

    .line 364
    :cond_6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p0}, Lcn/mhook/ai/AiSession;->shortMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 367
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "] \u53ef\u7528\u5de5\u5177: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p2, Lcn/mhook/ai/AiSession;->availableTools:Ljava/util/List;

    invoke-static {p2}, Lcn/mhook/ai/AiSession;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 329
    :cond_8
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p2, Lcn/mhook/ai/AiSession;->availableTools:Ljava/util/List;

    invoke-static {p2}, Lcn/mhook/ai/AiSession;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo p2, "\uff09\uff0c\u4e0d\u8981\u53ea\u5199\u5728 arguments \u91cc\u3002\u8bf7\u7528\u6b63\u786e\u7684 function.name \u91cd\u65b0\u53d1\u8d77\u8c03\u7528\u3002"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object p0

    :catchall_1
    move-exception p0

    .line 369
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcn/mhook/ai/AiSession;->shortMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isConnectionFailure(Ljava/lang/Throwable;)Z
    .locals 2

    .line 390
    instance-of v0, p0, Ljava/net/SocketTimeoutException;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 391
    :cond_0
    instance-of v0, p0, Ljava/net/ConnectException;

    if-eqz v0, :cond_1

    return v1

    .line 392
    :cond_1
    instance-of v0, p0, Ljava/net/SocketException;

    if-eqz v0, :cond_2

    return v1

    .line 393
    :cond_2
    instance-of v0, p0, Ljava/io/EOFException;

    if-eqz v0, :cond_3

    return v1

    .line 394
    :cond_3
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4

    const-string p0, ""

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 395
    :goto_0
    const-string/jumbo v0, "\u7a7a\u54cd\u5e94"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string/jumbo v0, "timed out"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "refused"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "reset"

    .line 396
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "Connection closed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "end of stream"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_1

    :cond_5
    const/4 p0, 0x0

    return p0

    :cond_6
    :goto_1
    return v1
.end method

.method private static join(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 447
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    .line 449
    const-string/jumbo v2, "\uff1b"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 451
    :cond_0
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 453
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static joinArr([Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 457
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 458
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    .line 460
    const-string/jumbo v2, "\u3001"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 462
    :cond_0
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 464
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static msg(Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2

    .line 439
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 440
    const-string v1, "role"

    invoke-virtual {v0, v1, p0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p1, :cond_0

    .line 441
    const-string p1, ""

    :cond_0
    const-string p0, "content"

    invoke-virtual {v0, p0, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static run(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/ai/AiSession$Listener;)V
    .locals 1

    const/4 v0, 0x0

    .line 43
    sput-boolean v0, Lcn/mhook/ai/AiSession;->stopFlag:Z

    .line 44
    sput-boolean v0, Lcn/mhook/ai/AiSession;->unlimited:Z

    .line 45
    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->maxSteps(Landroid/content/Context;)I

    move-result v0

    sput v0, Lcn/mhook/ai/AiSession;->maxSteps:I

    .line 46
    sget v0, Lcn/mhook/ai/AiSession;->maxSteps:I

    if-gtz v0, :cond_0

    const/16 v0, 0x20

    sput v0, Lcn/mhook/ai/AiSession;->maxSteps:I

    .line 47
    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcn/mhook/ai/AiSession;->startLoop(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/ai/AiSession$Listener;)V

    return-void
.end method

.method private static runRound(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;ILandroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)V
    .locals 14

    move-object/from16 v1, p4

    move-object/from16 v8, p5

    .line 103
    sget-boolean v0, Lcn/mhook/ai/AiSession;->stopFlag:Z

    if-eqz v0, :cond_0

    .line 104
    new-instance p0, Lcn/mhook/ai/AiSession$2;

    invoke-direct {p0, v8}, Lcn/mhook/ai/AiSession$2;-><init>(Lcn/mhook/ai/AiSession$Listener;)V

    invoke-virtual {v1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 112
    :cond_0
    sget v0, Lcn/mhook/ai/AiSession;->maxSteps:I

    move/from16 v9, p3

    if-lt v9, v0, :cond_1

    .line 113
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\n[\u5df2\u505c\u6b62\uff1a\u8fbe\u5230\u6700\u5927\u5de5\u5177\u8c03\u7528\u8f6e\u6b21 "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget p1, Lcn/mhook/ai/AiSession;->maxSteps:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 114
    new-instance p1, Lcn/mhook/ai/AiSession$3;

    invoke-direct {p1, v8, p0}, Lcn/mhook/ai/AiSession$3;-><init>(Lcn/mhook/ai/AiSession$Listener;Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 123
    :cond_1
    sget-boolean v0, Lcn/mhook/ai/AiSession;->unlimited:Z

    if-eqz v0, :cond_2

    const v0, 0xdbba0

    .line 124
    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->timeout(Landroid/content/Context;)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_0

    :cond_2
    const v0, 0xafc8

    .line 125
    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->timeout(Landroid/content/Context;)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_0
    int-to-long v2, v0

    move-wide v3, v2

    const/4 v0, 0x0

    .line 126
    filled-new-array {v0}, [I

    move-result-object v13

    const/4 v2, 0x1

    .line 127
    new-array v5, v2, [Ljava/lang/Runnable;

    .line 128
    new-instance v6, Lcn/mhook/ai/AiSession$4;

    invoke-direct {v6, v3, v4, v8}, Lcn/mhook/ai/AiSession$4;-><init>(JLcn/mhook/ai/AiSession$Listener;)V

    aput-object v6, v5, v0

    .line 142
    aget-object v6, v5, v0

    invoke-virtual {v1, v6, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-object v6, v5

    .line 144
    new-array v5, v2, [Ljava/lang/String;

    const-string v7, ""

    aput-object v7, v5, v0

    .line 145
    filled-new-array {v0}, [I

    move-result-object v7

    .line 146
    new-array v2, v2, [J

    const-wide/16 v10, 0x0

    aput-wide v10, v2, v0

    .line 148
    new-instance v0, Lcn/mhook/ai/AiSession$5;

    move-object v10, v6

    move-object v6, v2

    move-object v2, v10

    move-object v11, p0

    move-object v10, p1

    move-object/from16 v12, p2

    invoke-direct/range {v0 .. v13}, Lcn/mhook/ai/AiSession$5;-><init>(Landroid/os/Handler;[Ljava/lang/Runnable;J[Ljava/lang/String;[J[ILcn/mhook/ai/AiSession$Listener;ILcom/alibaba/fastjson/JSONArray;Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;[I)V

    invoke-static {p0, p1, v12, v0}, Lcn/mhook/ai/AiClient;->complete(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;Lcn/mhook/ai/AiClient$Listener;)V

    return-void
.end method

.method public static runUnlimited(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/ai/AiSession$Listener;)V
    .locals 1

    const/4 v0, 0x0

    .line 56
    sput-boolean v0, Lcn/mhook/ai/AiSession;->stopFlag:Z

    const/4 v0, 0x1

    .line 57
    sput-boolean v0, Lcn/mhook/ai/AiSession;->unlimited:Z

    const v0, 0x7fffffff

    .line 58
    sput v0, Lcn/mhook/ai/AiSession;->maxSteps:I

    .line 59
    invoke-static {p0, p1, p2, p3}, Lcn/mhook/ai/AiSession;->startLoop(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/ai/AiSession$Listener;)V

    return-void
.end method

.method private static serverOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 374
    :cond_0
    const-string v1, "__"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    .line 375
    array-length v1, p0

    if-ne v1, v0, :cond_1

    const/4 v0, 0x1

    aget-object v1, p0, v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 376
    aget-object p0, p0, v0

    return-object p0

    .line 378
    :cond_1
    const-string p0, "MCP"

    return-object p0
.end method

.method private static shortMsg(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 3

    .line 382
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 383
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x50

    if-le v1, v2, :cond_0

    const/4 v1, 0x0

    .line 384
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_2

    .line 386
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static startLoop(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/ai/AiSession$Listener;)V
    .locals 7

    .line 63
    sget-object v0, Lcn/mhook/ai/AiSession;->availableTools:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 64
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v5, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 65
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/ai/AiSession$1;

    move-object v4, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lcn/mhook/ai/AiSession$1;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Landroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 98
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static stop()V
    .locals 1

    const/4 v0, 0x1

    .line 38
    sput-boolean v0, Lcn/mhook/ai/AiSession;->stopFlag:Z

    return-void
.end method
