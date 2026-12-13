.class Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "AppXWFX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1;


# direct methods
.method constructor <init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1$1;->this$2:Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1;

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

    .line 165
    invoke-super {p0, p1}, Lde/robv/android/xposed/XC_MethodHook;->beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    .line 166
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cn.mhook.mhook.xposed"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 167
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {}, Lcn/mhook/mhook/xposed/utils/H;->getStackTrace()Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/mhook/xposed/utils/H;->putDetail(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Lcom/alibaba/fastjson/JSONArray;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    const-string/jumbo v1, "\u70b9\u51fb\u4e8b\u4ef6\u89e6\u53d1"

    invoke-static {v1, p1, v0}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
