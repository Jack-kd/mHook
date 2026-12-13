.class Lcn/mhook/mhook/xposed/StartHook$5;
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

.field final synthetic val$p:Ljava/util/List;


# direct methods
.method constructor <init>(Lcn/mhook/mhook/xposed/StartHook;Ljava/util/List;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcn/mhook/mhook/xposed/StartHook$5;->this$0:Lcn/mhook/mhook/xposed/StartHook;

    iput-object p2, p0, Lcn/mhook/mhook/xposed/StartHook$5;->val$p:Ljava/util/List;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 148
    invoke-super {p0, p1}, Lde/robv/android/xposed/XC_MethodHook;->beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    .line 149
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    iget-object v0, p0, Lcn/mhook/mhook/xposed/StartHook$5;->val$p:Ljava/util/List;

    const-class v1, Landroid/app/Application;

    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    aget-object p1, p1, v0

    check-cast p1, Landroid/app/Application;

    .line 150
    invoke-virtual {p1}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    .line 151
    iget-object v0, p0, Lcn/mhook/mhook/xposed/StartHook$5;->this$0:Lcn/mhook/mhook/xposed/StartHook;

    invoke-static {v0, p1}, Lcn/mhook/mhook/xposed/StartHook;->-$$Nest$mstartHook(Lcn/mhook/mhook/xposed/StartHook;Ljava/lang/ClassLoader;)V

    return-void
.end method
