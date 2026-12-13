.class public Leu/darken/rxshell/cmd/OutputHarvester;
.super Leu/darken/rxshell/cmd/Harvester;
.source "OutputHarvester.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/darken/rxshell/cmd/OutputHarvester$OutputSub;,
        Leu/darken/rxshell/cmd/OutputHarvester$Crop;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Leu/darken/rxshell/cmd/Harvester<",
        "Leu/darken/rxshell/cmd/OutputHarvester$Crop;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/reactivestreams/Publisher;Leu/darken/rxshell/cmd/Cmd;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/reactivestreams/Publisher<",
            "Ljava/lang/String;",
            ">;",
            "Leu/darken/rxshell/cmd/Cmd;",
            ")V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1, p2}, Leu/darken/rxshell/cmd/Harvester;-><init>(Lorg/reactivestreams/Publisher;Leu/darken/rxshell/cmd/Cmd;)V

    return-void
.end method


# virtual methods
.method public apply(Lio/reactivex/Flowable;)Lorg/reactivestreams/Publisher;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/Flowable<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/reactivestreams/Publisher<",
            "Leu/darken/rxshell/cmd/OutputHarvester$Crop;",
            ">;"
        }
    .end annotation

    .line 36
    new-instance v0, Leu/darken/rxshell/cmd/OutputHarvester;

    iget-object v1, p0, Leu/darken/rxshell/cmd/OutputHarvester;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-direct {v0, p1, v1}, Leu/darken/rxshell/cmd/OutputHarvester;-><init>(Lorg/reactivestreams/Publisher;Leu/darken/rxshell/cmd/Cmd;)V

    return-object v0
.end method

.method protected subscribeActual(Lorg/reactivestreams/Subscriber;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/reactivestreams/Subscriber<",
            "-",
            "Leu/darken/rxshell/cmd/OutputHarvester$Crop;",
            ">;)V"
        }
    .end annotation

    .line 30
    new-instance v0, Leu/darken/rxshell/cmd/OutputHarvester$OutputSub;

    iget-object v1, p0, Leu/darken/rxshell/cmd/OutputHarvester;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-direct {v0, p1, v1}, Leu/darken/rxshell/cmd/OutputHarvester$OutputSub;-><init>(Lorg/reactivestreams/Subscriber;Leu/darken/rxshell/cmd/Cmd;)V

    .line 31
    iget-object p1, p0, Leu/darken/rxshell/cmd/OutputHarvester;->source:Lorg/reactivestreams/Publisher;

    invoke-interface {p1, v0}, Lorg/reactivestreams/Publisher;->subscribe(Lorg/reactivestreams/Subscriber;)V

    return-void
.end method
