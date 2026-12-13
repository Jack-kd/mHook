.class Lcn/mhook/mhook/xposed/pro/SettingPro$9;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "SettingPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/pro/SettingPro;->init(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/mhook/xposed/pro/SettingPro;


# direct methods
.method constructor <init>(Lcn/mhook/mhook/xposed/pro/SettingPro;)V
    .locals 0

    .line 200
    iput-object p1, p0, Lcn/mhook/mhook/xposed/pro/SettingPro$9;->this$0:Lcn/mhook/mhook/xposed/pro/SettingPro;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2

    .line 203
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/InputStream;

    .line 204
    instance-of v1, v0, Lcn/mhook/mhook/xposed/pro/FilterXpInputStream;

    if-eqz v1, :cond_0

    .line 205
    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    return-void

    .line 207
    :cond_0
    new-instance v1, Lcn/mhook/mhook/xposed/pro/FilterXpInputStream;

    invoke-direct {v1, v0}, Lcn/mhook/mhook/xposed/pro/FilterXpInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {p1, v1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    return-void
.end method
