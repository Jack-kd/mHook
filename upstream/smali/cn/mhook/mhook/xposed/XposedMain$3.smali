.class Lcn/mhook/mhook/xposed/XposedMain$3;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "XposedMain.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/XposedMain;->init(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/mhook/xposed/XposedMain;


# direct methods
.method constructor <init>(Lcn/mhook/mhook/xposed/XposedMain;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcn/mhook/mhook/xposed/XposedMain$3;->this$0:Lcn/mhook/mhook/xposed/XposedMain;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 76
    invoke-super {p0, p1}, Lde/robv/android/xposed/XC_MethodHook;->beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    .line 77
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    if-eqz p1, :cond_0

    .line 79
    sput-object p1, Lcn/mhook/mhook/xposed/utils/H;->context:Landroid/content/Context;

    .line 80
    new-instance p1, Lcn/mhook/mhook/xposed/StartHook;

    invoke-direct {p1}, Lcn/mhook/mhook/xposed/StartHook;-><init>()V

    invoke-virtual {p1}, Lcn/mhook/mhook/xposed/StartHook;->init()V

    :cond_0
    return-void
.end method
