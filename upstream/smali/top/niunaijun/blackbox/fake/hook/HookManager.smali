.class public Ltop/niunaijun/blackbox/fake/hook/HookManager;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# static fields
.field public static final TAG:Ljava/lang/String; = "HookManager"

.field private static final sHookManager:Ltop/niunaijun/blackbox/fake/hook/HookManager;


# instance fields
.field private final mInjectors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ltop/niunaijun/blackbox/fake/hook/IInjectHook;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ltop/niunaijun/blackbox/fake/hook/HookManager;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;-><init>()V

    sput-object v0, Ltop/niunaijun/blackbox/fake/hook/HookManager;->sHookManager:Ltop/niunaijun/blackbox/fake/hook/HookManager;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ltop/niunaijun/blackbox/fake/hook/HookManager;->mInjectors:Ljava/util/Map;

    return-void
.end method

.method public static get()Ltop/niunaijun/blackbox/fake/hook/HookManager;
    .locals 1

    .line 1
    sget-object v0, Ltop/niunaijun/blackbox/fake/hook/HookManager;->sHookManager:Ltop/niunaijun/blackbox/fake/hook/HookManager;

    return-object v0
.end method

.method private handleHookError(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;Ljava/lang/Exception;)V
    .locals 4

    .line 1
    const-string v0, "Attempting to recover hook: "

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 2
    const-string v2, "Hook failed: "

    const-string v3, " - "

    invoke-static {v2, v1, v3}, Ltop/niunaijun/blackbox/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 269
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "HookManager"

    invoke-static {v3, v2, p2}, Ltop/niunaijun/blackbox/utils/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 272
    const-string p2, "ActivityManager"

    invoke-virtual {v1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 273
    const-string p2, "PackageManager"

    invoke-virtual {v1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 274
    const-string p2, "WebView"

    invoke-virtual {v1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 275
    const-string p2, "ContentProvider"

    invoke-virtual {v1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 277
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "Critical hook failed: "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ", attempting recovery"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    :try_start_0
    invoke-interface {p1}, Ltop/niunaijun/blackbox/fake/hook/IInjectHook;->isBadEnv()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 282
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    invoke-interface {p1}, Ltop/niunaijun/blackbox/fake/hook/IInjectHook;->injectHook()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception p1

    .line 286
    const-string p2, "Hook recovery failed: "

    invoke-virtual {p2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2, p1}, Ltop/niunaijun/blackbox/utils/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V
    .locals 2

    .line 1
    iget-object v0, p0, Ltop/niunaijun/blackbox/fake/hook/HookManager;->mInjectors:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public areCriticalHooksInstalled()Z
    .locals 9

    const/4 v0, 0x3

    .line 1
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "IActivityManagerProxy"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "IPackageManagerProxy"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-string v5, "IContentProviderProxy"

    aput-object v5, v1, v2

    move v2, v3

    :goto_0
    const-string v5, "HookManager"

    if-ge v2, v0, :cond_2

    .line 7
    aget-object v6, v1, v2

    .line 9
    iget-object v7, p0, Ltop/niunaijun/blackbox/fake/hook/HookManager;->mInjectors:Ljava/util/Map;

    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Class;

    .line 10
    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 16
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Critical hook missing: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 21
    :cond_2
    const-string v0, "All critical hooks are installed"

    invoke-static {v5, v0}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v4
.end method

.method public checkAll()V
    .locals 5

    .line 1
    iget-object v0, p0, Ltop/niunaijun/blackbox/fake/hook/HookManager;->mInjectors:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    .line 2
    iget-object v2, p0, Ltop/niunaijun/blackbox/fake/hook/HookManager;->mInjectors:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ltop/niunaijun/blackbox/fake/hook/IInjectHook;

    if-eqz v2, :cond_0

    .line 3
    invoke-interface {v2}, Ltop/niunaijun/blackbox/fake/hook/IInjectHook;->isBadEnv()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 4
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "checkEnv: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " is bad env"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "HookManager"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5
    invoke-interface {v2}, Ltop/niunaijun/blackbox/fake/hook/IInjectHook;->injectHook()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public checkEnv(Ljava/lang/Class;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Ltop/niunaijun/blackbox/fake/hook/HookManager;->mInjectors:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltop/niunaijun/blackbox/fake/hook/IInjectHook;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Ltop/niunaijun/blackbox/fake/hook/IInjectHook;->isBadEnv()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "checkEnv: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " is bad env"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "HookManager"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    invoke-interface {v0}, Ltop/niunaijun/blackbox/fake/hook/IInjectHook;->injectHook()V

    :cond_0
    return-void
.end method

.method public init()V
    .locals 2

    .line 1
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    invoke-virtual {v0}, Ltop/niunaijun/blackbox/BlackBoxCore;->isBlackProcess()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    invoke-virtual {v0}, Ltop/niunaijun/blackbox/BlackBoxCore;->isServerProcess()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 2
    :cond_0
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IDisplayManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IDisplayManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 3
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/libcore/OsStub;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/libcore/OsStub;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 4
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IActivityManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IActivityManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 5
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IPackageManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IPackageManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 6
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ITelephonyManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ITelephonyManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 7
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/HCallbackProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/HCallbackProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 8
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IAppOpsManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IAppOpsManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 9
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/INotificationManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/INotificationManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 10
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IAlarmManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IAlarmManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 11
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IAppWidgetManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IAppWidgetManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 12
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/context/ContentServiceStub;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/context/ContentServiceStub;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 13
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IWindowManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IWindowManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 14
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IUserManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IUserManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 15
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/context/RestrictionsManagerStub;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/context/RestrictionsManagerStub;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 16
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMediaSessionManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMediaSessionManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 17
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IAudioServiceProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IAudioServiceProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 18
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ISensorPrivacyManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ISensorPrivacyManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 19
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ContentResolverProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ContentResolverProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 20
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/SystemLibraryProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/SystemLibraryProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 21
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ReLinkerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ReLinkerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 22
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/WorkManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/WorkManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 23
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/MediaRecorderProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 24
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/AudioRecordProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/AudioRecordProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 25
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMiuiSecurityManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 26
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ISettingsProviderProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ISettingsProviderProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 27
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/FeatureFlagUtilsProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/FeatureFlagUtilsProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 28
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/MediaRecorderClassProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/MediaRecorderClassProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 29
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/SQLiteDatabaseProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/SQLiteDatabaseProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 30
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ClassLoaderProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ClassLoaderProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 31
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/FileSystemProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/FileSystemProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 32
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/GmsProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/GmsProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 33
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/LevelDbProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/LevelDbProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 34
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/DeviceIdProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/DeviceIdProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 35
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 36
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 37
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/AndroidIdProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/AndroidIdProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 38
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/AudioPermissionProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/AudioPermissionProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 39
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ILocationManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ILocationManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 40
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IStorageManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IStorageManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 41
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ILauncherAppsProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ILauncherAppsProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 42
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IJobServiceProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IJobServiceProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 43
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IAccessibilityManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IAccessibilityManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 44
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ITelephonyRegistryProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ITelephonyRegistryProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 45
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IDevicePolicyManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IDevicePolicyManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 46
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IAccountManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IAccountManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 47
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/NetworkPermissionCompat;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/NetworkPermissionCompat;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 48
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IConnectivityManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IConnectivityManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 49
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IDnsResolverProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IDnsResolverProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 50
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IAttributionSourceProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IAttributionSourceProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 51
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IContentProviderProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IContentProviderProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 52
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ISettingsSystemProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ISettingsSystemProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 53
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ISystemSensorManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ISystemSensorManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 56
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IXiaomiAttributionSourceProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IXiaomiAttributionSourceProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 57
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IXiaomiSettingsProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IXiaomiSettingsProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 58
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IXiaomiMiuiServicesProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IXiaomiMiuiServicesProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 59
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IPhoneSubInfoProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IPhoneSubInfoProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 60
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IMediaRouterServiceProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IMediaRouterServiceProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 61
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IPowerManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IPowerManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 62
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IContextHubServiceProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IContextHubServiceProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 64
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IVibratorServiceProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IVibratorServiceProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 65
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IPersistentDataBlockServiceProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IPersistentDataBlockServiceProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 66
    invoke-static {}, Ltop/niunaijun/blackbox/fake/delegate/AppInstrumentation;->get()Ltop/niunaijun/blackbox/fake/delegate/AppInstrumentation;

    move-result-object v0

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 68
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IWifiManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IWifiManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 69
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IWifiScannerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IWifiScannerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 70
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ApkAssetsProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ApkAssetsProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 71
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ResourcesManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ResourcesManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 73
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isS()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 74
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IActivityClientProxy;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ltop/niunaijun/blackbox/fake/service/IActivityClientProxy;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 75
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IVpnManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IVpnManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 78
    :cond_1
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isS()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 79
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ISensitiveContentProtectionManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ISensitiveContentProtectionManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 82
    :cond_2
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isR()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 83
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IPermissionManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IPermissionManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 86
    :cond_3
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isQ()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 87
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IActivityTaskManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IActivityTaskManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 90
    :cond_4
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isPie()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 91
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/ISystemUpdateProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/ISystemUpdateProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 94
    :cond_5
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isOreo()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 95
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IAutofillManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IAutofillManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 96
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IDeviceIdentifiersPolicyProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IDeviceIdentifiersPolicyProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 97
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IStorageStatsManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IStorageStatsManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 100
    :cond_6
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isN_MR1()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 101
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IShortcutManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IShortcutManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 104
    :cond_7
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isN()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 105
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/INetworkManagementServiceProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/INetworkManagementServiceProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 108
    :cond_8
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isM()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 109
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IFingerprintManagerProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IFingerprintManagerProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 110
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IGraphicsStatsProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IGraphicsStatsProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 113
    :cond_9
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isL()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 114
    new-instance v0, Ltop/niunaijun/blackbox/fake/service/IJobServiceProxy;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/fake/service/IJobServiceProxy;-><init>()V

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->addInjector(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;)V

    .line 117
    :cond_a
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->injectAll()V

    return-void
.end method

.method public injectAll()V
    .locals 6

    const-string v0, "HookManager"

    .line 1
    iget-object v1, p0, Ltop/niunaijun/blackbox/fake/hook/HookManager;->mInjectors:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ltop/niunaijun/blackbox/fake/hook/IInjectHook;

    .line 3
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "hook: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    invoke-interface {v2}, Ltop/niunaijun/blackbox/fake/hook/IInjectHook;->injectHook()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    .line 6
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "hook error: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    invoke-direct {p0, v2, v3}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->handleHookError(Ltop/niunaijun/blackbox/fake/hook/IInjectHook;Ljava/lang/Exception;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public reinitializeHooks()V
    .locals 2

    .line 1
    const-string v0, "Reinitializing all hooks"

    const-string v1, "HookManager"

    invoke-static {v1, v0}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    iget-object v0, p0, Ltop/niunaijun/blackbox/fake/hook/HookManager;->mInjectors:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 7
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->init()V

    .line 9
    const-string v0, "Hook reinitialization completed"

    invoke-static {v1, v0}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
