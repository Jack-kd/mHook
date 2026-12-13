.class public final synthetic Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field public final synthetic f$0:Leu/darken/rxshell/cmd/Cmd$Builder;


# direct methods
.method public synthetic constructor <init>(Leu/darken/rxshell/cmd/Cmd$Builder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda1;->f$0:Leu/darken/rxshell/cmd/Cmd$Builder;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda1;->f$0:Leu/darken/rxshell/cmd/Cmd$Builder;

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {v0, p1}, Leu/darken/rxshell/cmd/Cmd$Builder;->lambda$execute$4$eu-darken-rxshell-cmd-Cmd$Builder(Ljava/lang/Throwable;)Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object p1

    return-object p1
.end method
