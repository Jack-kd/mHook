.class public final synthetic Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field public final synthetic f$0:Leu/darken/rxshell/shell/RxShell$Session;


# direct methods
.method public synthetic constructor <init>(Leu/darken/rxshell/shell/RxShell$Session;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda3;->f$0:Leu/darken/rxshell/shell/RxShell$Session;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda3;->f$0:Leu/darken/rxshell/shell/RxShell$Session;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, p1}, Leu/darken/rxshell/cmd/RxCmdShell$Session;->lambda$new$3(Leu/darken/rxshell/shell/RxShell$Session;Ljava/lang/Boolean;)Lio/reactivex/SingleSource;

    move-result-object p1

    return-object p1
.end method
