.class public Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader;
.super Ljava/lang/Object;
.source "TinkerResourceLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "Tinker.ResourceLoader"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static loadTinkerResources(Landroid/app/Application;Ljava/lang/String;)Z
    .locals 3

    .line 52
    invoke-static {p1}, Lcom/tamsiree/rxkit/RxFileTool;->isFileExists(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 54
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcn/mhook/mhook/xposed/res_fix/TinkerResourcePatcher;->isResourceCanPatch(Landroid/content/Context;)V

    .line 55
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/res_fix/TinkerResourcePatcher;->monkeyPatchExistingResources(Landroid/content/Context;Ljava/lang/String;)V

    .line 56
    const-string/jumbo p1, "\u8f93\u51fa\u65e5\u5fd7"

    const-string/jumbo v0, "\u68c0\u6d4bMK\u70ed\u4fee\u590d-\u8d44\u6e90"

    const-string v2, ""

    invoke-static {p1, v0, v2}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 62
    invoke-static {p0}, Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor;->tryStart(Landroid/app/Application;)V

    const/4 p0, 0x1

    return p0

    .line 58
    :catchall_0
    const-string p0, "Tinker.ResourceLoader"

    const-string p1, "install resources failed"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method
