.class public final synthetic Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field public final synthetic f$0:Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;


# direct methods
.method public synthetic constructor <init>(Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda15;->f$0:Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda15;->f$0:Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p1}, Leu/darken/rxshell/cmd/CmdProcessor;->lambda$null$12(Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;Ljava/lang/Throwable;)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    move-result-object p1

    return-object p1
.end method
