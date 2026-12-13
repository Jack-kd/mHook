.class public final Lcn/mhook/xp/XpGuard;
.super Ljava/lang/Object;
.source "XpGuard.java"


# static fields
.field public static final PROP_ACTIVE:Ljava/lang/String; = "mhook.xp.active"

.field private static cached:Ljava/lang/Boolean;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static available()Z
    .locals 2

    .line 28
    sget-object v0, Lcn/mhook/xp/XpGuard;->cached:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 29
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 33
    :cond_0
    :try_start_0
    const-string v0, "1"

    const-string v1, "mhook.xp.active"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 36
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lcn/mhook/xp/XpGuard;->cached:Ljava/lang/Boolean;

    return v0
.end method

.method public static frameworkPresent()Z
    .locals 1

    .line 49
    :try_start_0
    const-string v0, "de.robv.android.xposed.XposedBridge"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    return v0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method public static recheck()Z
    .locals 1

    const/4 v0, 0x0

    .line 42
    sput-object v0, Lcn/mhook/xp/XpGuard;->cached:Ljava/lang/Boolean;

    .line 43
    invoke-static {}, Lcn/mhook/xp/XpGuard;->available()Z

    move-result v0

    return v0
.end method
