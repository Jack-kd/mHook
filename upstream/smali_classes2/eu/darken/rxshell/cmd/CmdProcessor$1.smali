.class Leu/darken/rxshell/cmd/CmdProcessor$1;
.super Ljava/lang/Object;
.source "CmdProcessor.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Leu/darken/rxshell/cmd/CmdProcessor;->attach(Leu/darken/rxshell/shell/RxShell$Session;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Leu/darken/rxshell/cmd/CmdProcessor;

.field final synthetic val$session:Leu/darken/rxshell/shell/RxShell$Session;


# direct methods
.method constructor <init>(Leu/darken/rxshell/cmd/CmdProcessor;Leu/darken/rxshell/shell/RxShell$Session;)V
    .locals 0

    .line 137
    iput-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor$1;->this$0:Leu/darken/rxshell/cmd/CmdProcessor;

    iput-object p2, p0, Leu/darken/rxshell/cmd/CmdProcessor$1;->val$session:Leu/darken/rxshell/shell/RxShell$Session;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onSubscribe$0$eu-darken-rxshell-cmd-CmdProcessor$1(Ljava/lang/Integer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 141
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "RXS:CmdProcessor"

    invoke-static {p1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Attached session ended!"

    invoke-virtual {p1, v1, v0}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 142
    :cond_0
    iget-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor$1;->this$0:Leu/darken/rxshell/cmd/CmdProcessor;

    iget-object p1, p1, Leu/darken/rxshell/cmd/CmdProcessor;->cmdQueue:Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-static {}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->poisonPill()Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/LinkedBlockingDeque;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onComplete()V
    .locals 3

    .line 164
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:CmdProcessor"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "onComplete()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 3

    .line 159
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:CmdProcessor"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "onError()"

    invoke-virtual {v0, p1, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onNext(Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;)V
    .locals 3

    .line 148
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:CmdProcessor"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "onNext(%s)"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 149
    :cond_0
    iget v0, p1, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->exitCode:I

    if-gez v0, :cond_1

    .line 150
    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor$1;->this$0:Leu/darken/rxshell/cmd/CmdProcessor;

    iget-object v0, v0, Leu/darken/rxshell/cmd/CmdProcessor;->cmdQueue:Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-static {}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->poisonPill()Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/LinkedBlockingDeque;->addFirst(Ljava/lang/Object;)V

    .line 151
    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor$1;->val$session:Leu/darken/rxshell/shell/RxShell$Session;

    invoke-virtual {v0}, Leu/darken/rxshell/shell/RxShell$Session;->cancel()Lio/reactivex/Completable;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Completable;->subscribe()Lio/reactivex/disposables/Disposable;

    .line 153
    :cond_1
    iget-object v0, p1, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->resultEmitter:Lio/reactivex/SingleEmitter;

    invoke-virtual {p1}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->buildResult()Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object p1

    invoke-interface {v0, p1}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V

    .line 154
    iget-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor$1;->this$0:Leu/darken/rxshell/cmd/CmdProcessor;

    iget-object p1, p1, Leu/darken/rxshell/cmd/CmdProcessor;->idlePub:Lio/reactivex/subjects/BehaviorSubject;

    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor$1;->this$0:Leu/darken/rxshell/cmd/CmdProcessor;

    iget-object v0, v0, Leu/darken/rxshell/cmd/CmdProcessor;->cmdQueue:Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingDeque;->isEmpty()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .locals 0

    .line 137
    check-cast p1, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    invoke-virtual {p0, p1}, Leu/darken/rxshell/cmd/CmdProcessor$1;->onNext(Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .locals 1

    .line 140
    iget-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor$1;->val$session:Leu/darken/rxshell/shell/RxShell$Session;

    invoke-virtual {p1}, Leu/darken/rxshell/shell/RxShell$Session;->waitFor()Lio/reactivex/Single;

    move-result-object p1

    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Single;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Single;

    move-result-object p1

    new-instance v0, Leu/darken/rxshell/cmd/CmdProcessor$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Leu/darken/rxshell/cmd/CmdProcessor$1$$ExternalSyntheticLambda0;-><init>(Leu/darken/rxshell/cmd/CmdProcessor$1;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Single;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method
