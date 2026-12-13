.class public Leu/darken/rxshell/process/RxProcess;
.super Ljava/lang/Object;
.source "RxProcess.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/darken/rxshell/process/RxProcess$Session;,
        Leu/darken/rxshell/process/RxProcess$ExitCode;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RXS:RxProcess"


# instance fields
.field private final processCreator:Lio/reactivex/Observable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Observable<",
            "+",
            "Ljava/lang/Process;",
            ">;"
        }
    .end annotation
.end field

.field private session:Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/process/RxProcess$Session;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public varargs constructor <init>(Leu/darken/rxshell/process/ProcessFactory;Leu/darken/rxshell/process/ProcessKiller;[Ljava/lang/String;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda4;

    invoke-direct {v0, p1, p3, p2}, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda4;-><init>(Leu/darken/rxshell/process/ProcessFactory;[Ljava/lang/String;Leu/darken/rxshell/process/ProcessKiller;)V

    invoke-static {v0}, Lio/reactivex/Observable;->create(Lio/reactivex/ObservableOnSubscribe;)Lio/reactivex/Observable;

    move-result-object p1

    iput-object p1, p0, Leu/darken/rxshell/process/RxProcess;->processCreator:Lio/reactivex/Observable;

    return-void
.end method

.method static synthetic access$000(Leu/darken/rxshell/process/RxProcess;)Lio/reactivex/Observable;
    .locals 0

    .line 23
    iget-object p0, p0, Leu/darken/rxshell/process/RxProcess;->processCreator:Lio/reactivex/Observable;

    return-object p0
.end method

.method static synthetic access$102(Leu/darken/rxshell/process/RxProcess;Lio/reactivex/Single;)Lio/reactivex/Single;
    .locals 0

    .line 23
    iput-object p1, p0, Leu/darken/rxshell/process/RxProcess;->session:Lio/reactivex/Single;

    return-object p1
.end method

.method static synthetic lambda$close$4(Leu/darken/rxshell/process/RxProcess$Session;)Lio/reactivex/CompletableSource;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 111
    invoke-virtual {p0}, Leu/darken/rxshell/process/RxProcess$Session;->destroy()Lio/reactivex/Completable;

    move-result-object v0

    invoke-virtual {p0}, Leu/darken/rxshell/process/RxProcess$Session;->waitFor()Lio/reactivex/Single;

    move-result-object p0

    invoke-virtual {p0}, Lio/reactivex/Single;->ignoreElement()Lio/reactivex/Completable;

    move-result-object p0

    invoke-virtual {v0, p0}, Lio/reactivex/Completable;->andThen(Lio/reactivex/CompletableSource;)Lio/reactivex/Completable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$new$1(Leu/darken/rxshell/process/ProcessFactory;[Ljava/lang/String;Leu/darken/rxshell/process/ProcessKiller;Lio/reactivex/ObservableEmitter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    invoke-interface {p0, p1}, Leu/darken/rxshell/process/ProcessFactory;->start([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    .line 37
    new-instance p1, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2, p0}, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda0;-><init>(Leu/darken/rxshell/process/ProcessKiller;Ljava/lang/Process;)V

    invoke-interface {p3, p1}, Lio/reactivex/ObservableEmitter;->setCancellable(Lio/reactivex/functions/Cancellable;)V

    .line 41
    invoke-interface {p3, p0}, Lio/reactivex/ObservableEmitter;->onNext(Ljava/lang/Object;)V

    .line 42
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    .line 43
    invoke-interface {p3}, Lio/reactivex/ObservableEmitter;->onComplete()V

    return-void
.end method

.method static synthetic lambda$null$0(Leu/darken/rxshell/process/ProcessKiller;Ljava/lang/Process;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "cancel()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 39
    :cond_0
    invoke-interface {p0, p1}, Leu/darken/rxshell/process/ProcessKiller;->kill(Ljava/lang/Process;)Z

    return-void
.end method

.method static synthetic lambda$open$2(Leu/darken/rxshell/process/RxProcess$Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 95
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "open():doOnSuccess %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$open$3(Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 96
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess"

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
.method public declared-synchronized close()Lio/reactivex/Completable;
    .locals 3

    monitor-enter p0

    .line 109
    :try_start_0
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "close()"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 110
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess;->session:Lio/reactivex/Single;

    if-nez v0, :cond_1

    invoke-static {}, Lio/reactivex/Completable;->complete()Lio/reactivex/Completable;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 111
    :cond_1
    :try_start_1
    new-instance v1, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda1;-><init>()V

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

.method public declared-synchronized isAlive()Lio/reactivex/Single;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 103
    :try_start_0
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v2, "isAlive()"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 104
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess;->session:Lio/reactivex/Single;

    if-nez v0, :cond_1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Single;->just(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 105
    :cond_1
    :try_start_1
    new-instance v1, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda5;-><init>()V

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

.method public declared-synchronized open()Lio/reactivex/Single;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/process/RxProcess$Session;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 48
    :try_start_0
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "open()"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 49
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess;->session:Lio/reactivex/Single;

    if-nez v0, :cond_1

    .line 50
    new-instance v0, Leu/darken/rxshell/process/RxProcess$1;

    invoke-direct {v0, p0}, Leu/darken/rxshell/process/RxProcess$1;-><init>(Leu/darken/rxshell/process/RxProcess;)V

    .line 51
    invoke-static {v0}, Lio/reactivex/Single;->create(Lio/reactivex/SingleOnSubscribe;)Lio/reactivex/Single;

    move-result-object v0

    .line 94
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Single;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Single;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda2;-><init>()V

    .line 95
    invoke-virtual {v0, v1}, Lio/reactivex/Single;->doOnSuccess(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda3;-><init>()V

    .line 96
    invoke-virtual {v0, v1}, Lio/reactivex/Single;->doOnError(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object v0

    .line 97
    invoke-virtual {v0}, Lio/reactivex/Single;->cache()Lio/reactivex/Single;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/process/RxProcess;->session:Lio/reactivex/Single;

    .line 99
    :cond_1
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess;->session:Lio/reactivex/Single;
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
