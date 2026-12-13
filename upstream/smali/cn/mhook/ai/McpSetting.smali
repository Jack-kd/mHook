.class public Lcn/mhook/ai/McpSetting;
.super Ljava/lang/Object;
.source "McpSetting.java"


# static fields
.field public static final DEFAULT_JSON:Ljava/lang/String; = "[{\"name\":\"MTApkMcp\",\"label\":\"MT\u7ba1\u7406\u5668\u00b7APK\u5206\u6790\",\"url\":\"http://127.0.0.1:8787/mcp\",\"token\":\"\",\"enable\":false},{\"name\":\"XuanXingNieHe\",\"label\":\"\u7384\u661f\u9006\u6838\u00b7\u805a\u5408\u9006\u5411\",\"url\":\"http://127.0.0.1:8000/mcp\",\"token\":\"\",\"enable\":false},{\"name\":\"ProxyPinMcp\",\"label\":\"ProxyPin\u00b7\u6293\u5305\u5206\u6790\",\"url\":\"http://127.0.0.1:9010/mcp\",\"token\":\"\",\"enable\":false}]"

.field private static final KEY_SERVERS:Ljava/lang/String; = "servers"

.field private static final PREFS:Ljava/lang/String; = "mcp_setting"

.field public static final PROBE_PORTS:[[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    const/4 v0, 0x3

    .line 20
    new-array v1, v0, [[Ljava/lang/String;

    const/4 v2, 0x5

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "MTApkMcp"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "8787"

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-string v4, "8788"

    const/4 v7, 0x2

    aput-object v4, v3, v7

    const-string v4, "8080"

    aput-object v4, v3, v0

    const-string v8, "9999"

    const/4 v9, 0x4

    aput-object v8, v3, v9

    aput-object v3, v1, v5

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "XuanXingNieHe"

    aput-object v3, v2, v5

    const-string v3, "8000"

    aput-object v3, v2, v6

    const-string v3, "8001"

    aput-object v3, v2, v7

    aput-object v4, v2, v0

    const-string v3, "9000"

    aput-object v3, v2, v9

    aput-object v2, v1, v6

    new-array v2, v9, [Ljava/lang/String;

    const-string v3, "ProxyPinMcp"

    aput-object v3, v2, v5

    const-string v3, "9010"

    aput-object v3, v2, v6

    const-string v3, "9011"

    aput-object v3, v2, v7

    const-string v3, "9020"

    aput-object v3, v2, v0

    aput-object v2, v1, v7

    sput-object v1, Lcn/mhook/ai/McpSetting;->PROBE_PORTS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static enabledCount(Landroid/content/Context;)I
    .locals 3

    .line 58
    invoke-static {p0}, Lcn/mhook/ai/McpSetting;->getServers(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p0

    .line 59
    invoke-virtual {p0}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 60
    check-cast v1, Lcom/alibaba/fastjson/JSONObject;

    const-string v2, "enable"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static findServer(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2

    .line 46
    invoke-static {p0}, Lcn/mhook/ai/McpSetting;->getServers(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p0

    .line 47
    invoke-virtual {p0}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 48
    check-cast v0, Lcom/alibaba/fastjson/JSONObject;

    .line 49
    const-string v1, "name"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getServers(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONArray;
    .locals 2

    .line 31
    invoke-static {p0}, Lcn/mhook/ai/McpSetting;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "servers"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 33
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 34
    invoke-static {p0}, Lcom/alibaba/fastjson/JSON;->parseArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 38
    :catchall_0
    :cond_0
    const-string p0, "[{\"name\":\"MTApkMcp\",\"label\":\"MT\u7ba1\u7406\u5668\u00b7APK\u5206\u6790\",\"url\":\"http://127.0.0.1:8787/mcp\",\"token\":\"\",\"enable\":false},{\"name\":\"XuanXingNieHe\",\"label\":\"\u7384\u661f\u9006\u6838\u00b7\u805a\u5408\u9006\u5411\",\"url\":\"http://127.0.0.1:8000/mcp\",\"token\":\"\",\"enable\":false},{\"name\":\"ProxyPinMcp\",\"label\":\"ProxyPin\u00b7\u6293\u5305\u5206\u6790\",\"url\":\"http://127.0.0.1:9010/mcp\",\"token\":\"\",\"enable\":false}]"

    invoke-static {p0}, Lcom/alibaba/fastjson/JSON;->parseArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static saveServers(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;)V
    .locals 1

    .line 42
    invoke-static {p0}, Lcn/mhook/ai/McpSetting;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string v0, "servers"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 27
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "mcp_setting"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
