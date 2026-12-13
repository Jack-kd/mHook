.class Lcn/mhook/mhook/xposed/appFun$7;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "appFun.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/appFun;->putJson()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/mhook/xposed/appFun;


# direct methods
.method constructor <init>(Lcn/mhook/mhook/xposed/appFun;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcn/mhook/mhook/xposed/appFun$7;->this$0:Lcn/mhook/mhook/xposed/appFun;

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

    .line 92
    invoke-super {p0, p1}, Lde/robv/android/xposed/XC_MethodHook;->beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    .line 93
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    invoke-static {p1}, Lcom/alibaba/fastjson/JSONObject;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcn/mhook/mhook/xposed/utils/H;->getStackTrace()Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0

    const-string/jumbo v1, "\u6dfb\u52a0JSONObject"

    invoke-static {v1, p1, v0}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V

    return-void
.end method
