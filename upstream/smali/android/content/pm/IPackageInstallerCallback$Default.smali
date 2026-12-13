.class public Landroid/content/pm/IPackageInstallerCallback$Default;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"

# interfaces
.implements Landroid/content/pm/IPackageInstallerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/content/pm/IPackageInstallerCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public onSessionActiveChanged(IZ)V
    .locals 0

    return-void
.end method

.method public onSessionBadgingChanged(I)V
    .locals 0

    return-void
.end method

.method public onSessionCreated(I)V
    .locals 0

    return-void
.end method

.method public onSessionFinished(IZ)V
    .locals 0

    return-void
.end method

.method public onSessionProgressChanged(IF)V
    .locals 0

    return-void
.end method
