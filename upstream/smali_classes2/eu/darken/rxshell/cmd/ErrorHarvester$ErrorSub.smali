.class Leu/darken/rxshell/cmd/ErrorHarvester$ErrorSub;
.super Leu/darken/rxshell/cmd/Harvester$BaseSub;
.source "ErrorHarvester.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/cmd/ErrorHarvester;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ErrorSub"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Leu/darken/rxshell/cmd/Harvester$BaseSub<",
        "Leu/darken/rxshell/cmd/Harvester$Crop;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RXS:Harvester:Error"


# instance fields
.field private final cmd:Leu/darken/rxshell/cmd/Cmd;


# direct methods
.method constructor <init>(Lorg/reactivestreams/Subscriber;Leu/darken/rxshell/cmd/Cmd;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/reactivestreams/Subscriber<",
            "-",
            "Leu/darken/rxshell/cmd/Harvester$Crop;",
            ">;",
            "Leu/darken/rxshell/cmd/Cmd;",
            ")V"
        }
    .end annotation

    .line 35
    invoke-virtual {p2}, Leu/darken/rxshell/cmd/Cmd;->isErrorBufferEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Leu/darken/rxshell/cmd/Cmd;->getErrorProcessor()Lio/reactivex/processors/FlowableProcessor;

    move-result-object v1

    const-string v2, "RXS:Harvester:Error"

    invoke-direct {p0, v2, p1, v0, v1}, Leu/darken/rxshell/cmd/Harvester$BaseSub;-><init>(Ljava/lang/String;Lorg/reactivestreams/Subscriber;Ljava/util/List;Lio/reactivex/processors/FlowableProcessor;)V

    .line 36
    iput-object p2, p0, Leu/darken/rxshell/cmd/ErrorHarvester$ErrorSub;->cmd:Leu/darken/rxshell/cmd/Cmd;

    return-void
.end method


# virtual methods
.method buildCropHarvest(Ljava/util/List;Z)Leu/darken/rxshell/cmd/Harvester$Crop;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)",
            "Leu/darken/rxshell/cmd/Harvester$Crop;"
        }
    .end annotation

    .line 56
    new-instance v0, Leu/darken/rxshell/cmd/Harvester$Crop;

    invoke-direct {v0, p1, p2}, Leu/darken/rxshell/cmd/Harvester$Crop;-><init>(Ljava/util/List;Z)V

    return-object v0
.end method

.method public parse(Ljava/lang/String;)Z
    .locals 3

    .line 43
    iget-object v0, p0, Leu/darken/rxshell/cmd/ErrorHarvester$ErrorSub;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-virtual {v0}, Leu/darken/rxshell/cmd/Cmd;->getMarker()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    if-lez v0, :cond_1

    add-int/lit8 v2, v0, -0x1

    .line 45
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    .line 48
    invoke-virtual {p0, p1}, Leu/darken/rxshell/cmd/ErrorHarvester$ErrorSub;->publishParsed(Ljava/lang/String;)V

    :cond_2
    if-ltz v0, :cond_3

    const/4 p1, 0x1

    return p1

    :cond_3
    return v1
.end method
