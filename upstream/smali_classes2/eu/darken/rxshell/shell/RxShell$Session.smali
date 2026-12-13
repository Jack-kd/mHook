.class public Leu/darken/rxshell/shell/RxShell$Session;
.super Ljava/lang/Object;
.source "RxShell.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/shell/RxShell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Session"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RXS:RxShell:Session"


# instance fields
.field private final cancel:Lio/reactivex/Completable;

.field private final close:Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Single<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final errorKeepAlive:Lio/reactivex/disposables/Disposable;

.field private final errorLines:Lio/reactivex/Flowable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Flowable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final outputKeepAlive:Lio/reactivex/disposables/Disposable;

.field private final outputLines:Lio/reactivex/Flowable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Flowable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final processSession:Leu/darken/rxshell/process/RxProcess$Session;

.field private final waitFor:Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Single<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final writer:Ljava/io/OutputStreamWriter;


# direct methods
.method public constructor <init>(Leu/darken/rxshell/process/RxProcess$Session;Ljava/io/OutputStreamWriter;)V
    .locals 3

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    iput-object p1, p0, Leu/darken/rxshell/shell/RxShell$Session;->processSession:Leu/darken/rxshell/process/RxProcess$Session;

    .line 84
    iput-object p2, p0, Leu/darken/rxshell/shell/RxShell$Session;->writer:Ljava/io/OutputStreamWriter;

    .line 86
    invoke-virtual {p1}, Leu/darken/rxshell/process/RxProcess$Session;->output()Ljava/io/InputStream;

    move-result-object v0

    const-string v1, "output"

    invoke-static {v0, v1}, Leu/darken/rxshell/shell/RxShell;->makeLineStream(Ljava/io/InputStream;Ljava/lang/String;)Lio/reactivex/Flowable;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->outputLines:Lio/reactivex/Flowable;

    .line 87
    new-instance v1, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda0;-><init>()V

    new-instance v2, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda5;

    invoke-direct {v2}, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda5;-><init>()V

    invoke-virtual {v0, v1, v2}, Lio/reactivex/Flowable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->outputKeepAlive:Lio/reactivex/disposables/Disposable;

    .line 89
    invoke-virtual {p1}, Leu/darken/rxshell/process/RxProcess$Session;->error()Ljava/io/InputStream;

    move-result-object v0

    const-string v1, "error"

    invoke-static {v0, v1}, Leu/darken/rxshell/shell/RxShell;->makeLineStream(Ljava/io/InputStream;Ljava/lang/String;)Lio/reactivex/Flowable;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->errorLines:Lio/reactivex/Flowable;

    .line 90
    invoke-virtual {p0}, Leu/darken/rxshell/shell/RxShell$Session;->errorLines()Lio/reactivex/Flowable;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda6;-><init>()V

    new-instance v2, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {v0, v1, v2}, Lio/reactivex/Flowable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->errorKeepAlive:Lio/reactivex/disposables/Disposable;

    .line 92
    invoke-virtual {p1}, Leu/darken/rxshell/process/RxProcess$Session;->destroy()Lio/reactivex/Completable;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda8;-><init>()V

    .line 93
    invoke-virtual {v0, v1}, Lio/reactivex/Completable;->doOnComplete(Lio/reactivex/functions/Action;)Lio/reactivex/Completable;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda9;-><init>()V

    .line 94
    invoke-virtual {v0, v1}, Lio/reactivex/Completable;->doOnError(Lio/reactivex/functions/Consumer;)Lio/reactivex/Completable;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lio/reactivex/Completable;->cache()Lio/reactivex/Completable;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->cancel:Lio/reactivex/Completable;

    .line 96
    invoke-virtual {p1}, Leu/darken/rxshell/process/RxProcess$Session;->waitFor()Lio/reactivex/Single;

    move-result-object p1

    new-instance v0, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda10;-><init>()V

    .line 97
    invoke-virtual {p1, v0}, Lio/reactivex/Single;->doOnSuccess(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object p1

    new-instance v0, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda11;-><init>()V

    .line 98
    invoke-virtual {p1, v0}, Lio/reactivex/Single;->doOnError(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object p1

    .line 99
    invoke-virtual {p1}, Lio/reactivex/Single;->cache()Lio/reactivex/Single;

    move-result-object p1

    iput-object p1, p0, Leu/darken/rxshell/shell/RxShell$Session;->waitFor:Lio/reactivex/Single;

    .line 100
    new-instance p1, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, p2}, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda1;-><init>(Leu/darken/rxshell/shell/RxShell$Session;Ljava/io/OutputStreamWriter;)V

    .line 101
    invoke-static {p1}, Lio/reactivex/Completable;->create(Lio/reactivex/CompletableOnSubscribe;)Lio/reactivex/Completable;

    move-result-object p1

    .line 112
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Completable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Completable;

    move-result-object p1

    .line 113
    invoke-virtual {p0}, Leu/darken/rxshell/shell/RxShell$Session;->waitFor()Lio/reactivex/Single;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Completable;->andThen(Lio/reactivex/SingleSource;)Lio/reactivex/Single;

    move-result-object p1

    new-instance p2, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda2;-><init>(Leu/darken/rxshell/shell/RxShell$Session;)V

    .line 114
    invoke-virtual {p1, p2}, Lio/reactivex/Single;->doFinally(Lio/reactivex/functions/Action;)Lio/reactivex/Single;

    move-result-object p1

    new-instance p2, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda3;

    invoke-direct {p2}, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda3;-><init>()V

    .line 118
    invoke-virtual {p1, p2}, Lio/reactivex/Single;->doOnSuccess(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object p1

    new-instance p2, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda4;

    invoke-direct {p2}, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda4;-><init>()V

    .line 119
    invoke-virtual {p1, p2}, Lio/reactivex/Single;->doOnError(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object p1

    .line 120
    invoke-virtual {p1}, Lio/reactivex/Single;->cache()Lio/reactivex/Single;

    move-result-object p1

    iput-object p1, p0, Leu/darken/rxshell/shell/RxShell$Session;->close:Lio/reactivex/Single;

    return-void
.end method

.method static synthetic lambda$new$0(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-void
.end method

.method static synthetic lambda$new$1(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 87
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "OutputLines KeepAlive"

    invoke-static {p0, v1, v0}, Ltimber/log/Timber;->w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$new$10(Ljava/lang/Integer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 118
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "close():doOnSuccess %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$new$11(Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 119
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "close():doOnError"

    invoke-virtual {v0, p0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$new$2(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-void
.end method

.method static synthetic lambda$new$3(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 p0, 0x0

    .line 90
    new-array p0, p0, [Ljava/lang/Object;

    const-string v0, "ErrorLines KeepAlive"

    invoke-static {v0, p0}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$new$4()V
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

    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "cancel():doOnComplete"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$new$5(Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 94
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "cancel():doOnError"

    invoke-virtual {v0, p0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$new$6(Ljava/lang/Integer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 97
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "waitFor():doOnSuccess %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$new$7(Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 98
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "waitFor():doOnError"

    invoke-virtual {v0, p0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public cancel()Lio/reactivex/Completable;
    .locals 3

    .line 135
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "cancel()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 136
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->cancel:Lio/reactivex/Completable;

    return-object v0
.end method

.method public close()Lio/reactivex/Single;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 145
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "close()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 146
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->close:Lio/reactivex/Single;

    return-object v0
.end method

.method public errorLines()Lio/reactivex/Flowable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Flowable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 155
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "errorLines()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 156
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->errorLines:Lio/reactivex/Flowable;

    return-object v0
.end method

.method public isAlive()Lio/reactivex/Single;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 130
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "isAlive()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 131
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->processSession:Leu/darken/rxshell/process/RxProcess$Session;

    invoke-virtual {v0}, Leu/darken/rxshell/process/RxProcess$Session;->isAlive()Lio/reactivex/Single;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$new$8$eu-darken-rxshell-shell-RxShell$Session(Ljava/io/OutputStreamWriter;Lio/reactivex/CompletableEmitter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 103
    :try_start_0
    const-string v0, "exit"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Leu/darken/rxshell/shell/RxShell$Session;->writeLine(Ljava/lang/String;Z)V

    .line 104
    invoke-virtual {p1}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 109
    invoke-interface {p2}, Lio/reactivex/CompletableEmitter;->onComplete()V

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 106
    :try_start_1
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "Trying to close output, but it\'s already closed: %s"

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 109
    :cond_0
    invoke-interface {p2}, Lio/reactivex/CompletableEmitter;->onComplete()V

    return-void

    :goto_0
    invoke-interface {p2}, Lio/reactivex/CompletableEmitter;->onComplete()V

    .line 110
    throw p1
.end method

.method synthetic lambda$new$9$eu-darken-rxshell-shell-RxShell$Session()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 115
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->outputKeepAlive:Lio/reactivex/disposables/Disposable;

    invoke-interface {v0}, Lio/reactivex/disposables/Disposable;->dispose()V

    .line 116
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->errorKeepAlive:Lio/reactivex/disposables/Disposable;

    invoke-interface {v0}, Lio/reactivex/disposables/Disposable;->dispose()V

    return-void
.end method

.method public outputLines()Lio/reactivex/Flowable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Flowable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 150
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "outputLines()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 151
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->outputLines:Lio/reactivex/Flowable;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RxShell.Session(processSession="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Leu/darken/rxshell/shell/RxShell$Session;->processSession:Leu/darken/rxshell/process/RxProcess$Session;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public waitFor()Lio/reactivex/Single;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 140
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "waitFor()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 141
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->waitFor:Lio/reactivex/Single;

    return-object v0
.end method

.method public writeLine(Ljava/lang/String;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "writeLine(line=%s, flush=%b)"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 125
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session;->writer:Ljava/io/OutputStreamWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Leu/darken/rxshell/shell/LineReader;->getLineSeparator()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    if-eqz p2, :cond_1

    .line 126
    iget-object p1, p0, Leu/darken/rxshell/shell/RxShell$Session;->writer:Ljava/io/OutputStreamWriter;

    invoke-virtual {p1}, Ljava/io/OutputStreamWriter;->flush()V

    :cond_1
    return-void
.end method
