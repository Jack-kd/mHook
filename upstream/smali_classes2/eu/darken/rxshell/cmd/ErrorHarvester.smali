.class public Leu/darken/rxshell/cmd/ErrorHarvester;
.super Leu/darken/rxshell/cmd/Harvester;
.source "ErrorHarvester.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/darken/rxshell/cmd/ErrorHarvester$ErrorSub;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Leu/darken/rxshell/cmd/Harvester<",
        "Leu/darken/rxshell/cmd/Harvester$Crop;",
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

    .line 17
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
            "Leu/darken/rxshell/cmd/Harvester$Crop;",
            ">;"
        }
    .end annotation

    .line 22
    new-instance v0, Leu/darken/rxshell/cmd/ErrorHarvester;

    iget-object v1, p0, Leu/darken/rxshell/cmd/ErrorHarvester;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-direct {v0, p1, v1}, Leu/darken/rxshell/cmd/ErrorHarvester;-><init>(Lorg/reactivestreams/Publisher;Leu/darken/rxshell/cmd/Cmd;)V

    return-object v0
.end method

.method protected subscribeActual(Lorg/reactivestreams/Subscriber;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/reactivestreams/Subscriber<",
            "-",
            "Leu/darken/rxshell/cmd/Harvester$Crop;",
            ">;)V"
        }
    .end annotation

    .line 27
    iget-object v0, p0, Leu/darken/rxshell/cmd/ErrorHarvester;->source:Lorg/reactivestreams/Publisher;

    new-instance v1, Leu/darken/rxshell/cmd/ErrorHarvester$ErrorSub;

    iget-object v2, p0, Leu/darken/rxshell/cmd/ErrorHarvester;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-direct {v1, p1, v2}, Leu/darken/rxshell/cmd/ErrorHarvester$ErrorSub;-><init>(Lorg/reactivestreams/Subscriber;Leu/darken/rxshell/cmd/Cmd;)V

    invoke-interface {v0, v1}, Lorg/reactivestreams/Publisher;->subscribe(Lorg/reactivestreams/Subscriber;)V

    return-void
.end method
