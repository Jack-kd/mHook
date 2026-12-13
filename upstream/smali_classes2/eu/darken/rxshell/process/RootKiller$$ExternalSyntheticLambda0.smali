.class public final synthetic Leu/darken/rxshell/process/RootKiller$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/ObservableOnSubscribe;


# instance fields
.field public final synthetic f$0:Ljava/io/InputStream;


# direct methods
.method public synthetic constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/process/RootKiller$$ExternalSyntheticLambda0;->f$0:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public final subscribe(Lio/reactivex/ObservableEmitter;)V
    .locals 1

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/process/RootKiller$$ExternalSyntheticLambda0;->f$0:Ljava/io/InputStream;

    invoke-static {v0, p1}, Leu/darken/rxshell/process/RootKiller;->lambda$makeMiniHarvester$0(Ljava/io/InputStream;Lio/reactivex/ObservableEmitter;)V

    return-void
.end method
