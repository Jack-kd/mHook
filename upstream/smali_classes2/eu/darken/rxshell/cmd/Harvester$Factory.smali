.class public Leu/darken/rxshell/cmd/Harvester$Factory;
.super Ljava/lang/Object;
.source "Harvester.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/cmd/Harvester;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Factory"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public forError(Lorg/reactivestreams/Publisher;Leu/darken/rxshell/cmd/Cmd;)Leu/darken/rxshell/cmd/ErrorHarvester;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/reactivestreams/Publisher<",
            "Ljava/lang/String;",
            ">;",
            "Leu/darken/rxshell/cmd/Cmd;",
            ")",
            "Leu/darken/rxshell/cmd/ErrorHarvester;"
        }
    .end annotation

    .line 126
    new-instance v0, Leu/darken/rxshell/cmd/ErrorHarvester;

    invoke-direct {v0, p1, p2}, Leu/darken/rxshell/cmd/ErrorHarvester;-><init>(Lorg/reactivestreams/Publisher;Leu/darken/rxshell/cmd/Cmd;)V

    return-object v0
.end method

.method public forOutput(Lorg/reactivestreams/Publisher;Leu/darken/rxshell/cmd/Cmd;)Leu/darken/rxshell/cmd/OutputHarvester;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/reactivestreams/Publisher<",
            "Ljava/lang/String;",
            ">;",
            "Leu/darken/rxshell/cmd/Cmd;",
            ")",
            "Leu/darken/rxshell/cmd/OutputHarvester;"
        }
    .end annotation

    .line 122
    new-instance v0, Leu/darken/rxshell/cmd/OutputHarvester;

    invoke-direct {v0, p1, p2}, Leu/darken/rxshell/cmd/OutputHarvester;-><init>(Lorg/reactivestreams/Publisher;Leu/darken/rxshell/cmd/Cmd;)V

    return-object v0
.end method
