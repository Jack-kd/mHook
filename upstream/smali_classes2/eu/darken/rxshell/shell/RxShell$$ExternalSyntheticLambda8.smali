.class public final synthetic Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/FlowableOnSubscribe;


# instance fields
.field public final synthetic f$0:Ljava/io/InputStream;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda8;->f$0:Ljava/io/InputStream;

    iput-object p2, p0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final subscribe(Lio/reactivex/FlowableEmitter;)V
    .locals 2

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda8;->f$0:Ljava/io/InputStream;

    iget-object v1, p0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Leu/darken/rxshell/shell/RxShell;->lambda$makeLineStream$6(Ljava/io/InputStream;Ljava/lang/String;Lio/reactivex/FlowableEmitter;)V

    return-void
.end method
