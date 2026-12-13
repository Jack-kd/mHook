.class public final synthetic Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field public final synthetic f$0:Leu/darken/rxshell/cmd/Cmd;

.field public final synthetic f$1:Ljava/lang/Boolean;


# direct methods
.method public synthetic constructor <init>(Leu/darken/rxshell/cmd/Cmd;Ljava/lang/Boolean;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda3;->f$0:Leu/darken/rxshell/cmd/Cmd;

    iput-object p2, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda3;->f$0:Leu/darken/rxshell/cmd/Cmd;

    iget-object v1, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Boolean;

    check-cast p1, Leu/darken/rxshell/cmd/RxCmdShell$Session;

    invoke-static {v0, v1, p1}, Leu/darken/rxshell/cmd/Cmd$Builder;->lambda$null$2(Leu/darken/rxshell/cmd/Cmd;Ljava/lang/Boolean;Leu/darken/rxshell/cmd/RxCmdShell$Session;)Lio/reactivex/SingleSource;

    move-result-object p1

    return-object p1
.end method
