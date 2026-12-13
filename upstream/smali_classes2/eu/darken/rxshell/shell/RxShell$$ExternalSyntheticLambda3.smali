.class public final synthetic Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Function;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Leu/darken/rxshell/process/RxProcess$Session;

    invoke-static {p1}, Leu/darken/rxshell/shell/RxShell;->lambda$open$0(Leu/darken/rxshell/process/RxProcess$Session;)Leu/darken/rxshell/shell/RxShell$Session;

    move-result-object p1

    return-object p1
.end method
