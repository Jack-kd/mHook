.class public Leu/darken/rxshell/cmd/CmdProcessor;
.super Ljava/lang/Object;
.source "CmdProcessor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/darken/rxshell/cmd/CmdProcessor$Factory;,
        Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;
    }
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "RXS:CmdProcessor"


# instance fields
.field final attached:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final cmdQueue:Ljava/util/concurrent/LinkedBlockingDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingDeque<",
            "Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;",
            ">;"
        }
    .end annotation
.end field

.field volatile dead:Z

.field final factory:Leu/darken/rxshell/cmd/Harvester$Factory;

.field final idlePub:Lio/reactivex/subjects/BehaviorSubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/subjects/BehaviorSubject<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Leu/darken/rxshell/cmd/Harvester$Factory;)V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 29
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/subjects/BehaviorSubject;->createDefault(Ljava/lang/Object;)Lio/reactivex/subjects/BehaviorSubject;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor;->idlePub:Lio/reactivex/subjects/BehaviorSubject;

    .line 30
    new-instance v0, Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingDeque;-><init>()V

    iput-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor;->cmdQueue:Ljava/util/concurrent/LinkedBlockingDeque;

    .line 31
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor;->attached:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 32
    iput-boolean v1, p0, Leu/darken/rxshell/cmd/CmdProcessor;->dead:Z

    .line 35
    iput-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor;->factory:Leu/darken/rxshell/cmd/Harvester$Factory;

    return-void
.end method

.method static synthetic lambda$attach$14(Lio/reactivex/Notification;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 136
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:CmdProcessor"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "Post zip: %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$isIdle$15(Lio/reactivex/Notification;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 170
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:CmdProcessor"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "isIdle: %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$null$10(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-void
.end method

.method static synthetic lambda$null$11(Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;Ljava/util/List;)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 114
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Leu/darken/rxshell/cmd/Harvester$Crop;

    .line 115
    instance-of v3, v2, Leu/darken/rxshell/cmd/OutputHarvester$Crop;

    if-eqz v3, :cond_1

    .line 116
    move-object v3, v2

    check-cast v3, Leu/darken/rxshell/cmd/OutputHarvester$Crop;

    iget-object v3, v3, Leu/darken/rxshell/cmd/OutputHarvester$Crop;->exitCode:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p0, v3}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->exitCode(I)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    .line 117
    iget-object v3, v2, Leu/darken/rxshell/cmd/Harvester$Crop;->buffer:Ljava/util/List;

    invoke-virtual {p0, v3}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->output(Ljava/util/List;)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    goto :goto_1

    .line 119
    :cond_1
    iget-object v3, v2, Leu/darken/rxshell/cmd/Harvester$Crop;->buffer:Ljava/util/List;

    invoke-virtual {p0, v3}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->errors(Ljava/util/List;)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    .line 121
    :goto_1
    iget-boolean v2, v2, Leu/darken/rxshell/cmd/Harvester$Crop;->isComplete:Z

    if-nez v2, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 123
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_4

    if-nez v1, :cond_3

    goto :goto_2

    :cond_3
    return-object p0

    :cond_4
    :goto_2
    const/4 p1, -0x3

    invoke-virtual {p0, p1}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->exitCode(I)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    return-object p0
.end method

.method static synthetic lambda$null$12(Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;Ljava/lang/Throwable;)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 128
    instance-of v0, p1, Ljava/util/concurrent/TimeoutException;

    if-eqz v0, :cond_1

    .line 129
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "RXS:CmdProcessor"

    invoke-static {p1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object p1

    const-string v0, "Command timed out: %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ltimber/log/Timber$Tree;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    const/4 p1, -0x2

    .line 130
    invoke-virtual {p0, p1}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->exitCode(I)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    move-result-object p0

    return-object p0

    .line 131
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p0
.end method

.method static synthetic lambda$null$4(Lio/reactivex/Notification;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 92
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:CmdProcessor"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "outputLine():doOnEach: %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$null$5(Leu/darken/rxshell/cmd/OutputHarvester$Crop;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-void
.end method

.method static synthetic lambda$null$6(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-void
.end method

.method static synthetic lambda$null$8(Lio/reactivex/Notification;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 98
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:CmdProcessor"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "errorLines():doOnEach: %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$null$9(Leu/darken/rxshell/cmd/Harvester$Crop;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-void
.end method

.method static synthetic lambda$submit$1(Leu/darken/rxshell/cmd/Cmd$Result;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 52
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 53
    const-string v0, "RXS:CmdProcessor"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    invoke-virtual {p0}, Leu/darken/rxshell/cmd/Cmd$Result;->getErrors()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Leu/darken/rxshell/cmd/Cmd$Result;->getErrors()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x5

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    :goto_0
    const-string v2, "Processed: %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, v2, p0}, Ltimber/log/Timber$Tree;->log(ILjava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public declared-synchronized attach(Leu/darken/rxshell/shell/RxShell$Session;)V
    .locals 3

    monitor-enter p0

    .line 59
    :try_start_0
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:CmdProcessor"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "attach(%s)"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 60
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor;->attached:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 62
    new-instance v0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda4;-><init>(Leu/darken/rxshell/cmd/CmdProcessor;)V

    .line 63
    invoke-static {v0}, Lio/reactivex/Observable;->create(Lio/reactivex/ObservableOnSubscribe;)Lio/reactivex/Observable;

    move-result-object v0

    .line 87
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda5;-><init>(Leu/darken/rxshell/cmd/CmdProcessor;Leu/darken/rxshell/shell/RxShell$Session;)V

    .line 88
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->concatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda6;-><init>()V

    .line 136
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->doOnEach(Lio/reactivex/functions/Consumer;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/cmd/CmdProcessor$1;

    invoke-direct {v1, p0, p1}, Leu/darken/rxshell/cmd/CmdProcessor$1;-><init>(Leu/darken/rxshell/cmd/CmdProcessor;Leu/darken/rxshell/shell/RxShell$Session;)V

    .line 137
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 167
    monitor-exit p0

    return-void

    .line 60
    :cond_1
    :try_start_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Processor is already attached!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public isIdle()Lio/reactivex/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 170
    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor;->idlePub:Lio/reactivex/subjects/BehaviorSubject;

    new-instance v1, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Lio/reactivex/subjects/BehaviorSubject;->doOnEach(Lio/reactivex/functions/Consumer;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$attach$13$eu-darken-rxshell-cmd-CmdProcessor(Leu/darken/rxshell/shell/RxShell$Session;Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;)Lio/reactivex/ObservableSource;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 89
    const-string v0, "echo "

    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "RXS:CmdProcessor"

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v1

    iget-object v2, p2, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->cmd:Leu/darken/rxshell/cmd/Cmd;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Processing: %s"

    invoke-virtual {v1, v3, v2}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 90
    :cond_0
    invoke-virtual {p1}, Leu/darken/rxshell/shell/RxShell$Session;->outputLines()Lio/reactivex/Flowable;

    move-result-object v1

    new-instance v2, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p2}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda0;-><init>(Leu/darken/rxshell/cmd/CmdProcessor;Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;)V

    .line 91
    invoke-virtual {v1, v2}, Lio/reactivex/Flowable;->compose(Lio/reactivex/FlowableTransformer;)Lio/reactivex/Flowable;

    move-result-object v1

    new-instance v2, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda7;-><init>()V

    .line 92
    invoke-virtual {v1, v2}, Lio/reactivex/Flowable;->doOnEach(Lio/reactivex/functions/Consumer;)Lio/reactivex/Flowable;

    move-result-object v1

    .line 93
    invoke-virtual {v1}, Lio/reactivex/Flowable;->toObservable()Lio/reactivex/Observable;

    move-result-object v1

    invoke-virtual {v1}, Lio/reactivex/Observable;->cache()Lio/reactivex/Observable;

    move-result-object v1

    .line 94
    new-instance v2, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda8;

    invoke-direct {v2}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda8;-><init>()V

    new-instance v3, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda9;

    invoke-direct {v3}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda9;-><init>()V

    invoke-virtual {v1, v2, v3}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 96
    invoke-virtual {p1}, Leu/darken/rxshell/shell/RxShell$Session;->errorLines()Lio/reactivex/Flowable;

    move-result-object v2

    new-instance v3, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda10;

    invoke-direct {v3, p0, p2}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda10;-><init>(Leu/darken/rxshell/cmd/CmdProcessor;Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;)V

    .line 97
    invoke-virtual {v2, v3}, Lio/reactivex/Flowable;->compose(Lio/reactivex/FlowableTransformer;)Lio/reactivex/Flowable;

    move-result-object v2

    new-instance v3, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda11;

    invoke-direct {v3}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda11;-><init>()V

    .line 98
    invoke-virtual {v2, v3}, Lio/reactivex/Flowable;->doOnEach(Lio/reactivex/functions/Consumer;)Lio/reactivex/Flowable;

    move-result-object v2

    .line 99
    invoke-virtual {v2}, Lio/reactivex/Flowable;->toObservable()Lio/reactivex/Observable;

    move-result-object v2

    invoke-virtual {v2}, Lio/reactivex/Observable;->cache()Lio/reactivex/Observable;

    move-result-object v2

    .line 100
    new-instance v3, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda12;

    invoke-direct {v3}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda12;-><init>()V

    new-instance v4, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda13;

    invoke-direct {v4}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda13;-><init>()V

    invoke-virtual {v2, v3, v4}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 103
    :try_start_0
    iget-object v3, p2, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-virtual {v3}, Leu/darken/rxshell/cmd/Cmd;->getCommands()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p1, v4, v5}, Leu/darken/rxshell/shell/RxShell$Session;->writeLine(Ljava/lang/String;Z)V

    goto :goto_0

    .line 104
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p2, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-virtual {v4}, Leu/darken/rxshell/cmd/Cmd;->getMarker()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " $?"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3, v5}, Leu/darken/rxshell/shell/RxShell$Session;->writeLine(Ljava/lang/String;Z)V

    .line 105
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p2, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-virtual {v3}, Leu/darken/rxshell/cmd/Cmd;->getMarker()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " >&2"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    invoke-virtual {p1, v0, v3}, Leu/darken/rxshell/shell/RxShell$Session;->writeLine(Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 110
    invoke-static {v1, v2}, Lio/reactivex/Observable;->merge(Lio/reactivex/ObservableSource;Lio/reactivex/ObservableSource;)Lio/reactivex/Observable;

    move-result-object p1

    .line 111
    invoke-virtual {p1}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->toObservable()Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda14;

    invoke-direct {v0, p2}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda14;-><init>(Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;)V

    .line 112
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 126
    iget-object v0, p2, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-virtual {v0}, Leu/darken/rxshell/cmd/Cmd;->getTimeout()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    .line 127
    iget-object v0, p2, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-virtual {v0}, Leu/darken/rxshell/cmd/Cmd;->getTimeout()J

    move-result-wide v0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v0, v1, v2}, Lio/reactivex/Observable;->timeout(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda15;

    invoke-direct {v0, p2}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda15;-><init>(Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->onErrorReturn(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    :cond_2
    return-object p1

    :catch_0
    const/4 p1, -0x3

    .line 107
    invoke-virtual {p2, p1}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->exitCode(I)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$attach$2$eu-darken-rxshell-cmd-CmdProcessor(Lio/reactivex/ObservableEmitter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 65
    :goto_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor;->cmdQueue:Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingDeque;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    .line 66
    invoke-virtual {v0}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->isPoisonPill()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 67
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:CmdProcessor"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "Poison pill!"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 74
    :cond_0
    monitor-enter p0

    const/4 v0, 0x1

    .line 75
    :try_start_0
    iput-boolean v0, p0, Leu/darken/rxshell/cmd/CmdProcessor;->dead:Z

    .line 76
    :goto_1
    iget-object v1, p0, Leu/darken/rxshell/cmd/CmdProcessor;->cmdQueue:Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 77
    iget-object v1, p0, Leu/darken/rxshell/cmd/CmdProcessor;->cmdQueue:Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingDeque;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    .line 78
    invoke-virtual {v1}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->isPoisonPill()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, -0x3

    .line 79
    invoke-virtual {v1, v2}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->exitCode(I)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    .line 80
    invoke-virtual {v1}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->emit()V

    goto :goto_1

    .line 82
    :cond_2
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    invoke-interface {p1}, Lio/reactivex/ObservableEmitter;->onComplete()V

    .line 84
    iget-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor;->idlePub:Lio/reactivex/subjects/BehaviorSubject;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    .line 85
    iget-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor;->idlePub:Lio/reactivex/subjects/BehaviorSubject;

    invoke-virtual {p1}, Lio/reactivex/subjects/BehaviorSubject;->onComplete()V

    return-void

    :catchall_0
    move-exception p1

    .line 82
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 70
    :cond_3
    iget-object v1, p0, Leu/darken/rxshell/cmd/CmdProcessor;->idlePub:Lio/reactivex/subjects/BehaviorSubject;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    .line 71
    invoke-interface {p1, v0}, Lio/reactivex/ObservableEmitter;->onNext(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method synthetic lambda$null$3$eu-darken-rxshell-cmd-CmdProcessor(Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;Lio/reactivex/Flowable;)Lorg/reactivestreams/Publisher;
    .locals 1

    .line 91
    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor;->factory:Leu/darken/rxshell/cmd/Harvester$Factory;

    iget-object p1, p1, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-virtual {v0, p2, p1}, Leu/darken/rxshell/cmd/Harvester$Factory;->forOutput(Lorg/reactivestreams/Publisher;Leu/darken/rxshell/cmd/Cmd;)Leu/darken/rxshell/cmd/OutputHarvester;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$null$7$eu-darken-rxshell-cmd-CmdProcessor(Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;Lio/reactivex/Flowable;)Lorg/reactivestreams/Publisher;
    .locals 1

    .line 97
    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor;->factory:Leu/darken/rxshell/cmd/Harvester$Factory;

    iget-object p1, p1, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-virtual {v0, p2, p1}, Leu/darken/rxshell/cmd/Harvester$Factory;->forError(Lorg/reactivestreams/Publisher;Leu/darken/rxshell/cmd/Cmd;)Leu/darken/rxshell/cmd/ErrorHarvester;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$submit$0$eu-darken-rxshell-cmd-CmdProcessor(Leu/darken/rxshell/cmd/Cmd;Lio/reactivex/SingleEmitter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 40
    new-instance v0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    invoke-direct {v0, p1, p2}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;-><init>(Leu/darken/rxshell/cmd/Cmd;Lio/reactivex/SingleEmitter;)V

    .line 41
    monitor-enter p0

    .line 42
    :try_start_0
    iget-boolean p2, p0, Leu/darken/rxshell/cmd/CmdProcessor;->dead:Z

    if-eqz p2, :cond_1

    .line 43
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "RXS:CmdProcessor"

    invoke-static {p2}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object p2

    const-string v1, "Processor wasn\'t running: %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, v1, p1}, Ltimber/log/Timber$Tree;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    const/4 p1, -0x3

    .line 44
    invoke-virtual {v0, p1}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->exitCode(I)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    .line 45
    invoke-virtual {v0}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->emit()V

    goto :goto_0

    .line 47
    :cond_1
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p2, "RXS:CmdProcessor"

    invoke-static {p2}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object p2

    const-string v1, "Submitted: %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, v1, p1}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 48
    :cond_2
    iget-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor;->cmdQueue:Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/LinkedBlockingDeque;->add(Ljava/lang/Object;)Z

    .line 50
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public submit(Leu/darken/rxshell/cmd/Cmd;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Leu/darken/rxshell/cmd/Cmd;",
            ")",
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/cmd/Cmd$Result;",
            ">;"
        }
    .end annotation

    .line 39
    new-instance v0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda2;-><init>(Leu/darken/rxshell/cmd/CmdProcessor;Leu/darken/rxshell/cmd/Cmd;)V

    invoke-static {v0}, Lio/reactivex/Single;->create(Lio/reactivex/SingleOnSubscribe;)Lio/reactivex/Single;

    move-result-object p1

    new-instance v0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda3;-><init>()V

    .line 51
    invoke-virtual {p1, v0}, Lio/reactivex/Single;->doOnSuccess(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method
