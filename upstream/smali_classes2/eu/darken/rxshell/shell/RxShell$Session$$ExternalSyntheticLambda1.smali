.class public final synthetic Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/CompletableOnSubscribe;


# instance fields
.field public final synthetic f$0:Leu/darken/rxshell/shell/RxShell$Session;

.field public final synthetic f$1:Ljava/io/OutputStreamWriter;


# direct methods
.method public synthetic constructor <init>(Leu/darken/rxshell/shell/RxShell$Session;Ljava/io/OutputStreamWriter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda1;->f$0:Leu/darken/rxshell/shell/RxShell$Session;

    iput-object p2, p0, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda1;->f$1:Ljava/io/OutputStreamWriter;

    return-void
.end method


# virtual methods
.method public final subscribe(Lio/reactivex/CompletableEmitter;)V
    .locals 2

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda1;->f$0:Leu/darken/rxshell/shell/RxShell$Session;

    iget-object v1, p0, Leu/darken/rxshell/shell/RxShell$Session$$ExternalSyntheticLambda1;->f$1:Ljava/io/OutputStreamWriter;

    invoke-virtual {v0, v1, p1}, Leu/darken/rxshell/shell/RxShell$Session;->lambda$new$8$eu-darken-rxshell-shell-RxShell$Session(Ljava/io/OutputStreamWriter;Lio/reactivex/CompletableEmitter;)V

    return-void
.end method
