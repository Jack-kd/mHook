.class public final synthetic Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/ObservableOnSubscribe;


# instance fields
.field public final synthetic f$0:Leu/darken/rxshell/process/ProcessFactory;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:Leu/darken/rxshell/process/ProcessKiller;


# direct methods
.method public synthetic constructor <init>(Leu/darken/rxshell/process/ProcessFactory;[Ljava/lang/String;Leu/darken/rxshell/process/ProcessKiller;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda4;->f$0:Leu/darken/rxshell/process/ProcessFactory;

    iput-object p2, p0, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda4;->f$1:[Ljava/lang/String;

    iput-object p3, p0, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda4;->f$2:Leu/darken/rxshell/process/ProcessKiller;

    return-void
.end method


# virtual methods
.method public final subscribe(Lio/reactivex/ObservableEmitter;)V
    .locals 3

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda4;->f$0:Leu/darken/rxshell/process/ProcessFactory;

    iget-object v1, p0, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda4;->f$1:[Ljava/lang/String;

    iget-object v2, p0, Leu/darken/rxshell/process/RxProcess$$ExternalSyntheticLambda4;->f$2:Leu/darken/rxshell/process/ProcessKiller;

    invoke-static {v0, v1, v2, p1}, Leu/darken/rxshell/process/RxProcess;->lambda$new$1(Leu/darken/rxshell/process/ProcessFactory;[Ljava/lang/String;Leu/darken/rxshell/process/ProcessKiller;Lio/reactivex/ObservableEmitter;)V

    return-void
.end method
