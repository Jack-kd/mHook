.class public Ltop/niunaijun/blackbox/fake/service/GmsProxy;
.super Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/fake/service/GmsProxy$ClearToken;,
        Ltop/niunaijun/blackbox/fake/service/GmsProxy$InvalidateToken;,
        Ltop/niunaijun/blackbox/fake/service/GmsProxy$GetToken;,
        Ltop/niunaijun/blackbox/fake/service/GmsProxy$GetAccount;,
        Ltop/niunaijun/blackbox/fake/service/GmsProxy$Authenticate;,
        Ltop/niunaijun/blackbox/fake/service/GmsProxy$GetServiceBroker;,
        Ltop/niunaijun/blackbox/fake/service/GmsProxy$GetService;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "GmsProxy"


# direct methods
.method static bridge synthetic -$$Nest$smcreateMockAuthResult()Ljava/lang/Object;
    .locals 1

    invoke-static {}, Ltop/niunaijun/blackbox/fake/service/GmsProxy;->createMockAuthResult()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-static {}, Lb/a;->a()Lblack/android/os/ServiceManagerStatic;

    move-result-object v0

    const-string v1, "gms"

    invoke-interface {v0, v1}, Lblack/android/os/ServiceManagerStatic;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-direct {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;-><init>(Landroid/os/IBinder;)V

    return-void
.end method

.method private static createMockAuthResult()Ljava/lang/Object;
    .locals 3

    .line 1
    :try_start_0
    const-string v0, "android.os.Bundle"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 4
    const-string v1, "GmsProxy"

    const-string v2, "Failed to create mock auth result"

    invoke-static {v1, v2, v0}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public getWho()Ljava/lang/Object;
    .locals 8

    .line 1
    invoke-static {}, Lb/a;->a()Lblack/android/os/ServiceManagerStatic;

    move-result-object v0

    const-string v1, "gms"

    invoke-interface {v0, v1}, Lblack/android/os/ServiceManagerStatic;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "GmsProxy"

    if-nez v0, :cond_0

    .line 3
    const-string v0, "Failed to get gms service binder"

    invoke-static {v2, v0}, Ltop/niunaijun/blackbox/utils/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 7
    :cond_0
    :try_start_0
    const-string v3, "com.google.android.gms.common.api.internal.IGmsServiceBroker$Stub"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 8
    const-string v4, "asInterface"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Landroid/os/IBinder;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 9
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 11
    const-string v3, "Successfully obtained IGmsServiceBroker interface"

    invoke-static {v2, v3}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 14
    :cond_1
    const-string v0, "Reflection succeeded but returned null interface"

    invoke-static {v2, v0}, Ltop/niunaijun/blackbox/utils/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    .line 18
    const-string v3, "Failed to get IGmsServiceBroker interface"

    invoke-static {v2, v3, v0}, Ltop/niunaijun/blackbox/utils/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method public inject(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    const-string p1, "gms"

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;->replaceSystemService(Ljava/lang/String;)V

    return-void
.end method

.method public isBadEnv()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
