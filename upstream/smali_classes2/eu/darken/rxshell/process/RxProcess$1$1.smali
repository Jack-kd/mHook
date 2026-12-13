.class Leu/darken/rxshell/process/RxProcess$1$1;
.super Ljava/lang/Object;
.source "RxProcess.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Leu/darken/rxshell/process/RxProcess$1;->subscribe(Lio/reactivex/SingleEmitter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Ljava/lang/Process;",
        ">;"
    }
.end annotation


# instance fields
.field disposable:Lio/reactivex/disposables/Disposable;

.field final synthetic this$1:Leu/darken/rxshell/process/RxProcess$1;

.field final synthetic val$emitter:Lio/reactivex/SingleEmitter;


# direct methods
.method constructor <init>(Leu/darken/rxshell/process/RxProcess$1;Lio/reactivex/SingleEmitter;)V
    .locals 0

    .line 64
    iput-object p1, p0, Leu/darken/rxshell/process/RxProcess$1$1;->this$1:Leu/darken/rxshell/process/RxProcess$1;

    iput-object p2, p0, Leu/darken/rxshell/process/RxProcess$1$1;->val$emitter:Lio/reactivex/SingleEmitter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .locals 3

    .line 88
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "processCreator:onComplete()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 89
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$1$1;->disposable:Lio/reactivex/disposables/Disposable;

    invoke-interface {v0}, Lio/reactivex/disposables/Disposable;->dispose()V

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 3

    .line 82
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "processCreator:onError()"

    invoke-virtual {v0, p1, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 83
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$1$1;->val$emitter:Lio/reactivex/SingleEmitter;

    invoke-interface {v0, p1}, Lio/reactivex/SingleEmitter;->tryOnError(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .locals 0

    .line 64
    check-cast p1, Ljava/lang/Process;

    invoke-virtual {p0, p1}, Leu/darken/rxshell/process/RxProcess$1$1;->onNext(Ljava/lang/Process;)V

    return-void
.end method

.method public onNext(Ljava/lang/Process;)V
    .locals 3

    .line 74
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$1$1;->this$1:Leu/darken/rxshell/process/RxProcess$1;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, v0, Leu/darken/rxshell/process/RxProcess$1;->debugRef:Ljava/lang/ref/WeakReference;

    .line 75
    invoke-static {p1}, Leu/darken/rxshell/extra/RXSDebug;->notifyOnProcessStart(Ljava/lang/Process;)V

    .line 76
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxProcess"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "processCreator:onNext(%s)"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 77
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$1$1;->val$emitter:Lio/reactivex/SingleEmitter;

    new-instance v1, Leu/darken/rxshell/process/RxProcess$Session;

    iget-object v2, p0, Leu/darken/rxshell/process/RxProcess$1$1;->disposable:Lio/reactivex/disposables/Disposable;

    invoke-direct {v1, p1, v2}, Leu/darken/rxshell/process/RxProcess$Session;-><init>(Ljava/lang/Process;Lio/reactivex/disposables/Disposable;)V

    invoke-interface {v0, v1}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .locals 0

    .line 69
    iput-object p1, p0, Leu/darken/rxshell/process/RxProcess$1$1;->disposable:Lio/reactivex/disposables/Disposable;

    return-void
.end method
