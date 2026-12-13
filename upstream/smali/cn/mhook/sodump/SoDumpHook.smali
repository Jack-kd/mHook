.class public final Lcn/mhook/sodump/SoDumpHook;
.super Ljava/lang/Object;
.source "SoDumpHook.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/sodump/SoDumpHook$Listener;
    }
.end annotation


# static fields
.field private static volatile listener:Lcn/mhook/sodump/SoDumpHook$Listener;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cancelled()Z
    .locals 1

    .line 44
    sget-object v0, Lcn/mhook/sodump/SoDumpHook;->listener:Lcn/mhook/sodump/SoDumpHook$Listener;

    if-eqz v0, :cond_0

    .line 45
    invoke-interface {v0}, Lcn/mhook/sodump/SoDumpHook$Listener;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static clear()V
    .locals 1

    const/4 v0, 0x0

    .line 26
    sput-object v0, Lcn/mhook/sodump/SoDumpHook;->listener:Lcn/mhook/sodump/SoDumpHook$Listener;

    return-void
.end method

.method public static log(Ljava/lang/String;)V
    .locals 1

    .line 30
    sget-object v0, Lcn/mhook/sodump/SoDumpHook;->listener:Lcn/mhook/sodump/SoDumpHook$Listener;

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    .line 32
    invoke-interface {v0, p0}, Lcn/mhook/sodump/SoDumpHook$Listener;->onLog(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static progress(II)V
    .locals 1

    .line 37
    sget-object v0, Lcn/mhook/sodump/SoDumpHook;->listener:Lcn/mhook/sodump/SoDumpHook$Listener;

    if-eqz v0, :cond_0

    .line 39
    invoke-interface {v0, p0, p1}, Lcn/mhook/sodump/SoDumpHook$Listener;->onProgress(II)V

    :cond_0
    return-void
.end method

.method public static set(Lcn/mhook/sodump/SoDumpHook$Listener;)V
    .locals 0

    .line 22
    sput-object p0, Lcn/mhook/sodump/SoDumpHook;->listener:Lcn/mhook/sodump/SoDumpHook$Listener;

    return-void
.end method
