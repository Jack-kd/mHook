.class public Leu/darken/rxshell/cmd/Cmd$Result;
.super Ljava/lang/Object;
.source "Cmd.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/cmd/Cmd;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Result"
.end annotation


# instance fields
.field private final cmd:Leu/darken/rxshell/cmd/Cmd;

.field private final errors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final exitCode:I

.field private final output:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Leu/darken/rxshell/cmd/Cmd;)V
    .locals 1

    const/16 v0, -0x63

    .line 86
    invoke-direct {p0, p1, v0}, Leu/darken/rxshell/cmd/Cmd$Result;-><init>(Leu/darken/rxshell/cmd/Cmd;I)V

    return-void
.end method

.method public constructor <init>(Leu/darken/rxshell/cmd/Cmd;I)V
    .locals 2

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, p2, v0, v1}, Leu/darken/rxshell/cmd/Cmd$Result;-><init>(Leu/darken/rxshell/cmd/Cmd;ILjava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Leu/darken/rxshell/cmd/Cmd;ILjava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Leu/darken/rxshell/cmd/Cmd;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    iput-object p1, p0, Leu/darken/rxshell/cmd/Cmd$Result;->cmd:Leu/darken/rxshell/cmd/Cmd;

    .line 95
    iput p2, p0, Leu/darken/rxshell/cmd/Cmd$Result;->exitCode:I

    .line 96
    iput-object p3, p0, Leu/darken/rxshell/cmd/Cmd$Result;->output:Ljava/util/List;

    .line 97
    iput-object p4, p0, Leu/darken/rxshell/cmd/Cmd$Result;->errors:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCmd()Leu/darken/rxshell/cmd/Cmd;
    .locals 1

    .line 104
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd$Result;->cmd:Leu/darken/rxshell/cmd/Cmd;

    return-object v0
.end method

.method public getErrors()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 134
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd$Result;->errors:Ljava/util/List;

    return-object v0
.end method

.method public getExitCode()I
    .locals 1

    .line 116
    iget v0, p0, Leu/darken/rxshell/cmd/Cmd$Result;->exitCode:I

    return v0
.end method

.method public getOutput()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd$Result;->output:Ljava/util/List;

    return-object v0
.end method

.method public merge()Ljava/util/Collection;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 142
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 143
    invoke-virtual {p0}, Leu/darken/rxshell/cmd/Cmd$Result;->getOutput()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Leu/darken/rxshell/cmd/Cmd$Result;->getOutput()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 144
    :cond_0
    invoke-virtual {p0}, Leu/darken/rxshell/cmd/Cmd$Result;->getErrors()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Leu/darken/rxshell/cmd/Cmd$Result;->getErrors()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_1
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cmd.Result(cmd="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Leu/darken/rxshell/cmd/Cmd$Result;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", exitcode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Leu/darken/rxshell/cmd/Cmd$Result;->getExitCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", output.size()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Leu/darken/rxshell/cmd/Cmd$Result;->output:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", errors.size()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Leu/darken/rxshell/cmd/Cmd$Result;->errors:Ljava/util/List;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
