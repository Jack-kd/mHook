.class public interface abstract Lblack/android/content/pm/PackageParser;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lblack/android/content/pm/PackageParser$Package;,
        Lblack/android/content/pm/PackageParser$Activity;,
        Lblack/android/content/pm/PackageParser$Provider;,
        Lblack/android/content/pm/PackageParser$Service;,
        Lblack/android/content/pm/PackageParser$Permission;,
        Lblack/android/content/pm/PackageParser$PermissionGroup;,
        Lblack/android/content/pm/PackageParser$Component;,
        Lblack/android/content/pm/PackageParser$SigningDetails;
    }
.end annotation

.annotation runtime Ltop/niunaijun/blackreflection/annotation/BClassName;
    value = "android.content.pm.PackageParser"
.end annotation


# virtual methods
.method public abstract _new(Ljava/lang/String;)Landroid/content/pm/PackageParser;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BConstructor;
    .end annotation
.end method

.method public abstract collectCertificates(Landroid/content/pm/PackageParser$Package;I)V
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BMethod;
    .end annotation
.end method

.method public abstract parsePackage(Ljava/io/File;Ljava/lang/String;Landroid/util/DisplayMetrics;I)Landroid/content/pm/PackageParser$Package;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BMethod;
    .end annotation
.end method
