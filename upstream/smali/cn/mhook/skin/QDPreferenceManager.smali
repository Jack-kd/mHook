.class public Lcn/mhook/skin/QDPreferenceManager;
.super Ljava/lang/Object;
.source "QDPreferenceManager.java"


# static fields
.field private static final APP_SKIN_INDEX:Ljava/lang/String; = "app_skin_index"

.field private static final APP_VERSION_CODE:Ljava/lang/String; = "app_version_code"

.field private static sPreferences:Landroid/content/SharedPreferences;

.field private static sQDPreferenceManager:Lcn/mhook/skin/QDPreferenceManager;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    sput-object p1, Lcn/mhook/skin/QDPreferenceManager;->sPreferences:Landroid/content/SharedPreferences;

    return-void
.end method

.method public static final getInstance(Landroid/content/Context;)Lcn/mhook/skin/QDPreferenceManager;
    .locals 1

    .line 23
    sget-object v0, Lcn/mhook/skin/QDPreferenceManager;->sQDPreferenceManager:Lcn/mhook/skin/QDPreferenceManager;

    if-nez v0, :cond_0

    .line 24
    new-instance v0, Lcn/mhook/skin/QDPreferenceManager;

    invoke-direct {v0, p0}, Lcn/mhook/skin/QDPreferenceManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcn/mhook/skin/QDPreferenceManager;->sQDPreferenceManager:Lcn/mhook/skin/QDPreferenceManager;

    .line 26
    :cond_0
    sget-object p0, Lcn/mhook/skin/QDPreferenceManager;->sQDPreferenceManager:Lcn/mhook/skin/QDPreferenceManager;

    return-object p0
.end method


# virtual methods
.method public getSkinIndex()I
    .locals 3

    .line 46
    sget-object v0, Lcn/mhook/skin/QDPreferenceManager;->sPreferences:Landroid/content/SharedPreferences;

    const-string v1, "app_skin_index"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getVersionCode()I
    .locals 3

    .line 36
    sget-object v0, Lcn/mhook/skin/QDPreferenceManager;->sPreferences:Landroid/content/SharedPreferences;

    const-string v1, "app_version_code"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public setAppVersionCode(I)V
    .locals 2

    .line 30
    sget-object v0, Lcn/mhook/skin/QDPreferenceManager;->sPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 31
    const-string v1, "app_version_code"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 32
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setSkinIndex(I)V
    .locals 2

    .line 40
    sget-object v0, Lcn/mhook/skin/QDPreferenceManager;->sPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 41
    const-string v1, "app_skin_index"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 42
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
