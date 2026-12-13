.class Lcn/mhook/mhook/xposed/appFun$10;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "appFun.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/appFun;->FProxy()V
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

    .line 123
    iput-object p1, p0, Lcn/mhook/mhook/xposed/appFun$10;->this$0:Lcn/mhook/mhook/xposed/appFun;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lde/robv/android/xposed/XC_MethodHook;->beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    .line 127
    const-string/jumbo v0, "\u5c1d\u8bd5\u83b7\u53d6HOST"

    invoke-static {}, Lcn/mhook/mhook/xposed/utils/H;->getStackTrace()Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    const-string/jumbo v2, "\u4ee3\u7406\u68c0\u6d4b"

    invoke-static {v2, v0, v1}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 128
    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    return-void
.end method
