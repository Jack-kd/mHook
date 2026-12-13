.class public final synthetic Leu/darken/rxshell/root/SuApp$Builder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/SingleOnSubscribe;


# instance fields
.field public final synthetic f$0:Leu/darken/rxshell/root/SuApp$Builder;

.field public final synthetic f$1:Leu/darken/rxshell/root/SuBinary;


# direct methods
.method public synthetic constructor <init>(Leu/darken/rxshell/root/SuApp$Builder;Leu/darken/rxshell/root/SuBinary;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/root/SuApp$Builder$$ExternalSyntheticLambda0;->f$0:Leu/darken/rxshell/root/SuApp$Builder;

    iput-object p2, p0, Leu/darken/rxshell/root/SuApp$Builder$$ExternalSyntheticLambda0;->f$1:Leu/darken/rxshell/root/SuBinary;

    return-void
.end method


# virtual methods
.method public final subscribe(Lio/reactivex/SingleEmitter;)V
    .locals 2

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/root/SuApp$Builder$$ExternalSyntheticLambda0;->f$0:Leu/darken/rxshell/root/SuApp$Builder;

    iget-object v1, p0, Leu/darken/rxshell/root/SuApp$Builder$$ExternalSyntheticLambda0;->f$1:Leu/darken/rxshell/root/SuBinary;

    invoke-virtual {v0, v1, p1}, Leu/darken/rxshell/root/SuApp$Builder;->lambda$build$0$eu-darken-rxshell-root-SuApp$Builder(Leu/darken/rxshell/root/SuBinary;Lio/reactivex/SingleEmitter;)V

    return-void
.end method
