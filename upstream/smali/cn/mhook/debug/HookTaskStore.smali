.class public Lcn/mhook/debug/HookTaskStore;
.super Ljava/lang/Object;
.source "HookTaskStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/debug/HookTaskStore$Item;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/HookTaskStore$Item;)V
    .locals 1

    .line 121
    invoke-static {p0, p1}, Lcn/mhook/debug/HookTaskStore;->load(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 122
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 123
    invoke-static {p0, p1, v0}, Lcn/mhook/debug/HookTaskStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method private static file(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 46
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "hook_tasks_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_0

    const-string/jumbo p1, "unknown"

    :cond_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ".json"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static load(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcn/mhook/debug/HookTaskStore$Item;",
            ">;"
        }
    .end annotation

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 52
    :try_start_0
    invoke-static {p0, p1}, Lcn/mhook/debug/HookTaskStore;->file(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 53
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 56
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int p1, v1

    new-array v1, p1, [B

    .line 57
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 p0, 0x0

    move v3, p0

    :goto_0
    if-ge v3, p1, :cond_2

    sub-int v4, p1, v3

    .line 60
    invoke-virtual {v2, v1, v3, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v4

    if-gez v4, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr v3, v4

    goto :goto_0

    .line 66
    :cond_2
    :goto_1
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 67
    new-instance p1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {p1, v1, p0, v3, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {p1}, Lcom/alibaba/fastjson/JSON;->parseArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 69
    :goto_2
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v1

    if-ge p0, v1, :cond_3

    .line 70
    invoke-virtual {p1, p0}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    .line 71
    new-instance v2, Lcn/mhook/debug/HookTaskStore$Item;

    invoke-direct {v2}, Lcn/mhook/debug/HookTaskStore$Item;-><init>()V

    .line 72
    const-string v3, "className"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcn/mhook/debug/HookTaskStore$Item;->className:Ljava/lang/String;

    .line 73
    const-string v3, "methodName"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcn/mhook/debug/HookTaskStore$Item;->methodName:Ljava/lang/String;

    .line 74
    const-string v3, "condition"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcn/mhook/debug/HookTaskStore$Item;->condition:Ljava/lang/String;

    .line 75
    const-string v3, "overrideExpr"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcn/mhook/debug/HookTaskStore$Item;->overrideExpr:Ljava/lang/String;

    .line 76
    const-string v3, "printArgs"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v2, Lcn/mhook/debug/HookTaskStore$Item;->printArgs:Z

    .line 77
    const-string v3, "printReturn"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v2, Lcn/mhook/debug/HookTaskStore$Item;->printReturn:Z

    .line 78
    const-string v3, "printStack"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v2, Lcn/mhook/debug/HookTaskStore$Item;->printStack:Z

    .line 79
    const-string v3, "overrideReturn"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v2, Lcn/mhook/debug/HookTaskStore$Item;->overrideReturn:Z

    .line 80
    const-string v3, "overrideArgs"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v2, Lcn/mhook/debug/HookTaskStore$Item;->overrideArgs:Z

    .line 81
    const-string v3, "argIndex"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcn/mhook/debug/HookTaskStore$Item;->argIndex:Ljava/lang/String;

    .line 82
    const-string v3, "argValue"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcn/mhook/debug/HookTaskStore$Item;->argValue:Ljava/lang/String;

    .line 83
    const-string v3, "bypassDebug"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v2, Lcn/mhook/debug/HookTaskStore$Item;->bypassDebug:Z

    .line 84
    const-string v3, "enabled"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v2, Lcn/mhook/debug/HookTaskStore$Item;->enabled:Z

    .line 85
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    :catchall_0
    :cond_3
    :goto_3
    return-object v0
.end method

.method public static remove(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 2

    .line 127
    invoke-static {p0, p1}, Lcn/mhook/debug/HookTaskStore;->load(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    if-ltz p2, :cond_0

    .line 128
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p2, v1, :cond_0

    .line 129
    invoke-interface {v0, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 130
    invoke-static {p0, p1, v0}, Lcn/mhook/debug/HookTaskStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public static save(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcn/mhook/debug/HookTaskStore$Item;",
            ">;)V"
        }
    .end annotation

    .line 95
    :try_start_0
    new-instance v0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 96
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/mhook/debug/HookTaskStore$Item;

    .line 97
    new-instance v2, Lcom/alibaba/fastjson/JSONObject;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 98
    const-string v3, "className"

    iget-object v4, v1, Lcn/mhook/debug/HookTaskStore$Item;->className:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    const-string v3, "methodName"

    iget-object v4, v1, Lcn/mhook/debug/HookTaskStore$Item;->methodName:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    const-string v3, "condition"

    iget-object v4, v1, Lcn/mhook/debug/HookTaskStore$Item;->condition:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    const-string v3, "overrideExpr"

    iget-object v4, v1, Lcn/mhook/debug/HookTaskStore$Item;->overrideExpr:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    const-string v3, "printArgs"

    iget-boolean v4, v1, Lcn/mhook/debug/HookTaskStore$Item;->printArgs:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    const-string v3, "printReturn"

    iget-boolean v4, v1, Lcn/mhook/debug/HookTaskStore$Item;->printReturn:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    const-string v3, "printStack"

    iget-boolean v4, v1, Lcn/mhook/debug/HookTaskStore$Item;->printStack:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    const-string v3, "overrideReturn"

    iget-boolean v4, v1, Lcn/mhook/debug/HookTaskStore$Item;->overrideReturn:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    const-string v3, "overrideArgs"

    iget-boolean v4, v1, Lcn/mhook/debug/HookTaskStore$Item;->overrideArgs:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    const-string v3, "argIndex"

    iget-object v4, v1, Lcn/mhook/debug/HookTaskStore$Item;->argIndex:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    const-string v3, "argValue"

    iget-object v4, v1, Lcn/mhook/debug/HookTaskStore$Item;->argValue:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    const-string v3, "bypassDebug"

    iget-boolean v4, v1, Lcn/mhook/debug/HookTaskStore$Item;->bypassDebug:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    const-string v3, "enabled"

    iget-boolean v1, v1, Lcn/mhook/debug/HookTaskStore$Item;->enabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 113
    :cond_0
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-static {p0, p1}, Lcn/mhook/debug/HookTaskStore;->file(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 114
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UTF-8"

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 115
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static setEnabled(Landroid/content/Context;Ljava/lang/String;IZ)V
    .locals 2

    .line 135
    invoke-static {p0, p1}, Lcn/mhook/debug/HookTaskStore;->load(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    if-ltz p2, :cond_0

    .line 136
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p2, v1, :cond_0

    .line 137
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcn/mhook/debug/HookTaskStore$Item;

    iput-boolean p3, p2, Lcn/mhook/debug/HookTaskStore$Item;->enabled:Z

    .line 138
    invoke-static {p0, p1, v0}, Lcn/mhook/debug/HookTaskStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    :cond_0
    return-void
.end method
