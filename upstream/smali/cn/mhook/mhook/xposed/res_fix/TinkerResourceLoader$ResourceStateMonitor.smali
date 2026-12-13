.class Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor;
.super Ljava/lang/Object;
.source "TinkerResourceLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ResourceStateMonitor"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor$HackerCallback;
    }
.end annotation


# static fields
.field private static started:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fetchMHObject(Landroid/content/Context;)Landroid/os/Handler;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 93
    invoke-static {p0, v0}, Lcn/mhook/mhook/xposed/fix/ShareReflectUtil;->getActivityThread(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    .line 94
    const-string v0, "mH"

    invoke-static {p0, v0}, Lcn/mhook/mhook/xposed/fix/ShareReflectUtil;->findField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 95
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    return-object p0
.end method

.method private static interceptHandler(Landroid/os/Handler;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 99
    const-class v0, Landroid/os/Handler;

    const-string v1, "mCallback"

    invoke-static {v0, v1}, Lcn/mhook/mhook/xposed/fix/ShareReflectUtil;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 100
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler$Callback;

    .line 101
    new-instance v2, Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor$HackerCallback;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor$HackerCallback;-><init>(Landroid/os/Handler$Callback;Ljava/lang/Class;)V

    .line 102
    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static tryStart(Landroid/app/Application;)V
    .locals 2

    .line 81
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    sget-boolean v0, Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor;->started:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 85
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor;->fetchMHObject(Landroid/content/Context;)Landroid/os/Handler;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor;->interceptHandler(Landroid/os/Handler;)V

    const/4 p0, 0x1

    .line 86
    sput-boolean p0, Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor;->started:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 88
    const-string v0, "Tinker.ResourceLoader"

    const-string v1, "ResourceStateMonitor start failed, simply ignore."

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method
