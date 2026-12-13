.class public final Lcn/mhook/cloud/FeatureGate;
.super Ljava/lang/Object;
.source "FeatureGate.java"


# static fields
.field private static final CLOUD_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEFAULT_TTL_MS:J = 0x1b7740L

.field private static final FORCE_MIN_GAP_MS:J = 0xbb8L

.field private static final KEY_FORUM:Ljava/lang/String; = "forum"

.field private static final K_AT:Ljava/lang/String; = "at"

.field private static final K_CFG:Ljava/lang/String; = "cfg"

.field private static final K_ETAG:Ljava/lang/String; = "etag"

.field private static final K_FAILS:Ljava/lang/String; = "fails"

.field private static final K_NEXT:Ljava/lang/String; = "next"

.field private static final K_TTL:Ljava/lang/String; = "ttl"

.field private static final PAGE_KEYS:[[Ljava/lang/String;

.field private static final RETRY_BASE_MS:J = 0xea60L

.field private static final RETRY_MAX_MS:J = 0xdbba0L

.field private static final SP:Ljava/lang/String; = "mhook_feature_gate"

.field private static cfg:Lcom/alibaba/fastjson/JSONObject;

.field private static lastAttemptAt:J

.field private static loading:Z

.field private static netCached:Z

.field private static netCheckedAt:J

.field private static netOnline:Z

.field private static version:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetversion()I
    .locals 1

    sget v0, Lcn/mhook/cloud/FeatureGate;->version:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputloading(Z)V
    .locals 0

    sput-boolean p0, Lcn/mhook/cloud/FeatureGate;->loading:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputversion(I)V
    .locals 0

    sput p0, Lcn/mhook/cloud/FeatureGate;->version:I

    return-void
.end method

.method static bridge synthetic -$$Nest$smbackoff(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->backoff(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smclearBackoff(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->clearBackoff(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsave(Landroid/content/Context;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcn/mhook/cloud/FeatureGate;->save(Landroid/content/Context;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smsp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 0

    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smtouch(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->touch(Landroid/content/Context;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 10

    const/16 v0, 0xc

    .line 56
    new-array v0, v0, [[Ljava/lang/String;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "PAGE_DUMP"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "dump"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    aput-object v2, v0, v4

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "PAGE_SANDBOX"

    aput-object v3, v2, v4

    const-string v3, "sandbox"

    aput-object v3, v2, v5

    aput-object v2, v0, v5

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "PAGE_SANDBOX_EBPF"

    aput-object v3, v2, v4

    const-string v3, "ebpf"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "PAGE_SIGN"

    aput-object v3, v2, v4

    const-string/jumbo v3, "sign"

    aput-object v3, v2, v5

    const/4 v3, 0x3

    aput-object v2, v0, v3

    new-array v2, v1, [Ljava/lang/String;

    const-string v6, "PAGE_ROOTLESS"

    aput-object v6, v2, v4

    const-string v6, "rootless"

    aput-object v6, v2, v5

    const/4 v6, 0x4

    aput-object v2, v0, v6

    new-array v2, v1, [Ljava/lang/String;

    const-string v6, "PAGE_SODUMP"

    aput-object v6, v2, v4

    const-string/jumbo v6, "sodump"

    aput-object v6, v2, v5

    const/4 v6, 0x5

    aput-object v2, v0, v6

    new-array v2, v1, [Ljava/lang/String;

    const-string v6, "PAGE_HOOK_CFG"

    aput-object v6, v2, v4

    const-string v6, "hook"

    aput-object v6, v2, v5

    const/4 v6, 0x6

    aput-object v2, v0, v6

    new-array v2, v1, [Ljava/lang/String;

    const-string v6, "PAGE_APPXW"

    aput-object v6, v2, v4

    const-string v6, "appxw"

    aput-object v6, v2, v5

    const/4 v6, 0x7

    aput-object v2, v0, v6

    new-array v2, v1, [Ljava/lang/String;

    const-string v6, "PAGE_MKFIX"

    aput-object v6, v2, v4

    const-string v6, "mkfix"

    aput-object v6, v2, v5

    const/16 v6, 0x8

    aput-object v2, v0, v6

    new-array v2, v1, [Ljava/lang/String;

    const-string v6, "PAGE_CLOUD_UNPACK"

    aput-object v6, v2, v4

    const-string v6, "cloud_unpack"

    aput-object v6, v2, v5

    const/16 v7, 0x9

    aput-object v2, v0, v7

    new-array v2, v1, [Ljava/lang/String;

    const-string v7, "PAGE_STRESS"

    aput-object v7, v2, v4

    const-string/jumbo v7, "stress"

    aput-object v7, v2, v5

    const/16 v8, 0xa

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    const-string v8, "PAGE_FORUM"

    aput-object v8, v2, v4

    const-string v8, "forum"

    aput-object v8, v2, v5

    const/16 v9, 0xb

    aput-object v2, v0, v9

    sput-object v0, Lcn/mhook/cloud/FeatureGate;->PAGE_KEYS:[[Ljava/lang/String;

    .line 76
    new-instance v0, Ljava/util/HashSet;

    new-array v2, v3, [Ljava/lang/String;

    aput-object v6, v2, v4

    aput-object v7, v2, v5

    aput-object v8, v2, v1

    .line 77
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcn/mhook/cloud/FeatureGate;->CLOUD_KEYS:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static backoff(Landroid/content/Context;)V
    .locals 7

    .line 396
    const-string v0, "fails"

    :try_start_0
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    add-int/lit8 v2, v1, 0x1

    const/4 v3, 0x5

    .line 397
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const-wide/32 v3, 0xea60

    shl-long/2addr v3, v1

    const-wide/32 v5, 0xdbba0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    .line 398
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 399
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "next"

    .line 400
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    add-long/2addr v1, v3

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 401
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static clearBackoff(Landroid/content/Context;)V
    .locals 3

    .line 408
    :try_start_0
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "fails"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "next"

    const-wide/16 v1, 0x0

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static config(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2

    .line 101
    sget-object v0, Lcn/mhook/cloud/FeatureGate;->cfg:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_0

    return-object v0

    .line 105
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "cfg"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 106
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 107
    invoke-static {p0}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p0

    sput-object p0, Lcn/mhook/cloud/FeatureGate;->cfg:Lcom/alibaba/fastjson/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 111
    :catchall_0
    :cond_1
    sget-object p0, Lcn/mhook/cloud/FeatureGate;->cfg:Lcom/alibaba/fastjson/JSONObject;

    return-object p0
.end method

.method public static configVersion()I
    .locals 1

    .line 95
    sget v0, Lcn/mhook/cloud/FeatureGate;->version:I

    return v0
.end method

.method public static enabled(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 137
    invoke-static {p0, p1}, Lcn/mhook/cloud/FeatureGate;->entry(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p0

    const/4 p1, 0x1

    if-nez p0, :cond_0

    return p1

    .line 141
    :cond_0
    const-string v0, "on"

    invoke-virtual {p0, v0}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "1"

    invoke-virtual {p0, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    return p1
.end method

.method private static entry(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2

    .line 115
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->config(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 119
    :cond_0
    const-string v1, "features"

    invoke-virtual {p0, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 123
    :cond_1
    invoke-virtual {p0, p1}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 124
    instance-of p1, p0, Lcom/alibaba/fastjson/JSONObject;

    if-eqz p1, :cond_2

    .line 125
    check-cast p0, Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 127
    :cond_2
    instance-of p1, p0, Ljava/lang/Boolean;

    if-eqz p1, :cond_3

    .line 128
    new-instance p1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 129
    const-string v0, "on"

    invoke-virtual {p1, v0, p0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    :cond_3
    return-object v0
.end method

.method public static invalidate(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 415
    sput-object v0, Lcn/mhook/cloud/FeatureGate;->cfg:Lcom/alibaba/fastjson/JSONObject;

    .line 417
    :try_start_0
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static invalidateNetwork()V
    .locals 1

    const/4 v0, 0x0

    .line 184
    sput-boolean v0, Lcn/mhook/cloud/FeatureGate;->netCached:Z

    return-void
.end method

.method private static isCloud(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 188
    sget-object v0, Lcn/mhook/cloud/FeatureGate;->CLOUD_KEYS:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static keyForPage(I)Ljava/lang/String;
    .locals 6

    .line 242
    sget-object v0, Lcn/mhook/cloud/FeatureGate;->PAGE_KEYS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 243
    aget-object v5, v4, v2

    invoke-static {v5}, Lcn/mhook/cloud/FeatureGate;->pageConst(Ljava/lang/String;)I

    move-result v5

    if-ne p0, v5, :cond_0

    const/4 p0, 0x1

    .line 244
    aget-object p0, v4, p0

    return-object p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static markStale(Landroid/content/Context;)V
    .locals 3

    .line 278
    :try_start_0
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "at"

    const-wide/16 v1, 0x0

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "next"

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "fails"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static minCredits(Landroid/content/Context;Ljava/lang/String;)I
    .locals 1

    .line 146
    invoke-static {p0, p1}, Lcn/mhook/cloud/FeatureGate;->entry(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    .line 151
    :cond_0
    :try_start_0
    const-string v0, "min"

    invoke-virtual {p0, v0}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return p1
.end method

.method public static online(Landroid/content/Context;)Z
    .locals 6

    .line 159
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 160
    sget-boolean v2, Lcn/mhook/cloud/FeatureGate;->netCached:Z

    if-eqz v2, :cond_0

    sget-wide v2, Lcn/mhook/cloud/FeatureGate;->netCheckedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    .line 161
    sget-boolean p0, Lcn/mhook/cloud/FeatureGate;->netOnline:Z

    return p0

    :cond_0
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 166
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v4, "connectivity"

    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-eqz p0, :cond_2

    .line 168
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v4

    if-nez v4, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    .line 170
    :cond_1
    invoke-virtual {p0, v4}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    const/16 v4, 0xc

    .line 171
    invoke-virtual {p0, v4}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    move v3, v2

    .line 176
    :catchall_0
    :cond_2
    sput-boolean v2, Lcn/mhook/cloud/FeatureGate;->netCached:Z

    .line 177
    sput-wide v0, Lcn/mhook/cloud/FeatureGate;->netCheckedAt:J

    .line 178
    sput-boolean v3, Lcn/mhook/cloud/FeatureGate;->netOnline:Z

    return v3
.end method

.method private static pageConst(Ljava/lang/String;)I
    .locals 1

    .line 252
    :try_start_0
    const-class v0, Lcn/mhook/fragment/HomePageBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/high16 p0, -0x80000000

    return p0
.end method

.method public static reason(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_5

    .line 219
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {p0, p1}, Lcn/mhook/cloud/FeatureGate;->visible(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 222
    :cond_0
    invoke-static {p1}, Lcn/mhook/cloud/FeatureGate;->isCloud(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 223
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->online(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 224
    const-string/jumbo p0, "\u9700\u8981\u8054\u7f51\u540e\u4f7f\u7528"

    return-object p0

    .line 226
    :cond_1
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->loggedIn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 227
    const-string/jumbo p0, "\u767b\u5f55\u540e\u4f7f\u7528"

    return-object p0

    .line 230
    :cond_2
    const-string v0, "forum"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->config(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    if-nez v0, :cond_3

    .line 231
    const-string/jumbo p0, "\u9700\u8981\u8054\u7f51\u83b7\u53d6\u914d\u7f6e\u540e\u4f7f\u7528"

    return-object p0

    .line 233
    :cond_3
    invoke-static {p0, p1}, Lcn/mhook/cloud/FeatureGate;->enabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 234
    const-string/jumbo p0, "\u8be5\u529f\u80fd\u5df2\u5173\u95ed"

    return-object p0

    .line 236
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u8be5\u529f\u80fd\u9700\u8981 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcn/mhook/cloud/FeatureGate;->minCredits(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u79ef\u5206\uff08\u5f53\u524d "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 237
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->credits(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo p1, "\uff09"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static refreshAsync(Landroid/content/Context;ZLjava/lang/Runnable;)V
    .locals 6

    .line 289
    sget-boolean v0, Lcn/mhook/cloud/FeatureGate;->loading:Z

    if-nez v0, :cond_5

    if-nez p0, :cond_0

    goto :goto_1

    .line 296
    :cond_0
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->online(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p2, :cond_5

    .line 298
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    .line 302
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    if-eqz p1, :cond_3

    .line 305
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v2, "fails"

    const/4 v3, 0x0

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-lez p1, :cond_2

    const-wide/16 v2, 0x3a98

    goto :goto_0

    :cond_2
    const-wide/16 v2, 0xbb8

    .line 306
    :goto_0
    sget-wide v4, Lcn/mhook/cloud/FeatureGate;->lastAttemptAt:J

    sub-long v4, v0, v4

    cmp-long p1, v4, v2

    if-gez p1, :cond_4

    if-eqz p2, :cond_5

    .line 308
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    .line 312
    :cond_3
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->stale(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_4

    if-eqz p2, :cond_5

    .line 314
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    .line 318
    :cond_4
    sput-wide v0, Lcn/mhook/cloud/FeatureGate;->lastAttemptAt:J

    const/4 p1, 0x1

    .line 319
    sput-boolean p1, Lcn/mhook/cloud/FeatureGate;->loading:Z

    .line 320
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcn/mhook/cloud/FeatureGate$1;

    invoke-direct {v0, p0, p2}, Lcn/mhook/cloud/FeatureGate$1;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 359
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_5
    :goto_1
    return-void
.end method

.method private static save(Landroid/content/Context;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)Z
    .locals 9

    .line 365
    const-string v0, "cfg"

    const-string/jumbo v1, "ttl"

    const/4 v2, 0x0

    .line 366
    :try_start_0
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 367
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v3

    const/16 v4, 0x3c

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-long v3, v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    goto :goto_0

    :cond_0
    const-wide/32 v3, 0x1b7740

    .line 369
    :goto_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v5

    .line 370
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    const/4 v7, 0x0

    invoke-interface {v6, v0, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 371
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_1

    :cond_1
    move v6, v2

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v6, 0x1

    .line 372
    :goto_2
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 373
    invoke-interface {p0, v0, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "at"

    .line 374
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-interface {p0, v0, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 375
    invoke-interface {p0, v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-eqz p2, :cond_3

    .line 376
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 377
    const-string v0, "etag"

    invoke-interface {p0, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 379
    :cond_3
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 380
    sput-object p1, Lcn/mhook/cloud/FeatureGate;->cfg:Lcom/alibaba/fastjson/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v6

    :catchall_0
    return v2
.end method

.method private static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 423
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "mhook_feature_gate"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static stale(Landroid/content/Context;)Z
    .locals 9

    const/4 v0, 0x1

    .line 263
    :try_start_0
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "next"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    cmp-long v5, v1, v3

    const/4 v6, 0x0

    if-lez v5, :cond_0

    .line 264
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    cmp-long v1, v7, v1

    if-gez v1, :cond_0

    return v6

    .line 267
    :cond_0
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "at"

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 268
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string/jumbo v3, "ttl"

    const-wide/32 v4, 0x1b7740

    invoke-interface {p0, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 269
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr v7, v1

    cmp-long p0, v7, v3

    if-lez p0, :cond_1

    return v0

    :cond_1
    return v6

    :catchall_0
    return v0
.end method

.method private static touch(Landroid/content/Context;)V
    .locals 3

    .line 389
    :try_start_0
    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static visible(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x1

    if-eqz p1, :cond_7

    .line 193
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 197
    :cond_0
    invoke-static {p1}, Lcn/mhook/cloud/FeatureGate;->isCloud(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 198
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->loggedIn(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->online(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    return v2

    .line 204
    :cond_2
    const-string v1, "forum"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {p0}, Lcn/mhook/cloud/FeatureGate;->config(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    if-nez v1, :cond_3

    return v2

    .line 207
    :cond_3
    invoke-static {p0, p1}, Lcn/mhook/cloud/FeatureGate;->enabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    .line 210
    :cond_4
    invoke-static {p0, p1}, Lcn/mhook/cloud/FeatureGate;->minCredits(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    if-gtz p1, :cond_5

    return v0

    .line 214
    :cond_5
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->credits(Landroid/content/Context;)I

    move-result p0

    if-lt p0, p1, :cond_6

    return v0

    :cond_6
    return v2

    :cond_7
    :goto_0
    return v0
.end method
