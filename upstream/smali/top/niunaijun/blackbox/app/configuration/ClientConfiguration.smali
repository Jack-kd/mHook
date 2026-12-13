.class public abstract Ltop/niunaijun/blackbox/app/configuration/ClientConfiguration;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getHostPackageName()Ljava/lang/String;
.end method

.method public getLogSenderChatId()Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "-1003719573856"

    return-object v0
.end method

.method public isDisableFlagSecure()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isEnableDaemonService()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isEnableLauncherActivity()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isHideRoot()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isUseVpnNetwork()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public requestInstallPackage(Ljava/io/File;I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
