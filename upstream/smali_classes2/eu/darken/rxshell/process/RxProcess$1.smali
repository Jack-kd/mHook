.class Leu/darken/rxshell/process/RxProcess$1;
.super Ljava/lang/Object;
.source "RxProcess.java"

# interfaces
.implements Lio/reactivex/SingleOnSubscribe;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Leu/darken/rxshell/process/RxProcess;->open()Lio/reactivex/Single;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/SingleOnSubscribe<",
        "Leu/darken/rxshell/process/RxProcess$Session;",
        ">;"
    }
.end annotation


# instance fields
.field debugRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Process;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Leu/darken/rxshell/process/RxProcess;


# direct methods
.method constructor <init>(Leu/darken/rxshell/process/RxProcess;)V
    .locals 0

    .line 51
    iput-object p1, p0, Leu/darken/rxshell/process/RxProcess$1;->this$0:Leu/darken/rxshell/process/RxProcess;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$subscribe$0$eu-darken-rxshell-process-RxProcess$1()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$1;->this$0:Leu/darken/rxshell/process/RxProcess;

    monitor-enter v0

    .line 59
    :try_start_0
    iget-object v1, p0, Leu/darken/rxshell/process/RxProcess$1;->debugRef:Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Process;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-static {v1}, Leu/darken/rxshell/extra/RXSDebug;->notifyOnProcessEnd(Ljava/lang/Process;)V

    .line 60
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "RXS:RxProcess"

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v1

    const-string v3, "Process finished, clearing session"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v1, v3, v4}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 61
    :cond_1
    iget-object v1, p0, Leu/darken/rxshell/process/RxProcess$1;->this$0:Leu/darken/rxshell/process/RxProcess;

    invoke-static {v1, v2}, Leu/darken/rxshell/process/RxProcess;->access$102(Leu/darken/rxshell/process/RxProcess;Lio/reactivex/Single;)Lio/reactivex/Single;

    .line 62
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public subscribe(Lio/reactivex/SingleEmitter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/SingleEmitter<",
            "Leu/darken/rxshell/process/RxProcess$Session;",
            ">;)V"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$1;->this$0:Leu/darken/rxshell/process/RxProcess;

    invoke-static {v0}, Leu/darken/rxshell/process/RxProcess;->access$000(Leu/darken/rxshell/process/RxProcess;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/process/RxProcess$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Leu/darken/rxshell/process/RxProcess$1$$ExternalSyntheticLambda0;-><init>(Leu/darken/rxshell/process/RxProcess$1;)V

    .line 57
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->doFinally(Lio/reactivex/functions/Action;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/process/RxProcess$1$1;

    invoke-direct {v1, p0, p1}, Leu/darken/rxshell/process/RxProcess$1$1;-><init>(Leu/darken/rxshell/process/RxProcess$1;Lio/reactivex/SingleEmitter;)V

    .line 64
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    return-void
.end method
