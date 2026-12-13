.class public Lcn/mhook/mhook/xposed/utils/H;
.super Ljava/lang/Object;
.source "H.java"


# static fields
.field private static final WAIT_SEND_MAX:I = 0x1f4

.field public static aContext:Landroid/content/Context;

.field public static context:Landroid/content/Context;

.field public static loadPackageParam:Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

.field public static pkg:Ljava/lang/String;

.field private static final sInLog:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static startupparam:Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;

.field public static systemContext:Landroid/content/Context;

.field public static waitSend:Lcom/alibaba/fastjson/JSONArray;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/utils/H;->sInLog:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static flush()V
    .locals 3

    .line 78
    :try_start_0
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 79
    :cond_0
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->context:Landroid/content/Context;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->aContext:Landroid/content/Context;

    :goto_0
    if-nez v0, :cond_2

    goto :goto_2

    .line 81
    :cond_2
    sget-object v1, Lcn/mhook/mhook/xposed/utils/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 82
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcn/mhook/mhook/contentprovider/PrintData;->putData(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 84
    :cond_3
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    :goto_2
    return-void
.end method

.method public static getStackTrace()Lcom/alibaba/fastjson/JSONArray;
    .locals 7

    .line 99
    new-instance v0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 100
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    .line 101
    invoke-virtual {v1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    .line 103
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_1

    .line 104
    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v3

    .line 105
    aget-object v4, v1, v2

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    .line 106
    const-string v5, "cn.mhook.mhook"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "de.robv.android.xposed"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 107
    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u7c7b\uff1a"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "--\u65b9\u6cd5\uff1a"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 90
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 91
    const-string/jumbo v1, "type"

    invoke-virtual {v0, v1, p0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    const-string p0, "msg"

    invoke-virtual {v0, p0, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    const-string p0, "other"

    invoke-virtual {v0, p0, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static p(Ljava/lang/String;)V
    .locals 4

    const-string/jumbo v0, "test---"

    .line 36
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Lcn/mhook/mhook/xposed/utils/H;->sInLog:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 37
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 39
    :try_start_0
    invoke-static {p0}, Lcom/alibaba/fastjson/JSON;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    .line 40
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->toJSONString(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 41
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    if-nez v0, :cond_1

    .line 42
    new-instance v0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/utils/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    .line 44
    :cond_1
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->context:Landroid/content/Context;

    if-nez v0, :cond_2

    sget-object v1, Lcn/mhook/mhook/xposed/utils/H;->aContext:Landroid/content/Context;

    if-nez v1, :cond_2

    .line 45
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    const/16 v1, 0x1f4

    if-ge v0, v1, :cond_8

    .line 46
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0, p0}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    if-eqz v0, :cond_5

    .line 49
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    if-lez v0, :cond_4

    .line 50
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 51
    sget-object v2, Lcn/mhook/mhook/xposed/utils/H;->context:Landroid/content/Context;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcn/mhook/mhook/contentprovider/PrintData;->putData(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 53
    :cond_3
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->clear()V

    .line 54
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->context:Landroid/content/Context;

    invoke-static {v0, p0}, Lcn/mhook/mhook/contentprovider/PrintData;->putData(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2

    .line 56
    :cond_4
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->context:Landroid/content/Context;

    invoke-static {v0, p0}, Lcn/mhook/mhook/contentprovider/PrintData;->putData(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2

    .line 58
    :cond_5
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->aContext:Landroid/content/Context;

    if-eqz v0, :cond_8

    .line 59
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    if-lez v0, :cond_7

    .line 60
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 61
    sget-object v2, Lcn/mhook/mhook/xposed/utils/H;->aContext:Landroid/content/Context;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcn/mhook/mhook/contentprovider/PrintData;->putData(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 63
    :cond_6
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->clear()V

    .line 64
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->aContext:Landroid/content/Context;

    invoke-static {v0, p0}, Lcn/mhook/mhook/contentprovider/PrintData;->putData(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2

    .line 66
    :cond_7
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->aContext:Landroid/content/Context;

    invoke-static {v0, p0}, Lcn/mhook/mhook/contentprovider/PrintData;->putData(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    :catchall_0
    :cond_8
    :goto_2
    sget-object p0, Lcn/mhook/mhook/xposed/utils/H;->sInLog:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    return-void
.end method

.method public static putDetail(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Lcom/alibaba/fastjson/JSONArray;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2

    .line 116
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    if-eqz p0, :cond_0

    .line 117
    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v1, v1

    if-lez v1, :cond_0

    .line 118
    iget-object p0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    invoke-static {p0}, Lcom/alibaba/fastjson/JSONObject;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v1, "\u8be6\u60c5"

    invoke-virtual {v0, v1, p0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    :cond_0
    const-string/jumbo p0, "\u8c03\u7528"

    invoke-virtual {v0, p0, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
