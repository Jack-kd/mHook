.class public final synthetic Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Cancellable;


# instance fields
.field public final synthetic f$0:Leu/darken/rxshell/process/ProcessKiller;

.field public final synthetic f$1:Ljava/lang/Process;


# direct methods
.method public synthetic constructor <init>(Leu/darken/rxshell/process/ProcessKiller;Ljava/lang/Process;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda0;->f$0:Leu/darken/rxshell/process/ProcessKiller;

    iput-object p2, p0, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Process;

    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 2

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda0;->f$0:Leu/darken/rxshell/process/ProcessKiller;

    iget-object v1, p0, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Process;

    invoke-static {v0, v1}, Leu/darken/rxshell/process/RxProcess;->lambda$null$0(Leu/darken/rxshell/process/ProcessKiller;Ljava/lang/Process;)V

    return-void
.end method
