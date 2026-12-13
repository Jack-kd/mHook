.class public Lcn/mhook/mhook/xposed/dialog/Dialog;
.super Ljava/lang/Object;
.source "Dialog.java"


# direct methods
.method static bridge synthetic -$$Nest$smstartHook()V
    .locals 0

    invoke-static {}, Lcn/mhook/mhook/xposed/dialog/Dialog;->startHook()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init()V
    .locals 3

    .line 21
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->pkg:Ljava/lang/String;

    const-string v1, "com.qmuiteam.qmuidemo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 23
    const-class v0, Landroid/app/Activity;

    new-instance v1, Lcn/mhook/mhook/xposed/dialog/Dialog$1;

    invoke-direct {v1}, Lcn/mhook/mhook/xposed/dialog/Dialog$1;-><init>()V

    const-string v2, "onCreate"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    :cond_0
    return-void
.end method

.method private static startHook()V
    .locals 3

    .line 38
    const-class v0, Landroid/app/Dialog;

    new-instance v1, Lcn/mhook/mhook/xposed/dialog/Dialog$2;

    invoke-direct {v1}, Lcn/mhook/mhook/xposed/dialog/Dialog$2;-><init>()V

    const-string/jumbo v2, "show"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    return-void
.end method
