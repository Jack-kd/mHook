.class public Leu/darken/rxshell/shell/RxShell;
.super Ljava/lang/Object;
.source "RxShell.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/darken/rxshell/shell/RxShell$Session;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RXS:RxShell"


# instance fields
.field private rxProcess:Leu/darken/rxshell/process/RxProcess;

.field private session:Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/shell/RxShell$Session;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Leu/darken/rxshell/process/RxProcess;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Leu/darken/rxshell/shell/RxShell;->rxProcess:Leu/darken/rxshell/process/RxProcess;

    return-void
.end method

.method static synthetic lambda$makeLineStream$6(Ljava/io/InputStream;Ljava/lang/String;Lio/reactivex/FlowableEmitter;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 168
    const-string v0, "LineStream:%s onComplete()"

    const-string v1, "RXS:RxShell"

    new-instance v2, Ljava/io/InputStreamReader;

    const-string v3, "UTF-8"

    invoke-direct {v2, p0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 169
    new-instance v3, Ljava/io/BufferedReader;

    invoke-direct {v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 170
    new-instance v2, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, p0, v3}, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/io/InputStream;Ljava/io/BufferedReader;)V

    invoke-interface {p2, v2}, Lio/reactivex/FlowableEmitter;->setCancellable(Lio/reactivex/functions/Cancellable;)V

    .line 180
    new-instance p0, Leu/darken/rxshell/shell/LineReader;

    invoke-direct {p0}, Leu/darken/rxshell/shell/LineReader;-><init>()V

    .line 183
    :goto_0
    :try_start_0
    invoke-virtual {p0, v3}, Leu/darken/rxshell/shell/LineReader;->readLine(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-interface {p2}, Lio/reactivex/FlowableEmitter;->isCancelled()Z

    move-result v4

    if-nez v4, :cond_0

    .line 184
    invoke-interface {p2, v2}, Lio/reactivex/FlowableEmitter;->onNext(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 189
    :cond_0
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object p0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 190
    :cond_1
    invoke-interface {p2}, Lio/reactivex/FlowableEmitter;->onComplete()V

    return-void

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 187
    :try_start_1
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v2

    const-string v3, "LineStream:%s Read error: %s"

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v3, p0}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 189
    :cond_2
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object p0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 190
    :cond_3
    invoke-interface {p2}, Lio/reactivex/FlowableEmitter;->onComplete()V

    return-void

    .line 189
    :goto_1
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 190
    :cond_4
    invoke-interface {p2}, Lio/reactivex/FlowableEmitter;->onComplete()V

    .line 191
    throw p0
.end method

.method static synthetic lambda$null$2(Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    const-string v0, "RXS:RxShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Error resetting session."

    invoke-virtual {v0, p0, v2, v1}, Ltimber/log/Timber$Tree;->w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$null$5(Ljava/lang/String;Ljava/io/InputStream;Ljava/io/BufferedReader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 172
    const-string v0, "RXS:RxShell"

    :try_start_0
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v1

    const-string v2, "LineStream:%s onCancel()"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 174
    :cond_0
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 175
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 177
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object p2

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "LineStream:%s Cancel error: %s"

    invoke-virtual {p2, p1, p0}, Ltimber/log/Timber$Tree;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method static synthetic lambda$open$0(Leu/darken/rxshell/process/RxProcess$Session;)Leu/darken/rxshell/shell/RxShell$Session;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    new-instance v0, Ljava/io/OutputStreamWriter;

    invoke-virtual {p0}, Leu/darken/rxshell/process/RxProcess$Session;->input()Ljava/io/OutputStream;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 35
    new-instance v1, Leu/darken/rxshell/shell/RxShell$Session;

    invoke-direct {v1, p0, v0}, Leu/darken/rxshell/shell/RxShell$Session;-><init>(Leu/darken/rxshell/process/RxProcess$Session;Ljava/io/OutputStreamWriter;)V

    return-object v1
.end method

.method static synthetic lambda$open$4(Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "open():doOnError"

    invoke-virtual {v0, p0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static makeLineStream(Ljava/io/InputStream;Ljava/lang/String;)Lio/reactivex/Flowable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Flowable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 166
    new-instance v0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1}, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda8;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    sget-object p0, Lio/reactivex/BackpressureStrategy;->MISSING:Lio/reactivex/BackpressureStrategy;

    .line 167
    invoke-static {v0, p0}, Lio/reactivex/Flowable;->create(Lio/reactivex/FlowableOnSubscribe;Lio/reactivex/BackpressureStrategy;)Lio/reactivex/Flowable;

    move-result-object p0

    .line 193
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/Flowable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Flowable;

    move-result-object p0

    .line 194
    invoke-virtual {p0}, Lio/reactivex/Flowable;->share()Lio/reactivex/Flowable;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public declared-synchronized cancel()Lio/reactivex/Completable;
    .locals 3

    monitor-enter p0

    .line 59
    :try_start_0
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "cancel()"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 60
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell;->session:Lio/reactivex/Single;

    if-nez v0, :cond_1

    invoke-static {}, Lio/reactivex/Completable;->complete()Lio/reactivex/Completable;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 61
    :cond_1
    :try_start_1
    new-instance v1, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda7;-><init>()V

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

    .line 65
    :try_start_0
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v2, "close()"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 66
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell;->session:Lio/reactivex/Single;

    if-nez v0, :cond_1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Single;->just(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 67
    :cond_1
    :try_start_1
    new-instance v1, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda9;-><init>()V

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

    .line 53
    :try_start_0
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v2, "isAlive()"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 54
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell;->session:Lio/reactivex/Single;

    if-nez v0, :cond_1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Single;->just(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 55
    :cond_1
    :try_start_1
    new-instance v1, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda6;-><init>()V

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

.method synthetic lambda$null$1$eu-darken-rxshell-shell-RxShell(Ljava/lang/Integer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 41
    monitor-enter p0

    const/4 p1, 0x0

    .line 42
    :try_start_0
    iput-object p1, p0, Leu/darken/rxshell/shell/RxShell;->session:Lio/reactivex/Single;

    .line 43
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method synthetic lambda$open$3$eu-darken-rxshell-shell-RxShell(Leu/darken/rxshell/shell/RxShell$Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "open():doOnSuccess %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 40
    :cond_0
    invoke-virtual {p1}, Leu/darken/rxshell/shell/RxShell$Session;->waitFor()Lio/reactivex/Single;

    move-result-object p1

    new-instance v0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda1;-><init>(Leu/darken/rxshell/shell/RxShell;)V

    new-instance v1, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p1, v0, v1}, Lio/reactivex/Single;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public declared-synchronized open()Lio/reactivex/Single;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/shell/RxShell$Session;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 30
    :try_start_0
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "open()"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 31
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell;->session:Lio/reactivex/Single;

    if-nez v0, :cond_1

    .line 32
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell;->rxProcess:Leu/darken/rxshell/process/RxProcess;

    invoke-virtual {v0}, Leu/darken/rxshell/process/RxProcess;->open()Lio/reactivex/Single;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda3;-><init>()V

    .line 33
    invoke-virtual {v0, v1}, Lio/reactivex/Single;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Single;

    move-result-object v0

    .line 37
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Single;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Single;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda4;-><init>(Leu/darken/rxshell/shell/RxShell;)V

    .line 38
    invoke-virtual {v0, v1}, Lio/reactivex/Single;->doOnSuccess(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda5;-><init>()V

    .line 46
    invoke-virtual {v0, v1}, Lio/reactivex/Single;->doOnError(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object v0

    .line 47
    invoke-virtual {v0}, Lio/reactivex/Single;->cache()Lio/reactivex/Single;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/shell/RxShell;->session:Lio/reactivex/Single;

    .line 49
    :cond_1
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell;->session:Lio/reactivex/Single;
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
