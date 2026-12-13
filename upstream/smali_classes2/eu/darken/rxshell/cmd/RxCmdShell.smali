.class public Leu/darken/rxshell/cmd/RxCmdShell;
.super Ljava/lang/Object;
.source "RxCmdShell.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/darken/rxshell/cmd/RxCmdShell$Builder;,
        Leu/darken/rxshell/cmd/RxCmdShell$Session;
    }
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "RXS:RxCmdShell"


# instance fields
.field final environment:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final processorFactory:Leu/darken/rxshell/cmd/CmdProcessor$Factory;

.field final rxShell:Leu/darken/rxshell/shell/RxShell;

.field session:Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/cmd/RxCmdShell$Session;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InstantiationException;
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/lang/InstantiationException;

    const-string v1, "Use the builder()!"

    invoke-direct {v0, v1}, Ljava/lang/InstantiationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method constructor <init>(Leu/darken/rxshell/cmd/RxCmdShell$Builder;Leu/darken/rxshell/shell/RxShell;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    invoke-virtual {p1}, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->getEnvironment()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell;->environment:Ljava/util/Map;

    .line 44
    invoke-virtual {p1}, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->getProcessorFactory()Leu/darken/rxshell/cmd/CmdProcessor$Factory;

    move-result-object p1

    iput-object p1, p0, Leu/darken/rxshell/cmd/RxCmdShell;->processorFactory:Leu/darken/rxshell/cmd/CmdProcessor$Factory;

    .line 45
    iput-object p2, p0, Leu/darken/rxshell/cmd/RxCmdShell;->rxShell:Leu/darken/rxshell/shell/RxShell;

    return-void
.end method

.method public static builder()Leu/darken/rxshell/cmd/RxCmdShell$Builder;
    .locals 1

    .line 210
    new-instance v0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    invoke-direct {v0}, Leu/darken/rxshell/cmd/RxCmdShell$Builder;-><init>()V

    return-object v0
.end method

.method static synthetic lambda$null$2(Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 98
    const-string v0, "RXS:RxCmdShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Error resetting session."

    invoke-virtual {v0, p0, v2, v1}, Ltimber/log/Timber$Tree;->w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$open$4(Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 100
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "open():doOnError"

    invoke-virtual {v0, p0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public declared-synchronized cancel()Lio/reactivex/Completable;
    .locals 3

    monitor-enter p0

    .line 121
    :try_start_0
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "cancel()"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 122
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell;->session:Lio/reactivex/Single;

    if-nez v0, :cond_1

    invoke-static {}, Lio/reactivex/Completable;->complete()Lio/reactivex/Completable;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 123
    :cond_1
    :try_start_1
    new-instance v1, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1}, Lio/reactivex/Single;->flatMapCompletable(Lio/reactivex/functions/Function;)Lio/reactivex/Completable;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public declared-synchronized close()Lio/reactivex/Single;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 132
    :try_start_0
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v2, "close()"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 133
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell;->session:Lio/reactivex/Single;

    if-nez v0, :cond_1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Single;->just(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 134
    :cond_1
    :try_start_1
    new-instance v1, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, v1}, Lio/reactivex/Single;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Single;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public isAlive()Lio/reactivex/Single;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 110
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v2, "isAlive()"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 111
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell;->session:Lio/reactivex/Single;

    if-nez v0, :cond_1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Single;->just(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object v0

    return-object v0

    .line 112
    :cond_1
    new-instance v1, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {v0, v1}, Lio/reactivex/Single;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Single;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$null$1$eu-darken-rxshell-cmd-RxCmdShell(Ljava/lang/Integer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 95
    monitor-enter p0

    const/4 p1, 0x0

    .line 96
    :try_start_0
    iput-object p1, p0, Leu/darken/rxshell/cmd/RxCmdShell;->session:Lio/reactivex/Single;

    .line 97
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method synthetic lambda$open$0$eu-darken-rxshell-cmd-RxCmdShell(Lio/reactivex/SingleEmitter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell;->rxShell:Leu/darken/rxshell/shell/RxShell;

    invoke-virtual {v0}, Leu/darken/rxshell/shell/RxShell;->open()Lio/reactivex/Single;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/cmd/RxCmdShell$1;

    invoke-direct {v1, p0, p1}, Leu/darken/rxshell/cmd/RxCmdShell$1;-><init>(Leu/darken/rxshell/cmd/RxCmdShell;Lio/reactivex/SingleEmitter;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Single;->subscribe(Lio/reactivex/SingleObserver;)V

    return-void
.end method

.method synthetic lambda$open$3$eu-darken-rxshell-cmd-RxCmdShell(Leu/darken/rxshell/cmd/RxCmdShell$Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 93
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "open():doOnSuccess %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 94
    :cond_0
    invoke-virtual {p1}, Leu/darken/rxshell/cmd/RxCmdShell$Session;->waitFor()Lio/reactivex/Single;

    move-result-object p1

    new-instance v0, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda0;-><init>(Leu/darken/rxshell/cmd/RxCmdShell;)V

    new-instance v1, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, v0, v1}, Lio/reactivex/Single;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public declared-synchronized open()Lio/reactivex/Single;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/cmd/RxCmdShell$Session;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 55
    :try_start_0
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "open()"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 56
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell;->session:Lio/reactivex/Single;

    if-nez v0, :cond_1

    .line 57
    new-instance v0, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda4;-><init>(Leu/darken/rxshell/cmd/RxCmdShell;)V

    .line 58
    invoke-static {v0}, Lio/reactivex/Single;->create(Lio/reactivex/SingleOnSubscribe;)Lio/reactivex/Single;

    move-result-object v0

    .line 91
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Single;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Single;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda5;-><init>(Leu/darken/rxshell/cmd/RxCmdShell;)V

    .line 92
    invoke-virtual {v0, v1}, Lio/reactivex/Single;->doOnSuccess(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Leu/darken/rxshell/cmd/RxCmdShell$$ExternalSyntheticLambda6;-><init>()V

    .line 100
    invoke-virtual {v0, v1}, Lio/reactivex/Single;->doOnError(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object v0

    .line 101
    invoke-virtual {v0}, Lio/reactivex/Single;->cache()Lio/reactivex/Single;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell;->session:Lio/reactivex/Single;

    .line 103
    :cond_1
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell;->session:Lio/reactivex/Single;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
