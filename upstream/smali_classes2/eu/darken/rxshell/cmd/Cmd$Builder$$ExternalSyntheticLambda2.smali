.class public final synthetic Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field public final synthetic f$0:Leu/darken/rxshell/cmd/RxCmdShell;

.field public final synthetic f$1:Leu/darken/rxshell/cmd/Cmd;


# direct methods
.method public synthetic constructor <init>(Leu/darken/rxshell/cmd/RxCmdShell;Leu/darken/rxshell/cmd/Cmd;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda2;->f$0:Leu/darken/rxshell/cmd/RxCmdShell;

    iput-object p2, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda2;->f$1:Leu/darken/rxshell/cmd/Cmd;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda2;->f$0:Leu/darken/rxshell/cmd/RxCmdShell;

    iget-object v1, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda2;->f$1:Leu/darken/rxshell/cmd/Cmd;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, p1}, Leu/darken/rxshell/cmd/Cmd$Builder;->lambda$submit$3(Leu/darken/rxshell/cmd/RxCmdShell;Leu/darken/rxshell/cmd/Cmd;Ljava/lang/Boolean;)Lio/reactivex/SingleSource;

    move-result-object p1

    return-object p1
.end method
