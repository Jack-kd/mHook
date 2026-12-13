.class public final synthetic Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field public final synthetic f$0:Leu/darken/rxshell/cmd/CmdProcessor;

.field public final synthetic f$1:Leu/darken/rxshell/shell/RxShell$Session;


# direct methods
.method public synthetic constructor <init>(Leu/darken/rxshell/cmd/CmdProcessor;Leu/darken/rxshell/shell/RxShell$Session;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda5;->f$0:Leu/darken/rxshell/cmd/CmdProcessor;

    iput-object p2, p0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda5;->f$1:Leu/darken/rxshell/shell/RxShell$Session;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda5;->f$0:Leu/darken/rxshell/cmd/CmdProcessor;

    iget-object v1, p0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda5;->f$1:Leu/darken/rxshell/shell/RxShell$Session;

    check-cast p1, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    invoke-virtual {v0, v1, p1}, Leu/darken/rxshell/cmd/CmdProcessor;->lambda$attach$13$eu-darken-rxshell-cmd-CmdProcessor(Leu/darken/rxshell/shell/RxShell$Session;Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method
