.class public final synthetic Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field public final synthetic f$0:Leu/darken/rxshell/shell/RxShell;


# direct methods
.method public synthetic constructor <init>(Leu/darken/rxshell/shell/RxShell;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda4;->f$0:Leu/darken/rxshell/shell/RxShell;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda4;->f$0:Leu/darken/rxshell/shell/RxShell;

    check-cast p1, Leu/darken/rxshell/shell/RxShell$Session;

    invoke-virtual {v0, p1}, Leu/darken/rxshell/shell/RxShell;->lambda$open$3$eu-darken-rxshell-shell-RxShell(Leu/darken/rxshell/shell/RxShell$Session;)V

    return-void
.end method
