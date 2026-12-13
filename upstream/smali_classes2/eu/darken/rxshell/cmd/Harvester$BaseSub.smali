.class abstract Leu/darken/rxshell/cmd/Harvester$BaseSub;
.super Ljava/lang/Object;
.source "Harvester.java"

# interfaces
.implements Lorg/reactivestreams/Subscriber;
.implements Lorg/reactivestreams/Subscription;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/cmd/Harvester;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "BaseSub"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Leu/darken/rxshell/cmd/Harvester$Crop;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/reactivestreams/Subscriber<",
        "Ljava/lang/String;",
        ">;",
        "Lorg/reactivestreams/Subscription;"
    }
.end annotation


# instance fields
.field private final buffer:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final customer:Lorg/reactivestreams/Subscriber;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/reactivestreams/Subscriber<",
            "-TT;>;"
        }
    .end annotation
.end field

.field private volatile isDone:Z

.field private final processor:Lio/reactivex/processors/FlowableProcessor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/processors/FlowableProcessor<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field subscription:Lorg/reactivestreams/Subscription;

.field private final tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/reactivestreams/Subscriber;Ljava/util/List;Lio/reactivex/processors/FlowableProcessor;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/reactivestreams/Subscriber<",
            "-TT;>;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lio/reactivex/processors/FlowableProcessor<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->isDone:Z

    .line 49
    iput-object p1, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->tag:Ljava/lang/String;

    .line 50
    iput-object p2, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->customer:Lorg/reactivestreams/Subscriber;

    .line 51
    iput-object p4, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->processor:Lio/reactivex/processors/FlowableProcessor;

    .line 52
    iput-object p3, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->buffer:Ljava/util/List;

    return-void
.end method


# virtual methods
.method abstract buildCropHarvest(Ljava/util/List;Z)Leu/darken/rxshell/cmd/Harvester$Crop;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)TT;"
        }
    .end annotation
.end method

.method public cancel()V
    .locals 3

    .line 115
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->tag:Ljava/lang/String;

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "cancel()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 116
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->subscription:Lorg/reactivestreams/Subscription;

    invoke-interface {v0}, Lorg/reactivestreams/Subscription;->cancel()V

    return-void
.end method

.method endHarvest(Z)V
    .locals 3

    .line 73
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->tag:Ljava/lang/String;

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-boolean v2, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->isDone:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "endHarvest(isComplete=%b, isDone=%b)"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 75
    :cond_0
    iget-boolean v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->isDone:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 76
    iput-boolean v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->isDone:Z

    .line 78
    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->subscription:Lorg/reactivestreams/Subscription;

    invoke-interface {v0}, Lorg/reactivestreams/Subscription;->cancel()V

    .line 80
    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->customer:Lorg/reactivestreams/Subscriber;

    iget-object v1, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->buffer:Ljava/util/List;

    invoke-virtual {p0, v1, p1}, Leu/darken/rxshell/cmd/Harvester$BaseSub;->buildCropHarvest(Ljava/util/List;Z)Leu/darken/rxshell/cmd/Harvester$Crop;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/reactivestreams/Subscriber;->onNext(Ljava/lang/Object;)V

    .line 81
    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->customer:Lorg/reactivestreams/Subscriber;

    invoke-interface {v0}, Lorg/reactivestreams/Subscriber;->onComplete()V

    .line 83
    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->processor:Lio/reactivex/processors/FlowableProcessor;

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    .line 84
    invoke-virtual {v0}, Lio/reactivex/processors/FlowableProcessor;->onComplete()V

    return-void

    .line 85
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Upstream completed prematurely."

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lio/reactivex/processors/FlowableProcessor;->onError(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onComplete()V
    .locals 4

    .line 103
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->tag:Ljava/lang/String;

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v2, "onComplete()"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 104
    :cond_0
    invoke-virtual {p0, v1}, Leu/darken/rxshell/cmd/Harvester$BaseSub;->endHarvest(Z)V

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 2

    .line 97
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->tag:Ljava/lang/String;

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "onError(%s)"

    invoke-virtual {v0, v1, p1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    const/4 p1, 0x0

    .line 98
    invoke-virtual {p0, p1}, Leu/darken/rxshell/cmd/Harvester$BaseSub;->endHarvest(Z)V

    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .locals 0

    .line 40
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Leu/darken/rxshell/cmd/Harvester$BaseSub;->onNext(Ljava/lang/String;)V

    return-void
.end method

.method public onNext(Ljava/lang/String;)V
    .locals 2

    .line 91
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->tag:Ljava/lang/String;

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 92
    :cond_0
    invoke-virtual {p0, p1}, Leu/darken/rxshell/cmd/Harvester$BaseSub;->parse(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Leu/darken/rxshell/cmd/Harvester$BaseSub;->endHarvest(Z)V

    :cond_1
    return-void
.end method

.method public onSubscribe(Lorg/reactivestreams/Subscription;)V
    .locals 1

    .line 57
    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->subscription:Lorg/reactivestreams/Subscription;

    invoke-static {v0, p1}, Lio/reactivex/internal/subscriptions/SubscriptionHelper;->validate(Lorg/reactivestreams/Subscription;Lorg/reactivestreams/Subscription;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    iput-object p1, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->subscription:Lorg/reactivestreams/Subscription;

    .line 59
    iget-object p1, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->customer:Lorg/reactivestreams/Subscriber;

    invoke-interface {p1, p0}, Lorg/reactivestreams/Subscriber;->onSubscribe(Lorg/reactivestreams/Subscription;)V

    :cond_0
    return-void
.end method

.method abstract parse(Ljava/lang/String;)Z
.end method

.method publishParsed(Ljava/lang/String;)V
    .locals 1

    .line 66
    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->buffer:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 67
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->processor:Lio/reactivex/processors/FlowableProcessor;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lio/reactivex/processors/FlowableProcessor;->onNext(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public request(J)V
    .locals 3

    .line 109
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->tag:Ljava/lang/String;

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "request(%d)"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 110
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/Harvester$BaseSub;->subscription:Lorg/reactivestreams/Subscription;

    invoke-interface {v0, p1, p2}, Lorg/reactivestreams/Subscription;->request(J)V

    return-void
.end method
