.class Leu/darken/rxshell/cmd/RxCmdShell$1;
.super Ljava/lang/Object;
.source "RxCmdShell.java"

# interfaces
.implements Lio/reactivex/SingleObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Leu/darken/rxshell/cmd/RxCmdShell;->lambda$open$0$eu-darken-rxshell-cmd-RxCmdShell(Lio/reactivex/SingleEmitter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/SingleObserver<",
        "Leu/darken/rxshell/shell/RxShell$Session;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Leu/darken/rxshell/cmd/RxCmdShell;

.field final synthetic val$emitter:Lio/reactivex/SingleEmitter;


# direct methods
.method constructor <init>(Leu/darken/rxshell/cmd/RxCmdShell;Lio/reactivex/SingleEmitter;)V
    .locals 0

    .line 58
    iput-object p1, p0, Leu/darken/rxshell/cmd/RxCmdShell$1;->this$0:Leu/darken/rxshell/cmd/RxCmdShell;

    iput-object p2, p0, Leu/darken/rxshell/cmd/RxCmdShell$1;->val$emitter:Lio/reactivex/SingleEmitter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/Throwable;)V
    .locals 3

    .line 84
    const-string v0, "RXS:RxCmdShell"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "Failed to open RxShell session!"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 85
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$1;->this$0:Leu/darken/rxshell/cmd/RxCmdShell;

    monitor-enter v0

    .line 86
    :try_start_0
    iget-object v1, p0, Leu/darken/rxshell/cmd/RxCmdShell$1;->this$0:Leu/darken/rxshell/cmd/RxCmdShell;

    const/4 v2, 0x0

    iput-object v2, v1, Leu/darken/rxshell/cmd/RxCmdShell;->session:Lio/reactivex/Single;

    .line 87
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$1;->val$emitter:Lio/reactivex/SingleEmitter;

    invoke-interface {v0, p1}, Lio/reactivex/SingleEmitter;->tryOnError(Ljava/lang/Throwable;)Z

    return-void

    :catchall_0
    move-exception p1

    .line 87
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Leu/darken/rxshell/shell/RxShell$Session;)V
    .locals 4

    .line 67
    :try_start_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$1;->this$0:Leu/darken/rxshell/cmd/RxCmdShell;

    iget-object v0, v0, Leu/darken/rxshell/cmd/RxCmdShell;->environment:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 68
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 69
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 70
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, v1, v2}, Leu/darken/rxshell/shell/RxShell$Session;->writeLine(Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 76
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$1;->this$0:Leu/darken/rxshell/cmd/RxCmdShell;

    iget-object v0, v0, Leu/darken/rxshell/cmd/RxCmdShell;->processorFactory:Leu/darken/rxshell/cmd/CmdProcessor$Factory;

    invoke-virtual {v0}, Leu/darken/rxshell/cmd/CmdProcessor$Factory;->create()Leu/darken/rxshell/cmd/CmdProcessor;

    move-result-object v0

    .line 77
    invoke-virtual {v0, p1}, Leu/darken/rxshell/cmd/CmdProcessor;->attach(Leu/darken/rxshell/shell/RxShell$Session;)V

    .line 78
    new-instance v1, Leu/darken/rxshell/cmd/RxCmdShell$Session;

    invoke-direct {v1, p1, v0}, Leu/darken/rxshell/cmd/RxCmdShell$Session;-><init>(Leu/darken/rxshell/shell/RxShell$Session;Leu/darken/rxshell/cmd/CmdProcessor;)V

    .line 79
    iget-object p1, p0, Leu/darken/rxshell/cmd/RxCmdShell$1;->val$emitter:Lio/reactivex/SingleEmitter;

    invoke-interface {p1, v1}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V

    return-void

    :catch_0
    move-exception p1

    .line 73
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$1;->val$emitter:Lio/reactivex/SingleEmitter;

    invoke-interface {v0, p1}, Lio/reactivex/SingleEmitter;->tryOnError(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 58
    check-cast p1, Leu/darken/rxshell/shell/RxShell$Session;

    invoke-virtual {p0, p1}, Leu/darken/rxshell/cmd/RxCmdShell$1;->onSuccess(Leu/darken/rxshell/shell/RxShell$Session;)V

    return-void
.end method
