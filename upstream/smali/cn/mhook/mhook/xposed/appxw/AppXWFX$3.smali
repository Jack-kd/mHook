.class Lcn/mhook/mhook/xposed/appxw/AppXWFX$3;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "AppXWFX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/appxw/AppXWFX;->hookActivityOnCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/mhook/xposed/appxw/AppXWFX;


# direct methods
.method constructor <init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX$3;->this$0:Lcn/mhook/mhook/xposed/appxw/AppXWFX;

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

    .line 82
    invoke-super {p0, p1}, Lde/robv/android/xposed/XC_MethodHook;->beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    .line 83
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcn/mhook/mhook/xposed/utils/H;->getStackTrace()Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    invoke-static {p1, v1}, Lcn/mhook/mhook/xposed/utils/H;->putDetail(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Lcom/alibaba/fastjson/JSONArray;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    const-string/jumbo v1, "\u754c\u9762\u542f\u52a8"

    invoke-static {v1, v0, p1}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V

    return-void
.end method
