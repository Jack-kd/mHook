.class public Ltop/niunaijun/blackbox/fake/service/AntiVirtualDetectProxy;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"

# interfaces
.implements Ltop/niunaijun/blackbox/fake/hook/IInjectHook;


# static fields
.field private static final TAG:Ljava/lang/String; = "AntiVirtualDetect"

.field private static volatile sInstalled:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static install()V
    .locals 8

    .line 1
    const-string v0, "install failed: "

    sget-boolean v1, Ltop/niunaijun/blackbox/fake/service/AntiVirtualDetectProxy;->sInstalled:Z

    if-eqz v1, :cond_0

    goto :goto_1

    .line 2
    :cond_0
    const-class v1, Ltop/niunaijun/blackbox/fake/service/AntiVirtualDetectProxy;

    monitor-enter v1

    .line 3
    :try_start_0
    sget-boolean v2, Ltop/niunaijun/blackbox/fake/service/AntiVirtualDetectProxy;->sInstalled:Z

    if-eqz v2, :cond_1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    .line 6
    :cond_1
    :try_start_1
    const-class v2, Ljava/lang/Runtime;

    .line 7
    const-string v3, "exit"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 32
    sput-boolean v4, Ltop/niunaijun/blackbox/fake/service/AntiVirtualDetectProxy;->sInstalled:Z

    .line 33
    const-string v2, "AntiVirtualDetect"

    const-string v3, "AntiVirtualDetect proxy installed"

    invoke-static {v2, v3}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 36
    :try_start_2
    const-string v3, "AntiVirtualDetect"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, v2}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 38
    :goto_0
    monitor-exit v1

    :goto_1
    return-void

    :catchall_1
    move-exception v0

    .line 39
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method public static isAntiDetectProvider(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1
    :cond_0
    const-string v1, "HadesContentProvider"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 2
    const-string v1, "hades"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 3
    const-string/jumbo v1, "ztuni"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 5
    const-string v1, "SecurityGuard"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 6
    const-string v1, "AvDetector"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 8
    const-string v1, "VirtualDetect"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 9
    const-string v1, "SandBoxDetect"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 10
    const-string v1, "EmulatorDetect"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public injectHook()V
    .locals 0

    .line 1
    invoke-static {}, Ltop/niunaijun/blackbox/fake/service/AntiVirtualDetectProxy;->install()V

    return-void
.end method

.method public isBadEnv()Z
    .locals 1

    .line 1
    sget-boolean v0, Ltop/niunaijun/blackbox/fake/service/AntiVirtualDetectProxy;->sInstalled:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
