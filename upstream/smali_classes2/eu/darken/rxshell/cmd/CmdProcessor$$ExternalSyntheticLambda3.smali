.class public final synthetic Leu/darken/rxshell/cmd/CmdProcessor$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 0
    check-cast p1, Leu/darken/rxshell/cmd/Cmd$Result;

    invoke-static {p1}, Leu/darken/rxshell/cmd/CmdProcessor;->lambda$submit$1(Leu/darken/rxshell/cmd/Cmd$Result;)V

    return-void
.end method
