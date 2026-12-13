.class public final synthetic Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/SingleOnSubscribe;


# instance fields
.field public final synthetic f$0:Ljava/lang/Process;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Process;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Process;

    return-void
.end method


# virtual methods
.method public final subscribe(Lio/reactivex/SingleEmitter;)V
    .locals 1

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/process/RxProcess$Session$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Process;

    invoke-static {v0, p1}, Leu/darken/rxshell/process/RxProcess$Session;->lambda$new$3(Ljava/lang/Process;Lio/reactivex/SingleEmitter;)V

    return-void
.end method
