.class public Ltop/niunaijun/blackbox/closecode/Entry;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# static fields
.field private static final TAG:Ljava/lang/String; = "Lib Injection"

.field private static final targetpackagename:Ljava/lang/String; = "com.whatever"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach()V
    .locals 2

    .line 1
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    new-instance v1, Ltop/niunaijun/blackbox/closecode/Entry$1;

    invoke-direct {v1}, Ltop/niunaijun/blackbox/closecode/Entry$1;-><init>()V

    invoke-virtual {v0, v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->addAppLifecycleCallback(Ltop/niunaijun/blackbox/app/configuration/AppLifecycleCallback;)V

    .line 40
    const-string v0, "Lib Injection"

    const-string v1, "Custom closed code initialized!"

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
