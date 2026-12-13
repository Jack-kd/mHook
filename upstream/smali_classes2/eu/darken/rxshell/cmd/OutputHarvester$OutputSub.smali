.class Leu/darken/rxshell/cmd/OutputHarvester$OutputSub;
.super Leu/darken/rxshell/cmd/Harvester$BaseSub;
.source "OutputHarvester.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/cmd/OutputHarvester;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "OutputSub"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Leu/darken/rxshell/cmd/Harvester$BaseSub<",
        "Leu/darken/rxshell/cmd/OutputHarvester$Crop;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RXS:Harvester:Output"


# instance fields
.field private final cmd:Leu/darken/rxshell/cmd/Cmd;

.field exitCode:I


# direct methods
.method constructor <init>(Lorg/reactivestreams/Subscriber;Leu/darken/rxshell/cmd/Cmd;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/reactivestreams/Subscriber<",
            "-",
            "Leu/darken/rxshell/cmd/OutputHarvester$Crop;",
            ">;",
            "Leu/darken/rxshell/cmd/Cmd;",
            ")V"
        }
    .end annotation

    .line 45
    invoke-virtual {p2}, Leu/darken/rxshell/cmd/Cmd;->isOutputBufferEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Leu/darken/rxshell/cmd/Cmd;->getOutputProcessor()Lio/reactivex/processors/FlowableProcessor;

    move-result-object v1

    const-string v2, "RXS:Harvester:Output"

    invoke-direct {p0, v2, p1, v0, v1}, Leu/darken/rxshell/cmd/Harvester$BaseSub;-><init>(Ljava/lang/String;Lorg/reactivestreams/Subscriber;Ljava/util/List;Lio/reactivex/processors/FlowableProcessor;)V

    const/16 p1, -0x63

    .line 42
    iput p1, p0, Leu/darken/rxshell/cmd/OutputHarvester$OutputSub;->exitCode:I

    .line 46
    iput-object p2, p0, Leu/darken/rxshell/cmd/OutputHarvester$OutputSub;->cmd:Leu/darken/rxshell/cmd/Cmd;

    return-void
.end method


# virtual methods
.method bridge synthetic buildCropHarvest(Ljava/util/List;Z)Leu/darken/rxshell/cmd/Harvester$Crop;
    .locals 0

    .line 39
    invoke-virtual {p0, p1, p2}, Leu/darken/rxshell/cmd/OutputHarvester$OutputSub;->buildCropHarvest(Ljava/util/List;Z)Leu/darken/rxshell/cmd/OutputHarvester$Crop;

    move-result-object p1

    return-object p1
.end method

.method buildCropHarvest(Ljava/util/List;Z)Leu/darken/rxshell/cmd/OutputHarvester$Crop;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)",
            "Leu/darken/rxshell/cmd/OutputHarvester$Crop;"
        }
    .end annotation

    .line 82
    new-instance v0, Leu/darken/rxshell/cmd/OutputHarvester$Crop;

    iget v1, p0, Leu/darken/rxshell/cmd/OutputHarvester$OutputSub;->exitCode:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, p1, v1, p2}, Leu/darken/rxshell/cmd/OutputHarvester$Crop;-><init>(Ljava/util/List;Ljava/lang/Integer;Z)V

    return-object v0
.end method

.method public parse(Ljava/lang/String;)Z
    .locals 4

    .line 54
    iget-object v0, p0, Leu/darken/rxshell/cmd/OutputHarvester$OutputSub;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-virtual {v0}, Leu/darken/rxshell/cmd/Cmd;->getMarker()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    :goto_0
    move-object v3, v2

    move-object v2, p1

    move-object p1, v3

    goto :goto_1

    :cond_0
    if-lez v0, :cond_1

    .line 59
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 60
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz p1, :cond_2

    .line 64
    invoke-virtual {p0, p1}, Leu/darken/rxshell/cmd/OutputHarvester$OutputSub;->publishParsed(Ljava/lang/String;)V

    :cond_2
    if-eqz v2, :cond_3

    const/4 p1, 0x1

    .line 69
    :try_start_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/OutputHarvester$OutputSub;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-virtual {v0}, Leu/darken/rxshell/cmd/Cmd;->getMarker()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    invoke-static {v0, v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Leu/darken/rxshell/cmd/OutputHarvester$OutputSub;->exitCode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 71
    const-string v1, "RXS:Harvester:Output"

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v1

    invoke-virtual {v1, v0}, Ltimber/log/Timber$Tree;->e(Ljava/lang/Throwable;)V

    const/4 v0, -0x1

    .line 72
    iput v0, p0, Leu/darken/rxshell/cmd/OutputHarvester$OutputSub;->exitCode:I

    :goto_2
    return p1

    :cond_3
    return v1
.end method
