.class Lcn/mhook/mhook/xposed/StartHook$2;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "StartHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/StartHook;->t(Ljava/lang/reflect/Method;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/mhook/xposed/StartHook;


# direct methods
.method constructor <init>(Lcn/mhook/mhook/xposed/StartHook;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcn/mhook/mhook/xposed/StartHook$2;->this$0:Lcn/mhook/mhook/xposed/StartHook;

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

    .line 109
    invoke-super {p0, p1}, Lde/robv/android/xposed/XC_MethodHook;->afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    .line 110
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Application;

    .line 111
    invoke-virtual {p1}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    .line 112
    iget-object v0, p0, Lcn/mhook/mhook/xposed/StartHook$2;->this$0:Lcn/mhook/mhook/xposed/StartHook;

    invoke-static {v0, p1}, Lcn/mhook/mhook/xposed/StartHook;->-$$Nest$mstartHook(Lcn/mhook/mhook/xposed/StartHook;Ljava/lang/ClassLoader;)V

    return-void
.end method
