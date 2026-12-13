.class public final synthetic Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/SingleOnSubscribe;


# instance fields
.field public final synthetic f$0:Leu/darken/rxshell/cmd/CmdProcessor;

.field public final synthetic f$1:Leu/darken/rxshell/cmd/Cmd;


# direct methods
.method public synthetic constructor <init>(Leu/darken/rxshell/cmd/CmdProcessor;Leu/darken/rxshell/cmd/Cmd;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda2;->f$0:Leu/darken/rxshell/cmd/CmdProcessor;

    iput-object p2, p0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda2;->f$1:Leu/darken/rxshell/cmd/Cmd;

    return-void
.end method


# virtual methods
.method public final subscribe(Lio/reactivex/SingleEmitter;)V
    .locals 2

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda2;->f$0:Leu/darken/rxshell/cmd/CmdProcessor;

    iget-object v1, p0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda2;->f$1:Leu/darken/rxshell/cmd/Cmd;

    invoke-virtual {v0, v1, p1}, Leu/darken/rxshell/cmd/CmdProcessor;->lambda$submit$0$eu-darken-rxshell-cmd-CmdProcessor(Leu/darken/rxshell/cmd/Cmd;Lio/reactivex/SingleEmitter;)V

    return-void
.end method
