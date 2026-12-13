.class public Lcn/mhook/mhook/xposed/appxw/AppXWFX;
.super Ljava/lang/Object;
.source "AppXWFX.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker;
    }
.end annotation


# static fields
.field private static final FILE_SEEN_MAX:I = 0x1f4


# instance fields
.field private final fileSeen:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final lpparam:Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;


# direct methods
.method static bridge synthetic -$$Nest$fgetfileSeen(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->fileSeen:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smisNoisyPath(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->isNoisyPath(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->fileSeen:Ljava/util/Set;

    .line 34
    iput-object p1, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->lpparam:Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

    .line 35
    const-string p1, "appCfgEnable"

    invoke-static {p1}, Lcn/mhook/mhook/xposed/Config;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 38
    :cond_0
    const-string p1, "dialog"

    invoke-static {p1}, Lcn/mhook/mhook/xposed/Config;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->hookDialog()V

    .line 39
    :cond_1
    const-string/jumbo p1, "toast"

    invoke-static {p1}, Lcn/mhook/mhook/xposed/Config;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->hookToast()V

    .line 40
    :cond_2
    const-string p1, "button"

    invoke-static {p1}, Lcn/mhook/mhook/xposed/Config;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-direct {p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->hookOnClick()V

    .line 41
    :cond_3
    const-string p1, "activity_goto"

    invoke-static {p1}, Lcn/mhook/mhook/xposed/Config;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-direct {p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->hookActivityOnCreate()V

    .line 42
    :cond_4
    const-string p1, "activity_finish"

    invoke-static {p1}, Lcn/mhook/mhook/xposed/Config;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-direct {p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->hookActivitySkip()V

    .line 43
    :cond_5
    const-string p1, "file"

    invoke-static {p1}, Lcn/mhook/mhook/xposed/Config;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-direct {p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->hookFiles()V

    .line 44
    :cond_6
    invoke-direct {p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->initMethodReturnProbe()V

    return-void
.end method

.method private hookActivityOnCreate()V
    .locals 3

    .line 79
    const-class v0, Landroid/app/Activity;

    new-instance v1, Lcn/mhook/mhook/xposed/appxw/AppXWFX$3;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX$3;-><init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)V

    const-string v2, "onCreate"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    return-void
.end method

.method private hookActivitySkip()V
    .locals 3

    .line 89
    const-class v0, Landroid/app/Instrumentation;

    new-instance v1, Lcn/mhook/mhook/xposed/appxw/AppXWFX$4;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX$4;-><init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)V

    const-string v2, "execStartActivity"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    return-void
.end method

.method private hookDialog()V
    .locals 3

    .line 59
    const-class v0, Landroid/app/Dialog;

    new-instance v1, Lcn/mhook/mhook/xposed/appxw/AppXWFX$1;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX$1;-><init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)V

    const-string/jumbo v2, "show"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    return-void
.end method

.method private hookFiles()V
    .locals 2

    .line 110
    const-class v0, Ljava/io/File;

    new-instance v1, Lcn/mhook/mhook/xposed/appxw/AppXWFX$5;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX$5;-><init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)V

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    return-void
.end method

.method private hookOnClick()V
    .locals 4

    .line 150
    const-class v0, Landroid/view/View;

    const-class v1, Landroid/view/View$OnClickListener;

    new-instance v2, Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker;-><init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX;Lcn/mhook/mhook/xposed/appxw/AppXWFX-IA;)V

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string/jumbo v2, "setOnClickListener"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    return-void
.end method

.method private hookToast()V
    .locals 3

    .line 69
    const-class v0, Landroid/widget/Toast;

    new-instance v1, Lcn/mhook/mhook/xposed/appxw/AppXWFX$2;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX$2;-><init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)V

    const-string/jumbo v2, "show"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    return-void
.end method

.method private initMethodReturnProbe()V
    .locals 3

    .line 50
    const-string v0, "methodReturn"

    :try_start_0
    invoke-static {}, Lcn/mhook/mhook/xposed/Config;->getAppCfg()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 51
    invoke-virtual {v1, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 52
    iget-object v2, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->lpparam:Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

    invoke-virtual {v1, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0

    invoke-static {v2, v0}, Lcn/mhook/mhook/xposed/appxw/MethodReturnProbe;->init(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;Lcom/alibaba/fastjson/JSONArray;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static isNoisyPath(Ljava/lang/String;)Z
    .locals 1

    .line 140
    const-string v0, "/system/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/proc/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/dev/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/sys/"

    .line 141
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/apex/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/data/app/"

    .line 142
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/data/dalvik-cache/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/data/misc/"

    .line 143
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/data/local/tmp/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/cache/"

    .line 144
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_1

    const-string v0, ".dex"

    .line 145
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".apk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".odex"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".vdex"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "/data/user/0/xm.mhook.pro"

    .line 146
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method
