.class public Lcn/mhook/mhook/xposed/H;
.super Ljava/lang/Object;
.source "H.java"


# static fields
.field public static aContext:Landroid/content/Context;

.field public static context:Landroid/content/Context;

.field public static loadPackageParam:Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

.field public static pkg:Ljava/lang/String;

.field public static waitSend:Lcom/alibaba/fastjson/JSONArray;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 55
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 56
    const-string/jumbo v1, "type"

    invoke-virtual {v0, v1, p0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    const-string p0, "msg"

    invoke-virtual {v0, p0, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    const-string p0, "other"

    invoke-virtual {v0, p0, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static p(Ljava/lang/String;)V
    .locals 3

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "test---"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 26
    sget-object v0, Lcn/mhook/mhook/xposed/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    if-nez v0, :cond_0

    .line 27
    new-instance v0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    sput-object v0, Lcn/mhook/mhook/xposed/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    .line 29
    :cond_0
    sget-object v0, Lcn/mhook/mhook/xposed/H;->context:Landroid/content/Context;

    if-nez v0, :cond_1

    sget-object v1, Lcn/mhook/mhook/xposed/H;->aContext:Landroid/content/Context;

    if-nez v1, :cond_1

    .line 30
    sget-object v0, Lcn/mhook/mhook/xposed/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0, p0}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    return-void

    :cond_1
    if-eqz v0, :cond_4

    .line 32
    sget-object v0, Lcn/mhook/mhook/xposed/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    if-lez v0, :cond_3

    .line 33
    sget-object v0, Lcn/mhook/mhook/xposed/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 34
    sget-object v2, Lcn/mhook/mhook/xposed/H;->context:Landroid/content/Context;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcn/mhook/mhook/contentprovider/PrintData;->putData(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 36
    :cond_2
    sget-object v0, Lcn/mhook/mhook/xposed/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->clear()V

    .line 37
    sget-object v0, Lcn/mhook/mhook/xposed/H;->context:Landroid/content/Context;

    invoke-static {v0, p0}, Lcn/mhook/mhook/contentprovider/PrintData;->putData(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 39
    :cond_3
    sget-object v0, Lcn/mhook/mhook/xposed/H;->context:Landroid/content/Context;

    invoke-static {v0, p0}, Lcn/mhook/mhook/contentprovider/PrintData;->putData(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 41
    :cond_4
    sget-object v0, Lcn/mhook/mhook/xposed/H;->aContext:Landroid/content/Context;

    if-eqz v0, :cond_7

    .line 42
    sget-object v0, Lcn/mhook/mhook/xposed/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    if-lez v0, :cond_6

    .line 43
    sget-object v0, Lcn/mhook/mhook/xposed/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 44
    sget-object v2, Lcn/mhook/mhook/xposed/H;->aContext:Landroid/content/Context;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcn/mhook/mhook/contentprovider/PrintData;->putData(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 46
    :cond_5
    sget-object v0, Lcn/mhook/mhook/xposed/H;->waitSend:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->clear()V

    .line 47
    sget-object v0, Lcn/mhook/mhook/xposed/H;->aContext:Landroid/content/Context;

    invoke-static {v0, p0}, Lcn/mhook/mhook/contentprovider/PrintData;->putData(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 49
    :cond_6
    sget-object v0, Lcn/mhook/mhook/xposed/H;->aContext:Landroid/content/Context;

    invoke-static {v0, p0}, Lcn/mhook/mhook/contentprovider/PrintData;->putData(Landroid/content/Context;Ljava/lang/String;)V

    :cond_7
    return-void
.end method
