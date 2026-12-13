.class public Lcn/mhook/activity/hook/HookImport;
.super Ljava/lang/Object;
.source "HookImport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/activity/hook/HookImport$ImportResult;
    }
.end annotation


# direct methods
.method static bridge synthetic -$$Nest$smdoAdd(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcn/mhook/activity/hook/HookImport;->doAdd(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smprocessNext(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcn/mhook/activity/hook/HookImport;->processNext(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static doAdd(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    const/4 v0, 0x1

    .line 96
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    move-object v6, v3

    move-object v5, p4

    move-object v1, p5

    move-object v4, p6

    invoke-static/range {v1 .. v6}, Lcn/mhook/mhook/contentprovider/jsonCfg;->addCfg(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    if-eqz p4, :cond_0

    .line 97
    iget p4, p3, Lcn/mhook/activity/hook/HookImport$ImportResult;->success:I

    add-int/2addr p4, v0

    iput p4, p3, Lcn/mhook/activity/hook/HookImport$ImportResult;->success:I

    goto :goto_0

    .line 99
    :cond_0
    iget p4, p3, Lcn/mhook/activity/hook/HookImport$ImportResult;->duplicate:I

    add-int/2addr p4, v0

    iput p4, p3, Lcn/mhook/activity/hook/HookImport$ImportResult;->duplicate:I

    :goto_0
    add-int/2addr p2, v0

    .line 101
    invoke-static {p0, p1, p2, p3}, Lcn/mhook/activity/hook/HookImport;->processNext(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;)V

    return-void
.end method

.method public static exportConfig(Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONArray;)Lcom/alibaba/fastjson/JSONObject;
    .locals 6

    .line 292
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 293
    const-string v2, "appPkg"

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "packageName"

    invoke-virtual {v0, v3, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    const-string v2, "appName"

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    const-string v2, "appVer"

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "versionName"

    invoke-virtual {v0, v3, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    const-string v2, "detail"

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "description"

    invoke-virtual {v0, v3, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    const-string v2, "author"

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    const-string/jumbo v3, "\u5bfc\u5165"

    :goto_0
    invoke-virtual {v0, v2, v3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    const-string v2, "cfgId"

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 299
    const-string v3, "id"

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v3, p0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    :cond_1
    new-instance p0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {p0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    if-eqz p1, :cond_3

    .line 303
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 304
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    .line 305
    new-instance v3, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v3, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 306
    const-string v4, "className"

    invoke-virtual {v2, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    const-string v4, "methodName"

    invoke-virtual {v2, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    const-string v4, "returnData"

    invoke-virtual {v2, v4}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v2, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_2
    const-string v2, ""

    :goto_2
    const-string v4, "resultValues"

    invoke-virtual {v3, v4, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    invoke-virtual {p0, v3}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 312
    :cond_3
    const-string p1, "configs"

    invoke-virtual {v0, p1, p0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private static getCfgByPkg(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/alibaba/fastjson/JSONObject;",
            ">;"
        }
    .end annotation

    .line 228
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 230
    :try_start_0
    invoke-static {}, Lcn/mhook/mhook/contentprovider/jsonCfg;->getAllCfg()Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 234
    :cond_0
    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 235
    instance-of v3, v2, Lcom/alibaba/fastjson/JSONObject;

    if-eqz v3, :cond_1

    .line 236
    check-cast v2, Lcom/alibaba/fastjson/JSONObject;

    .line 237
    const-string v3, "pkg"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 238
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_2
    :goto_1
    return-object v0
.end method

.method private static guessType(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 317
    const-string v0, "java.lang.String"

    if-nez p0, :cond_0

    return-object v0

    .line 320
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 321
    const-string/jumbo v1, "true"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "false"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 324
    :cond_1
    const-string v1, "null"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v0

    .line 328
    :cond_2
    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/32 v3, -0x80000000

    cmp-long v3, v1, v3

    if-ltz v3, :cond_3

    const-wide/32 v3, 0x7fffffff

    cmp-long v1, v1, v3

    if-gtz v1, :cond_3

    .line 329
    const-string p0, "I"

    return-object p0

    :cond_3
    const-string p0, "J"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 333
    :catchall_0
    :try_start_1
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    .line 334
    const-string p0, "D"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    :catchall_1
    return-object v0

    .line 322
    :cond_4
    :goto_0
    const-string p0, "Z"

    return-object p0
.end method

.method public static importFromJson(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 24
    invoke-static {p0, p1, v0}, Lcn/mhook/activity/hook/HookImport;->importFromJson(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static importFromJson(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 3

    .line 28
    new-instance v0, Lcn/mhook/activity/hook/HookImport$ImportResult;

    invoke-direct {v0}, Lcn/mhook/activity/hook/HookImport$ImportResult;-><init>()V

    .line 29
    iput-object p2, v0, Lcn/mhook/activity/hook/HookImport$ImportResult;->onDone:Ljava/lang/Runnable;

    .line 30
    const-string/jumbo p2, "\u5bfc\u5165\u5185\u5bb9\u4e3a\u7a7a"

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 34
    :cond_0
    new-instance v1, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v1}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 36
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/fastjson/JSON;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 37
    instance-of v2, p1, Lcom/alibaba/fastjson/JSONArray;

    if-eqz v2, :cond_1

    .line 38
    check-cast p1, Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v1, p1}, Lcom/alibaba/fastjson/JSONArray;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 39
    :cond_1
    instance-of v2, p1, Lcom/alibaba/fastjson/JSONObject;

    if-eqz v2, :cond_3

    .line 40
    invoke-virtual {v1, p1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    :goto_0
    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONArray;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 50
    invoke-static {p2}, Lcom/tamsiree/rxkit/view/RxToast;->warning(Ljava/lang/String;)V

    return-void

    :cond_2
    const/4 p1, 0x0

    .line 53
    invoke-static {p0, v1, p1, v0}, Lcn/mhook/activity/hook/HookImport;->processNext(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;)V

    return-void

    .line 42
    :cond_3
    :try_start_1
    const-string/jumbo p0, "\u65e0\u6cd5\u89e3\u6790\u7684\u5bfc\u5165\u683c\u5f0f"

    invoke-static {p0}, Lcom/tamsiree/rxkit/view/RxToast;->error(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 46
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "\u89e3\u6790\u5931\u8d25\uff1a"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/tamsiree/rxkit/view/RxToast;->error(Ljava/lang/String;)V

    return-void

    .line 31
    :cond_4
    :goto_1
    invoke-static {p2}, Lcom/tamsiree/rxkit/view/RxToast;->warning(Ljava/lang/String;)V

    return-void
.end method

.method private static processNext(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;)V
    .locals 10

    .line 57
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    if-lt p2, v0, :cond_0

    .line 58
    invoke-static {p0, p3}, Lcn/mhook/activity/hook/HookImport;->showResult(Landroid/app/Activity;Lcn/mhook/activity/hook/HookImport$ImportResult;)V

    return-void

    .line 61
    :cond_0
    invoke-virtual {p1, p2}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 62
    const-string v1, "packageName"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v1, 0x1

    if-eqz v7, :cond_7

    .line 63
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 67
    :cond_1
    invoke-static {v0}, Lcn/mhook/activity/hook/HookImport;->toInnerConfig(Lcom/alibaba/fastjson/JSONObject;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v6

    .line 68
    invoke-virtual {v6}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5ToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 69
    const-string v0, "keyStr"

    invoke-virtual {v6, v0, v8}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    invoke-static {v8}, Lcn/mhook/mhook/contentprovider/jsonCfg;->getCfgByKey(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 73
    iget-boolean v0, p3, Lcn/mhook/activity/hook/HookImport$ImportResult;->overwriteAll:Z

    if-eqz v0, :cond_2

    .line 74
    invoke-static {v7, v8}, Lcn/mhook/mhook/contentprovider/jsonCfg;->delConfig(Ljava/lang/String;Ljava/lang/String;)V

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    .line 75
    invoke-static/range {v2 .. v8}, Lcn/mhook/activity/hook/HookImport;->doAdd(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    .line 76
    iget-boolean p0, v5, Lcn/mhook/activity/hook/HookImport$ImportResult;->skipAll:Z

    if-eqz p0, :cond_3

    .line 77
    iget p0, v5, Lcn/mhook/activity/hook/HookImport$ImportResult;->duplicate:I

    add-int/2addr p0, v1

    iput p0, v5, Lcn/mhook/activity/hook/HookImport$ImportResult;->duplicate:I

    add-int/lit8 p2, v4, 0x1

    .line 78
    invoke-static {v2, v3, p2, v5}, Lcn/mhook/activity/hook/HookImport;->processNext(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;)V

    return-void

    .line 80
    :cond_3
    invoke-static/range {v2 .. v8}, Lcn/mhook/activity/hook/HookImport;->showIdenticalDialog(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    .line 85
    invoke-static {v7}, Lcn/mhook/activity/hook/HookImport;->getCfgByPkg(Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    .line 86
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    .line 87
    invoke-static/range {v2 .. v8}, Lcn/mhook/activity/hook/HookImport;->doAdd(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 88
    :cond_5
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result p0

    if-ne p0, v1, :cond_6

    .line 89
    invoke-static/range {v2 .. v9}, Lcn/mhook/activity/hook/HookImport;->showSingleDialog(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-void

    .line 91
    :cond_6
    invoke-static/range {v2 .. v9}, Lcn/mhook/activity/hook/HookImport;->showMultiDialog(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-void

    :cond_7
    :goto_0
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    add-int/lit8 p2, v4, 0x1

    .line 64
    invoke-static {v2, v3, p2, v5}, Lcn/mhook/activity/hook/HookImport;->processNext(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;)V

    return-void
.end method

.method private static showIdenticalDialog(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 122
    new-instance v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u5df2\u5b58\u5728\u76f8\u540c\u914d\u7f6e\uff0c\u5982\u4f55\u5904\u7406\uff1f\n\u5e94\u7528\uff1a"

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 123
    invoke-virtual {v0, v2}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->setTitle(Ljava/lang/String;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    .line 124
    invoke-static {p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->defaultInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->setSkinManager(Lcom/qmuiteam/qmui/skin/QMUISkinManager;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    new-instance v2, Lcn/mhook/activity/hook/HookImport$4;

    invoke-direct {v2, p3, p0, p1, p2}, Lcn/mhook/activity/hook/HookImport$4;-><init>(Lcn/mhook/activity/hook/HookImport$ImportResult;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;I)V

    .line 125
    const-string/jumbo v7, "\u8df3\u8fc7\u5f53\u524d"

    invoke-virtual {v0, v7, v2}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->addItem(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    move-result-object v8

    new-instance v0, Lcn/mhook/activity/hook/HookImport$3;

    move-object v3, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v1, p5

    move-object v2, p6

    invoke-direct/range {v0 .. v7}, Lcn/mhook/activity/hook/HookImport$3;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;)V

    .line 133
    const-string/jumbo v2, "\u8986\u76d6\u5f53\u524d"

    invoke-virtual {v8, v2, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->addItem(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    move-result-object v0

    new-instance v2, Lcn/mhook/activity/hook/HookImport$2;

    invoke-direct {v2, p3, p0, p1, p2}, Lcn/mhook/activity/hook/HookImport$2;-><init>(Lcn/mhook/activity/hook/HookImport$ImportResult;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;I)V

    .line 141
    const-string/jumbo v6, "\u8df3\u8fc7\u5168\u90e8"

    invoke-virtual {v0, v6, v2}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->addItem(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    move-result-object v8

    new-instance v0, Lcn/mhook/activity/hook/HookImport$1;

    move-object v4, p0

    move-object v5, p1

    move v6, p2

    move-object v1, p3

    move-object v2, p5

    move-object v3, p6

    invoke-direct/range {v0 .. v7}, Lcn/mhook/activity/hook/HookImport$1;-><init>(Lcn/mhook/activity/hook/HookImport$ImportResult;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcom/alibaba/fastjson/JSONObject;)V

    .line 150
    const-string/jumbo v1, "\u8986\u76d6\u5168\u90e8"

    invoke-virtual {v8, v1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->addItem(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    move-result-object v0

    .line 159
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->create()Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;->show()V

    return-void
.end method

.method private static showMultiDialog(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/alibaba/fastjson/JSONArray;",
            "I",
            "Lcn/mhook/activity/hook/HookImport$ImportResult;",
            "Lcom/alibaba/fastjson/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/alibaba/fastjson/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 187
    new-instance v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u8be5\u8f6f\u4ef6\u5df2\u5b58\u5728 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 188
    invoke-interface/range {p7 .. p7}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\u914d\u7f6e\uff0c\u8bf7\u9009\u62e9\n\u5e94\u7528\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->setTitle(Ljava/lang/String;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    .line 189
    invoke-static {p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->defaultInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->setSkinManager(Lcom/qmuiteam/qmui/skin/QMUISkinManager;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    new-instance v1, Lcn/mhook/activity/hook/HookImport$10;

    invoke-direct {v1, p3, p0, p1, p2}, Lcn/mhook/activity/hook/HookImport$10;-><init>(Lcn/mhook/activity/hook/HookImport$ImportResult;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;I)V

    .line 190
    const-string/jumbo v7, "\u8df3\u8fc7\u5f53\u524d"

    invoke-virtual {v0, v7, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->addItem(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    move-result-object v9

    new-instance v0, Lcn/mhook/activity/hook/HookImport$9;

    move-object v3, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v1, p5

    move-object/from16 v8, p6

    move-object/from16 v2, p7

    invoke-direct/range {v0 .. v8}, Lcn/mhook/activity/hook/HookImport$9;-><init>(Ljava/lang/String;Ljava/util/List;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V

    .line 198
    const-string/jumbo v1, "\u8986\u76d6\u5f53\u524d"

    invoke-virtual {v9, v1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->addItem(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/hook/HookImport$8;

    invoke-direct {v1, p3, p0, p1, p2}, Lcn/mhook/activity/hook/HookImport$8;-><init>(Lcn/mhook/activity/hook/HookImport$ImportResult;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;I)V

    .line 206
    const-string/jumbo v2, "\u8df3\u8fc7\u5168\u90e8"

    invoke-virtual {v0, v2, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->addItem(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    move-result-object v9

    new-instance v0, Lcn/mhook/activity/hook/HookImport$7;

    move-object v2, p5

    move-object/from16 v1, p7

    invoke-direct/range {v0 .. v8}, Lcn/mhook/activity/hook/HookImport$7;-><init>(Ljava/util/List;Ljava/lang/String;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V

    .line 214
    const-string/jumbo v1, "\u8986\u76d6\u5168\u90e8"

    invoke-virtual {v9, v1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->addItem(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;

    move-result-object v0

    .line 224
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MenuDialogBuilder;->create()Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;->show()V

    return-void
.end method

.method private static showResult(Landroid/app/Activity;Lcn/mhook/activity/hook/HookImport$ImportResult;)V
    .locals 1

    .line 105
    iget p0, p1, Lcn/mhook/activity/hook/HookImport$ImportResult;->success:I

    if-lez p0, :cond_1

    .line 106
    iget p0, p1, Lcn/mhook/activity/hook/HookImport$ImportResult;->duplicate:I

    const-string/jumbo v0, "\u6210\u529f\u5bfc\u5165"

    if-lez p0, :cond_0

    .line 107
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Lcn/mhook/activity/hook/HookImport$ImportResult;->success:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo v0, "\u4e2a\u914d\u7f6e\uff0c"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, p1, Lcn/mhook/activity/hook/HookImport$ImportResult;->duplicate:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo v0, "\u4e2a\u5df2\u5b58\u5728"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/tamsiree/rxkit/view/RxToast;->success(Ljava/lang/String;)V

    goto :goto_0

    .line 109
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Lcn/mhook/activity/hook/HookImport$ImportResult;->success:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo v0, "\u4e2a\u914d\u7f6e"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/tamsiree/rxkit/view/RxToast;->success(Ljava/lang/String;)V

    goto :goto_0

    .line 111
    :cond_1
    iget p0, p1, Lcn/mhook/activity/hook/HookImport$ImportResult;->duplicate:I

    if-lez p0, :cond_2

    .line 112
    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u5df2\u5b58\u5728"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Lcn/mhook/activity/hook/HookImport$ImportResult;->duplicate:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo v0, "\u4e2a\u76f8\u540c\u914d\u7f6e"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/tamsiree/rxkit/view/RxToast;->warning(Ljava/lang/String;)V

    goto :goto_0

    .line 114
    :cond_2
    const-string/jumbo p0, "\u672a\u5bfc\u5165\u4efb\u4f55\u914d\u7f6e"

    invoke-static {p0}, Lcom/tamsiree/rxkit/view/RxToast;->warning(Ljava/lang/String;)V

    .line 116
    :goto_0
    iget-object p0, p1, Lcn/mhook/activity/hook/HookImport$ImportResult;->onDone:Ljava/lang/Runnable;

    if-eqz p0, :cond_3

    .line 117
    iget-object p0, p1, Lcn/mhook/activity/hook/HookImport$ImportResult;->onDone:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_3
    return-void
.end method

.method private static showSingleDialog(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/alibaba/fastjson/JSONArray;",
            "I",
            "Lcn/mhook/activity/hook/HookImport$ImportResult;",
            "Lcom/alibaba/fastjson/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/alibaba/fastjson/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 163
    new-instance v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v1, "\u91cd\u590d\u914d\u7f6e"

    .line 164
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->setTitle(Ljava/lang/String;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u8be5\u8f6f\u4ef6\u5df2\u5b58\u5728 1 \u4e2a\u914d\u7f6e\uff0c\u662f\u5426\u8986\u76d6\uff1f\n\u5e94\u7528\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 165
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->setMessage(Ljava/lang/CharSequence;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    move-result-object v0

    .line 166
    invoke-static {p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->defaultInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->setSkinManager(Lcom/qmuiteam/qmui/skin/QMUISkinManager;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    new-instance v1, Lcn/mhook/activity/hook/HookImport$6;

    invoke-direct {v1, p3, p0, p1, p2}, Lcn/mhook/activity/hook/HookImport$6;-><init>(Lcn/mhook/activity/hook/HookImport$ImportResult;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;I)V

    .line 167
    const-string/jumbo v2, "\u8df3\u8fc7"

    invoke-virtual {v0, v2, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->addAction(Ljava/lang/CharSequence;Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogAction$ActionListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object v0

    check-cast v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    new-instance v1, Lcn/mhook/activity/hook/HookImport$5;

    move-object v4, p0

    move-object v5, p1

    move v6, p2

    move-object v7, p3

    move-object v8, p4

    move-object v2, p5

    move-object/from16 v9, p6

    move-object/from16 v3, p7

    invoke-direct/range {v1 .. v9}, Lcn/mhook/activity/hook/HookImport$5;-><init>(Ljava/lang/String;Ljava/util/List;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 175
    const-string/jumbo p1, "\u8986\u76d6"

    const/4 p2, 0x2

    invoke-virtual {v0, p0, p1, p2, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->addAction(ILjava/lang/CharSequence;ILcom/qmuiteam/qmui/widget/dialog/QMUIDialogAction$ActionListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogBuilder;

    move-result-object p0

    check-cast p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;

    .line 183
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog$MessageDialogBuilder;->create()Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;

    move-result-object p0

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialog;->show()V

    return-void
.end method

.method private static toInnerConfig(Lcom/alibaba/fastjson/JSONObject;)Lcom/alibaba/fastjson/JSONObject;
    .locals 10

    .line 248
    const-string v0, "resultValues"

    const-string v1, "methodName"

    const-string v2, "className"

    new-instance v3, Lcom/alibaba/fastjson/JSONObject;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 249
    const-string v5, "packageName"

    invoke-virtual {p0, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "appPkg"

    invoke-virtual {v3, v6, v5}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    const-string v5, "appName"

    invoke-virtual {p0, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    const-string/jumbo v5, "versionName"

    invoke-virtual {p0, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "appVer"

    invoke-virtual {v3, v6, v5}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    const-string v5, "description"

    invoke-virtual {p0, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "detail"

    invoke-virtual {v3, v6, v5}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    const-string v5, "author"

    invoke-virtual {p0, v5}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {p0, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-virtual {p0, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_0
    const-string/jumbo v6, "\u5bfc\u5165"

    :goto_0
    invoke-virtual {v3, v5, v6}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 254
    const-string/jumbo v5, "time"

    invoke-static {}, Lcom/tamsiree/rxkit/RxTimeTool;->getCurTimeString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    const-string v5, "id"

    invoke-virtual {p0, v5}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 256
    const-string v6, "cfgId"

    invoke-virtual {p0, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v6, v5}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    :cond_1
    new-instance v5, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v5}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 259
    const-string v6, "configs"

    invoke-virtual {p0, v6}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 261
    instance-of v6, p0, Ljava/lang/String;

    if-eqz v6, :cond_2

    .line 262
    check-cast p0, Ljava/lang/String;

    goto :goto_1

    .line 263
    :cond_2
    instance-of v6, p0, Lcom/alibaba/fastjson/JSONArray;

    if-eqz v6, :cond_3

    .line 264
    check-cast p0, Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {p0}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 265
    :cond_3
    instance-of v6, p0, Lcom/alibaba/fastjson/JSONObject;

    if-eqz v6, :cond_4

    .line 266
    check-cast p0, Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {p0}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_4
    const/4 p0, 0x0

    :goto_1
    if-eqz p0, :cond_7

    .line 268
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7

    .line 270
    :try_start_0
    invoke-static {p0}, Lcom/alibaba/fastjson/JSON;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 271
    instance-of v6, p0, Lcom/alibaba/fastjson/JSONArray;

    if-eqz v6, :cond_5

    check-cast p0, Lcom/alibaba/fastjson/JSONArray;

    goto :goto_2

    :cond_5
    new-instance p0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {p0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 272
    :goto_2
    invoke-virtual {p0}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 273
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v6

    .line 274
    new-instance v7, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v7, v4}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 275
    const-string v8, "hookType"

    const-string/jumbo v9, "setRet"

    invoke-virtual {v7, v8, v9}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    invoke-virtual {v6, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2, v8}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    invoke-virtual {v6, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v1, v8}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    const-string v8, "paramsName"

    new-instance v9, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v9}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    invoke-virtual {v7, v8, v9}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    invoke-virtual {v6, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-virtual {v6, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_4

    :cond_6
    const-string v8, "resultData"

    invoke-virtual {v6, v8}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 280
    :goto_4
    const-string v8, "returnData"

    invoke-virtual {v7, v8, v6}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    const-string v8, "returnType"

    invoke-static {v6}, Lcn/mhook/activity/hook/HookImport;->guessType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v8, v6}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    invoke-virtual {v5, v7}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    .line 287
    :catchall_0
    :cond_7
    const-string p0, "hooks"

    invoke-virtual {v3, p0, v5}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v3
.end method
