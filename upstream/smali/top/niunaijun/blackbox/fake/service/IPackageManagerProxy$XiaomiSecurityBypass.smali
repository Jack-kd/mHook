.class public Ltop/niunaijun/blackbox/fake/service/IPackageManagerProxy$XiaomiSecurityBypass;
.super Ltop/niunaijun/blackbox/fake/hook/MethodHook;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/fake/service/IPackageManagerProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "XiaomiSecurityBypass"
.end annotation


# static fields
.field private static final XIAOMI_SECURITY_METHODS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x1f

    .line 1
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "setApplicationEnabledSetting"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string/jumbo v2, "setComponentEnabledSetting"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string/jumbo v2, "setInstallLocation"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string/jumbo v2, "setInstallerPackageName"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string/jumbo v2, "setPackageStoppedState"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string/jumbo v2, "setSystemAppState"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "setApplicationCategoryHint"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "setApplicationHiddenSettingAsUser"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "setBlockUninstallForUser"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string/jumbo v2, "setDefaultBrowserPackageNameAsUser"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string/jumbo v2, "setDistractingPackageRestrictionsAsUser"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string/jumbo v2, "setPackagesSuspendedAsUser"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string/jumbo v2, "setUpdateAvailable"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string/jumbo v2, "setRequiredForSystemUser"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string/jumbo v2, "setSystemAppHiddenUntilInstalled"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string/jumbo v2, "setHarmfulAppWarningEnabled"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string/jumbo v2, "setKeepUninstalledPackages"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string/jumbo v2, "verifyIntentFilter"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string/jumbo v2, "verifyPendingInstall"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "extendVerificationTimeout"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string/jumbo v2, "setDefaultHomeActivity"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "resetApplicationPreferences"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "clearApplicationProfileData"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "clearApplicationUserData"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "deleteApplicationCacheFiles"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "deleteApplicationCacheFilesAsUser"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "freeStorageAndNotify"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "freeStorage"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string v2, "movePackage"

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string v2, "movePackageToSd"

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    const-string v2, "movePrimaryStorage"

    aput-object v2, v0, v1

    sput-object v0, Ltop/niunaijun/blackbox/fake/service/IPackageManagerProxy$XiaomiSecurityBypass;->XIAOMI_SECURITY_METHODS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ltop/niunaijun/blackbox/fake/hook/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method public getMethodName()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public hook(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    const-string v0, ", bypassing: "

    .line 1
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    .line 4
    sget-object v2, Ltop/niunaijun/blackbox/fake/service/IPackageManagerProxy$XiaomiSecurityBypass;->XIAOMI_SECURITY_METHODS:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const-string v6, "PackageManagerStub"

    const/4 v7, 0x0

    if-ge v5, v3, :cond_4

    aget-object v8, v2, v5

    .line 5
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 6
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "XiaomiSecurityBypass: Intercepting "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " on Xiaomi/HyperOS"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p1

    sget-object p3, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne p1, p3, :cond_0

    return-object v7

    .line 13
    :cond_0
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p1

    sget-object p3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p1, p3, :cond_1

    .line 14
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    .line 17
    :cond_1
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p1

    sget-object p2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne p1, p2, :cond_2

    .line 18
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_2
    return-object v7

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    const/4 v2, -0x1

    .line 29
    :try_start_0
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 41
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p3

    instance-of p3, p3, Ljava/lang/SecurityException;

    if-eqz p3, :cond_7

    .line 42
    const-string p3, "XiaomiSecurityBypass: SecurityException (wrapped) in "

    invoke-static {p3, v1, v0}, Ltop/niunaijun/blackbox/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 796
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 797
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p1

    sget-object p3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p1, p3, :cond_5

    .line 798
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    .line 799
    :cond_5
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p1

    sget-object p2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne p1, p2, :cond_6

    .line 800
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_6
    return-object v7

    .line 805
    :cond_7
    throw p1

    :catch_1
    move-exception p1

    .line 806
    const-string p3, "XiaomiSecurityBypass: SecurityException in "

    invoke-static {p3, v1, v0}, Ltop/niunaijun/blackbox/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 1549
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1551
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p1

    sget-object p3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p1, p3, :cond_8

    .line 1552
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    .line 1553
    :cond_8
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p1

    sget-object p2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne p1, p2, :cond_9

    .line 1554
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_9
    return-object v7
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
