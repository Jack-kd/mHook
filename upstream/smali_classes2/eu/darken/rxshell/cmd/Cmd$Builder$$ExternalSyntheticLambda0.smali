.class public final synthetic Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field public final synthetic f$0:Ljava/lang/Boolean;

.field public final synthetic f$1:Leu/darken/rxshell/cmd/RxCmdShell$Session;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Boolean;Leu/darken/rxshell/cmd/RxCmdShell$Session;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Boolean;

    iput-object p2, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda0;->f$1:Leu/darken/rxshell/cmd/RxCmdShell$Session;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Boolean;

    iget-object v1, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda0;->f$1:Leu/darken/rxshell/cmd/RxCmdShell$Session;

    check-cast p1, Leu/darken/rxshell/cmd/Cmd$Result;

    invoke-static {v0, v1, p1}, Leu/darken/rxshell/cmd/Cmd$Builder;->lambda$null$1(Ljava/lang/Boolean;Leu/darken/rxshell/cmd/RxCmdShell$Session;Leu/darken/rxshell/cmd/Cmd$Result;)Lio/reactivex/SingleSource;

    move-result-object p1

    return-object p1
.end method
