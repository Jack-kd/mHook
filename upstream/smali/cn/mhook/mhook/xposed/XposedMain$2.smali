.class Lcn/mhook/mhook/xposed/XposedMain$2;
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

    .line 61
    iput-object p1, p0, Lcn/mhook/mhook/xposed/XposedMain$2;->this$0:Lcn/mhook/mhook/xposed/XposedMain;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 64
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    check-cast p1, Landroid/content/Context;

    if-eqz p1, :cond_0

    .line 66
    sput-object p1, Lcn/mhook/mhook/xposed/utils/H;->context:Landroid/content/Context;

    .line 67
    invoke-static {}, Lcn/mhook/mhook/xposed/utils/H;->flush()V

    .line 68
    new-instance p1, Lcn/mhook/mhook/xposed/StartHook;

    invoke-direct {p1}, Lcn/mhook/mhook/xposed/StartHook;-><init>()V

    invoke-virtual {p1}, Lcn/mhook/mhook/xposed/StartHook;->init()V

    :cond_0
    return-void
.end method
