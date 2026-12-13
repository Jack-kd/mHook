.class public Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy;
.super Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetAppPrivacyStatus;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetAppPrivacyStatus;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetAppPermissionControlOpen;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsAppPermissionControlOpen;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetWakeUpTime;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetWakeUpTime;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetTrackWakeUp;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsTrackWakeUp;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetGameMode;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsGameMode;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$PushNewNotification;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsAllowStartActivity;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetAppRunningControlEnabled;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetAppRunningControlEnabled;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$CheckAccessControl;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SaveIcon;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetIcon;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsValidDevice;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$ActuallyCheckPermission;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$CheckSmsBlocked;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetCurrentUserId;,
        Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetCurrentUserId;
    }
.end annotation


# static fields
.field private static final SERVICE_NAME:Ljava/lang/String; = "miui.security.SecurityManager"

.field public static final TAG:Ljava/lang/String; = "MiuiSecurityManagerProxy"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-static {}, Lb/a;->a()Lblack/android/os/ServiceManagerStatic;

    move-result-object v0

    const-string v1, "miui.security.SecurityManager"

    invoke-interface {v0, v1}, Lblack/android/os/ServiceManagerStatic;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-direct {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;-><init>(Landroid/os/IBinder;)V

    return-void
.end method


# virtual methods
.method public getWho()Ljava/lang/Object;
    .locals 7

    .line 1
    invoke-static {}, Lb/a;->a()Lblack/android/os/ServiceManagerStatic;

    move-result-object v0

    const-string v1, "miui.security.SecurityManager"

    invoke-interface {v0, v1}, Lblack/android/os/ServiceManagerStatic;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 7
    :cond_0
    :try_start_0
    const-string v2, "miui.security.ISecurityManager$Stub"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 8
    const-string v3, "asInterface"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Landroid/os/IBinder;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 9
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 11
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to get ISecurityManager interface: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12
    const-string v3, "MiuiSecurityManagerProxy"

    invoke-static {v0, v2, v3}, Ltop/niunaijun/blackbox/b;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    return-object v1
.end method

.method public inject(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    const-string p1, "miui.security.SecurityManager"

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;->replaceSystemService(Ljava/lang/String;)V

    return-void
.end method

.method public isBadEnv()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isEnable()Z
    .locals 2

    .line 1
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isMIUI()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 2
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "xiaomi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 3
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    .line 4
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "hyperos"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public onBindMethod()V
    .locals 1

    .line 1
    invoke-super {p0}, Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;->onBindMethod()V

    .line 2
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetAppPrivacyStatus;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetAppPrivacyStatus;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 3
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetAppPrivacyStatus;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetAppPrivacyStatus;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 4
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetAppPermissionControlOpen;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetAppPermissionControlOpen;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 5
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsAppPermissionControlOpen;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsAppPermissionControlOpen;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 6
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetWakeUpTime;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetWakeUpTime;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 7
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetWakeUpTime;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetWakeUpTime;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 8
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetTrackWakeUp;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetTrackWakeUp;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 9
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsTrackWakeUp;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsTrackWakeUp;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 10
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetGameMode;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetGameMode;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 11
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsGameMode;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsGameMode;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 12
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$PushNewNotification;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$PushNewNotification;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 13
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsAllowStartActivity;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsAllowStartActivity;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 14
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetAppRunningControlEnabled;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetAppRunningControlEnabled;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 15
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetAppRunningControlEnabled;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetAppRunningControlEnabled;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 16
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$CheckAccessControl;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$CheckAccessControl;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 17
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SaveIcon;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SaveIcon;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 18
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetIcon;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetIcon;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 19
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsValidDevice;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$IsValidDevice;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 20
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$ActuallyCheckPermission;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$ActuallyCheckPermission;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 21
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$CheckSmsBlocked;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$CheckSmsBlocked;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 22
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetCurrentUserId;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$SetCurrentUserId;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    .line 23
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetCurrentUserId;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy$GetCurrentUserId;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;->addMethodHook(Ltop/niunaijun/blackbox/fake/hook/MethodHook;)V

    return-void
.end method
