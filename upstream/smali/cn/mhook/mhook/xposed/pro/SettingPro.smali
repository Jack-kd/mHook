.class public Lcn/mhook/mhook/xposed/pro/SettingPro;
.super Ljava/lang/Object;
.source "SettingPro.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public init(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 5

    .line 25
    const-string/jumbo v0, "\u81ea\u52a8\u9690\u85cfXp\u7279\u5f81"

    const-string v1, ""

    const-string/jumbo v2, "\u8f93\u51fa\u65e5\u5fd7"

    invoke-static {v2, v0, v1}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V

    .line 26
    new-instance v0, Lcn/mhook/mhook/xposed/pro/SettingPro$1;

    invoke-direct {v0, p0}, Lcn/mhook/mhook/xposed/pro/SettingPro$1;-><init>(Lcn/mhook/mhook/xposed/pro/SettingPro;)V

    .line 37
    const-class v1, Ljava/lang/ClassLoader;

    const-class v2, Ljava/lang/String;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3, v0}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "loadClass"

    invoke-static {v1, v3, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 44
    const-class v1, Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v4, Ljava/lang/ClassLoader;

    filled-new-array {v2, v3, v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "forName"

    invoke-static {v1, v2, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 54
    const-class v0, Ljava/io/File;

    const-class v1, Ljava/lang/String;

    new-instance v2, Lcn/mhook/mhook/xposed/pro/SettingPro$2;

    invoke-direct {v2, p0}, Lcn/mhook/mhook/xposed/pro/SettingPro$2;-><init>(Lcn/mhook/mhook/xposed/pro/SettingPro;)V

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookConstructor(Ljava/lang/Class;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 71
    new-instance v0, Lcn/mhook/mhook/xposed/pro/SettingPro$3;

    invoke-direct {v0, p0}, Lcn/mhook/mhook/xposed/pro/SettingPro$3;-><init>(Lcn/mhook/mhook/xposed/pro/SettingPro;)V

    .line 84
    const-class v1, Ljava/lang/Throwable;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "getStackTrace"

    invoke-static {v1, v3, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 89
    const-class v1, Ljava/lang/Thread;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v3, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 95
    iget-object v0, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v2, Lcn/mhook/mhook/xposed/pro/SettingPro$4;

    invoke-direct {v2, p0}, Lcn/mhook/mhook/xposed/pro/SettingPro$4;-><init>(Lcn/mhook/mhook/xposed/pro/SettingPro;)V

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "android.app.ApplicationPackageManager"

    const-string v3, "getInstalledPackages"

    invoke-static {v2, v0, v3, v1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 117
    iget-object p1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v1, Lcn/mhook/mhook/xposed/pro/SettingPro$5;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/pro/SettingPro$5;-><init>(Lcn/mhook/mhook/xposed/pro/SettingPro;)V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getInstalledApplications"

    invoke-static {v2, p1, v1, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 143
    const-class p1, Ljava/lang/reflect/Modifier;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v1, Lcn/mhook/mhook/xposed/pro/SettingPro$6;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/pro/SettingPro$6;-><init>(Lcn/mhook/mhook/xposed/pro/SettingPro;)V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "isNative"

    invoke-static {p1, v1, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 155
    const-class p1, Ljava/lang/System;

    const-class v0, Ljava/lang/String;

    new-instance v1, Lcn/mhook/mhook/xposed/pro/SettingPro$7;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/pro/SettingPro$7;-><init>(Lcn/mhook/mhook/xposed/pro/SettingPro;)V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getProperty"

    invoke-static {p1, v1, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 169
    const-class p1, Ljava/io/File;

    new-instance v0, Lcn/mhook/mhook/xposed/pro/SettingPro$8;

    invoke-direct {v0, p0}, Lcn/mhook/mhook/xposed/pro/SettingPro$8;-><init>(Lcn/mhook/mhook/xposed/pro/SettingPro;)V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "list"

    invoke-static {p1, v1, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 192
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    const-string v0, "echo"

    invoke-virtual {p1, v0}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 194
    :catch_0
    const-string p1, "[W/XposedHider] Cannot hook Process#getInputStream"

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_0

    .line 197
    new-instance v0, Lcn/mhook/mhook/xposed/pro/SettingPro$9;

    invoke-direct {v0, p0}, Lcn/mhook/mhook/xposed/pro/SettingPro$9;-><init>(Lcn/mhook/mhook/xposed/pro/SettingPro;)V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getInputStream"

    invoke-static {p1, v1, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 214
    :cond_0
    const-class p1, Ljava/lang/System;

    new-instance v0, Lcn/mhook/mhook/xposed/pro/SettingPro$10;

    invoke-direct {v0, p0}, Lcn/mhook/mhook/xposed/pro/SettingPro$10;-><init>(Lcn/mhook/mhook/xposed/pro/SettingPro;)V

    const-string v1, "getenv"

    invoke-static {p1, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    return-void
.end method
