.class public interface abstract Ltop/niunaijun/blackbox/core/system/pm/IBPackageInstallerService;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/core/system/pm/IBPackageInstallerService$_Parcel;,
        Ltop/niunaijun/blackbox/core/system/pm/IBPackageInstallerService$Stub;,
        Ltop/niunaijun/blackbox/core/system/pm/IBPackageInstallerService$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "top.niunaijun.blackbox.core.system.pm.IBPackageInstallerService"


# virtual methods
.method public abstract clearPackage(Ltop/niunaijun/blackbox/core/system/pm/BPackageSettings;I)I
.end method

.method public abstract installPackageAsUser(Ltop/niunaijun/blackbox/core/system/pm/BPackageSettings;I)I
.end method

.method public abstract uninstallPackageAsUser(Ltop/niunaijun/blackbox/core/system/pm/BPackageSettings;ZI)I
.end method

.method public abstract updatePackage(Ltop/niunaijun/blackbox/core/system/pm/BPackageSettings;)I
.end method
