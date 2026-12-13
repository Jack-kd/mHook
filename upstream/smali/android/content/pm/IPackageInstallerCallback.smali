.class public interface abstract Landroid/content/pm/IPackageInstallerCallback;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/content/pm/IPackageInstallerCallback$Stub;,
        Landroid/content/pm/IPackageInstallerCallback$Default;
    }
.end annotation


# virtual methods
.method public abstract onSessionActiveChanged(IZ)V
.end method

.method public abstract onSessionBadgingChanged(I)V
.end method

.method public abstract onSessionCreated(I)V
.end method

.method public abstract onSessionFinished(IZ)V
.end method

.method public abstract onSessionProgressChanged(IF)V
.end method
