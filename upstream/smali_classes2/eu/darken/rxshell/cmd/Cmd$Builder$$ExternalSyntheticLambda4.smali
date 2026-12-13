.class public final synthetic Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field public final synthetic f$0:Leu/darken/rxshell/cmd/Cmd$Result;


# direct methods
.method public synthetic constructor <init>(Leu/darken/rxshell/cmd/Cmd$Result;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda4;->f$0:Leu/darken/rxshell/cmd/Cmd$Result;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda4;->f$0:Leu/darken/rxshell/cmd/Cmd$Result;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, p1}, Leu/darken/rxshell/cmd/Cmd$Builder;->lambda$null$0(Leu/darken/rxshell/cmd/Cmd$Result;Ljava/lang/Integer;)Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object p1

    return-object p1
.end method
