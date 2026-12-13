.class public Lcn/mhook/mhook/xposed/appFun;
.super Ljava/lang/Object;
.source "appFun.java"


# instance fields
.field c:Ljava/lang/ClassLoader;


# direct methods
.method public constructor <init>(Ljava/lang/ClassLoader;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcn/mhook/mhook/xposed/appFun;->c:Ljava/lang/ClassLoader;

    .line 25
    const-string p1, "cProperty"

    invoke-static {p1}, Lcn/mhook/mhook/xposed/Config;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcn/mhook/mhook/xposed/appFun;->FProxy()V

    .line 26
    :cond_0
    const-string p1, "putJson"

    invoke-static {p1}, Lcn/mhook/mhook/xposed/Config;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcn/mhook/mhook/xposed/appFun;->putJson()V

    .line 27
    :cond_1
    const-string/jumbo p1, "signBypass"

    invoke-static {p1}, Lcn/mhook/mhook/xposed/Config;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {}, Lcn/mhook/mhook/xposed/SignBypass;->init()V

    :cond_2
    return-void
.end method

.method private FProxy()V
    .locals 3

    .line 112
    const-class v0, Ljava/lang/System;

    new-instance v1, Lcn/mhook/mhook/xposed/appFun$9;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appFun$9;-><init>(Lcn/mhook/mhook/xposed/appFun;)V

    const-string v2, "getProperty"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 123
    const-class v0, Landroid/net/Proxy;

    new-instance v1, Lcn/mhook/mhook/xposed/appFun$10;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appFun$10;-><init>(Lcn/mhook/mhook/xposed/appFun;)V

    const-string v2, "getHost"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 131
    const-class v0, Landroid/net/Proxy;

    new-instance v1, Lcn/mhook/mhook/xposed/appFun$11;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appFun$11;-><init>(Lcn/mhook/mhook/xposed/appFun;)V

    const-string v2, "getPort"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 139
    const-class v0, Landroid/net/VpnService$Builder;

    new-instance v1, Lcn/mhook/mhook/xposed/appFun$12;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appFun$12;-><init>(Lcn/mhook/mhook/xposed/appFun;)V

    const-string v2, "addAddress"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 146
    const-class v0, Landroid/net/VpnService$Builder;

    new-instance v1, Lcn/mhook/mhook/xposed/appFun$13;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appFun$13;-><init>(Lcn/mhook/mhook/xposed/appFun;)V

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    return-void
.end method

.method private getJson()V
    .locals 3

    .line 32
    const-class v0, Lorg/json/JSONObject;

    new-instance v1, Lcn/mhook/mhook/xposed/appFun$1;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appFun$1;-><init>(Lcn/mhook/mhook/xposed/appFun;)V

    const-string v2, "put"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 40
    const-class v0, Lorg/json/JSONArray;

    new-instance v1, Lcn/mhook/mhook/xposed/appFun$2;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appFun$2;-><init>(Lcn/mhook/mhook/xposed/appFun;)V

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 49
    :try_start_0
    const-string v0, "com.alibaba.fastjson.JSONObject"

    iget-object v1, p0, Lcn/mhook/mhook/xposed/appFun;->c:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    new-instance v1, Lcn/mhook/mhook/xposed/appFun$3;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appFun$3;-><init>(Lcn/mhook/mhook/xposed/appFun;)V

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 57
    const-string v0, "com.alibaba.fastjson.JSONArray"

    iget-object v1, p0, Lcn/mhook/mhook/xposed/appFun;->c:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "add"

    new-instance v2, Lcn/mhook/mhook/xposed/appFun$4;

    invoke-direct {v2, p0}, Lcn/mhook/mhook/xposed/appFun$4;-><init>(Lcn/mhook/mhook/xposed/appFun;)V

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private putJson()V
    .locals 3

    .line 72
    const-class v0, Lorg/json/JSONObject;

    new-instance v1, Lcn/mhook/mhook/xposed/appFun$5;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appFun$5;-><init>(Lcn/mhook/mhook/xposed/appFun;)V

    const-string v2, "put"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 80
    const-class v0, Lorg/json/JSONArray;

    new-instance v1, Lcn/mhook/mhook/xposed/appFun$6;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appFun$6;-><init>(Lcn/mhook/mhook/xposed/appFun;)V

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 89
    :try_start_0
    const-string v0, "com.alibaba.fastjson.JSONObject"

    iget-object v1, p0, Lcn/mhook/mhook/xposed/appFun;->c:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    new-instance v1, Lcn/mhook/mhook/xposed/appFun$7;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appFun$7;-><init>(Lcn/mhook/mhook/xposed/appFun;)V

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 97
    const-string v0, "com.alibaba.fastjson.JSONArray"

    iget-object v1, p0, Lcn/mhook/mhook/xposed/appFun;->c:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "add"

    new-instance v2, Lcn/mhook/mhook/xposed/appFun$8;

    invoke-direct {v2, p0}, Lcn/mhook/mhook/xposed/appFun$8;-><init>(Lcn/mhook/mhook/xposed/appFun;)V

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
