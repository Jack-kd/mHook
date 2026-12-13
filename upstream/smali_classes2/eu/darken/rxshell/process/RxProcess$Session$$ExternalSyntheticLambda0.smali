.class public final synthetic Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/CompletableOnSubscribe;


# instance fields
.field public final synthetic f$0:Lio/reactivex/disposables/Disposable;


# direct methods
.method public synthetic constructor <init>(Lio/reactivex/disposables/Disposable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda0;->f$0:Lio/reactivex/disposables/Disposable;

    return-void
.end method


# virtual methods
.method public final subscribe(Lio/reactivex/CompletableEmitter;)V
    .locals 1

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda0;->f$0:Lio/reactivex/disposables/Disposable;

    invoke-static {v0, p1}, Leu/darken/rxshell/process/RxProcess$Session;->lambda$new$0(Lio/reactivex/disposables/Disposable;Lio/reactivex/CompletableEmitter;)V

    return-void
.end method
