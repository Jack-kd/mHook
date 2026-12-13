.class public abstract Leu/darken/rxshell/cmd/Harvester;
.super Lio/reactivex/Flowable;
.source "Harvester.java"

# interfaces
.implements Lio/reactivex/FlowableTransformer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/darken/rxshell/cmd/Harvester$Factory;,
        Leu/darken/rxshell/cmd/Harvester$BaseSub;,
        Leu/darken/rxshell/cmd/Harvester$Crop;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Leu/darken/rxshell/cmd/Harvester$Crop;",
        ">",
        "Lio/reactivex/Flowable<",
        "TT;>;",
        "Lio/reactivex/FlowableTransformer<",
        "Ljava/lang/String;",
        "TT;>;"
    }
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "RXS:Harvester"


# instance fields
.field final cmd:Leu/darken/rxshell/cmd/Cmd;

.field final source:Lorg/reactivestreams/Publisher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/reactivestreams/Publisher<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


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

    .line 35
    invoke-direct {p0}, Lio/reactivex/Flowable;-><init>()V

    .line 36
    iput-object p1, p0, Leu/darken/rxshell/cmd/Harvester;->source:Lorg/reactivestreams/Publisher;

    .line 37
    iput-object p2, p0, Leu/darken/rxshell/cmd/Harvester;->cmd:Leu/darken/rxshell/cmd/Cmd;

    return-void
.end method
