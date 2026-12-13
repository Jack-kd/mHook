.class public Leu/darken/rxshell/process/RxProcess$Session;
.super Ljava/lang/Object;
.source "RxProcess.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/process/RxProcess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Session"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RXS:RxProcess:Session"


# instance fields
.field private final destroy:Lio/reactivex/Completable;

.field final process:Ljava/lang/Process;

.field private final waitFor:Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Single<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Process;Lio/reactivex/disposables/Disposable;)V
    .locals 1

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    iput-object p1, p0, Leu/darken/rxshell/process/RxProcess$Session;->process:Ljava/lang/Process;

    .line 122
    new-instance v0, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda0;-><init>(Lio/reactivex/disposables/Disposable;)V

    .line 123
    invoke-static {v0}, Lio/reactivex/Completable;->create(Lio/reactivex/CompletableOnSubscribe;)Lio/reactivex/Completable;

    move-result-object p2

    .line 127
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p2, v0}, Lio/reactivex/Completable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Completable;

    move-result-object p2

    new-instance v0, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda1;-><init>()V

    .line 128
    invoke-virtual {p2, v0}, Lio/reactivex/Completable;->doOnComplete(Lio/reactivex/functions/Action;)Lio/reactivex/Completable;

    move-result-object p2

    new-instance v0, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda2;-><init>()V

    .line 129
    invoke-virtual {p2, v0}, Lio/reactivex/Completable;->doOnError(Lio/reactivex/functions/Consumer;)Lio/reactivex/Completable;

    move-result-object p2

    .line 130
    invoke-virtual {p2}, Lio/reactivex/Completable;->cache()Lio/reactivex/Completable;

    move-result-object p2

    iput-object p2, p0, Leu/darken/rxshell/process/RxProcess$Session;->destroy:Lio/reactivex/Completable;

    .line 131
    new-instance p2, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda3;

    invoke-direct {p2, p1}, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Process;)V

    .line 132
    invoke-static {p2}, Lio/reactivex/Single;->create(Lio/reactivex/SingleOnSubscribe;)Lio/reactivex/Single;

    move-result-object p1

    .line 138
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Single;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Single;

    move-result-object p1

    new-instance p2, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda4;

    invoke-direct {p2}, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda4;-><init>()V

    .line 139
    invoke-virtual {p1, p2}, Lio/reactivex/Single;->doOnSuccess(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object p1

    new-instance p2, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda5;

    invoke-direct {p2}, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda5;-><init>()V

    .line 140
    invoke-virtual {p1, p2}, Lio/reactivex/Single;->doOnError(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object p1

    .line 141
    invoke-virtual {p1}, Lio/reactivex/Single;->cache()Lio/reactivex/Single;

    move-result-object p1

    iput-object p1, p0, Leu/darken/rxshell/process/RxProcess$Session;->waitFor:Lio/reactivex/Single;

    return-void
.end method

.method static synthetic lambda$new$0(Lio/reactivex/disposables/Disposable;Lio/reactivex/CompletableEmitter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 124
    invoke-interface {p0}, Lio/reactivex/disposables/Disposable;->dispose()V

    .line 125
    invoke-interface {p1}, Lio/reactivex/CompletableEmitter;->onComplete()V

    return-void
.end method

.method static synthetic lambda$new$1()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 128
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "destroy():doOnComplete"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$new$2(Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 129
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "destroy():doOnError"

    invoke-virtual {v0, p0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$new$3(Ljava/lang/Process;Lio/reactivex/SingleEmitter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 133
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    const-string v1, "RXS:RxProcess:Session"

    if-eqz v0, :cond_0

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v2, "Waiting for %s to exit."

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 134
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    move-result v0

    .line 135
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v2, "Exitcode: %d, Process: %s"

    invoke-virtual {v1, v2, p0}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 136
    :cond_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$new$4(Ljava/lang/Integer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 139
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "waitFor():doOnSuccess %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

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

    .line 140
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess:Session"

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
.method public destroy()Lio/reactivex/Completable;
    .locals 3

    .line 169
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "destroy()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 170
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$Session;->destroy:Lio/reactivex/Completable;

    return-object v0
.end method

.method public error()Ljava/io/InputStream;
    .locals 3

    .line 184
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "error()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 185
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$Session;->process:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public input()Ljava/io/OutputStream;
    .locals 3

    .line 174
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "input()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 175
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$Session;->process:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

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

    .line 146
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "isAlive()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 147
    :cond_0
    new-instance v0, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda6;-><init>(Leu/darken/rxshell/process/RxProcess$Session;)V

    .line 148
    invoke-static {v0}, Lio/reactivex/Single;->create(Lio/reactivex/SingleOnSubscribe;)Lio/reactivex/Single;

    move-result-object v0

    .line 160
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Single;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Single;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$isAlive$6$eu-darken-rxshell-process-RxProcess$Session(Lio/reactivex/SingleEmitter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    invoke-static {}, Leu/darken/rxshell/extra/ApiWrap;->hasOreo()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 150
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$Session;->process:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V

    return-void

    .line 153
    :cond_0
    :try_start_0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$Session;->process:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->exitValue()I

    const/4 v0, 0x0

    .line 154
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalThreadStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 v0, 0x1

    .line 156
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method public output()Ljava/io/InputStream;
    .locals 3

    .line 179
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "output()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 180
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$Session;->process:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RxProcess.Session(process="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Leu/darken/rxshell/process/RxProcess$Session;->process:Ljava/lang/Process;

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

    .line 164
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "waitFor()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 165
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$Session;->waitFor:Lio/reactivex/Single;

    return-object v0
.end method
